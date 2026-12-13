"""Neutrino seesaw exponent sensitivity (S7, bean qou-qydm).

Preregistration: docs/preregistrations/2026-12-13-neutrino-seesaw-exponent-sensitivity.md
Scope-(a) diagnostic. Measured values appear only as COMPARISON columns.
All arithmetic in mpmath (no float64 computation).
"""
import json, sys
import mpmath as mp
from mpmath import mpf

mp.mp.dps = 60
sys.path.insert(0, "tools/qou-substrate/python")
import qou_substrate.constants as C

q0 = mpf(C.Q_50_DIGIT_STR)          # proton-pinned
h0 = q0 - 1 / q0
MZ = mpf("91.05654")                # GeV, M_Z(q0) as quoted in the corpus block
# comparison inputs (measured; PDG 2024 / NuFIT 6.0 central values, normal ordering)
M_TAU = mpf("1.77686")              # GeV
SQRT_DM31 = mp.sqrt(mpf("2.515e-3")) * mpf("1e-9")   # GeV
RATIO_21_31 = mp.sqrt(mpf("7.42e-5") / mpf("2.515e-3"))
mD = mp.sqrt(q0) * M_TAU

rows_k = []
for k in range(6, 21, 2):
    MR = MZ * (q0 ** 2 - 1) ** (-k)
    mnu3 = mD ** 2 / MR
    rows_k.append({"k": k, "M_R_GeV": mp.nstr(MR, 8),
                   "m_nu3_eV": mp.nstr(mnu3 * mpf("1e9"), 6),
                   "ratio_to_measured": mp.nstr(mnu3 / SQRT_DM31, 6)})
step = (q0 ** 2 - 1) ** -2

rows_c = []
for c in range(1, 9):
    r = c * h0 ** 2
    rows_c.append({"c": c, "c_h0_sq": mp.nstr(r, 8),
                   "rel_to_measured": mp.nstr(r / RATIO_21_31 - 1, 6)})

near_k = [r["k"] for r in rows_k if mpf(1) / 3 <= mpf(r["ratio_to_measured"]) <= 3]
near_c = [r["c"] for r in rows_c if abs(mpf(r["rel_to_measured"])) < mpf("0.05")]
out = {"q0": mp.nstr(q0, 30), "h0": mp.nstr(h0, 12),
       "adjacent_even_k_factor": mp.nstr(step, 8),
       "k_within_factor_3": near_k, "c_within_5pct": near_c,
       "P1_holds": len(near_k) <= 1, "P2_holds": len(near_c) <= 1,
       "rows_k": rows_k, "rows_c": rows_c,
       "note": "comparison columns only; scope-(a); nothing wired"}
print(json.dumps(out, indent=1))
json.dump(out, open("computations/probes/sm_closure/neutrino-seesaw-exponent-sensitivity.witness.json", "w"), indent=1)
