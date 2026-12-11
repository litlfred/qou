"""Within Koornwinder's (sigma, tau)-spherical Askey-Wilson family (Koelink, math/9407214, Thm 5.1:
(a,b,c,d) = (-q^{s+t+1}, -q^{-s-t+1}, q^{s-t+1}, q^{t-s+1}) in base q^2), find the parameters whose AW(3)
structure constants (Koornwinder, SIGMA 3 (2007) 063, (2.4)) have B = D0 = D1 = 0, the form of the
Bring systole-torus algebra (aw3_check.py). Exact (sympy)."""
import sympy as sp
r, s, t = sp.symbols('r s t', nonzero=True)       # r = Q^{1/2}, s = Q^{sigma/2}, t = Q^{tau/2}; Q = AW base
Q = r**2
a, b, c, d = -r*s*t, -r/(s*t), r*s/t, r*t/s           # Koornwinder (sigma,tau)-spherical AW parameters
e1 = a+b+c+d; e2 = sum(x*y for i,x in enumerate([a,b,c,d]) for y in [a,b,c,d][i+1:])
e3 = a*b*c+a*b*d+a*c*d+b*c*d; e4 = a*b*c*d
Bc = sp.factor(e3 + Q*e1); D0 = sp.factor(e4 + Q*e2 + Q**2); D1 = sp.factor(e1*e4 + Q*e3)
print('e4 =', sp.simplify(e4)); print('B  ~', Bc); print('D0 ~', D0); print('D1 ~', D1)
print('solve B=D0=0 for s,t:', sp.solve([sp.numer(sp.together(Bc)), sp.numer(sp.together(D0))], [s, t], dict=True))
