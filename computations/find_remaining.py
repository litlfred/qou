#!/usr/bin/env python3
import os as _os_rr  # repo-relative paths, not one machine's checkout (qou-pa02)
_REPO = _os_rr.path.abspath(_os_rr.path.join(_os_rr.path.dirname(_os_rr.path.abspath(__file__)), *['..'] * 1))
import os

content_root = _os_rr.path.join(_REPO, 'folio/quantum-observable-universe')

targets = ['palindromicity-orbital-type', 'shell-closure-nf-term-count', 'PalindromicityOrbitalType', 'ShellClosureNfTermCount']

for dirpath, _, filenames in os.walk(content_root):
    for f in filenames:
        if f.endswith('.lean'):
            path = os.path.join(dirpath, f)
            try:
                with open(path, 'r', encoding='utf-8') as file:
                    content = file.read()
                    for t in targets:
                        if t in content:
                            print(f"Found {t} in {path}")
                            break
            except Exception:
                pass
