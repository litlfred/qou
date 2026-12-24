"""Part G: Galois (Z/4) average over the four primitive 5th roots t=q^2 of the corpus convention-D Markov trace on H_3 words.
tr = y_(3) chi_(3) + y_(21) chi_(21) (y_(1^3)=0 under convention D), z = q^3/(q^2+1). Exact sympy.
Preregistered in audit Part G. Words: sigma0 sigma1 sigma0 (electron), beta_Bor=(s0 s1^-1)^3, trefoil s0^3, Hopf s0^2.
"""
import sympy as sp
q, b = sp.symbols('q b')
a = 1 / (q + 1 / q); b2 = sp.simplify(1 - a**2)
F = sp.Matrix([[a, b], [b, -a]])
S0 = sp.diag(q, -1 / q); S1 = F * S0 * F
def red(e):
    e = sp.expand(e); p = sp.Poly(e, b); out = 0
    for (k,), c in p.terms(): out += c * b2**(k // 2) * b**(k % 2)
    return sp.simplify(out)
S0i = sp.diag(1 / q, -q)
S1i = (F * S0i * F).applyfunc(red)
S1 = S1.applyfunc(red)
def mat(word):
    M = sp.eye(2)
    for g in word:
        G = {0: S0, 1: S1, -1: S0i, -2: S1i}[g]
        M = (M * G).applyfunc(red)
    return M
def chi3(word):  # 1-dim rep (3): sigma_i -> q
    return q ** sum((1 if g in (0, 1) else -1) for g in word)
z = q**3 / (q**2 + 1)
y3, y21 = sp.symbols('y3 y21')
sol = sp.solve([y3 + 2 * y21 - 1, y3 * q + y21 * (S0.trace()) - z], [y3, y21], dict=True)[0]
sol = {k: sp.simplify(v) for k, v in sol.items()}
print("convention-D weights on H_3:", sol)
# check the Markov property tr(s0 s1) = z^2 (the condition the vanishing y_(1^3) must satisfy)
def tr(word):
    m = mat(word)
    return sp.simplify(sol[y3] * chi3(word) + sol[y21] * m.trace())
print("tr(s0 s1) - z^2 =", sp.simplify(tr([0, 1]) - z**2), " (0 means Markov property holds with y_(1^3)=0 under D)")
words = {"electron s0 s1 s0": [0, 1, 0], "beta_Bor (s0 s1^-1)^3": [0, -2] * 3, "trefoil s0^3": [0, 0, 0], "Hopf s0^2": [0, 0], "photon 4th term s0 s1^-1": [0, -2]}
Phi10 = sp.Poly(sp.cyclotomic_poly(10, q), q, domain='QQ')
def modred(expr):
    n, d = sp.fraction(sp.together(expr))
    n = sp.Poly(sp.expand(n), q, domain='QQ'); d = sp.Poly(sp.expand(d), q, domain='QQ')
    dinv = sp.invert(d.as_expr(), Phi10.as_expr(), q)
    return sp.Poly(sp.expand(n.as_expr() * dinv), q, domain='QQ').rem(Phi10)
phi_el = modred(q + 1 / q)   # phi = [2] at the 10th root, as element of Q(zeta10)
def subs_gal(P, g):
    return sp.Poly(P.as_expr().subs(q, q**g), q, domain='QQ').rem(Phi10)
sqrt5_el = sp.Poly(sp.expand(2 * phi_el.as_expr() - 1), q, domain='QQ')
for name, w in words.items():
    f = sp.simplify(tr(w))
    P = modred(f)
    o = [subs_gal(P, g) for g in (1, 3, 7, 9)]           # g=9 is q -> 1/q (mirror), g=7 = -3
    E = lambda a_, b_: sp.Poly(sp.expand((a_.as_expr() + b_.as_expr()) / 2), q, domain='QQ').rem(Phi10)
    e1, e3 = E(o[0], o[3]), E(o[1], o[2])                 # mirror-even parts at the two Galois classes
    avg = sp.Poly(sp.expand((e1.as_expr() + e3.as_expr()) / 2), q, domain='QQ').rem(Phi10)
    odd = sp.Poly(sp.expand((e1.as_expr() - e3.as_expr()) / 2), q, domain='QQ').rem(Phi10)
    r, s_ = sp.symbols('r s_')
    sa = sp.solve(sp.Poly(sp.expand(avg.as_expr() - r), q).all_coeffs(), [r], dict=True)
    so = sp.solve(sp.Poly(sp.expand(odd.as_expr() - s_ * sqrt5_el.as_expr()), q).all_coeffs(), [s_], dict=True)
    ev = sp.solve(sp.Poly(sp.expand(e1.as_expr() - r - s_ * sqrt5_el.as_expr()), q).all_coeffs(), [r, s_], dict=True)
    print(f"{name}: f(q) = {sp.factor(f)}")
    print("   full Z/4 average (rational) :", sa)
    print("   mirror-even value at g=1    : r + s*sqrt5 with", ev)
    print("   Galois-odd part (e1-e3)/2   : s_odd*sqrt5 with", so)
print("\nALL RUN")
