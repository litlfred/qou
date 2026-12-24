"""The n-p traced volume restated on the fibre weights (bean qou-q1a4).

Preregistration: np_weight_reading_restatement_preregistration.md (same directory).
Flavour is the weight of a strand in V = C^2: d on e1 (K = q), u on e2 (K = 1/q).
For a 3-strand word, the per-state quantum trace of a nucleon is
Tr_{W_N}(K^{x3} beta) / dim W_N; the weight-reading traced volume is its log modulus.

Exact in sympy for the trace identities; mpmath at the substrate compute precision for the comparison at q0.
The comparison value is an input (CODATA), reported only.
"""
from __future__ import annotations

import itertools

import mpmath as mp
import sympy as sp
from qou_substrate.constants import M_E_MEV_STR, M_N_MEV_STR, M_P_MEV_STR, Q_50_DIGIT_STR
from qou_substrate.precision import set_compute_dps

set_compute_dps()
q = sp.symbols("q", positive=True)
h = q - 1 / q

# Jimbo R-matrix on C^2 (x) C^2, basis e1e1, e1e2, e2e1, e2e2 (OverStrandWeight.Rch).
R = sp.Matrix([[q, 0, 0, 0], [0, 0, 1, 0], [0, 1, h, 0], [0, 0, 0, q]])
I2 = sp.eye(2)
S1 = sp.kronecker_product(R, I2)
S2 = sp.kronecker_product(I2, R)
Kf = sp.diag(q, 1 / q)
K3 = sp.kronecker_product(sp.kronecker_product(Kf, Kf), Kf)

basis = list(itertools.product((0, 1), repeat=3))  # 0 = e1 (d), 1 = e2 (u)
n_space = [i for i, b in enumerate(basis) if b.count(0) == 2]  # udd: two e1
p_space = [i for i, b in enumerate(basis) if b.count(0) == 1]  # uud: one e1


def restrict_trace(M, idx):
    return sp.simplify(sum(M[i, i] for i in idx))


WORDS = {
    "half twist s1 s2 s1": S1 * S2 * S1,
    "gamma-gamma V^3 = (s1 s2^-1)^3": (S1 * S2.inv()) ** 3,
    "s1 s2": S1 * S2,
}

checks = []
q0 = mp.mpf(Q_50_DIGIT_STR)
print(f"q0 = {mp.nstr(q0, 20)}")
for name, B in WORDS.items():
    tn = restrict_trace(B, n_space)
    tp = restrict_trace(B, p_space)
    qn = restrict_trace(K3 * B, n_space)
    qp = restrict_trace(K3 * B, p_space)
    plain_equal = sp.simplify(tn - tp) == 0
    ratio_q2 = sp.simplify(qn - q**2 * qp) == 0
    tn_q0 = mp.mpf(str(sp.N(tn.subs(q, sp.Rational(str(q0))), 60)))
    nonzero = abs(tn_q0) > mp.mpf("1e-40")
    print(f"{name}: plain trace {sp.factor(tn)}; equal on W_n, W_p: {plain_equal}; "
          f"quantum ratio n/p = q^2: {ratio_q2}; plain trace at q0 = {mp.nstr(tn_q0, 15)}")
    checks += [plain_equal, ratio_q2, nonzero]

d_phi = 2 * mp.log(q0)
alpha = mp.mpf(M_E_MEV_STR) * 8 * mp.catalan
dm = alpha * d_phi
measured = mp.mpf(M_N_MEV_STR) - mp.mpf(M_P_MEV_STR)
print(f"|dPhi_w| = 2 ln q0 = {mp.nstr(d_phi, 15)}")
print(f"alpha = m_e*8G = {mp.nstr(alpha, 12)} MeV; Delta m = {mp.nstr(dm, 12)} MeV")
print(f"comparison (input): m_n - m_p = {mp.nstr(measured, 12)} MeV; "
      f"relative residual = {mp.nstr(100 * (dm - measured) / measured, 6)} %")
print(f"{sum(checks)}/{len(checks)} checks pass")
assert all(checks)
