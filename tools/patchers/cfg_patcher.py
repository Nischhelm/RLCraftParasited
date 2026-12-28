"""
Patcher for Forge .cfg configuration files.

Format:
    # Comments
    sectionname {
        TYPE:key=value
    }

Where TYPE can be: B (boolean), I (integer), D (double), S (string)
"""

from pathlib import Path
from typing import Dict, Any
import re


class CfgPatcher:
    """Patches Forge .cfg files with section-based key-value changes."""

    def apply(self, target_dir: Path, patch: Dict[str, Any]):
        """
        Apply a cfg_patch to a configuration file.

        Args:
            target_dir: Base directory containing the file
            patch: Patch specification with 'file' and 'changes' keys
        """
        file_path = target_dir / patch['file']

        if not file_path.exists():
            raise FileNotFoundError(f"Config file not found: {file_path}")

        # Read the config file
        lines = file_path.read_text().splitlines()

        # Parse the config structure
        self.added_keys = []
        modified_lines = self._apply_changes(lines, patch['changes'])
        for section, key in self.added_keys:
            print(f"  ⚠ WARNING: {patch['file']}: key not found, added as new key: [{section}] {key}")

        # Write back
        file_path.write_text('\n'.join(modified_lines) + '\n')

    LIST_OPS = ('add', 'remove', 'replace', 'modify')

    @staticmethod
    def _indent(line: str) -> str:
        """Return the leading whitespace of a line."""
        return line[:len(line) - len(line.lstrip())]

    @classmethod
    def _is_list_op(cls, value) -> bool:
        return isinstance(value, dict) and any(k in value for k in cls.LIST_OPS)

    @staticmethod
    def _format_value(value) -> str:
        return str(value).lower() if isinstance(value, bool) else str(value)

    @classmethod
    def _format_object(cls, obj: Dict[str, Any], indent: str) -> list:
        """Format a dict as an object list entry ({ key=value })."""
        lines = [f"{indent}{{"]
        for key, value in obj.items():
            lines.append(f"{indent}    {key}={cls._format_value(value)}")
        lines.append(f"{indent}}}")
        return lines

    @staticmethod
    def _list_end(lines: list, start: int) -> int:
        """Index of the > closing the list whose first content line is lines[start], skipping nested lists."""
        depth = 0
        i = start
        while i < len(lines):
            stripped = lines[i].strip()
            if stripped.endswith('<'):
                depth += 1
            elif stripped == '>':
                if depth == 0:
                    return i
                depth -= 1
            i += 1
        return i

    @staticmethod
    def _split_objects(lines: list) -> list:
        """Split the content lines of an object list into one list of lines per object."""
        objects = []
        depth = 0
        for line in lines:
            stripped = line.strip()
            if depth == 0:
                if stripped == '{':
                    objects.append([line])
                    depth = 1
                continue
            objects[-1].append(line)
            if stripped.endswith('{') or stripped.endswith('<'):
                depth += 1
            elif stripped in ('}', '>'):
                depth -= 1
        return objects

    @classmethod
    def _modify_object(cls, obj_lines: list, changes: Dict[str, Any]) -> list:
        """Set keys of a single object list entry, adding the ones it doesn't have yet."""
        result = []
        unapplied = dict(changes)
        for line in obj_lines[:-1]:
            if '=' in line and not line.strip().startswith('#'):
                key = line.split('=')[0].strip()
                if key in unapplied:
                    result.append(f"{cls._indent(line)}{key}={cls._format_value(unapplied.pop(key))}")
                    continue
            result.append(line)
        key_indent = cls._indent(obj_lines[-1]) + '    '
        for key, value in unapplied.items():
            result.append(f"{key_indent}{key}={cls._format_value(value)}")
        result.append(obj_lines[-1])
        return result

    def _apply_object_list_ops(self, old_lines: list, ops: Dict[str, Any], item_indent: str) -> list:
        """add (dicts) and modify ({index: {key: value}}) for object lists (C:"Key" < { ... } >)."""
        if 'remove' in ops or 'replace' in ops:
            raise ValueError("remove/replace are not supported for object lists, use modify")
        objects = self._split_objects(old_lines)
        for index, obj_changes in (ops.get('modify') or {}).items():
            index = int(index)
            if not 0 <= index < len(objects):
                raise ValueError(f"Object list index out of range: {index} (size {len(objects)})")
            objects[index] = self._modify_object(objects[index], obj_changes)
        result = [line for obj in objects for line in obj]
        for item in ops.get('add') or []:
            if not isinstance(item, dict):
                raise ValueError(f"Object lists can only add objects, got: {item}")
            result.extend(self._format_object(item, item_indent))
        return result

    def _apply_changes(self, lines: list, changes: Dict[str, Dict[str, Any]]) -> list:
        """
        Apply changes to config lines.
        Supports nested sections using dot notation (e.g., "general.server.minecraft").

        Args:
            lines: Original config file lines
            changes: Dict of {section_name: {key: value}}
                     section_name can use dot notation for nested sections

        Returns:
            Modified lines
        """
        result = []
        section_stack = []  # Stack to track nested sections
        in_list = False
        list_key = None
        applied_keys = {}  # Track which keys have been applied per section
        seen_sections = set()  # Track which sections exist in the file
        commented_sections = set()  # Sections with comments are options, the others are maps (adding keys is normal)
        i = 0

        while i < len(lines):
            line = lines[i]
            if section_stack and line.strip().startswith('#'):
                commented_sections.add('.'.join(section_stack))

            # Copy lists we don't patch verbatim: object lists (C:"Key" < { ... } >)
            # contain bare braces that must not be read as section boundaries
            if line.strip().endswith('<'):
                list_key = line.split('<')[0].strip()
                current_section = '.'.join(section_stack)
                if not (section_stack and list_key in changes.get(current_section, {})):
                    result.append(line)
                    end = self._list_end(lines, i + 1)
                    result.extend(lines[i + 1:end])
                    i = end
                    if i < len(lines):
                        result.append(lines[i])
                        i += 1
                    continue

            # Check if entering a section: name { or "name with spaces" {
            section_match = re.match(r'^(\s*)(\"[^\"]+\"|[a-z0-9_][a-z0-9_.\- ]*)\s*{', line, re.IGNORECASE)
            if section_match:
                section_name = section_match.group(2).strip()
                # Remove quotes if present
                if section_name.startswith('"') and section_name.endswith('"'):
                    section_name = section_name[1:-1]

                # Push onto stack
                section_stack.append(section_name)
                seen_sections.add('.'.join(section_stack))
                result.append(line)
                i += 1
                continue

            # Check if exiting a section
            if line.strip() == '}':
                # Before closing, add any unapplied keys for this section
                if section_stack:
                    current_section = '.'.join(section_stack)
                    if current_section in changes:
                        # Get all keys that should be in this section
                        all_keys = set(changes[current_section].keys())
                        # Get keys that were already applied
                        applied = applied_keys.get(current_section, set())
                        # Find unapplied keys
                        unapplied = all_keys - applied

                        # Indent new keys one level deeper than the closing brace
                        key_indent = self._indent(line) + '    '

                        # Add unapplied keys (skip list operations and removals)
                        for key in sorted(unapplied):
                            value = changes[current_section][key]
                            if value is None or self._is_list_op(value):
                                continue  # Can't add new lists, only modify existing ones
                            # Skip list values (those that should be in list format)
                            if isinstance(value, list):
                                # For new lists, use key format from YAML as-is
                                result.append(f'{key_indent}{key} <')
                                for item in value:
                                    result.append(f"{key_indent}    {item}")
                                result.append(f"{key_indent} >")
                            else:
                                # Simple key=value
                                # Convert Python bool to lowercase string
                                if isinstance(value, bool):
                                    value = str(value).lower()
                                result.append(f"{key_indent}{key}={value}")
                            if current_section in commented_sections:
                                self.added_keys.append((current_section, key))

                    section_stack.pop()
                result.append(line)
                i += 1
                continue

            # Get current full section path
            current_section = '.'.join(section_stack) if section_stack else None

            # Check for list format: I:"Key" < or I:Key <
            if line.strip().endswith('<') and section_stack and current_section in changes:
                # Simply split by < and take the key part
                full_key = line.split('<')[0].strip()

                if full_key in changes[current_section]:
                    # This is a list we want to modify
                    new_values = changes[current_section][full_key]

                    # Mark as applied
                    if current_section not in applied_keys:
                        applied_keys[current_section] = set()
                    applied_keys[current_section].add(full_key)

                    # None removes the whole list (e.g. from a map)
                    if new_values is None:
                        i = self._list_end(lines, i + 1) + 1
                        continue

                    # Check if this is the new add/remove/replace format
                    if self._is_list_op(new_values):
                        # New format - apply operations to existing list
                        # Add the list header
                        result.append(line)

                        # Read old list values (keep the indent of the existing items)
                        old_values = []
                        item_indent = self._indent(line) + '    '
                        end = self._list_end(lines, i + 1)
                        old_lines = lines[i + 1:end]
                        old_values = [l.strip() for l in old_lines]
                        if old_lines:
                            item_indent = self._indent(old_lines[0])
                        i = end

                        if full_key.startswith('C:') or (old_values and old_values[0] == '{'):
                            result.extend(self._apply_object_list_ops(old_lines, new_values, item_indent))
                            if i < len(lines):
                                result.append(lines[i])
                            i += 1
                            continue
                        if 'modify' in new_values:
                            raise ValueError(f"modify is only supported for object lists: {full_key}")

                        # Apply operations
                        final_values = old_values.copy()

                        # 1. Remove operations
                        if 'remove' in new_values:
                            for item in new_values['remove']:
                                # Convert to string for comparison (YAML may parse as int)
                                item_str = str(item)
                                if item_str in final_values:
                                    final_values.remove(item_str)

                        # 2. Replace operations
                        if 'replace' in new_values:
                            for replacement in new_values['replace']:
                                old = str(replacement['old'])
                                new = str(replacement['new'])
                                if old in final_values:
                                    idx = final_values.index(old)
                                    final_values[idx] = new

                        # 3. Add operations (at the end)
                        if 'add' in new_values:
                            for item in new_values['add']:
                                final_values.append(str(item))

                        # Write final list
                        for value in final_values:
                            result.append(f"{item_indent}{value}")

                        # Add the closing >
                        if i < len(lines):
                            result.append(lines[i])
                        i += 1
                        continue
                    else:
                        # Old format - replace entire list
                        if not isinstance(new_values, list):
                            new_values = [new_values]

                        # Add the list header
                        result.append(line)

                        # Skip old list content until we find the closing > (keep the indent of the existing items)
                        item_indent = self._indent(line) + '    '
                        end = self._list_end(lines, i + 1)
                        if end > i + 1:
                            item_indent = self._indent(lines[i + 1])
                        i = end

                        # Add new list values (dict items become { key=value } objects)
                        for value in new_values:
                            if isinstance(value, dict):
                                result.extend(self._format_object(value, item_indent))
                            else:
                                result.append(f"{item_indent}{value}")

                        # Add the closing >
                        if i < len(lines):
                            result.append(lines[i])
                        i += 1
                        continue

            # If we're in a section that has changes (simple key=value)
            if section_stack and current_section in changes:
                # Simply split by = and take the key part
                if '=' in line:
                    full_key = line.split('=')[0].strip()

                    if full_key in changes[current_section]:
                        new_value = changes[current_section][full_key]
                        # Mark as applied
                        if current_section not in applied_keys:
                            applied_keys[current_section] = set()
                        applied_keys[current_section].add(full_key)
                        # None removes the entry (e.g. from a map)
                        if new_value is None:
                            i += 1
                            continue
                        # Convert Python bool to lowercase string
                        if isinstance(new_value, bool):
                            new_value = str(new_value).lower()
                        result.append(f"{self._indent(line)}{full_key}={new_value}")
                        i += 1
                        continue

            # No changes, keep original line
            result.append(line)
            i += 1

        # Fail loudly instead of silently skipping changes that matched nothing
        errors = []
        for section, keys in changes.items():
            if section not in seen_sections:
                errors.append(f"Section not found: {section}")
                continue
            for key, value in keys.items():
                if self._is_list_op(value) and key not in applied_keys.get(section, set()):
                    errors.append(f"List not found: [{section}] {key}")
                elif value is None and key not in applied_keys.get(section, set()):
                    errors.append(f"Key to remove not found: [{section}] {key}")
        if errors:
            raise ValueError("; ".join(errors))

        return result


def main():
    """Test the CfgPatcher with an example."""
    from pathlib import Path
    import tempfile
    import shutil

    # Create a test config
    test_cfg = """# Configuration file

entitiesalwaysinfernal {
    B:EntityAmalgalich=false
    B:EntityDestroyer=false
    B:EntityCyclops=false
}

mobBaseHealth {
    I:EntityAmalgalich=400
    I:EntityDestroyer=600
}
"""

    # Create temp directory
    with tempfile.TemporaryDirectory() as tmpdir:
        tmppath = Path(tmpdir)
        config_dir = tmppath / "config"
        config_dir.mkdir()

        test_file = config_dir / "infernalmobs.cfg"
        test_file.write_text(test_cfg)

        # Apply patch
        patch = {
            'file': 'config/infernalmobs.cfg',
            'changes': {
                'entitiesalwaysinfernal': {
                    'B:EntityAmalgalich': True,
                    'B:EntityDestroyer': True,
                    'B:EntityNewMob': True,  # NEW KEY - doesn't exist in original
                },
                'mobBaseHealth': {
                    'I:EntityAmalgalich': 800,
                    'I:EntityNewMob': 1200,  # NEW KEY - doesn't exist in original
                }
            }
        }

        patcher = CfgPatcher()
        patcher.apply(tmppath, patch)

        # Print result
        print("Modified config:")
        print(test_file.read_text())


if __name__ == '__main__':
    main()