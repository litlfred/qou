"""G2 qou-2k68 third check: the electron-weighted functional tau(e.)/tau(e) is not positive
(its spreads come out negative), so use the positive GNS vector state
omega(F) = tau(e^* F e)/tau(e^* e) in the orthogonal seminormal form (sigma_i symmetric).
Compute the f-sum stiffness 1/2 omega([X,[H,X]]) and the spread Var_omega(X). Exact (sympy)."""
import sympy as sp
q = sp.symbols('q', positive=True)
I2 = sp.eye(2)
s1 = sp.diag(q, -1/q)
b, c = 1, (q**4+q**2+1)/(q**2+1)**2
r = sp.sqrt(b/c)
D = sp.diag(1, r)
s2 = sp.simplify(D*sp.Matrix([[-1/(q**3+q), 1], [c, q**3/(q**2+1)]])*D.inv())
assert sp.simplify(s2 - s2.T) == sp.zeros(2)
assert sp.simplify(s1*s2*s1 - s2*s1*s2) == sp.zeros(2)
e = s1*s2*s1
y3, y21 = (q**4+1)/(q**2+1)**2, q**2/(q**2+1)**2
def omega(f3, F):
    num = y3*q**6*f3 + y21*(e.T*F*e).trace()
    den = y3*q**6 + y21*(e.T*e).trace()
    return sp.simplify(num/den)
X = sp.diag(-1, 1)
H = -((q*I2 - s1) + (q*I2 - s2))
Cm = X*(H*X - X*H) - (H*X - X*H)*X
Lf = sp.factor(sp.simplify(omega(0, Cm)/2))
m1 = omega(2, X); m2 = omega(4, X*X)
var = sp.factor(sp.simplify(m2 - m1**2))
L_U2 = (q**2+1)**2/(2*q**5*(q**4+1)); L_U1 = 1/(2*q**3*(q-1))
print('L_f(GNS) =', Lf, ' at q=1:', sp.simplify(Lf.subs(q, 1)))
print('   equals L_U2:', sp.simplify(Lf-L_U2) == 0, ' equals L_U1:', sp.simplify(Lf-L_U1) == 0)
print('Var_omega(c3) =', var, ' at q=1:', sp.simplify(var.subs(q, 1)))
print('   1/(2 Var) equals L_U2:', sp.simplify(1/(2*var)-L_U2) == 0)
print('   Var * L_f at q=1:', sp.simplify((var*Lf).subs(q, 1)))
