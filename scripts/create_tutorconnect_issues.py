#!/usr/bin/env python3
"""Import TutorConnect issue drafts from Markdown using GitHub CLI.

Preview: python3 create_tutorconnect_issues.py
Create:  python3 create_tutorconnect_issues.py --create
Requires: gh auth login, and a GitHub repository working directory.
"""
import argparse
import json
import re
import subprocess
import sys
from pathlib import Path

DEFAULT_MD = Path(__file__).with_name('TutorConnect_42_GitHub_Issues.md')
LABELS = {
    'UC': 'use-case',
    'DM': 'data-model',
    'FR': 'functional-requirement',
    'NFR': 'non-functional',
}

def gh(*args):
    proc = subprocess.run(['gh', *args], text=True, capture_output=True)
    if proc.returncode:
        raise RuntimeError(f"gh {' '.join(args)} failed:\n{proc.stderr.strip()}")
    return proc.stdout.strip()

def parse_issues(markdown):
    sections = re.split(r'(?m)^---\s*$', markdown)
    issues = []
    for section in sections:
        match = re.search(r'(?m)^## ((?:UC|DM|FR|NFR)-\d{2})\s+[—–-]\s+(.+)$', section)
        if not match:
            continue
        code = match.group(1)
        title_match = re.search(r'(?m)^\*\*Title:\*\*\s*(.+)$', section)
        body_match = re.search(r'(?m)^\*\*Body\*\*\s*\n', section)
        if not title_match or not body_match:
            raise ValueError(f'Missing Title/Body in {code}')
        title = title_match.group(1).strip()
        body = section[body_match.end():].strip()
        issues.append((code, title, body))
    return issues

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--create', action='store_true', help='Actually create issues (default is preview only)')
    parser.add_argument('--file', type=Path, default=DEFAULT_MD)
    parser.add_argument('--repo', help='OWNER/REPO; defaults to current repository')
    parser.add_argument('--no-labels', action='store_true', help='Do not create or apply labels')
    args = parser.parse_args()
    if not args.file.is_file():
        sys.exit(f'Cannot find Markdown file: {args.file}')
    issues = parse_issues(args.file.read_text(encoding='utf-8'))
    ids = [x[0] for x in issues]
    if len(issues) != 42 or len(set(ids)) != 42:
        sys.exit(f'Expected 42 unique issues, found {len(issues)} ({len(set(ids))} unique). No changes made.')
    try:
        repo = args.repo or gh('repo', 'view', '--json', 'nameWithOwner', '--jq', '.nameWithOwner')
        # Fetch all issues using pagination (not limited to the first 500).
        existing = set()
        page = 1
        while True:
            output = gh('api', f'repos/{repo}/issues?state=all&per_page=100&page={page}')
            records = json.loads(output)
            existing.update(item['title'] for item in records if 'pull_request' not in item)
            if len(records) < 100:
                break
            page += 1
        print(f'Repository: {repo}\nParsed: {len(issues)} requirements issues\nMode: {"CREATE" if args.create else "PREVIEW ONLY"}\n')
        if args.create and not args.no_labels:
            for label in LABELS.values():
                gh('label', 'create', label, '--repo', repo, '--color', 'D4C5F9', '--force')
        made = skipped = 0
        for code, title, body in issues:
            if title in existing:
                print(f'SKIP (already exists): {title}')
                skipped += 1
                continue
            if not args.create:
                print(f'WOULD CREATE: {title}')
                continue
            cmd = ['issue', 'create', '--repo', repo, '--title', title, '--body', body]
            if not args.no_labels:
                cmd += ['--label', LABELS[code.split('-')[0]]]
            url = gh(*cmd)
            print(f'CREATED: {title} — {url}')
            made += 1
            existing.add(title)
        print(f'\nComplete. Created: {made}; skipped existing: {skipped}.')
    except (RuntimeError, ValueError, json.JSONDecodeError) as exc:
        sys.exit(str(exc))

if __name__ == '__main__':
    main()
