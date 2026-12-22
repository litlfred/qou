#!/usr/bin/env python3
import os as _os_rr  # repo-relative paths, not one machine's checkout (qou-pa02)
_REPO = _os_rr.path.abspath(_os_rr.path.join(_os_rr.path.dirname(_os_rr.path.abspath(__file__)), *['..'] * 1))
import os

root_dir = _os_rr.path.join(_REPO, 'folio/quantum-observable-universe')
for dirpath, _, filenames in os.walk(root_dir):
    for f in filenames:
        if f.endswith('.md'):
            path = os.path.join(dirpath, f)
            try:
                with open(path, 'r', encoding='utf-8') as file:
                    content = file.read()
                    if 'id: conj:q-integer-mass-formula' in content or 'q-integer-mass-formula}' in content or 'q-integer-mass-formula' in path:
                        print(f"Found in {path}")
            except Exception:
                pass
