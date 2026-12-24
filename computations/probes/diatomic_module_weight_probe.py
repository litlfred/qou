#!/usr/bin/env python3
"""Module weight for W vs the period factor (see
docs/audits/diatomic/2026-12-12-filtration-and-module-weight-preregistration.md)."""
import json
from mpmath import mp, mpf, sqrt
from qou_substrate.precision import set_compute_dps
from qou_substrate.constants import q_at
from qou_substrate.witness import _mpf_strict_json_default  # mpf-safe json default (qou-rlqb)

set_compute_dps()
q = q_at(); qi = 1 / q
r = sqrt(q + 1 + qi)

def qint(m):
    return (q ** m - qi ** m) / (q - qi)

rows = []
for p in range(1, 6):
    f = 1 + (mpf(p) - 1) / r
    a = qint(p) / qint(1)
    b = qint(2 * p - 1) / qint(1)
    rows.append({'p': p, 'f': mp.nstr(f, 6), 'qdim_p': mp.nstr(a, 6), 'dev_p': mp.nstr(abs(a / f - 1), 4),
                 'qdim_2p-1': mp.nstr(b, 6), 'dev_2p-1': mp.nstr(abs(b / f - 1), 4)})
pb1 = not any(mpf(rw['dev_p']) < mpf(1) / 10 for rw in rows if rw['p'] >= 3)
pb2 = mpf(rows[4]['dev_2p-1']) > mpf(3) / 10
out = {'rows': rows, 'PB1': pb1, 'PB2': pb2}
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
json.dump(out, open('docs/audits/diatomic/2026-12-12-module-weight-output.json', 'w'), indent=1, default=_mpf_strict_json_default)
