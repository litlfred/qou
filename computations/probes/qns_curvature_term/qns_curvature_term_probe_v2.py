#!/usr/bin/env python3
"""Exact curvature term of the stress divergence on the SU(2) state bundle (bean qou-0nqs;
owner card 2026-12-31 "a b c", step 3; rem:q-navier-stokes-archimedean).

PRE-REGISTERED v2 (written and committed before its first run). v1 (qns_curvature_term_probe.py,
commit 672057b66c) FAILED C0: its quaternionic fields satisfy [X_i, X_j] = -2 eps_ijk X_k, so its
Levi-Civita formula had the wrong sign and C1-C3 failed as a consequence. v2 changes ONLY the frame:
e_i = -(c/2) X_i, which gives [e_i, e_j] = +c eps_ijk e_k. Predictions C0-C4 unchanged.
Normalisation read off the corpus: categorical-reeb-derivation-su2 identifies SU(2) with the UNIT
three-sphere S^3 in C^2. Left-invariant orthonormal frame e_1, e_2, e_3 with
[e_i, e_j] = c eps_ijk e_k; the unit sphere has c = 2 (radius 2 would give c = 1). Realised on R^4 by
the quaternionic fields X_i (tangent to every sphere, [X_i, X_j] = 2 eps_ijk X_k), scaled by c/2.
A vector field v = v^i e_i with generic component functions v^i(x0..x3). Metric: e_i orthonormal.
Levi-Civita: nabla_{e_i} e_j = (c/2) eps_ijk e_k. Ric = (c^2/2) g.
Operators (frame components):
  rough Laplacian  Lr v = sum_i nabla_i nabla_i v        (nabla_{e_i} e_i = 0)
  vector Laplacian Lv v = grad div v - curl curl v       (= minus the Hodge Laplacian, the owner sign
                                                          of Delta_q in def:q-navier-stokes)
  stress divergence S v = sum_i nabla_i (nabla_i v_j + nabla_j v_i) - (2/3) grad div v.
Predictions:
C1 Weitzenboeck: Lv = Lr - (c^2/2) v, that is Lv = Lr - Ric(v).
C2 S v = Lr v + Ric(v) + (1/3) grad div v = Lv v + 2 Ric(v) + (1/3) grad div v, identically.
C3 div v = 0, unit sphere (c = 2): S v = Lv v + 4 v = Lr v + 2 v. So rho^-1 div sigma_q at constant rho
   equals nu_q (Delta_q v + 2 Ric(v)) = nu_q Delta_q v + 4 nu_q v against the Hodge form, and
   nu_q (Lr v + Ric(v)) = nu_q Lr v + 2 nu_q v against the rough form.
C4 Other reading of "SU(2) covariant derivative": the flat left-trivialised connection
   (nabla^0_{e_i} e_j = 0, components differentiated by e_i). Its stress divergence S0 differs from
   sum_i e_i e_i v_j + e_j(div0 v) by the first-order term c * sum eps_ijk e_k v_i (torsion, not curvature),
   and S0 - Lr0 (with Lr0 = sum e_i e_i) is not a multiple of v: the "curvature terms" sentence then
   describes a torsion term instead.
Exact sympy, no floats.
"""
import sys
import sympy as sp

X = sp.symbols("x0:4", real=True)
c = sp.Symbol("c", positive=True)
eps = sp.LeviCivita
# quaternionic left-invariant fields on R^4, [X_i, X_j] = 2 eps_ijk X_k (checked below)
Q = [
    lambda f: -X[1]*sp.diff(f, X[0]) + X[0]*sp.diff(f, X[1]) - X[3]*sp.diff(f, X[2]) + X[2]*sp.diff(f, X[3]),
    lambda f: -X[2]*sp.diff(f, X[0]) + X[3]*sp.diff(f, X[1]) + X[0]*sp.diff(f, X[2]) - X[1]*sp.diff(f, X[3]),
    lambda f: -X[3]*sp.diff(f, X[0]) - X[2]*sp.diff(f, X[1]) + X[1]*sp.diff(f, X[2]) + X[0]*sp.diff(f, X[3]),
]
E = [lambda f, q=q: -c / 2 * q(f) for q in Q]
fails = 0


def report(n, ok, d=""):
    global fails
    print(("PASS" if ok else "FAIL"), n, d)
    fails += 0 if ok else 1


g = sp.Function("g")(*X)
br = [[sp.expand(E[i](E[j](g)) - E[j](E[i](g)) - sum(c * eps(i, j, k) * E[k](g) for k in range(3)))
       for j in range(3)] for i in range(3)]
report("C0 frame brackets [e_i,e_j] = c eps_ijk e_k", all(b == 0 for row in br for b in row))

v = [sp.Function(f"v{i}")(*X) for i in range(3)]


def nab(i, w, flat=False):
    """nabla_{e_i} of the frame-component vector w."""
    out = [E[i](w[j]) for j in range(3)]
    if not flat:
        for j in range(3):
            for k in range(3):
                out[k] += c / 2 * eps(i, j, k) * w[j]
    return out


def div(w, flat=False):
    return sum(nab(i, w, flat)[i] for i in range(3))


def grad(f):
    return [E[i](f) for i in range(3)]


def curl(w, flat=False):
    return [sum(eps(i, j, k) * nab(i, w, flat)[j] for i in range(3) for j in range(3)) for k in range(3)]


def rough(w, flat=False):
    out = [0, 0, 0]
    for i in range(3):
        nw = nab(i, nab(i, w, flat), flat)
        out = [out[k] + nw[k] for k in range(3)]
    return out


def stress_div(w, flat=False):
    # T_ij = nabla_i w_j + nabla_j w_i - (2/3) div w delta_ij ; (div T)_j = sum_i (nabla_i T)_ij
    # with Levi-Civita, (nabla_i T)_ij = e_i T_ij - T(nabla_i e_i, e_j) - T(e_i, nabla_i e_j)
    N = [nab(i, w, flat) for i in range(3)]          # N[i][j] = (nabla_i w)_j
    dv = div(w, flat)
    T = [[N[i][j] + N[j][i] - sp.Rational(2, 3) * dv * (1 if i == j else 0) for j in range(3)] for i in range(3)]
    out = []
    for j in range(3):
        s = 0
        for i in range(3):
            s += E[i](T[i][j])
            if not flat:
                # nabla_i e_i = 0 ; nabla_i e_j = (c/2) eps_ijk e_k
                s -= sum(c / 2 * eps(i, j, k) * T[i][k] for k in range(3))
        out.append(s)
    return out


z = lambda L: all(sp.expand(t) == 0 for t in L)
Lr, Lv = rough(v), [a - b for a, b in zip(grad(div(v)), curl(curl(v)))]
ric = [c**2 / 2 * v[k] for k in range(3)]
report("C1 Lv = Lr - Ric(v), Ric = (c^2/2) g", z([Lv[k] - (Lr[k] - ric[k]) for k in range(3)]))
S = stress_div(v)
gd = grad(div(v))
c2a = z([S[k] - (Lr[k] + ric[k] + gd[k] / 3) for k in range(3)])
c2b = z([S[k] - (Lv[k] + 2 * ric[k] + gd[k] / 3) for k in range(3)])
report("C2 S = Lr + Ric + (1/3) grad div = Lv + 2 Ric + (1/3) grad div", c2a and c2b)
# C3: unit sphere c = 2, div-free: grad div term drops; coefficients 4 (Hodge) and 2 (rough)
ok3 = c2a and c2b and sp.simplify((2 * c**2 / 2).subs(c, 2) - 4) == 0 and sp.simplify((c**2 / 2).subs(c, 2) - 2) == 0
report("C3 unit S^3, div v = 0: S = Lv + 4 v = Lr + 2 v", ok3)
# C4: flat left-trivialised connection
S0, Lr0, gd0 = stress_div(v, True), rough(v, True), grad(div(v, True))
tors = [c * sum(eps(i, j, k) * E[k](v[i]) for i in range(3) for k in range(3)) for j in range(3)]
c4a = z([S0[j] - (Lr0[j] + gd0[j] / 3 + tors[j]) for j in range(3)]) or \
      z([S0[j] - (Lr0[j] + gd0[j] / 3 - tors[j]) for j in range(3)])
# not a multiple of v: the difference S0 - Lr0 - (1/3)gd0 contains first derivatives of v
diff0 = [sp.expand(S0[j] - Lr0[j] - gd0[j] / 3) for j in range(3)]
has_deriv = any(d.has(sp.Derivative) for d in diff0)
report("C4 flat connection: S0 = Lr0 + (1/3) grad div0 +/- c eps e_k v_i (torsion, first order)", c4a and has_deriv,
       f"diff0[0] = {diff0[0]}")
sys.exit(1 if fails else 0)
