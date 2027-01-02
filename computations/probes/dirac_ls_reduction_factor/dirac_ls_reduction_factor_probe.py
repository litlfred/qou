#!/usr/bin/env python3
"""Candidates T1-T3 of PREREGISTRATION.md. Exact/50-digit mpmath. Nothing wired."""
from qou_substrate.witness import _mpf_strict_json_default
import sys, json
from qou_substrate.precision import set_compute_dps  # noqa: E402
from pathlib import Path
HERE = Path(__file__).resolve().parent
[sys.path.insert(0, str(p)) for p in (HERE.parents[1], HERE.parents[1] / "substrate", HERE.parents[2] / "tools" / "qou-substrate" / "python")]
import mpmath as mp
from q_parameter import Q_MP as q
set_compute_dps(50)
prem = (q - 1) / 2
out = {"premise_(q0-1)/2": mp.nstr(prem, 20)}
out["T1_tanh_half_lambda"] = mp.nstr((q - 1) / (q + 1), 20)
# T2: tetrahedral cell, 4 sites, 6 edges, spinor (2). H = c*A(x)1 + s*K(x)sigma_z, K hermitian sign matrix i*sgn(j-i)
c, s = (mp.sqrt(q) + 1 / mp.sqrt(q)) / 2, (mp.sqrt(q) - 1 / mp.sqrt(q)) / 2
H = mp.zeros(8, 8)
for i in range(4):
    for j in range(4):
        if i == j: continue
        for sp_, sg in ((0, 1), (1, -1)):
            H[2*i+sp_, 2*j+sp_] = c + s * sg * (1j if j > i else -1j)
ev = sorted([mp.re(e) for e in mp.eigh(H, eigvals_only=True)])
gaps = [ev[k+1]-ev[k] for k in range(7)]
nz = [g for g in gaps if g > mp.mpf(10)**-30]
out["T2_eigs"] = [mp.nstr(e, 12) for e in ev]
out["T2_max_split_over_mean_spacing"] = mp.nstr(min(nz) / (sum(nz)/len(nz)), 20) if nz else None
out["T2_min_nonzero_gap_over_bandwidth"] = mp.nstr(min(nz) / (ev[-1]-ev[0]), 20) if nz else None
# T3: lattice momentum P=2 sinh(lam p/2)/lam; [P, x] = -i cosh(lam p/2) >= 1 (operator inequality): coefficient multiplies by >=1
out["T3_note"] = "cross term [P,x] = -i cosh(lambda p/2), expectation >= 1: lattice momentum cannot reduce l.s/(hbar Omega) below 2"
for k in ("T1_tanh_half_lambda", "T2_max_split_over_mean_spacing", "T2_min_nonzero_gap_over_bandwidth"):
    v = out[k]
    if v is not None:
        v = mp.mpf(v); out[k + "_rel_gap_to_premise"] = mp.nstr((v - prem) / prem, 6)
        out[k + "_in_window"] = bool(mp.mpf("0.05") <= v <= mp.mpf("0.08"))
        out[k + "_equals_premise"] = bool(abs(v - prem) < mp.mpf(10)**-20)
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
from qou_substrate.witness import WitnessBuilder as _WB, q0_stamped as _q0s
_payload = _q0s(out, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
(HERE / "dirac-ls-reduction-factor.witness.json").write_text(json.dumps(_payload, indent=1, default=_mpf_strict_json_default))
