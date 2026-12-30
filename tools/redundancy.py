"""
Finds configpack entries that have no effect: values the base already has,
and list removals/replacements that match nothing.
"""

import contextlib
import copy
import io
import shutil
import tempfile
from pathlib import Path
from typing import Any, Dict, Iterator, List, Optional, Tuple

import yaml

CHECKED_TYPES = ('cfg_patch', 'json_patch', 'keyvalue_patch')
# Types that can change a file a later checked patch works on
APPLIED_TYPES = CHECKED_TYPES + ('json_append_all', 'file_add', 'file_replace', 'folder_add')


def find_redundant_entries(builder, name: str) -> List[str]:
    """
    Describe every entry of the configpack itself (not of its parents) that changes nothing.

    A configpack included in several modpacks is checked against each of them,
    only entries without effect in all of them are returned.
    """
    results = []
    with tempfile.TemporaryDirectory() as tmp, contextlib.redirect_stdout(io.StringIO()):
        for i, (modpack, variant) in enumerate(_contexts(builder, name)):
            base_dir = None
            if modpack:
                base_dir = Path(tmp) / f"{i}_base"
                _apply_all(builder, modpack, base_dir)
            results.append(_apply_all(builder, variant, Path(tmp) / f"{i}_pack", base_dir, check=name))
    return [entry for entry in results[0] if all(entry in other for other in results[1:])]


def _load_yaml(builder, name: str) -> Dict[str, Any]:
    with open(builder.configpacks_dir / f"{name}.yaml") as f:
        return yaml.safe_load(f) or {}


def _owned_patches(builder, name: str) -> List[Tuple[str, Dict[str, Any]]]:
    """All patches in the order they are applied, with the configpack they are defined in."""
    data = _load_yaml(builder, name)
    parents = data.get('inherits') or []
    if isinstance(parents, str):
        parents = [parents]
    patches = [entry for parent in parents for entry in _owned_patches(builder, parent)]
    return patches + [(name, patch) for patch in data.get('patches') or []]


def _contexts(builder, name: str) -> List[Tuple[Optional[str], str]]:
    """(modpack, configpack) pairs in which the patches of a configpack get built."""
    contexts = []
    for modpack in builder.list_configpacks():
        build = _load_yaml(builder, modpack).get('build') or {}
        for variant in build.get('build_configpacks') or []:
            if any(owner == name for owner, _ in _owned_patches(builder, variant)):
                contexts.append((modpack, variant))
    return contexts or [(None, name)]


def _apply_all(builder, pack: str, target_dir: Path, base_dir: Optional[Path] = None, check: Optional[str] = None) -> List[str]:
    """Apply the patches of a configpack, returns the redundant entries of the configpack named by check."""
    target_dir.mkdir()
    redundant = []
    for i, (owner, patch) in enumerate(_owned_patches(builder, pack), 1):
        if patch.get('type') not in APPLIED_TYPES:
            continue
        if 'file' in patch:
            _provide_file(builder, patch['file'], target_dir, base_dir)
        if owner == check and patch['type'] in CHECKED_TYPES:
            redundant += _check_patch(builder, patch, target_dir)
        builder._apply_patch_selective(target_dir, patch, i)
    return redundant


def _provide_file(builder, file_rel: str, target_dir: Path, base_dir: Optional[Path]):
    dest = target_dir / file_rel
    if dest.exists():
        return
    for source_dir in (base_dir, builder.overrides_dir, builder.base_dir):
        if source_dir and (source_dir / file_rel).exists():
            dest.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(source_dir / file_rel, dest)
            return


def _check_patch(builder, patch: Dict[str, Any], target_dir: Path) -> List[str]:
    if not (target_dir / patch['file']).exists():
        return []

    patcher = {
        'cfg_patch': builder.cfg_patcher,
        'json_patch': builder.json_patcher,
        'keyvalue_patch': builder.keyvalue_patcher,
    }[patch['type']]

    with tempfile.TemporaryDirectory() as tmp:
        work_file = Path(tmp) / patch['file']
        work_file.parent.mkdir(parents=True, exist_ok=True)

        def apply(changes) -> List[bytes]:
            patcher.apply(Path(tmp), {**patch, 'changes': copy.deepcopy(changes)})
            return [line.strip() for line in work_file.read_bytes().splitlines()]

        shutil.copy2(target_dir / patch['file'], work_file)
        # Without changes, so that only formatting differences of the patcher are applied
        unchanged = apply(type(patch['changes'])())
        original = work_file.read_bytes()

        redundant = []
        for label, changes, parts in _entries(patch):
            if apply(changes) == unchanged:
                redundant.append(f"{patch['file']}: {label}")
            else:
                for part_label, part in parts:
                    work_file.write_bytes(original)
                    if apply(part) == unchanged:
                        redundant.append(f"{patch['file']}: {label}: {part_label}")
            if patch['type'] == 'json_patch':
                # Operations build on each other (e.g. array indices)
                unchanged = [line.strip() for line in work_file.read_bytes().splitlines()]
            else:
                work_file.write_bytes(original)
        return redundant


def _entries(patch: Dict[str, Any]) -> Iterator[Tuple[str, Any, List[Tuple[str, Any]]]]:
    """Yield (label, changes with only this entry, parts of list operations to check on their own)."""
    changes = patch['changes']
    if patch['type'] == 'json_patch':
        # The patcher applies its own *_by_key operations first
        for op in sorted(changes, key=lambda op: not str(op.get('op')).endswith('_by_key')):
            yield f"{op.get('op')} {op.get('path', '')}", [op], []
    elif patch['type'] == 'keyvalue_patch':
        for key, value in changes.items():
            yield str(key), {key: value}, []
    else:
        for section, keys in changes.items():
            for key, value in keys.items():
                parts = []
                if isinstance(value, dict):
                    for op in ('remove', 'replace'):
                        for item in value.get(op) or []:
                            shown = item['old'] if op == 'replace' and 'old' in item else item
                            parts.append((f"{op} {shown}", {section: {key: {op: [item]}}}))
                yield f"[{section}] {key}", {section: {key: value}}, parts
