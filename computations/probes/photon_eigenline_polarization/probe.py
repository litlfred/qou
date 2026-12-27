"""Photon eigenlines as polarization points (exact, sympy). See PREREGISTRATION.md."""
import json, itertools, sys
import sympy as sp

q = sp.symbols("q", nonzero=True)
f0, f1, f01 = sp.symbols("phi0 phi1 phi01")
a, b, d = sp.symbols("a b d")
out = {}

# H1: orthogonal seminormal (2,1) block, sigma^2 = (q - 1/q) sigma + 1
s0 = sp.diag(q, -1/q)
s1 = sp.Matrix([[a, b], [b, d]])
eqs = [a + d - (q - 1/q), a*d - b**2 + 1]
sols = sp.solve(eqs + [sp.simplify((s0*s1*s0 - s1*s0*s1)[0, 0])], [a, b, d], dict=True)
sols = [s for s in sols if s[b] != 0]
sol = sols[0]
S1 = sp.simplify(s1.subs(sol))
I2 = sp.eye(2)
h1 = all(sp.simplify(e) == 0 for e in list(s0*S1*s0 - S1*s0*S1) + list(S1*S1 - (q - 1/q)*S1 - I2) + list(s0*s0 - (q - 1/q)*s0 - I2))
out["H1_relations_hold"] = bool(h1)
out["sigma1_matrix"] = str(S1)

P = I2 + f0*s0 + f1*S1 + f01*s0*S1.inv()
P = sp.simplify(P)
Delta = sp.factor(sp.simplify(P.trace()**2 - 4*P.det()))
out["Delta"] = str(Delta)

# H2: polynomial in phi over Q(q) and conjugation-invariant
poly_ok = sp.Poly(sp.numer(sp.together(Delta)), f0, f1, f01) is not None
inv = []
for g in (s0, S1):
    Pg = g*P*g.inv()
    inv.append(sp.simplify(Pg.trace()**2 - 4*Pg.det() - Delta) == 0)
out["H2_polynomial_in_phi"] = bool(poly_ok)
out["H2_conjugation_invariant"] = all(inv)

# H3: signs on real phi at real q > 1 (q = 11/10, a rational point near q0 ~ 1.11)
qr = sp.Rational(11, 10)
D_r = sp.simplify(Delta.subs(q, qr))
grid = [sp.Rational(k, 2) for k in range(-4, 5)]
signs = {"pos": 0, "neg": 0, "zero": 0}
slice0 = {"pos": 0, "neg": 0, "zero": 0}
for x, y, z in itertools.product(grid, repeat=3):
    v = D_r.subs({f0: x, f1: y, f01: z})
    k = "pos" if v > 0 else ("neg" if v < 0 else "zero")
    signs[k] += 1
    if z == 0:
        slice0[k] += 1
out["H3_q"] = "11/10"
out["H3_signs_real_grid_729"] = signs
out["H3_signs_phi01_zero_slice_81"] = slice0
out["H3_both_signs_occur"] = signs["pos"] > 0 and signs["neg"] > 0
out["H3_phi01_zero_slice_nonneg"] = slice0["neg"] == 0
D_slice = sp.factor(sp.simplify(Delta.subs(f01, 0)))
out["Delta_phi01_zero"] = str(D_slice)

# H4: at real q, are the two eigenlines orthogonal for the standard Hermitian form? (generic phi)
def eigenlines(M):
    """Eigenvectors of a 2x2 matrix in closed form: v = (m12, r - m11) for each root r (m12 != 0)."""
    tr, det = M.trace(), M.det()
    disc = sp.sqrt(sp.expand(tr**2 - 4*det))
    vs = []
    for r in ((tr + disc)/2, (tr - disc)/2):
        assert sp.simplify(M[0, 1]) != 0
        vs.append(sp.Matrix([M[0, 1], sp.simplify(r - M[0, 0])]))
    return vs
pt = {f0: sp.Rational(1, 2), f1: sp.Rational(1, 3), f01: sp.Rational(1, 5)}
M = sp.simplify(P.subs(pt).subs(q, qr))
v1, v2 = eigenlines(M)
herm = sp.simplify((v1.H * v2)[0])
out["H4_point"] = {"q": "11/10", "phi0": "1/2", "phi1": "1/3", "phi01": "1/5"}
out["H4_standard_hermitian_inner_product"] = str(sp.nsimplify(herm))
out["H4_not_orthogonal_at_real_q"] = sp.simplify(herm) != 0

# H5: Squier-type invariant Hermitian form at |q| = 1 (q = i and q = (3+4i)/5)
res5 = {}
for name, qc in (("q=(3+4i)/5", (3 + 4*sp.I)/5), ("q=(5+12i)/13", (5 + 12*sp.I)/13)):
    A0 = s0.subs(q, qc); A1 = sp.simplify(S1.subs(q, qc))
    h11, h22 = sp.symbols("h11 h22", real=True); hr, hi = sp.symbols("hr hi", real=True)
    H = sp.Matrix([[h11, hr + sp.I*hi], [hr - sp.I*hi, h22]])
    eq = []
    for A in (A0, A1):
        E = sp.simplify(A.H*H*A - H)
        for e in E:
            eq += [sp.re(sp.expand(e)), sp.im(sp.expand(e))]
    lin = sp.linsolve([sp.expand(e) for e in eq], [h11, h22, hr, hi])
    sol5 = list(lin)[0] if lin else None
    if sol5 is not None:
        free = sorted(set().union(*[sp.sympify(x).free_symbols for x in sol5]), key=str)
        sub = {fs: (1 if k == 0 else 0) for k, fs in enumerate(free)}
        vals = [sp.simplify(sp.sympify(x).subs(sub)) for x in sol5]
        res_dim = len(free)
        Hs = sp.Matrix([[vals[0], vals[2] + sp.I*vals[3]], [vals[2] - sp.I*vals[3], vals[1]]])
    else:
        Hs = None
    if Hs is None:
        res5[name] = "no invariant form found"; continue
    detH = sp.nsimplify(sp.simplify(Hs.det()))
    Mc = sp.simplify(P.subs(pt).subs(q, qc))
    w1, w2 = eigenlines(Mc)
    ip = sp.simplify((w1.H*Hs*w2)[0])
    res5[name] = {"solution_dim": res_dim, "form": str(Hs), "form_det": str(detH),
                  "definite": bool(sp.re(sp.N(detH)) > 0),
                  "eigenlines_inner_product_in_form": str(ip), "orthogonal": ip == 0}
out["H5"] = res5

json.dump(out, open("probe.json", "w"), indent=1, default=str)
print(json.dumps(out, indent=1, default=str))
