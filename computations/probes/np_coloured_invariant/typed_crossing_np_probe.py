#!/usr/bin/env python3
"""Typed-crossing nucleon elements: does the flavour-dependent word separate n from p?

Thread "Split n from p with a coloured invariant" (2026-11-28); audit
docs/audits/2026-11-28-np-coloured-invariant-survey.md.

Exact sympy over Q(q); mpmath (40 dps) only for the display row at the proton q0.
No measured value enters any assertion.

Objects (corpus definitions, not derived here):
  * braiding Rcheck of QOU/Nuclear/NucleonSplitFullTower.lean (0 = u, 1 = d), K = diag(q, 1/q);
  * B3 = (s0 s1^-1)^3;
  * typed crossing C(u,u)=s, C(d,d)=s - h = s^-1 (Hecke), C(u,d)=(s + s^-1)/2
    (typed-crossing-operator.md), nucleon element B3*C(f1,f2;s0)*C(f1,f3;s0)*C(f2,f3;s1)
    (nucleon-hecke-element.md).
Functionals:
  F (framed): x -> tr(K^{(x)3} rho(x)), linear on H3, framed Markov;
  U (unframed): per braid word q^{-2w} tr(K rho(word)), linear on Z[B3] (not on H3).
"""
import itertools
import sympy as sp
import mpmath as mp
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[3] / "computations" / "substrate"))  # registry
from q_parameter import Q_MP  # noqa: E402  (proton pin, 71 digits)

q = sp.symbols('q', positive=True)
h = q - 1 / q


def rcheck():
    M = sp.zeros(4, 4)
    ix = lambda a, b: 2 * a + b
    M[ix(0, 0), ix(0, 0)] = q
    M[ix(1, 1), ix(1, 1)] = q
    M[ix(1, 0), ix(0, 1)] = 1
    M[ix(0, 1), ix(1, 0)] = 1
    M[ix(1, 0), ix(1, 0)] = h
    return M


R = rcheck()
I2 = sp.eye(2)
s0 = sp.kronecker_product(R, I2)
s1 = sp.kronecker_product(I2, R)
s0i = s0 - h * sp.eye(8)
s1i = s1 - h * sp.eye(8)
assert sp.simplify(s0 * s0i - sp.eye(8)) == sp.zeros(8, 8)
assert sp.simplify(s1 * s1i - sp.eye(8)) == sp.zeros(8, 8)
K = sp.diag(q, 1 / q)
K3 = sp.kronecker_product(K, K, K)
B = (s0 * s1i) ** 3
GEN = {'0+': s0, '0-': s0i, '1+': s1, '1-': s1i}
BASIS = list(itertools.product([0, 1], repeat=3))


def C(fi, fj, k):
    if fi == fj == 'u':
        return [(sp.Integer(1), k + '+')]
    if fi == fj == 'd':
        return [(sp.Integer(1), k + '-')]
    return [(sp.Rational(1, 2), k + '+'), (sp.Rational(1, 2), k + '-')]


def invariants(f):
    f1, f2, f3 = f
    fr, un, X_total = 0, 0, sp.zeros(8, 8)
    for combo in itertools.product(C(f1, f2, '0'), C(f1, f3, '0'), C(f2, f3, '1')):
        c, X, w = sp.Integer(1), B, 0
        for a, g in combo:
            c *= a
            X = X * GEN[g]
            w += 1 if g[1] == '+' else -1
        t = sp.simplify((K3 * X).trace())
        fr += c * t
        un += c * q ** (-2 * w) * t
        X_total += c * X
    return sp.factor(sp.simplify(fr)), sp.factor(sp.simplify(un)), X_total


def sector(X, k):
    return sp.factor(sp.simplify(sum(X[i, i] for i, b in enumerate(BASIS)
                                     if sum(1 if x == 0 else -1 for x in b) == k)))


checks = []
res = {f: invariants(f) for f in ['uud', 'udu', 'duu', 'udd', 'dud', 'ddu']}

# 1. Weyl symmetry survives: sector traces k=+1 and k=-1 agree for every nucleon element.
for f, (_, _, X) in res.items():
    checks.append((f'weyl_sector_{f}', sp.simplify(sector(X, 1) - sector(X, -1)) == 0))
# 2. Ordering dependence: the element depends on which position holds the odd quark.
for j, name in [(0, 'F'), (1, 'U')]:
    checks.append((f'uud_eq_udu_{name}', sp.simplify(res['uud'][j] - res['udu'][j]) == 0))
    checks.append((f'uud_ne_duu_{name}', sp.simplify(res['uud'][j] - res['duu'][j]) != 0))
    checks.append((f'dud_eq_ddu_{name}', sp.simplify(res['dud'][j] - res['ddu'][j]) == 0))
    checks.append((f'udd_ne_ddu_{name}', sp.simplify(res['udd'][j] - res['ddu'][j]) != 0))
# 3. S3-averaged split vanishes at q = 1; closure is two-component (value 4 = [2]^2 at q = 1).
avg = {}
for j, name in [(0, 'F'), (1, 'U')]:
    p = sum(res[f][j] for f in ['uud', 'udu', 'duu']) / 3
    n = sum(res[f][j] for f in ['udd', 'dud', 'ddu']) / 3
    avg[name] = (sp.factor(sp.simplify(p)), sp.factor(sp.simplify(n)))
    checks.append((f'q1_p_eq_4_{name}', sp.limit(p, q, 1) == 4))
    checks.append((f'q1_n_eq_4_{name}', sp.limit(n, q, 1) == 4))
    checks.append((f'not_bar_image_{name}', sp.simplify(n - p.subs(q, 1 / q)) != 0))

with mp.workdps(40):
    q0 = +Q_MP  # proton pin (registry; display only)
    rows = {}
    for name, (p, n) in avg.items():
        pv = sp.lambdify(q, p, 'mpmath')(q0)
        nv = sp.lambdify(q, n, 'mpmath')(q0)
        rows[name] = (pv, nv)
    # 4. The sign of n - p at q0 flips between the two framings.
    checks.append(('sign_F_n_lt_p', rows['F'][1] < rows['F'][0]))
    checks.append(('sign_U_n_gt_p', rows['U'][1] > rows['U'][0]))

    for name, (p, n) in avg.items():
        print(f'{name}: S3-avg n - p =', sp.factor(sp.simplify(n - p)))
        pv, nv = rows[name]
        print(f'   at q0: p = {mp.nstr(pv, 15)}, n = {mp.nstr(nv, 15)}, '
              f'n - p = {mp.nstr(nv - pv, 15)}, log(n/p) = {mp.nstr(mp.log(nv / pv), 15)}')
for f in res:
    print(f, 'F =', res[f][0])
    print(f, 'U =', res[f][1])
ok = sum(1 for _, v in checks if v)
for k, v in checks:
    print(('PASS' if v else 'FAIL'), k)
print(f'{ok}/{len(checks)} checks')
assert ok == len(checks)
