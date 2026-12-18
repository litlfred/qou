"""Exact probe for docs/audits/2026-12-07-nu-q-which-half.md (checks P1-P9, preregistered).

sympy only, symbolic, no floats, no measured values.
"""
import sympy as sp

x, t, q, hb, ka, lam = sp.symbols('x t q hbar kappa lambda', positive=True)
a = sp.Function('a', positive=True)(x, t)
S = sp.Function('S', real=True)(x, t)
V = sp.Function('V', real=True)(x, t)
results = {}

def ok(name, cond):
    results[name] = bool(cond)
    print(f"{name}: {'PASS' if cond else 'FAIL'}")

m = hb**2 / (2*ka)
D = hb / (2*m)
u = sp.diff(S, x) / m

# P1: split J hbar psi_t = (-kappa psi_xx + V psi) with psi = a exp(J S/hbar), J = i.
psi = a*sp.exp(sp.I*S/hb)
res = sp.I*hb*sp.diff(psi, t) - (-ka*sp.diff(psi, x, 2) + V*psi)
res = sp.expand(sp.simplify(res*sp.exp(-sp.I*S/hb)/a))
# sympy's re/im do not resolve on undefined Functions; split by the coefficient of I instead.
re_part = res.subs(sp.I, 0)
im_part = sp.expand((res - re_part)/sp.I)
hj = sp.diff(S, t) + ka/hb**2*sp.diff(S, x)**2 + V - ka*sp.diff(a, x, 2)/a
cont = sp.diff(a**2, t) + sp.diff(a**2*u, x)
ok("P1 real part = -(HJ)", sp.simplify(re_part + hj) == 0)
ok("P1 imag part ∝ continuity", sp.simplify(im_part*2*a**2/hb + cont) == 0
   or sp.simplify(im_part*2*a**2/hb - cont) == 0)

# P2: velocity equation from d/dx (HJ)/m with u = S'/m.
Q = -ka*sp.diff(a, x, 2)/a
vel = sp.diff(u, t) + u*sp.diff(u, x) + sp.diff(V + Q, x)/m
ok("P2 velocity eq = (HJ)'/m", sp.simplify(vel - sp.diff(hj, x)/m) == 0)
c_v = ka/m
ok("P2 c_v = 2 D^2", sp.simplify(c_v - 2*D**2) == 0)

# P3
ok("P3 D m / hbar = 1/2", sp.simplify(D*m/hb - sp.Rational(1, 2)) == 0)
ok("P3 D = kappa/hbar", sp.simplify(D - ka/hb) == 0)

# P4 corpus values, hbar_q = 1 - 1/q
hq = 1 - 1/q
Di = (ka/hb).subs({ka: hq/2, hb: hq})
Dii = (hb/(2*sp.Integer(1))).subs(hb, hq)           # m = 1 at hbar = hbar_q
# (iii): J hq d/ds = J hq (dt/ds) d/dt = J d/dt when t = s/hq, so effective hbar = 1
Diii = (ka/hb).subs({ka: hq/2, hb: 1})
print("P4 values:", sp.simplify(Di), sp.simplify(Dii), sp.simplify(Diii))
ok("P4 (i) = 1/2", sp.simplify(Di - sp.Rational(1, 2)) == 0)
ok("P4 (ii) = hbar_q/2", sp.simplify(Dii - hq/2) == 0)
ok("P4 (iii) = hbar_q/2", sp.simplify(Diii - hq/2) == 0)

# P5: t -> lam t. psi(x, t) = phi(x, lam t) turns hbar d/dt into (lam hbar) d/dt', so hbar' = lam hbar.
D5 = (ka/hb).subs(hb, lam*hb)
m5 = (hb**2/(2*ka)).subs(hb, lam*hb)
ok("P5 D -> D/lam", sp.simplify(D5 - D/lam) == 0)
ok("P5 D m/hbar invariant", sp.simplify(D5*m5/(lam*hb) - sp.Rational(1, 2)) == 0)

# P6 spin lift quadratic of #13051 section 9
A, B, G, M = sp.symbols('a b g m')
lift_eq = A*(1-q**2)*(1+q**2)**2*M**2 - (1+q**2)*(A+B+G*q**2*(1-q**2))*M + G*q**2
mplus = 1/(1+q**2)
ok("P6 m+ root at q^4 g = q^2 a + b",
   sp.simplify(lift_eq.subs(G, (q**2*A+B)/q**4).subs(M, mplus)) == 0)

# P7 identifications
q2 = q + 1/q
p_minus = 1/(q**2+1)
g_R1 = (1/q)/q2
p, r = sp.Integer(1), q**-2
ok("P7 m+ = q^-1/[2]_q", sp.simplify(mplus - g_R1) == 0)
ok("P7 m+ = Hecke coin p-", sp.simplify(mplus - p_minus) == 0)
ok("P7 m- = q^2/(1+q^2) = p/(p+r)", sp.simplify(q**2/(1+q**2) - p/(p+r)) == 0)
ok("P7 m+ = r/(p+r)", sp.simplify(mplus - r/(p+r)) == 0)

# P8
diff8 = sp.factor(sp.simplify(hq*mplus - hq/2))
print("P8 hbar_q m+ - hbar_q/2 =", diff8)
ok("P8 differs (expected FAIL of equality, so PASS = not equal)", diff8 != 0)
eps = sp.symbols('epsilon')
print("P8 series in eps = q-1:", sp.series(diff8.subs(q, 1+eps), eps, 0, 4))

# P9 one walker, right rate p, left rate r
P_, R_ = sp.symbols('p r', positive=True)
rho = sp.Function('rho')
y = sp.symbols('y', integer=True)
master = P_*rho(y-1) + R_*rho(y+1) - (P_+R_)*rho(y)
s_ = (P_+R_)/2; a_ = (P_-R_)/2
lap = rho(y+1) - 2*rho(y) + rho(y-1)
drift = -(rho(y+1) - rho(y-1))
ok("P9 master = s*lap + a*drift, s=(p+r)/2", sp.expand(master - (s_*lap + a_*drift)) == 0)

print("ALL:", results)
