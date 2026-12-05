#!/usr/bin/env python3
"""N13 / N12+N15 attack probe (exact symbolic + mpmath, no float64 arithmetic).

N13: which functional psi on End(V) can be the 'strand removal' state if
 (A1) strand removal is a bimodule expectation E = id (x) psi on
      End(V^{n+1}) = End(V^n) (x) End(V), and
 (A2) E sends the Temperley-Lieb algebra TL_{n+1} into TL_n.
N15: how the register's scale 1/dim V_1 sits against the state of N13.
"""
import sympy as sp
from mpmath import mp, mpf

q = sp.symbols('q', positive=True)
s = sp.sqrt(q)
# singlet vector of V (x) V, basis 11,12,21,22 ; e = |xi><xi| , e^2=[2] e
xi = sp.Matrix([0, 1/s, -s, 0])
e = xi * xi.T
assert sp.simplify(e * e - (q + 1/q) * e) == sp.zeros(4)
R = q * sp.eye(4) - e           # Hecke normalisation: eigenvalues q, -1/q
assert sp.simplify((R - q * sp.eye(4)) * (R + sp.eye(4) / q)) == sp.zeros(4)

# (A2) at n=1: (id (x) psi)(e) must be a scalar (TL_1 = C), psi(y)=Tr(A y)
a11, a12, a21, a22 = sp.symbols('a11 a12 a21 a22')
A = sp.Matrix([[a11, a12], [a21, a22]])
Xi = sp.Matrix([[0, 1/s], [-s, 0]])           # xi as 2x2 matrix
M = sp.simplify(Xi * A.T * Xi.T)              # (id (x) psi)(e)
sol = sp.solve([M[0, 1], M[1, 0], M[0, 0] - M[1, 1]], [a12, a21, a22], dict=True)
print("N13 (A2 at n=1): A =", sol)
A_q = sp.diag(1, q**2)                         # solution up to scale
assert sp.simplify(Xi * A_q.T * Xi.T - sp.simplify((Xi * A_q.T * Xi.T)[0, 0]) * sp.eye(2)) == sp.zeros(2)
K = sp.diag(q, 1/q)
assert sp.simplify(A_q - K**-1 * q) == sp.zeros(2)   # A propto K^{-1}: quantum trace
# classical trace A=1 is admissible iff q^2 = 1
print("classical trace: (id(x)Tr)(e) =", sp.simplify(Xi * Xi.T), " scalar iff q^2=1")

def state(Amat, n):
    W = sp.Integer(1)
    D = sp.eye(1)
    for _ in range(n):
        D = sp.kronecker_product(D, Amat)
    return lambda X: sp.simplify((D * X).trace() / D.trace())

I2 = sp.eye(2)
for name, Am in (("quantum Tr_q", A_q), ("classical Tr", sp.eye(2))):
    w2, w3 = state(Am, 2), state(Am, 3)
    z = w2(R)
    R1 = sp.kronecker_product(R, I2)
    R2 = sp.kronecker_product(I2, R)
    markov = sp.simplify(w3(R1 * R2) - z * w2(R))   # tau(sigma_1 sigma_2) = z tau(sigma_1)
    markov1 = sp.simplify(w3(R2) - z)               # tau(sigma_2) = z
    print(f"{name}: z={sp.factor(z)}  M3(x=1) defect={sp.simplify(markov1)}"
          f"  M3(x=s1) defect={sp.factor(markov)}")
assert sp.simplify(state(A_q, 2)(R) - q**3 / (q**2 + 1)) == 0

# ---- N15 -------------------------------------------------------------
mp.dps = 60
q0 = mpf('1.1099785827513808')          # recorded proton pin (stated, not derived here)
qn = lambda m: (q0**m - q0**-m) / (q0 - 1/q0)
two = qn(2)
t_reg = q0 * (two / 2) * qn(4) * qn(6) * qn(8)
t_cat = q0 * (two / two) * qn(4) * qn(6) * qn(8)   # same scale read on the categorical layer: 1/[2]_q
print("N15: [2]_q =", mp.nstr(two, 20), "  tree(register, 1/dim V1=1/2) =", mp.nstr(t_reg, 20))
print("     tree(scale 1/[2]_q)       =", mp.nstr(t_cat, 20),
      " ratio =", mp.nstr(t_cat / t_reg, 12), " rel shift ppb =", mp.nstr((t_cat / t_reg - 1) * 10**9, 8))
# N12: bar-odd content of the 2-strand carrier word sigma^{2k} = q^{2k} p_s + q^{-2k} p_a
lam = mp.log(q0)
for k in (2, 3, 4):
    print(f"N12: k={k} T(2,{2*k}) genus {k-1}  bar-odd fraction tanh(2k lambda) =",
          mp.nstr(mp.tanh(2 * k * lam), 15))
