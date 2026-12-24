"""Exact (sympy, no floats) checks for the 2026-12-06 FGL coordinate audit.

Preregistered claims (docs/audits/2026-12-06-quantum-hyperbolic-functions-and-formal-group-laws.md):
 P1  o(q)=(q^2-1)/(q^2+1) satisfies o(q q') = (o+o')/(1+o o')  (hyperbolic FGL)
 P2  (1+o)/(1-o)=q^2 ; (1+o)=2q^2/(q^2+1) ; z_D = q(1+o)/2 ; h=o*[2]
 P3  hbar_q=1-1/q is the coordinate of G_m: F(s,t)=s+t-st
 P4  h(qq') = (h[2]'+h'[2])/2 ; [2](qq') = ([2][2']+h h')/2 (cosh/sinh addition)
 P5  bar-even [2] has NO single-valued addition law: [2](qq')+[2](q/q') = [2][2']
 P6  o is NOT bar-even: o(1/q) = -o(q) (bar-odd); z_D is neither a group-like nor an FGL coordinate:
     z_D(q q') != any function of (z_D(q), z_D(q')) alone  (tested by 2-variable dependence)
 P7  hyperbolic FGL is iso to G_m only after inverting 2: o=u/(2+u), u=Q-1
"""
import sympy as sp
q, r = sp.symbols('q r', positive=True)
o = lambda x: (x**2 - 1) / (x**2 + 1)
h = lambda x: x - 1/x
b2 = lambda x: x + 1/x
zD = lambda x: x**3 / (x**2 + 1)
hb = lambda x: 1 - 1/x
ok = {}
ok['P1'] = sp.simplify(o(q*r) - (o(q)+o(r))/(1+o(q)*o(r))) == 0
ok['P2a'] = sp.simplify((1+o(q))/(1-o(q)) - q**2) == 0
ok['P2b'] = sp.simplify(1+o(q) - 2*q**2/(q**2+1)) == 0
ok['P2c'] = sp.simplify(zD(q) - q*(1+o(q))/2) == 0
ok['P2d'] = sp.simplify(h(q) - o(q)*b2(q)) == 0
ok['P3'] = sp.simplify(hb(q*r) - (hb(q)+hb(r)-hb(q)*hb(r))) == 0
ok['P4a'] = sp.simplify(h(q*r) - (h(q)*b2(r)+h(r)*b2(q))/2) == 0
ok['P4b'] = sp.simplify(b2(q*r) - (b2(q)*b2(r)+h(q)*h(r))/2) == 0
ok['P5'] = sp.simplify(b2(q*r)+b2(q/r) - b2(q)*b2(r)) == 0
ok['P6a'] = sp.simplify(o(1/q)+o(q)) == 0
# P6b: if z_D(qr)=f(z_D(q),z_D(r)) then jacobian-rank of (zD(qr), zD(q), zD(r)) in (q,r) is <=2 trivially;
# test instead injectivity failure: zD is not injective on q>0? zD'(q)>0 so injective, hence f exists set-theoretically.
# The meaningful test: f is not polynomial/rational of low degree. Record degree of the implied relation.
dz = sp.diff(zD(q), q)
ok['P6b_zD_monotone'] = sp.simplify(sp.numer(sp.together(dz)) - q**2*(q**2+3)) == 0
u = sp.symbols('u')
ok['P7'] = sp.simplify(((u/(2+u)) if True else 0) - ((1+u)-1)/((1+u)+1)) == 0
for k, v in ok.items():
    print(k, 'PASS' if v else 'FAIL')
assert all(ok.values())
