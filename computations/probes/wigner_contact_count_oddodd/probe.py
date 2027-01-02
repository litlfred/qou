"""Contact-counted Wigner energy in odd-odd N = Z nuclei (bean qou-8d6i). See PREREGISTRATION.md.

D_W(A) = 6 A kappa_W / (3A^2 + 12A - 20), kappa_W = (32/3)(b_pair - b_like) at z = 12,
b_pair, b_like as in computations/nuclear/surface_symmetry_skin_and_alpha_quartet_probe.py:349-357.
AME numbers are read from the 2026-12-19 probe output and used only for comparison.
"""
import json, os, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[3]
sys.path[:0] = [str(ROOT / "computations"), str(ROOT / "tools/qou-substrate/python")]
import _path_bridge  # noqa: F401
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
from q_parameter import q_at
from codata_constants import M_E_MEV
from tetrahedral_3d_simplicial_binding import compute_k2_slot1_invariants
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

q0 = q_at(30)
hbar = 1 - 1 / q0
m_e = mp.mpf(str(M_E_MEV))
slot1 = compute_k2_slot1_invariants(q0, work_dps=95)
b_pair = m_e * ((1 + q0) / hbar ** 3) * slot1["b1_k2_markov"]
b_like = b_pair * slot1["w_like_over_pn"]
kappa = mp.mpf(32) / 3 * (b_pair - b_like)

def DW(A):
    A = mp.mpf(A)
    return 6 * A * kappa / (3 * A ** 2 + 12 * A - 20)

prev = json.load(open(ROOT / "computations/probes/np_pair_double_difference/probe.out.json"))
rows = []
for r in prev["table"]:
    A = r["A"]; dame = mp.mpf(r["D_AME"]); dw = DW(A)
    rows.append({"Z": r["Z"], "A": A, "D_AME": mp.nstr(dame, 6), "D_W": mp.nstr(dw, 6),
                 "D_W_minus_D_AME": mp.nstr(dw - dame, 6), "ratio_AME_over_W": mp.nstr(dame / dw, 6),
                 "gap_prod": r["gap"]})
li6 = {"A": 6, "D_AME": prev["D_AME_Li6"], "D_W": mp.nstr(DW(6), 6)}
d10 = mp.mpf(prev["table"][0]["D_AME"]); d58 = mp.mpf(prev["table"][-1]["D_AME"])
within1 = sum(1 for r in rows if abs(mp.mpf(r["D_W_minus_D_AME"])) < 1)
ratios = [mp.mpf(r["ratio_AME_over_W"]) for r in rows]
mean = sum(ratios) / len(ratios); cv = mp.sqrt(sum((x - mean) ** 2 for x in ratios) / len(ratios)) / mean
kappa_emp58 = d58 * 58 / 2
pred = {
 "W1_kappa_positive": bool(kappa > 0),
 "W2_within_1MeV_count": within1, "W2_pass": within1 >= 10, "W2_fail_reading": within1 <= 3,
 "W3_ratio_algebra": mp.nstr(DW(10) / DW(58), 6), "W3_ratio_AME": mp.nstr(d10 / d58, 6),
 "W3_pass": bool(mp.mpf("3.48") <= d10 / d58 <= mp.mpf("5.80")),
 "W4_kappa_derived": mp.nstr(kappa, 8), "W4_kappa_from_AME58": mp.nstr(kappa_emp58, 8),
 "W4_pass": bool(kappa / 2 <= kappa_emp58 <= 2 * kappa),
}
out = {"q0": mp.nstr(q0, 20), "b_pair_MeV": mp.nstr(b_pair, 10), "b_like_MeV": mp.nstr(b_like, 10),
       "kappa_W_MeV": mp.nstr(kappa, 10), "table": rows, "Li6": li6,
       "cv_ratio_AME_over_W": mp.nstr(cv, 4), "predictions": pred}
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
json.dump(out, open(Path(__file__).with_name("probe.out.json"), "w"), indent=1, default=_mpf_strict_json_default)
