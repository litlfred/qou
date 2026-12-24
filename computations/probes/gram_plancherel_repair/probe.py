#!/usr/bin/env python3
"""Exact test of the repaired Gram-Plancherel formula (see PREREG.md). sympy, exact Q(q)."""
import sympy as sp

q = sp.symbols('q', positive=True)
a = q - 1/q
qi = lambda k: sp.simplify((q**k - q**-k) / (q - 1/q))
pi = sp.pi

# --- kappa(q) exactly as computations/meson_em_sinh_closed_form.py builds it (q > 1) ---
cs_29 = pi**2 * sp.Rational(10, 9); cs_35 = pi**2 * sp.Rational(16, 15)
sl, lk = 8, 17
g_cl_11 = cs_29 + pi**2 * sl**2 / sp.Integer(18)**2
g_cl_22 = cs_35 + pi**2 * sl**2 / sp.Integer(15)**2
g_cl_12 = pi**2 * lk**2 / (sp.Integer(18) * 15)
det_cl = g_cl_11 * g_cl_22 - g_cl_12**2
n2, n3, n5, n9 = qi(2), qi(3), qi(5), qi(9)
lk_q = n2 * n5 - n3 * n9            # squared below, sign irrelevant
cs_q_29 = pi**2 * (n2**2 - 1) * (n9**2 - 1) / (12 * n2 * n9)
cs_q_35 = pi**2 * (n3**2 - 1) * (n5**2 - 1) / (12 * n3 * n5)
sl_q_29 = (n2 - 1) * (n9 - 1); sl_q_35 = (n3 - 1) * (n5 - 1)
g_q_11 = cs_q_29 + pi**2 * sl_q_29**2 / (n2 * n9)**2
g_q_22 = cs_q_35 + pi**2 * sl_q_35**2 / (n3 * n5)**2
g_q_12 = pi**2 * lk_q**2 / (n2 * n9 * n3 * n5)
det_q = g_q_11 * g_q_22 - g_q_12**2
kappa = sp.cancel(sp.together(det_cl / det_q))
assert not kappa.has(sp.pi), "pi should cancel"

# --- H_3(q) irreducibles, sigma^2 = a sigma + 1 ---
x, w, z = sp.symbols('x w z')
s1 = sp.Matrix([[q, 0], [0, -1/q]])
s2g = sp.Matrix([[x, 1], [z, w]])
sol = sp.solve([sp.expand(e) for e in (s1*s2g*s1 - s2g*s1*s2g)] + [x + w - a, x*w - z + 1], [x, w, z], dict=True)
sol = [s for s in sol if not (s[x] in (q, -1/q) and s[z] == 0)]
s2 = s2g.subs(sol[0]).applyfunc(sp.simplify)
for M in (s1, s2):
    assert sp.simplify(M*M - (a*M + sp.eye(2))) == sp.zeros(2)
assert sp.simplify(s1*s2*s1 - s2*s1*s2) == sp.zeros(2)
reps = {(3,): (sp.Matrix([[q]]), sp.Matrix([[q]])),
        (2, 1): (s1, s2),
        (1, 1, 1): (sp.Matrix([[-1/q]]), sp.Matrix([[-1/q]]))}
f = {(3,): 1, (2, 1): 2, (1, 1, 1): 1}
words = [[], [0], [1], [0, 1], [1, 0], [0, 1, 0]]
def ev(r, word):
    M = sp.eye(r[0].shape[0])
    for g in word: M = M * r[g]
    return M
def chi(lam, word): return sp.simplify(ev(reps[lam], word).trace())
c = {lam: sp.simplify(sum(chi(lam, wd) * chi(lam, list(reversed(wd))) for wd in words) / f[lam]) for lam in reps}
P = sum(q**(2*len(wd)) for wd in words)
D = {lam: sp.simplify(P / c[lam]) for lam in reps}
assert sp.simplify(D[(3,)] - 1) == 0
assert all(sp.simplify(D[lam].subs(q, 1) - f[lam]) == 0 for lam in reps)
# canonical trace check: tau = sum D chi / P vanishes on T_w, w != e
for wd in words:
    t = sp.simplify(sum(D[lam] * chi(lam, wd) for lam in reps) / P)
    assert sp.simplify(t - (1 if wd == [] else 0)) == 0, (wd, t)

# --- integer exponents at q = 1 ---
beta_s = [0]*9 + [1]; beta_w = [0, 1]*5
e = {lam: sp.simplify(chi(lam, beta_s).subs(q, 1) * chi(lam, beta_w).subs(q, 1)) for lam in reps}
fac = sp.simplify(n2 * n3 / 6)    # [3]_q!/3!
kappa_p = sp.cancel(sp.together(sp.Mul(*[((f[lam] / D[lam]) * fac) ** e[lam] for lam in reps])))

diff = sp.cancel(sp.together(kappa - kappa_p))
print("D_lambda:", {str(k): sp.factor(v) for k, v in D.items()})
print("exponents e_lambda:", {str(k): v for k, v in e.items()})
print("kappa(q)  =", sp.factor(kappa))
print("kappa'(q) =", sp.factor(kappa_p))
print("kappa(1), kappa'(1) =", sp.limit(kappa, q, 1), sp.limit(kappa_p, q, 1))
if diff == 0:
    print("VERDICT: PASS (identical in Q(q))")
else:
    t = sp.symbols('t')
    ser = sp.series(diff.subs(q, 1 + t), t, 0, 4).removeO()
    print("VERDICT: FAIL (difference not zero in Q(q))")
    print("diff series in t = q - 1 (diagnostic):", sp.expand(ser))
