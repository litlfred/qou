#!/usr/bin/env python3
"""Pass 9A (preregistered): rate = |amplitude|^2 and the conjugate leg Y. Exact sympy; F_req comparison only."""
import json, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent; ROOT = HERE.parents[2]
for p in ("computations", "computations/substrate", "tools/qou-substrate/python"):
    sys.path.insert(0, str(ROOT / p))
import sympy as sp
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps()
q = sp.symbols("q", positive=True)
h = q - 1 / q
def br(n): return sp.cancel((q**n - q**-n) / (q - 1 / q))
d2 = br(2)
# --- 8x8 representation of H3(q) on (C^2)^{(x)3}; K = diag(q, 1/q) per strand ---
I2 = sp.eye(2)
R = sp.Matrix([[q, 0, 0, 0], [0, 0, 1, 0], [0, 1, h, 0], [0, 0, 0, q]])
assert sp.simplify(R * R - h * R - sp.eye(4)) == sp.zeros(4)
kron = lambda A, B: sp.Matrix(sp.BlockMatrix([[A[i, j] * B for j in range(A.cols)] for i in range(A.rows)]).as_explicit())
T0 = kron(R, I2); T1 = kron(I2, R)
K = sp.diag(q, 1 / q); K3 = kron(kron(K, K), K)
qtr = lambda X: sp.factor(sp.simplify((K3 * X).trace()))
inv = lambda X: sp.simplify(X.inv())
T0i, T1i = inv(T0), inv(T1)
V = sp.simplify(T0 * T1i); V3 = sp.simplify(V * V * V)
Vbar = sp.simplify(T0i * T1); Vbar3 = sp.simplify(Vbar * Vbar * Vbar)
Vm3 = inv(V3)
checks = {
    "qtr_1_eq_d2cubed": sp.simplify(qtr(sp.eye(8)) - d2**3) == 0,
    "qtr_V_eq_d2": sp.simplify(qtr(V) - d2) == 0,
    "braid_relation": sp.simplify(T0 * T1 * T0 - T1 * T0 * T1) == sp.zeros(8),
}
Bor_given = -(q**2 + 1) * (q**12 - 3*q**10 + 2*q**8 - 4*q**6 + 2*q**4 - 3*q**2 + 1) / q**7
tV3, tVbar3, tVm3 = qtr(V3), qtr(Vbar3), qtr(Vm3)
checks["qtr_V3_eq_Borromean"] = sp.simplify(tV3 - Bor_given) == 0
checks["c_qtr_barV3_eq_qtr_V3"] = sp.simplify(tVbar3 - tV3) == 0
checks["c_qtr_Vinv3_eq_qtr_V3"] = sp.simplify(tVm3 - tV3) == 0
checks["c_scalar_bar_invariant"] = sp.simplify(tV3.subs(q, 1 / q) - tV3) == 0
diff = sp.factor(sp.simplify(tV3 - d2**3))
# --- factors relative to the scored per-state cell (without the common q^-2) ---
F = {"a_identity": d2**3 / 8, "b_V3": tV3 / 8, "c_barV3": tVbar3 / 8, "c_Vinv3": tVm3 / 8,
     "e_WWstar_w_plus": 1 / q, "e_WWstar_w_minus": q}
# --- numbers ---
import derived_masses as dm
from qou_substrate.constants import q_at
from codata_constants import M_P_MEV_VALIDATION as MP, M_N_MEV_VALIDATION as MN
q0 = q_at()
W = json.load(open(ROOT / "computations/m-p-substrate-identity-50dps.witness.json"))["data"]["predictions"]
from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
Q0 = mp.mpf(W["Q_beta_MeV"]); me = +_CODATA_M_E
Fr = (mp.mpf(str(MN)) - mp.mpf(str(MP)) - me) / Q0
ev = lambda e: mp.mpf(str(sp.N(e.subs(q, sp.Float(str(q0), 80)), 60)))
eps_ps = abs(dm.eps_flavour_v3_per_state(q0)); eps_sh = abs(dm.eps_flavour_v3(q0))
rows = {}
for k, e in F.items():
    v = ev(e)
    rows[k] = {"factor_exact_wo_qm2": str(sp.factor(e)), "F_with_qm2": mp.nstr(v / q0**2, 12),
               "residual_pct": mp.nstr(100 * (v / q0**2 / Fr - 1), 6),
               "residual_pct_without_qm2": mp.nstr(100 * (v / Fr - 1), 6)}
for k, v in {"d_quadratic_eps_ps": eps_ps, "d_quadratic_eps_share": eps_sh}.items():
    rows[k] = {"F_with_qm2": mp.nstr(v / q0**2, 12), "F_without_qm2": mp.nstr(v, 12),
               "residual_pct": mp.nstr(100 * (v / q0**2 / Fr - 1), 6),
               "residual_pct_without_qm2": mp.nstr(100 * (v / Fr - 1), 6)}
# exact: |eps_ps|^2 cell / |eps_ps| cell = |eps_ps|; check same as |Tr_s|^2/9 over Tr_s/3 form
Tr, es = sp.symbols("Tr eShare")
checks["d_WWstar_equals_eps_ps_squared"] = sp.simplify((Tr**2 / 9) - (es * d2**3 / 3)**2).subs(Tr, es * d2**3) == 0
res = {"q0": mp.nstr(q0, 30), "F_req": mp.nstr(Fr, 12), "checks": checks,
       "qtr_V3": str(tV3), "qtr_V3_minus_d2cubed_factored": str(diff),
       "ratio_qtrV3_over_d2cubed_at_q0": mp.nstr(ev(tV3 / d2**3), 10),
       "readings": rows}
json.dump(res, open(HERE / "result.json", "w"), indent=2, default=str)
print(json.dumps(res, indent=2, default=str))
