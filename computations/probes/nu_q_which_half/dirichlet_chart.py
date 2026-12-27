"""Preregistered in docs/audits/2026-12-07-nu-q-which-half.md §13 (commit 4ca74b384a).

Exact sympy checks G1-G5: can the Dirichlet form of prop:quantum-pressure-boundary-pairing
fix the chart (edge length a, step duration c)? q = 1 + eps, eps > 0. No numerical values.
"""
import sympy as sp

eps, lam, a, c = sp.symbols("epsilon lambda a c", positive=True)
q = 1 + eps
hq = 1 - 1 / q
wh, wv = 1 / q, sp.Integer(1)  # d_q weights: horizontal q^-1, vertical 1
results = []


def check(name, cond):
    ok = bool(cond)
    results.append((name, ok))
    print(("PASS " if ok else "FAIL ") + name)


# G1: spatial Dirichlet form on one slice, K(x, s) with s = lambda * t
t = sp.symbols("t")
K = [sp.Function(f"K{i}")(lam * t) for i in range(4)]
E_slice = sum(wh**2 * (K[i + 1] - K[i]) ** 2 for i in range(3))
# E_slice at fixed t depends on lambda only through the slice values; with the slice values
# held fixed (substituted by symbols), it has no lambda left.
k = sp.symbols("k0:4")
E_fixed = E_slice.subs({K[i]: k[i] for i in range(4)})
check("G1 spatial E_q has no dependence on the time scale", sp.diff(E_fixed, lam) == 0)
check("G1 spatial E_q fixes the horizontal conductance q^-2", sp.simplify(sp.Poly(E_fixed, *k).coeff_monomial(k[0] ** 2) - q**-2) == 0)

# G2: space-time form, continuum limit per cell of area a*c:
# alpha K_x^2 + beta K_t^2 with alpha = wh^2 a/c, beta = wv^2 c/a; wave speed sqrt(alpha/beta)
alpha = wh**2 * a / c
beta = wv**2 * c / a
speed_lattice = sp.sqrt(alpha / beta).subs({a: 1, c: 1})
check("G2 wave speed of the space-time form is q^-1 edges per step", sp.simplify(speed_lattice - 1 / q) == 0)
aK3p, cK3p = 1 / q, sp.Integer(1)
check("G2 equals the light speed a/c of K3'", sp.simplify(aK3p / cK3p - speed_lattice) == 0)
nu_K3p = aK3p**2 / (2 * cK3p)
check("G2 nu(K3') = q^-2/2", sp.simplify(nu_K3p - q**-2 / 2) == 0)

# G3: K3' in units with its own light speed = 1
check("G3 nu(K3') / speed^2 = 1/2", sp.simplify(nu_K3p / speed_lattice**2 - sp.Rational(1, 2)) == 0)

# G4: ratio to the owner's chart K3 (a = q^-1, c = hq)
nu_K3 = (1 / q) ** 2 / (2 * hq)
tP = q / (q - 1)
check("G4 nu(K3)/nu(K3') = 1/hq = t_P", sp.simplify(nu_K3 / nu_K3p - tP) == 0)

# G5: K3' light speed never equals c_q = 1/(q-1)
check("G5 q^-1 = 1/(q-1) has no solution with eps > 0", sp.solve(sp.Eq(1 / q, 1 / (q - 1)), eps) == [])

n = sum(ok for _, ok in results)
print(f"{n}/{len(results)} checks pass")
