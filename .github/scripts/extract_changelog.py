#!/usr/bin/env python3
"""Extract the latest changelog entry from changelog.md"""

import sys
from pathlib import Path

def is_section_header(lines, i):
    """Section headers (Mods, Config, ...) are short unindented lines followed by an indented line.
    Long lines or ones ending in ':' or ',' are lead-ins to a list in the description instead."""
    line = lines[i]
    if not line.strip() or line[0].isspace() or line.strip().startswith('---'):
        return False
    if i + 1 >= len(lines) or not lines[i + 1].strip() or not lines[i + 1][0].isspace():
        return False
    text = line.strip()
    return len(text.split()) <= 6 and not text.endswith((':', ','))

def convert_to_markdown_lists(text):
    """Keep the top description as is, turn section headers into ### headings and indented lines into lists"""
    lines = text.split('\n')
    result = []
    in_sections = False

    for i, line in enumerate(lines):
        # Keep separator lines and empty lines
        if line.strip().startswith('---') or not line.strip():
            if line.strip().startswith('---'):
                in_sections = False
            result.append(line)
            continue

        if is_section_header(lines, i):
            in_sections = True
            result.append(f"### {line.strip()}")
            continue

        stripped = line.lstrip()
        indent_count = len(line) - len(stripped)

        if indent_count == 0:
            # Unindented lines are plain text in the description and list entries within sections
            result.append(f"- {stripped}" if in_sections else line.rstrip())
        else:
            # 4 spaces -> "  - text", 8 spaces -> "    - text"
            markdown_indent = ' ' * ((indent_count // 4) * 2)
            result.append(f"{markdown_indent}- {stripped}")

    return '\n'.join(result)

def extract_latest_changelog(changelog_path):
    """Extract the first entry from changelog.md (between first two --- lines)"""
    try:
        content = Path(changelog_path).read_text()
        lines = content.split('\n')

        # Find first two separator lines
        separator_indices = []
        for i, line in enumerate(lines):
            if line.strip().startswith('---'):
                separator_indices.append(i)
                if len(separator_indices) == 2:
                    break

        if len(separator_indices) < 2:
            print("⚠️ Warning: Could not find two changelog separators", file=sys.stderr)
            return ""

        # Extract lines between the two separators (including the first one)
        start = separator_indices[0]
        end = separator_indices[1]

        changelog_entry = '\n'.join(lines[start:end]).strip()

        # Convert to markdown lists
        changelog_entry = convert_to_markdown_lists(changelog_entry)

        return changelog_entry

    except FileNotFoundError:
        print("⚠️ Warning: changelog.md not found", file=sys.stderr)
        return ""
    except Exception as e:
        print(f"⚠️ Warning: Error reading changelog: {e}", file=sys.stderr)
        return ""

if __name__ == "__main__":
    changelog_path = sys.argv[1] if len(sys.argv) > 1 else "changelog.md"
    entry = extract_latest_changelog(changelog_path)
    print(entry)