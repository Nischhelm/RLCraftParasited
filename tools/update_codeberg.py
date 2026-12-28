#!/usr/bin/env python3
"""
Codeberg Mod Updater

Updates every file_download patch in configpacks/*.yaml that points to a Codeberg release
to the jar of the latest stable release (url, sha256 and destination).
Runs as part of update_mods.py, or on its own (no API key needed).

Usage:
    python tools/update_codeberg.py
    python tools/update_codeberg.py --verbose
    python tools/update_codeberg.py --mod voxtavium
"""

from pathlib import Path
from typing import Dict, List, Any, Optional, Tuple
from urllib.parse import unquote
import argparse
import hashlib
import json
import re
import requests
import sys
import yaml


API_BASE_URL = "https://codeberg.org/api/v1"
RELEASE_URL = re.compile(r'https://codeberg\.org/([^/]+/[^/]+)/releases/download/([^/]+)/([^/]+)$')
SECONDARY_JAR = re.compile(r'-(sources|dev|api|javadoc)\.jar$', re.IGNORECASE)
HEADERS = {'User-Agent': 'packbuilder'}


class CodebergUpdater:
    """Updates Codeberg file_download patches of all configpacks."""

    def __init__(self, base_dir: Path, verbose: bool = False, mod_filter: Optional[str] = None):
        self.configpack_paths = sorted((base_dir / "configpacks").glob("*.yaml"))
        # Same cache as PackBuilder._download, so a following build doesn't download again
        self.cache_dir = base_dir / "build" / ".download_cache"
        self.verbose = verbose
        self.mod_filter = mod_filter.lower() if mod_filter else None
        self.latest_cache: Dict[str, Tuple[str, str]] = {}
        self.sha_cache: Dict[str, str] = {}

    def log(self, message: str):
        if self.verbose:
            print(message)

    def get_latest_jar(self, repo: str) -> Tuple[str, str]:
        """Return (file name, download url) of the jar in the latest stable release."""
        if repo not in self.latest_cache:
            # /releases/latest skips drafts and prereleases
            response = requests.get(f"{API_BASE_URL}/repos/{repo}/releases/latest", headers=HEADERS, timeout=20)
            response.raise_for_status()
            release = response.json()

            jars = [a for a in release['assets']
                    if a['name'].endswith('.jar') and not SECONDARY_JAR.search(a['name'])]
            if len(jars) != 1:
                names = ', '.join(a['name'] for a in jars) or 'none'
                raise ValueError(f"expected exactly one mod jar in release {release['tag_name']}, found: {names}")

            name, url = jars[0]['name'], jars[0]['browser_download_url']
            if '/' in name or '\\' in name or not RELEASE_URL.match(url):
                raise ValueError(f"unexpected release asset: {name} ({url})")
            self.latest_cache[repo] = (name, url)
        return self.latest_cache[repo]

    def download(self, url: str) -> str:
        """Download url into the build download cache and return its sha256."""
        if url not in self.sha_cache:
            self.log(f"  Downloading: {url}")
            response = requests.get(url, headers=HEADERS, timeout=120)
            response.raise_for_status()
            sha256 = hashlib.sha256(response.content).hexdigest()

            self.cache_dir.mkdir(parents=True, exist_ok=True)
            tmp = self.cache_dir / f"{sha256}.tmp"
            tmp.write_bytes(response.content)
            tmp.replace(self.cache_dir / sha256)
            self.sha_cache[url] = sha256
        return self.sha_cache[url]

    @staticmethod
    def replace_in_patch(text: str, old_url: str, values: Dict[str, str]) -> str:
        """Set values in the patch entry containing old_url, leaving the rest of the YAML text untouched."""
        entries = re.split(r'(?m)^(?=[ ]*- type:)', text)
        matches = [i for i, entry in enumerate(entries)
                   if re.search(rf'(?m)^[ ]*url:[ ]*["\']?{re.escape(old_url)}["\']?[ ]*$', entry)]
        if len(matches) != 1:
            raise ValueError(f"expected exactly one patch with url {old_url}, found {len(matches)}")

        entry = entries[matches[0]]
        for key, value in values.items():
            entry, count = re.subn(rf'(?m)^([ ]*{key}:).*$', lambda m: f'{m.group(1)} {value}', entry)
            if count != 1:
                raise ValueError(f"expected exactly one '{key}' in the patch with url {old_url}, found {count}")
        entries[matches[0]] = entry
        return ''.join(entries)

    def update_all(self) -> bool:
        """Update all configpacks and print a report. Returns False if anything failed."""
        print("Codeberg Mod Updater")
        print("=" * 60)

        total = 0
        updates: List[str] = []
        errors: List[str] = []

        for path in self.configpack_paths:
            text = original = path.read_text(encoding='utf-8')
            patches: List[Dict[str, Any]] = (yaml.safe_load(text) or {}).get('patches') or []

            for patch in patches:
                match = RELEASE_URL.match(patch.get('url') or '') if patch.get('type') == 'file_download' else None
                if not match:
                    continue
                repo, old_name = match.group(1), unquote(match.group(3))
                if self.mod_filter and self.mod_filter not in f"{repo}/{old_name}".lower():
                    continue

                total += 1
                self.log(f"{old_name} ({repo}) [{path.name}]")
                try:
                    new_name, new_url = self.get_latest_jar(repo)
                    if new_url == patch['url'] and patch.get('sha256'):
                        self.log("  → Up to date")
                        continue

                    folder = patch['destination'].rpartition('/')[0]
                    text = self.replace_in_patch(text, patch['url'], {
                        'url': json.dumps(new_url),
                        'sha256': self.download(new_url),
                        'destination': json.dumps(f"{folder}/{new_name}" if folder else new_name, ensure_ascii=False),
                    })
                    self.log("  → UPDATED")
                    updates.append(f"{old_name} → {new_name} [{path.name}]")
                except (requests.exceptions.RequestException, ValueError, KeyError) as e:
                    self.log("  → ERROR")
                    errors.append(f"{repo} [{path.name}]: {e}")

            if text != original:
                path.write_text(text, encoding='utf-8')

        print(f"Total: {total}, updated: {len(updates)}, errors: {len(errors)}")
        for update in updates:
            print(f"  • {update}")
        for error in errors:
            print(f"  ✗ {error}")
        print("=" * 60)
        return not errors


def main():
    parser = argparse.ArgumentParser(description="Update Codeberg mods in configpacks/*.yaml")
    parser.add_argument('--verbose', '-v', action='store_true', help='Enable verbose logging')
    parser.add_argument('--mod', type=str,
                        help='Only update mods whose repo or file name contains this (case-insensitive)')
    args = parser.parse_args()

    updater = CodebergUpdater(Path(__file__).parent.parent, verbose=args.verbose, mod_filter=args.mod)
    sys.exit(0 if updater.update_all() else 1)


if __name__ == '__main__':
    main()
