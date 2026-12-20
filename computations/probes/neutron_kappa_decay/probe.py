#!/usr/bin/env python3
"""Pass 5 (preregistered in PREREGISTRATION.md): kappa from the de-excitation of the raised strands.

R3 is read from the braid word only: the strands raised by V = sigma_0 sigma_1^-1 are the
strands its permutation moves (the support of s_0 s_1 in S_3). F_req is a comparison target only.
Run from the repo root with PYTHONPATH=tools/qou-substrate/python:computations.
"""
import json, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent; ROOT = HERE.parents[2]
for p in ("computations", "computations/substrate", "tools/qou-substrate/python"):
    sys.path.insert(0, str(ROOT / p))
import sympy as sp
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps()

# ---- R3: strands moved by V (one-line permutations of (0,1,2)) ----
def s(i, w): w = list(w); w[i], w[i + 1] = w[i + 1], w[i]; return tuple(w)
e = (0, 1, 2)
perm_V = s(0, s(1, e))                     # image of sigma_0 sigma_1^{-1} in S_3 (sign of crossing drops)
moved = [k for k in range(3) if perm_V[k] != k]
n_raised = len(moved)
perm_V3 = e
for _ in range(3): perm_V3 = s(0, s(1, perm_V3))
# ---- exact kappa from R2 ----
P = sp.symbols("P", positive=True)
factor = (1 + P / 2) ** n_raised            # [2]/2 = 1 + P/2 per raised strand
kappa_exact = sp.expand((factor - 1) / P)   # q^-2(1 + kappa P) form, kappa may carry P
kappa_first = kappa_exact.subs(P, 0)
# ---- comparison only ----
from qou_substrate.constants import q_at
from codata_constants import M_P_MEV_VALIDATION as MP, M_N_MEV_VALIDATION as MN
q0 = q_at(); Pn = q0 + 1 / q0 - 2
W = json.load(open(ROOT / "computations/m-p-substrate-identity-50dps.witness.json"))["data"]["predictions"]
from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
Q0 = mp.mpf(W["Q_beta_MeV"]); me = +_CODATA_M_E
Fr = (mp.mpf(str(MN)) - mp.mpf(str(MP)) - me) / Q0
kappa_needed = (Fr * q0**2 - 1) / Pn
rows = {}
for n in (1, 2, 3, 4, 6):
    F = q0**-2 * (1 + Pn / 2) ** n
    rows[str(n)] = {"kappa_first_order": n / 2, "rel_residual_pct": mp.nstr(100 * (F / Fr - 1), 8)}
res = {
    "R3_perm_of_V": perm_V, "R3_strands_moved": moved, "n_raised": n_raised, "perm_of_V3_is_identity": perm_V3 == e,
    "kappa_exact_in_P": str(kappa_exact), "kappa_first_order": str(kappa_first),
    "P_at_q0": mp.nstr(Pn, 20), "kappa_needed": mp.nstr(kappa_needed, 12),
    "kappa_effective_at_q0": mp.nstr(sp.N(kappa_exact.subs(P, sp.Float(str(Pn), 30)), 20), 12),
    "residual_by_strand_count": rows,
    "P1_three_strands": n_raised == 3,
    "P3_residual_le_0.01pct": abs(mp.mpf(rows[str(n_raised)]["rel_residual_pct"])) <= mp.mpf("0.01"),
}
json.dump(res, open(HERE / "result.json", "w"), indent=2, default=str)
print(json.dumps(res, indent=2, default=str))
