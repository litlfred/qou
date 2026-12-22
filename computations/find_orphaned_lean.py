#!/usr/bin/env python3
import os as _os_rr  # repo-relative paths, not one machine's checkout (qou-pa02)
_REPO = _os_rr.path.abspath(_os_rr.path.join(_os_rr.path.dirname(_os_rr.path.abspath(__file__)), *['..'] * 1))
import os

repo_root = _REPO
content_root = os.path.join(repo_root, 'folio/quantum-observable-universe')
lean_root = os.path.join(content_root, 'lean')

orphaned = []
for dirpath, _, filenames in os.walk(content_root):
    # skip lean_root entirely
    if dirpath.startswith(lean_root):
        continue
    for f in filenames:
        if f.endswith('.lean'):
            path = os.path.join(dirpath, f)
            orphaned.append(path)

for path in orphaned:
    print(path)
