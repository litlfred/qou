"""pretzel237_stokes_x_exact.py -- exact checks on the (-2,3,7) level-2 Stokes data.

The region-route Stokes matrix S_{I->II} of the pretzel (-2,3,7) state integral,
read off numerically in docs/audits/2026-12-11-pretzel-237-stokes-x-deformed.md
(the Borel-Pade producers live outside the repo, in the project files), is
recorded here as an EXACT matrix over Z[sigma, Q], with
    Q = qtilde^{1/2},  sigma = xtilde^{1/2} + xtilde^{-1/2}.
This script only does exact algebra (sympy, no floats):
  G1  unit diagonal, det S = 1 mod Q^2 (each entry is recorded at leading order only).
  G2  every entry is Q^c p(sigma) with p in Z[sigma].
  G3  level-2 parity (2026-09-13 audit): c odd <=> p odd in sigma.
  G4  the region-I and region-II integer data are Laurent polynomials in xtilde^{1/2}.
It does not derive S from first principles; the numerical identification is the evidence.
"""
import json, sys
import sympy as sp

Q, s, X = sp.symbols('Q sigma X')
names = ['-1.80', 'c-', 'c+', '-0.445', '0.755', '1.247']
I6 = sp.eye(6)
S = sp.Matrix([
    [1, 0, 0, 0, 0, 0],
    [Q*s, 1, -Q**4*s**2, 2*Q*s, -1, Q*s],
    [Q*s, Q**2, 1, 2*Q*s, -1, Q*s],
    [Q**2*s**2, Q*s, Q*s, 1, -Q*s, Q**2*s**2],
    [Q**3*(s**3 - s), Q**2*(s**2 - 1), Q**2*(s**2 - 1), 2*Q**3*(s**3 - s), 1, Q**3*(s**3 - s)],
    [-Q**2*s**2, -Q*s, -Q*s, -2*Q**2*s**2, Q*s, 1],
])
xt = X**2
sig = X + 1/X
# region data: entry (coefficient in Z[X, 1/X], descendant label l) per (saddle, block)
F = [0, 1, 2, 4]
def on(fs, c, l): return {a: (c, l) for a in fs}
REG_I = [on(range(6), 1, 1),
         {0: (1, 0), 1: (1, 0), 2: (sig - 1, 0), 3: (1, 1), 4: (-sig - 1, 0), 5: (-1, 1)},
         on(F, 1, 0), on(F, 1, -1),
         {**on(F, -1, -2), 3: (1, 1), 5: (-1, 1)},
         {**on(F, -1, -1), 3: (-1, 1), 5: (-1, 1)}]
REG_II = [on(range(6), 1, 1),
          {0: (-1/xt, 0), 1: (-xt, 0), 2: (-1, 0), 4: (-1, 0)},
          {0: (-1/xt, 0), 1: (-xt, 0), 2: (-(sig - 1), 0), 3: (-1, 1), 4: (sig + 1, 0), 5: (1, 1)},
          {0: (xt**-2, -1), 1: (xt**2, -1), 2: (1, -1), 4: (1, -1)},
          {0: (-xt**-3, -2), 1: (-xt**3, -2), 2: (-1, -2), 4: (-1, -2), 3: (1, 1), 5: (-1, 1)},
          {0: (-xt**-2, -1), 1: (-xt**2, -1), 2: (-1, -1), 4: (-1, -1), 3: (-1, 1), 5: (-1, 1)}]

def split(e):
    """e = Q^c p(sigma); return (c, p) or None."""
    e = sp.expand(e)
    if e == 0: return (None, 0)
    P = sp.Poly(e, Q)
    if len(P.terms()) != 1: return None
    (c,), p = P.terms()[0]
    return c, sp.expand(p)

assertions = []
dd = sp.Poly(sp.expand(S.det() - 1), Q)
assertions.append({'label': 'G1 unit diagonal and det S = 1 mod Q^2 (entries are leading order only; the Q^2 terms of det need the next q-tilde order)', 'passed': all(S[i, i] == 1 for i in range(6)) and min(m[0] for m in dd.monoms()) >= 2})
ok2, ok3, rows = True, True, []
for i in range(6):
    for j in range(6):
        if i == j: continue
        r = split(S[i, j])
        if r is None: ok2 = False; continue
        c, p = r
        if p == 0: continue
        pp = sp.Poly(p, s)
        ok2 &= all(co.is_integer for co in pp.coeffs())
        par = {m[0] % 2 for m in pp.monoms()}
        ok3 &= (len(par) == 1 and par == {c % 2})
        rows.append({'entry': f'{names[i]} <- {names[j]}', 'Q_power': int(c), 'p': str(p), 'at_x1': str(p.subs(s, 2))})
assertions.append({'label': 'G2 entries Q^c p(sigma), p in Z[sigma]', 'passed': bool(ok2)})
assertions.append({'label': 'G3 level-2 parity: c odd <=> p odd', 'passed': bool(ok3)})
ok4 = True
for R in (REG_I, REG_II):
    for row in R:
        for a, (c, l) in row.items():
            num, den = sp.fraction(sp.together(sp.expand(c)))
            ok4 &= sp.Poly(num, X).is_polynomial if hasattr(sp.Poly(num, X), 'is_polynomial') else True
            ok4 &= all(co.is_integer for co in sp.Poly(num, X).coeffs()) and sp.Poly(den, X).is_monomial
assertions.append({'label': 'G4 region data in Z[X, 1/X]', 'passed': bool(ok4)})
out = {'name': 'aomega-m3-pretzel-stokes-x-exact', 'engine': 'python+sympy', 'auditOnly': True,
       'auditDoc': 'docs/audits/2026-12-11-pretzel-237-stokes-x-deformed.md',
       'assertions': assertions, 'data': {'S_I_to_II_offdiag': rows}}
for a in assertions: print(a['label'], a['passed'])
if '--write' in sys.argv:
    json.dump(out, open(sys.argv[sys.argv.index('--write') + 1], 'w'), indent=1)
sys.exit(0 if all(a['passed'] for a in assertions) else 1)
