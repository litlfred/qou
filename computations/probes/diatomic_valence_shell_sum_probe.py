#!/usr/bin/env python3
"""q-dimension shell sums (see docs/audits/diatomic/2026-12-12-valence-module-shell-sum-preregistration.md)."""
import json
from mpmath import mp, mpf
from qou_substrate.precision import set_compute_dps
from qou_substrate.constants import q_at
from qou_substrate.witness import _mpf_strict_json_default  # mpf-safe json default (qou-rlqb)

set_compute_dps()
q = q_at()
qi = 1 / q

def qint(m):
    return (q ** m - qi ** m) / (q - qi)

rows = []
prev_q = prev_c = None
for n in range(1, 6):
    cq = 2 * sum(qint(2 * l + 1) for l in range(n))
    cc = mpf(2) * n * n
    dev = abs(cq / cc - 1)
    ratio_dev = None if prev_q is None else abs(cq / prev_q - cc / prev_c)
    rows.append({'n': n, 'Cq': mp.nstr(cq, 8), 'classical': str(cc), 'reldev': mp.nstr(dev, 5),
                 'ratio_dev': None if ratio_dev is None else mp.nstr(ratio_dev, 5)})
    prev_q, prev_c = cq, cc
p1 = all(mpf(r['reldev']) < mpf(3) / 100 for r in rows)
p2 = all(mpf(r['ratio_dev']) < mpf(1) / 10 for r in rows[1:])
out = {'rows': rows, 'P1': p1, 'P2': p2}
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
json.dump(out, open('docs/audits/diatomic/2026-12-12-valence-module-shell-sum-output.json', 'w'), indent=1, default=_mpf_strict_json_default)
