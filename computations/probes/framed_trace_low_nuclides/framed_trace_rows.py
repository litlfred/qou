#!/usr/bin/env python3
"""Framed (q^(-N e), N=2) versus raw for the L2 Q_beta-family rows and the electron words.
Run from computations/ with PYTHONPATH=.:alpha:substrate:../tools/qou-substrate/python.
Pure-letter words only (no averaged letters), so framed = q^(-N e) * raw exactly.
"""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import json
import mpmath as mp
from q_parameter import Q_50_DIGIT_STR
from per_observable_100x_status import Q_BETA_MEV

from _precision import set_compute_dps
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
set_compute_dps(30)
q = mp.mpf(str(Q_50_DIGIT_STR)); h = q - 1 / q; z = q ** 3 / (q ** 2 + 1); N = 2
d = json.load(open('per-observable-100x-status.witness.json'))['data']
E0 = mp.mpf(d['qbeta_ruled_base']['E0_MeV'])
Qc = mp.mpf(str(Q_BETA_MEV))
census = json.load(open('qbeta/qbeta-option-e-required-level.witness.json'))['data']['per_candidate']
tr11 = abs(mp.mpf(census['nuc11_interleaved']['tr_conv_D']))
out = {}
def cell(name, tr, e):
    fr = q ** (-N * e)
    for tag, t in (('raw', tr), ('framed', tr * fr)):
        Q = t * E0
        out[f'{name} {tag}'] = {'trace': mp.nstr(t, 10), 'Q_MeV': mp.nstr(Q, 10), 'vs_CODATA_pct': mp.nstr((Q - Qc) / Qc * 100, 6)}
cell('Q_beta scored V^3 (e=0)', abs(mp.mpf(d['qbeta_ruled_base']['eps_flavour_V3'])), 0)
cell('nuc11_interleaved history (e=3)', tr11, 3)
for nm, tr, e in (('electron sigma0 sigma1 sigma0 in B3 (e=3), z(hz+1)', z * (h * z + 1), 3),
                  ('trefoil sigma0^3 in B2 (e=3), (h^2+1)z+h', (h ** 2 + 1) * z + h, 3)):
    out[nm + ' raw'] = {'trace': mp.nstr(tr, 10)}
    out[nm + ' framed'] = {'trace': mp.nstr(tr * q ** (-N * e), 10)}
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
