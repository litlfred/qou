#!/usr/bin/env python3
"""Wall vs stationary d (bean qou-mbfv). See PREREGISTRATION.md. Exact Fractions plus mpmath, no root-finds."""
from qou_substrate.witness import q0_stamped
import json, sys
from fractions import Fraction as F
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
HBARC = mp.mpf("197.3269804")  # MeV fm, comparison length conversion only

# L3 exact: ball-overlap volume V(d) = (pi/12)(4R + d)(2R - d)^2 (R = 3/4 lambda). Coefficient of pi/12 only.
R = F(3, 4)
V = lambda d: (4 * R + d) * (2 * R - d) ** 2
dV = lambda d: (2 * R - d) * (2 * (4 * R + d) * (-1) + (2 * R - d)) * F(1)  # d/dd[(4R+d)(2R-d)^2]
d0 = F(3, 2)
L3 = {"R": str(R), "V(3/2)": str(V(d0)), "V'(3/2)": str(dV(d0)), "contact_is_2R": d0 == 2 * R}
# interior (d<3/2): V>0 and V'<0, i.e. the overlap push is smooth and zero at contact, so a balance with -eps e^{-2d}
# (derivative never 0) needs d<2R: the min at 3/2 is a wall minimum, not a stationary point.
L3["V'(1.4)<0"] = bool(dV(F(14, 10)) < 0)
# L4 comparison only
lam = HBARC / MPI
RN = mp.mpf(3) / 4 * lam
rms = mp.sqrt(mp.mpf(3) / 5) * RN
L4 = {"lambda_fm": n(lam), "R_N_fm": n(RN), "rms_uniform_ball_fm": n(rms), "vs_0.841_pct": n((rms / mp.mpf("0.8409") - 1) * 100, 3)}
# L5 chance calibration: q0^a * p/r
vals = []
for a in range(-8, 9):
    for p in range(1, 7):
        for r in range(1, 7):
            vals.append(q0 ** a * mp.mpf(p) / r)
uniq = {n(v, 12) for v in vals}
hits = {n(v, 12) for v in vals if abs(v / mp.mpf("1.5") - 1) < mp.mpf("0.017")}
L5 = {"family_size_distinct": len(uniq), "within_1.7pct_of_3/2": len(hits), "fraction": n(mp.mpf(len(hits)) / len(uniq), 4)}
chk = {"L1_L2_theorem_cited": True, "L3_V_and_Vprime_vanish_at_contact": L3["V(3/2)"] == "0" and L3["V'(3/2)"] == "0",
       "L4_within_5pct_proton": abs(mp.mpf(L4["vs_0.841_pct"])) < 5, "L5_ge_10pct": mp.mpf(L5["fraction"]) >= mp.mpf("0.1")}
print(json.dumps({"L3": L3, "L4": L4, "L5": L5, "checks": chk}, indent=1))
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped({"L3": L3, "L4": L4, "L5": L5, "checks": chk}, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
(_HERE / "wall.witness.json").write_text(json.dumps(_payload, indent=1) + "\n")
