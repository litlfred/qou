"""A1 symbolic checks: q-GMO (Gavrilik eq.20) with R=[3][4]; real-q content of defining polynomials."""
import sympy as sp
q, x, R, me2 = sp.symbols('q x R m_eta2', real=True)
def qn(n, var=q):  # q-integer as Laurent poly in q
    return sp.simplify(sum(var**(n-1-2*k) for k in range(n)))
def qn_x(n):  # q-integer as polynomial in x=[2]=q+1/q (Chebyshev U_{n-1}(x/2))
    a, b = sp.Integer(1), x
    if n == 1: return a
    for _ in range(n-2): a, b = b, sp.expand(x*b - a)
    return b
print("check [3]=[2]^2-1:", sp.simplify(qn(3) - (qn(2)**2-1)))
# 1. q-GMO eq.20 solved for m_eta8^2/m_pi^2 (m_pi=1), and with R=[3][4]
two, three, four = qn_x(2), qn_x(3), qn_x(4)
sol = sp.solve(sp.Eq(1 + three/(2*two-three)*me2, 2*two/(2*two-three)*R), me2)[0]
print("m_eta8^2/m_pi^2 =", sp.factor(sol))
F1 = sp.expand(sol.subs(R, three*four))
print("with R=[3][4]:", sp.factor(F1))
print("singular coefficient 2[2]-[3]=0 at x =", sp.solve(2*two-three, x), "(|x|<2 -> never for real q>0)")
print("[3]=0 at x =", sp.solve(three, x))
# expansion around q=1: x = 2 + eps, eps=(q-1)^2/q
eps = sp.symbols('eps')
print("F1 series in eps=x-2:", sp.series(F1.subs(x, 2+eps), eps, 0, 3))
print("q=1 GMO baseline (eps=0): (4R-1)/3 ->", sp.simplify(sol.subs(x, 2)))
# 2. defining polynomials: which roots give real q? real q>0,q!=1 <=> x>2 ; real q<0 <=> x<-2 ; |x|<2 <=> |q|=1
polys = {f"[{n}]-[{n-1}] (Alexander T(2,{2*n-1}))": qn_x(n)-qn_x(n-1) for n in range(2, 9)}
polys.update({"[2]-1 (Delta 3_1)": two-1, "[2]^2-3 (A_q factor, 9504233)": two**2-3,
              "[3]^2-5 (A~_q factor)": three**2-5, "[2] (2nd Okubo)": two,
              "2[2]-[3] (eq.20 pole)": 2*two-three, "[4]-[3]-[2]+... none": sp.Integer(1)})
for name, p in polys.items():
    if p == 1: continue
    rts = sp.Poly(p, x).nroots(n=30)
    realx = [r for r in rts if abs(sp.im(r)) < 1e-25]
    big = [r for r in realx if abs(r) > 2]
    print(f"{name:40s} x-roots={[sp.N(r,8) for r in rts]}  real-q roots: {big if big else 'NONE'}")
# 3. Alexander polynomials of torus knots: all roots on unit circle (cyclotomic) -> never real q != +-1
for n in range(2, 9):
    P = sp.expand((qn(n)-qn(n-1))*q**(n-1))
    print(f"q^{n-1}([{n}]-[{n-1}]) =", sp.factor(P), " | cyclotomic roots, |q|=1")
# 4. any real-q condition from the eq.(21) identification? f_K^2/f_pi^2 = [2]/(2(2[2]-[3]))
fk2 = two/(2*(2*two-three))
print("eq.21 f_K^2/f_pi^2 as fn of x:", sp.factor(fk2), "; at x=2:", fk2.subs(x, 2))
print("d/dx at x=2:", sp.diff(fk2, x).subs(x, 2), " -> f_K>f_pi needs x>2 i.e. REAL q")
