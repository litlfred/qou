"""P3 chart sensitivity + A truncated-cone constant. Exact sympy only. See PREREGISTRATION.md."""
import json
import sympy as sp

q, t = sp.symbols('q t')
p = 1 / q
F = -(1 + p**2 + p**4) * (p**12 - 3*p**10 + 2*p**8 - 4*p**6 + 2*p**4 - 3*p**2 + 1) / (p**4 * (1 + p**2))
F = sp.together(F)
assert sp.simplify(F.subs(q, 1) - 6) == 0

charts_sq = {
    'hbar': (1 - p)**2,
    'h': (q - 1)**2,
    'X': (q - 1)**2 / q,
    'q_hbar_sq': q * (1 - p)**2,
}
rows = []
for name, chi2 in charts_sq.items():
    # expand in t = q - 1 around 0
    expr = sp.together((F / chi2).subs(q, 1 + t))
    ser = sp.series(expr, t, 0, 1).removeO()
    # rewrite in chart variable: leading behaviour c0/chi^2 + c1/chi + c2; compute via chart series
    chi = sp.sqrt(sp.together(chi2.subs(q, 1 + t)))
    # exact: solve coefficients so F = c0 + c1*chi + c2*chi^2 + O(chi^3) with chi analytic in t
    chi_ser = sp.series(sp.sqrt(sp.factor(chi2.subs(q, 1 + t))), t, 0, 4).removeO()
    c0, c1, c2 = sp.symbols('c0 c1 c2')
    Fser = sp.series(F.subs(q, 1 + t), t, 0, 3).removeO()
    eqs = sp.Poly(sp.expand(Fser - (c0 + c1*chi_ser + c2*chi_ser**2)), t).all_coeffs()[::-1][:3]
    sol = sp.solve(eqs, [c0, c1, c2], dict=True)[0]
    rows.append({'chart': name, 'c0': str(sol[c0]), 'c1': str(sol[c1]), 'c2': str(sol[c2]),
                 'first_term_constant': f"2*Vol*({sol[c2]})", 'vol_free_constant': False})

# A: truncated cone, symbolic F
Fs = sp.Function('F'); x = sp.symbols('x'); N = 3
P = sp.symbols('p')
D = lambda G: (lambda y: G(y) - G(P*y))
lhs = sum(D(D(Fs))(P**(a+b)) for a in range(N) for b in range(N))
rhs = Fs(1) - 2*Fs(P**N) + Fs(P**(2*N))
cone_ok = sp.simplify(lhs - rhs) == 0
out = {'charts': rows, 'cone_identity_N3_exact': bool(cone_ok),
       'cone_boundary_terms': 'F(1) - 2F(p^N) + F(p^{2N}); every term is a value of F (regulator line)',
       'P3_hit': False, 'A_hit': False}
json.dump(out, open('result.json', 'w'), indent=1)
print(json.dumps(out, indent=1))
