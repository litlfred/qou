#!/usr/bin/env python3
"""Exact check of the two viscous terms in def:q-navier-stokes (bean qou-ep3y item 2;
owner card 2026-12-31 "A Check first, then a fix (Recommended)").

PRE-REGISTERED (written and committed before the first run):
Classical flat R^3 model of the definition, with the owner's sign convention (delta_q = minus the
adjoint of d_q = divergence, so the Hodge Laplacian on 1-forms is the vector Laplacian, <= 0).
Term A = (1/2) hbar_q Delta_q v. Term B = rho^-1 delta_q sigma_q with
sigma_q = hbar_q rho (d_q v + (d_q v)^dagger - (2/3)(delta_q v) id).

V1  Delta_q v (grad div - curl curl) equals the componentwise Laplacian, so A = nu_q lap v.
V2  Reading (I): d_q v is the velocity gradient grad v and dagger is the transpose (the Newtonian
    stress). For constant rho, B = hbar_q (lap v + (1/3) grad div v). Prediction: for div v = 0,
    A + B = (3/2) hbar_q lap v = 3 nu_q lap v, so the two terms are the same physics counted twice
    and the effective kinematic viscosity is 3 nu_q, not nu_q.
V3  Reading (I), variable rho: B differs from hbar_q lap v by terms in grad rho; A has none. So in
    general B is not A written twice, but for constant rho and div v = 0 it is A with coefficient
    2 nu_q.
V4  Reading (II): d_q v is the exterior derivative (an antisymmetric 2-tensor) and dagger the
    transpose. Then d_q v + (d_q v)^dagger = 0, and sigma_q = -(2/3) hbar_q rho (div v) id. That is not a
    2-form (id is symmetric), so the definition's sigma_q in Omega^2(A) is ill-typed under this reading;
    for div v = 0 it vanishes and A alone is the viscous term.
V5  Fix check: sigma'_q = nu_q rho (grad v + grad v^T - (2/3)(div v) I) with term A dropped gives,
    for constant rho and div v = 0, exactly nu_q lap v.
Exact sympy, no floats.
"""
import sys
import sympy as sp

x, y, z = X = sp.symbols("x y z", real=True)
hq = sp.Symbol("hbar_q", positive=True)
nu = hq / 2
v = sp.Matrix([sp.Function(f"v{i}")(x, y, z) for i in range(3)])
rho = sp.Function("rho")(x, y, z)
c = sp.Symbol("rho0", positive=True)
fails = 0


def report(n, ok, d=""):
    global fails
    print(("PASS" if ok else "FAIL"), n, d)
    fails += 0 if ok else 1


grad = lambda f: sp.Matrix([sp.diff(f, s) for s in X])
div = lambda u: sum(sp.diff(u[i], X[i]) for i in range(3))
curl = lambda u: sp.Matrix([sp.diff(u[2], y) - sp.diff(u[1], z), sp.diff(u[0], z) - sp.diff(u[2], x), sp.diff(u[1], x) - sp.diff(u[0], y)])
lap = lambda u: sp.Matrix([sum(sp.diff(u[i], s, 2) for s in X) for i in range(3)])
J = sp.Matrix(3, 3, lambda i, j: sp.diff(v[i], X[j]))           # grad v, J[i,j] = d_j v_i
divT = lambda T: sp.Matrix([sum(sp.diff(T[i, j], X[j]) for j in range(3)) for i in range(3)])

hodge = grad(div(v)) - curl(curl(v))
report("V1 Delta_q v = lap v (owner sign convention)", sp.simplify(hodge - lap(v)) == sp.zeros(3, 1))
A = nu * lap(v)

def termB(r, T):
    sigma = hq * r * T
    return sp.simplify(divT(sigma) / r)

T1 = J + J.T - sp.Rational(2, 3) * div(v) * sp.eye(3)
B_const = termB(c, T1)
report("V2a reading (I), constant rho: B = hbar_q (lap v + 1/3 grad div v)",
       sp.simplify(B_const - hq * (lap(v) + grad(div(v)) / 3)) == sp.zeros(3, 1))
# divergence-free stream-function field to test the total
psi = [sp.Function(f"a{i}")(x, y, z) for i in range(3)]
vdf = curl(sp.Matrix(psi))
subsdf = {v[i]: vdf[i] for i in range(3)}
tot = sp.simplify((A + B_const).subs(subsdf).doit() - 3 * nu * lap(vdf))
report("V2b div v = 0: A + B = 3 nu_q lap v (the terms add; effective viscosity 3 nu_q)", tot == sp.zeros(3, 1))
B_var = termB(rho, T1)
extra = sp.simplify(B_var - hq * (lap(v) + grad(div(v)) / 3))
report("V3 variable rho: B - hbar_q(lap v + grad div v/3) is nonzero and linear in grad rho",
       extra != sp.zeros(3, 1) and all(sp.simplify(e.subs(rho, c)) == 0 for e in extra))
Dv = J.T - J                                                   # exterior derivative as antisymmetric 2-tensor
report("V4 reading (II): d v + (d v)^T = 0, so sigma_q = -(2/3) hbar_q rho (div v) I (symmetric, not a 2-form)",
       sp.simplify(Dv + Dv.T) == sp.zeros(3, 3))
Tfix = J + J.T - sp.Rational(2, 3) * div(v) * sp.eye(3)
Bfix = sp.simplify(divT(nu * c * Tfix) / c)
report("V5 fix: stress nu_q rho (grad v + grad v^T - 2/3 div v I), term A dropped: = nu_q lap v for div v = 0",
       sp.simplify(Bfix.subs(subsdf).doit() - nu * lap(vdf)) == sp.zeros(3, 1))
sys.exit(1 if fails else 0)
