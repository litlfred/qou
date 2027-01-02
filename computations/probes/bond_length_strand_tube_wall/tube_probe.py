#!/usr/bin/env python3
"""Strand tube radius vs wall R_N (bean qou-mbfv). See PREREGISTRATION.md. mpmath, no root-finds."""
from qou_substrate import codata as _codata_alpha  # noqa: E402
from qou_substrate.witness import q0_stamped
import json, sys
from pathlib import Path
_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE.parent / "surface_width_from_strands"))
import surface_width_probe as SW  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(40)
mp = SW.mp; P = SW.P
n = lambda x, k=6: mp.nstr(x, k)  # noqa: E731
q0 = P.q_at(dps=P.WORK_DPS)
MPI = P.ALPHA.M_PI_CHARGED_MEV
HBARC = mp.mpf("197.3269804"); ALPHA = mp.mpf(1) / mp.mpf(_codata_alpha.codata("inverse fine-structure constant").value_str)
lam = HBARC / MPI                              # lambda-bar_pi in fm
s3 = mp.sqrt(3)
k = 2 * s3 - 3                                  # r_s / R_N
# S1: three equal circles radius r touching each other inside a circle R: R = r(1 + 2/sqrt3)
S1 = abs(1 / (1 + 2 / s3) - k) < mp.mpf(10) ** -35
a = mp.mpf(1) / 2
cands = {"a/2 = 1/4": mp.mpf(1) / 4, "1/3": mp.mpf(1) / 3, "a = 1/2": a, "1/(2 sqrt2)": 1 / (2 * mp.sqrt(2)),
         "1/pi": 1 / mp.pi, "q0-1 (0.110)": q0 - 1, "1/(2 q0^2)": 1 / (2 * q0 ** 2), "(q0^2-1)": q0 ** 2 - 1}
rows = {}
for nm, rs in cands.items():
    d = 2 * rs / k
    rows[nm] = {"r_s": n(rs), "d_implied": n(d), "vs_3_2_pct": n((d / mp.mpf("1.5") - 1) * 100, 4)}
    print(nm, rows[nm])
S2 = sum(1 for r in rows.values() if abs(mp.mpf(r["vs_3_2_pct"])) < 3) <= 1
rs_need = mp.mpf(3) / 4 * k
S3v = []
for a_ in range(-4, 5):
    for p in range(1, 7):
        for r in range(1, 7):
            v = q0 ** a_ * mp.mpf(p) / r
            if abs(v / rs_need - 1) < mp.mpf("0.005"):
                S3v.append((a_, p, r, n(v)))
# S4 comparison: E = -(11/30) alpha hbar c / r_s over the literature band (-0.58, -1.30) MeV
def rs_fm_for(E): return mp.mpf(11) / 30 * ALPHA * HBARC / E
r_lo, r_hi = rs_fm_for(mp.mpf("1.30")), rs_fm_for(mp.mpf("0.58"))   # fm
win = {"r_s_fm": [n(r_lo), n(r_hi)], "d_over_lambda": [n(2 * r_lo / k / lam), n(2 * r_hi / k / lam)],
       "r_s_need_fm": n(rs_need * lam), "E_at_need_MeV": n(-mp.mpf(11) / 30 * ALPHA * HBARC / (rs_need * lam), 4)}
inside = r_lo <= rs_need * lam <= r_hi
S4 = inside and (2 * r_hi / k / lam) / (2 * r_lo / k / lam) > 2
out = {"r_s_over_R_N": n(k, 10), "r_s_need_over_lambda": n(rs_need, 8), "rows": rows, "S3_hits": S3v, "S4_window": win,
       "checks": {"S1_homogeneous_exact": bool(S1), "S2_le_one_hit": bool(S2), "S3_no_corpus_combo": len(S3v) == 0, "S4_inside_wide_window": bool(S4)}}
print(json.dumps(out, indent=1))
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped(out, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
(_HERE / "tube.witness.json").write_text(json.dumps(_payload, indent=1) + "\n")
