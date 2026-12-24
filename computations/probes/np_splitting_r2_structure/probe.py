"""R2 n–p splitting: structure probe. Preregistration: PREREGISTRATION.md (commit 3586dbf7a).

Exact parts in sympy; numbers at the proton pin q0 with mpmath. The CODATA values are comparison
targets only and feed no formula.
"""
import itertools
import json
import pathlib
import sys

import mpmath as mp
import sympy as sp

HERE = pathlib.Path(__file__).resolve().parent
COMP = next(p for p in HERE.parents if p.name == "computations")
sys.path.insert(0, str(COMP))
import derived_masses as dm  # noqa: E402
from qbeta import qbeta_e0  # noqa: E402

from qou_substrate.precision import set_compute_dps  # noqa: E402

set_compute_dps()
q = sp.symbols("q", positive=True)
out = {}

# ---------- Hecke / U_q(sl2) model on (C^2)^{⊗3}: Jimbo R-matrix, K = diag(q, 1/q) ----------
def kron(*ms):
    r = ms[0]
    for m in ms[1:]:
        r = sp.kronecker_product(r, m)
    return r

I2 = sp.eye(2)
# Braid generator on C^2⊗C^2 (Jimbo, eigenvalues q and -1/q); commutes with Δ(K), Δ(E), Δ(F).
R = sp.Matrix([[q, 0, 0, 0], [0, q - 1 / q, 1, 0], [0, 1, 0, 0], [0, 0, 0, q]])
s1 = kron(R, I2)
s2 = kron(I2, R)
K = sp.diag(q, 1 / q)
K3 = kron(K, K, K)
assert sp.simplify(s1 * K3 - K3 * s1) == sp.zeros(8)
# Markov check of the pivotal trace (convention D): Tr(K⊗K Ř)/[2]^2 = q^3/(q^2+1)
z = sp.simplify((kron(K, K) * R).trace() / (q + 1 / q) ** 2)
out["zD_check"] = str(sp.simplify(z - q**3 / (q**2 + 1)) == 0)

V = s1 * s2.inv()
V3 = sp.simplify(V**3)
# weight spaces: basis index b = (b1 b2 b3) in binary, 0 = up (K=q). #up = 2 -> (2,1)
idx21 = [i for i in range(8) if bin(i).count("1") == 1]
idx12 = [i for i in range(8) if bin(i).count("1") == 2]
t21 = sp.simplify(sum(V3[i, i] for i in idx21))
t12 = sp.simplify(sum(V3[i, i] for i in idx12))
P = q**12 - 3 * q**10 + 3 * q**8 - 5 * q**6 + 3 * q**4 - 3 * q**2 + 1
# ---------- T0 ----------
t0 = {
    "t21_eq_t12": sp.simplify(t21 - t12) == 0,
    "t_eq_minus_P_over_q6": sp.simplify(t21 + P / q**6) == 0,
    "t_bar_invariant": sp.simplify(t21 - t21.subs(q, 1 / q)) == 0,
    "t_at_1": sp.nsimplify(t21.subs(q, 1)),
}
eps_flav = (q**2 - 1) * P / (q**4 * (q**2 + 1) ** 3)
eps_ps = (q**2 + 1) ** 3 / (3 * q**3) * eps_flav
unit = (q**4 + 1) / (q**2 * (q**2 - 1)) * q**2 / (2 * q - 1)  # 1/(1-hbar^2) = q^2/(2q-1)
cell_sym = sp.simplify(-eps_ps * unit)  # m_n - m_p in units of m_e, R2
decomp = (t21 / 3) * (q**2 + q**-2) * q**-1 * q**2 / (2 * q - 1)
t0["cell_decomposition_exact"] = sp.simplify(cell_sym - decomp) == 0
q0 = dm._q_0()
me = dm.M_E_MEV
cell_prod = abs(dm.eps_flavour_v3_per_state(q0)) * qbeta_e0.canonical(q=q0, m_e=me)
cell_here = me * sp.lambdify(q, cell_sym, "mpmath")(q0)
t0["residual_vs_production"] = mp.nstr(abs(cell_here - cell_prod), 5)
out["T0"] = {k: str(v) for k, v in t0.items()}

# ---------- T1 ----------
out["T1_classical_value"] = str(sp.limit(cell_sym, q, 1))

# ---------- T2 ----------
k = sp.symbols("k", integer=True, positive=True)
out["T2_identity"] = str(sp.simplify((q**k + q**-k - 2) - (q**k - 1) ** 2 / q**k) == 0)

TARGET_NP = mp.mpf("1.29333205")  # CODATA 2022 m_n - m_p, comparison only
TARGET_QB = mp.mpf("0.78233")     # Q_beta, comparison only
F_need = TARGET_NP / cell_prod
out["cell_MeV"] = mp.nstr(cell_prod, 12)
out["F_need"] = mp.nstr(F_need, 10)

# ---------- T3 ----------
def qint(n, x):
    return (x**n - x**-n) / (x - 1 / x)

fam = []
for n in (2, 3):
    for a, b in itertools.product(range(-3, 4), repeat=2):
        if a == b == 0:
            continue
        F = (qint(n, q0) / n) ** a * (qint(n, q0**2) / n) ** b
        fam.append((n, a, b, F))
hits = [f for f in fam if abs(f[3] / F_need - 1) < mp.mpf("0.01")]
maxlog = max(abs(mp.log(f[3])) for f in fam)
out["T3"] = {"N": len(fam), "hits": len(hits), "max_abs_lnF": mp.nstr(maxlog, 6),
             "ln_F_need": mp.nstr(mp.log(F_need), 6)}

# ---------- T4 ----------
out["T4_quantum_per_state_split"] = str(sp.simplify(
    (q * t21) / (3 * q) - (t12 / q) / (3 / q)))

# ---------- T5: isotypic projection ----------
# q-symmetriser onto the (3) block: eigenvalue q of both generators. Project with the
# spectral idempotent of s1 and s2 on the weight space.
def proj_q(s):
    return (s + sp.eye(8) / q) / (q + 1 / q)  # eigenvalue q -> 1, -1/q -> 0
# (3)-isotypic projector: product of the two-generator projectors is not idempotent in general;
# use the one-dimensional sym space of the weight space instead: the q-symmetric vector.
W = sp.Matrix.hstack(*[sp.eye(8)[:, i] for i in idx21])
Vw = sp.simplify(W.T * V3 * W)
s1w = sp.simplify(W.T * s1 * W)
s2w = sp.simplify(W.T * s2 * W)
M = sp.Matrix.vstack(s1w - q * sp.eye(3), s2w - q * sp.eye(3))
ns = M.nullspace()
assert len(ns) == 1
v = ns[0]
# chi_(3)(V3) = eigenvalue of V3 on v
lam = sp.simplify((Vw * v)[0] / v[0]) if v[0] != 0 else sp.simplify((Vw * v)[1] / v[1])
chi21 = sp.simplify(t21 - lam)
ratio = sp.simplify((chi21 / 2) / (t21 / 3))
out["T5"] = {"chi3_V3": str(lam), "chi21_V3": str(sp.factor(chi21)),
             "factor_at_q0": mp.nstr(sp.lambdify(q, ratio, "mpmath")(q0), 10)}

# ---------- T6 ----------
c = q0**-2 * ((q0 + 1 / q0) / 2) ** 3
out["T6"] = {"c": mp.nstr(c, 8), "cell_times_c_MeV": mp.nstr(cell_prod * c, 10),
             "rel": mp.nstr(cell_prod * c / TARGET_NP - 1, 6)}

# ---------- T7 / T8 ----------
inv = me * (sp.lambdify(q, t21, "mpmath")(q0) / 3) \
    * (q0**2 + q0**-2) * q0**2 / (2 * q0 - 1)  # everything except the handed q^-1
k_np = mp.log(TARGET_NP / inv) / mp.log(q0)
k_qb_r1 = mp.log(TARGET_QB / inv) / mp.log(q0)
out["T7_k_needed_R2"] = mp.nstr(k_np, 8)
out["T8_k_needed_R1"] = mp.nstr(k_qb_r1, 8)
out["diag_qcubed_rel"] = mp.nstr(cell_prod * q0**3 / TARGET_NP - 1, 6)
out["diag_bar_image_of_handed_q_MeV"] = mp.nstr(cell_prod * q0**2, 10)

for key, val in out.items():
    print(key, val)
(HERE / "result.json").write_text(json.dumps(out, indent=1, default=str) + "\n")
