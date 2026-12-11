#!/usr/bin/env python3
"""Higher jet-level terms of the mass integrand (owner 2026-12-07 13:58Z:
"work on the higher level terms and assume this conjecture is false").

Model (prop:jet-prolongation, audit 2026-12-04 section 6): A_{n+1} = A_n (+) Omega_n
and the level-N trace of a closure L is the coloured invariant J_L(A_N, ..., A_N).
If the calculus has a fixed module E of left-invariant 1-forms, Omega_n = A_n (x) E,
so A_N = A_0 (x) (1 (+) E)^{(x) N}. Candidates for E (literature:
woronowicz1987-twisted-su2 3D calculus, E = V_2; woronowicz1989 4D bicovariant
calculus, E = V_1 (x) V_1 = V_0 (+) V_2; commutative O(SU2), E = 3 V_0; and E = V_1).

Colours are labelled by dimension N (V_N has dim N, dim_q [N]). Base A_0 = V_2
(the fundamental, dim 2). Exact rationals at the ILLUSTRATIVE value q = 2 (not q0;
no measured value). Prints, per E and level N <= 6:
  dim_q A_N (checks = [2](1 + dim_q E)^N), the transient of the unknot,
  normalised traces J_K(A_N)/dim_q A_N for trefoil and figure-eight, and
  J_Hopf(A_N, A_N)/dim_q(A_N)^2.
"""
from fractions import Fraction as Fr

Q = Fr(2)


def qn(n):
    return sum(Q ** (n - 1 - 2 * j) for j in range(n)) if n > 0 else Fr(0)


def trefoil(N):
    t = Q * Q
    s = Fr(0)
    for k in range(N):
        p = Fr(1)
        for j in range(1, k + 1):
            p *= 1 - t ** (j - N)
        s += t ** (-k * N) * p
    return t ** (1 - N) * s


def fig8(N):
    s = Fr(0)
    for k in range(N):
        p = Fr(1)
        for j in range(1, k + 1):
            p *= (Q ** (N + j) - Q ** (-(N + j))) * (Q ** (N - j) - Q ** (-(N - j)))
        s += p
    return s


def tensor(X, Y):
    out = {}
    for a, ma in X.items():
        for b, mb in Y.items():
            for k in range(abs(a - b) + 1, a + b, 2):
                out[k] = out.get(k, 0) + ma * mb
    return out


def add(X, Y):
    out = dict(X)
    for k, m in Y.items():
        out[k] = out.get(k, 0) + m
    return out


def qdim(X):
    return sum(m * qn(k) for k, m in X.items())


def JK(X, J):
    return sum(m * qn(k) * J(k) for k, m in X.items())


def Jhopf(X):
    return sum(ma * mb * qn(a * b) for a, ma in X.items() for b, mb in X.items())


CANDIDATES = {
    "commutative O(SU2): E = 3 V_0": {1: 3},
    "3D calculus: E = V_2 (adjoint, dim 3)": {3: 1},
    "4D bicovariant: E = V_0 + V_2": {1: 1, 3: 1},
    "one strand: E = V_1": {2: 1},
}
A0 = {2: 1}
f = lambda x: f"{float(x):.10g}"
for name, E in CANDIDATES.items():
    print(f"== {name};  dim_q E = {f(qdim(E))} at q = 2")
    Y = add({1: 1}, E)
    A = dict(A0)
    print("N | dim_q A_N | check [2](1+dim_q E)^N | unknot transient | trefoil J/dim | fig-8 J/dim | Hopf J/dim^2 | colours")
    for N in range(0, 7):
        d = qdim(A)
        chk = qn(2) * (1 + qdim(E)) ** N
        tr_u = qdim(tensor(A, E))
        print(f"{N} | {f(d)} | {d == chk} | {f(tr_u)} | {f(JK(A, trefoil) / d)} | {f(JK(A, fig8) / d)} | "
              f"{f(Jhopf(A) / d ** 2)} | max dim {max(A)}")
        A = tensor(A, Y)
    print()
