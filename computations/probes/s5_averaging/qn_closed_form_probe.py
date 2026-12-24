"""Part J: closed-form beta quantities at the Fibonacci/Yang-Lee roots (the multi-strand engine was NOT run).
Quantities (no abs value; sign handled separately): Q_A = (2q+1-q^2)(q+1)/(2 q^3) (published Form A / m_e), z_D = q^3/(q^2+1),
E0 = 1/(q(q-1)) (E0 = m_e/(q(q-1))), Q_zD = Q_A * z_D-type ratios are not formed (that would be choosing a form).
Rule: g in {1,3,7,9} on q a primitive 10th root; even/odd parts as in Part G; report ratio odd/even and whether any value or ratio of
Galois conjugates equals sqrt5 (exact) or lies within 2.5e-5 of 2.2360 (flag). Exact in Q(zeta10); numerics only for the proximity check (40 digits).
"""
import sympy as sp
q = sp.symbols('q')
Phi = sp.Poly(sp.cyclotomic_poly(10, q), q, domain='QQ')
def red(expr):
    n, d = sp.fraction(sp.together(expr))
    dinv = sp.invert(sp.expand(d), Phi.as_expr(), q)
    return sp.Poly(sp.expand(sp.expand(n) * dinv), q, domain='QQ').rem(Phi)
def gal(P, g): return sp.Poly(P.as_expr().subs(q, q**g), q, domain='QQ').rem(Phi)
phi = red(q + 1/q); s5 = sp.Poly(sp.expand(2*phi.as_expr() - 1), q, domain='QQ')
qs = {g: sp.exp(sp.I*sp.pi*g/5) for g in (1, 3, 7, 9)}
targets = {"Q_A/m_e (no abs)": (2*q + 1 - q**2)*(q + 1)/(2*q**3), "z_D": q**3/(q**2 + 1), "E0 scale m_e/E0 = q(q-1)": q*(q - 1),
           "[2]_q": q + 1/q, "tr(s0 s1^-1)": q**2/(q**2 + 1)**2}
sqrt5 = sp.sqrt(5)
for name, f in targets.items():
    vals = {g: sp.N(f.subs(q, qs[g]), 40) for g in qs}
    P = red(f)
    o = {g: gal(P, g) for g in (1, 3, 7, 9)}
    e1 = sp.Poly(sp.expand((o[1].as_expr() + o[9].as_expr())/2), q, domain='QQ').rem(Phi)
    e3 = sp.Poly(sp.expand((o[3].as_expr() + o[7].as_expr())/2), q, domain='QQ').rem(Phi)
    r, s_ = sp.symbols('r s_')
    sol = sp.solve(sp.Poly(sp.expand(e1.as_expr() - r - s_*s5.as_expr()), q).all_coeffs(), [r, s_], dict=True)
    # ratio of the two Galois-class real parts (mirror-even): e1/e3
    re1 = sp.re(vals[1]); re3 = sp.re(vals[3])
    ratio = sp.N(re1/re3, 20) if re3 != 0 else None
    print(f"{name}: mirror-even at g=1: {sol}; real parts g=1,3: {sp.N(re1,10)}, {sp.N(re3,10)}; ratio {ratio}; |ratio|-sqrt5 = {sp.N(abs(ratio)-sqrt5,6) if ratio is not None else None}")
print("flag rule: any |ratio-sqrt5| < 2.5e-5 listed above must be read as a selection flag, not a derivation.")
