#!/usr/bin/env python3
"""Joint vertex plus edge-share test (PREREGISTRATION_JOINT.md, committed first)."""
import json, random
from pathlib import Path
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped  # noqa: E402,F401
import mpmath as mp
set_compute_dps(50)
from qou_substrate.constants import Q_MP  # noqa: E402  (proton pin, full precision)
q = Q_MP
eta = mp.log(q); o = mp.tanh(eta); zD = q**3/(q**2+1)
F = mp.mpf("0.824946708"); SSTAR = mp.mpf("0.5296")
out = {}
jump = 1/(2*zD); v2 = (1+o)**-2
out["J1"] = {"jump_1/(2zD)": mp.nstr(jump, 6), "(1+o)^-2": mp.nstr(v2, 6), "F_req": mp.nstr(F, 6),
             "jump_vs_F_pct": mp.nstr((jump/F-1)*100, 3), "v2_vs_F_pct": mp.nstr((v2/F-1)*100, 3),
             "jump_vs_v2_pct": mp.nstr((jump/v2-1)*100, 3), "eta": mp.nstr(eta, 6)}
dec = {c: 1-2*eta+mp.mpf(c)*eta**2 for c in range(-2, 7)}
out["J1"]["decoys_1-2eta+c*eta^2_pct_vs_F"] = {str(c): mp.nstr((v/F-1)*100, 3) for c, v in dec.items()}
out["J1"]["decoy_hits_within_1pct"] = sum(1 for v in dec.values() if abs(v/F-1) < 0.01)
forms = {(a, b): zD*(1+o)**a*q**b for a in range(-2, 3) for b in range(-2, 3)}
hits = [(a, b, mp.nstr(v, 5), mp.nstr((v/SSTAR-1)*100, 3)) for (a, b), v in forms.items() if abs(v/SSTAR-1) < 0.01]
random.seed(7); nt = 2000; null = 0
for _ in range(nt):
    t = mp.exp(random.uniform(float(mp.log(0.45)), float(mp.log(0.65))))  # float64-ok: seeded PRNG null-model uniform draw
    null += sum(1 for v in forms.values() if abs(v/t-1) < 0.01)
out["J2"] = {"s*": "0.5296 (fit, size only)", "hits_within_1pct": hits, "n_forms": len(forms),
             "null_expected_hits_per_target": mp.nstr(mp.mpf(null)/nt, 4)}
lo, hi = mp.mpf(1), q
g = lambda t: (1+mp.tanh(mp.log(t)))**-2 - F
for _ in range(170):
    m = (lo+hi)/2
    if g(lo)*g(m) <= 0: hi = m
    else: lo = m
qr = (lo+hi)/2
out["J3"] = {"q_req_for_vertex": mp.nstr(qr, 12), "q0": mp.nstr(q, 12), "rel_diff": mp.nstr(qr/q-1, 4),
             "pin_sigmas": mp.nstr(abs(qr/q-1)/mp.mpf("1.2e-9"), 3)}
print(json.dumps(out, indent=1, default=_mpfj))
from qou_substrate.witness import WitnessBuilder as _WB
_payload = {"schema": "witness/v1", "scriptFile": "computations/probes/boost_tiering_gap_uses/joint_probe.py", "audit_only": True,
           "free_parameters": 0, "q0Anchor": "proton", "result": out}
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
_awj(Path(__file__).with_name("boost-tiering-joint.witness.json"), _payload, indent=1)
