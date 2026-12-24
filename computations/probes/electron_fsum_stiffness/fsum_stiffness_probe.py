"""G2 qou-2k68: f-sum-rule stiffness L_f = 1/2 tau([X,[H,X]]) on H_3(q), exact (sympy).
Preregistration: PREREGISTRATION.md. No empirical input."""
import sympy as sp
q = sp.symbols('q', positive=True)
I2 = sp.eye(2)
# (2,1) block: basis T1=[[1,2],[3]] (c=0,1,-1), T2=[[1,3],[2]] (c=0,-1,1); JM diagonal.
s1 = sp.diag(q, -1/q)
a, b, c, d = sp.symbols('a b c d')
S2 = sp.Matrix([[a, b], [c, d]])
J2 = s1*s1
eqs = list((S2*J2*S2 - sp.diag(q**-2, q**2))) + [a+d-(q-1/q), a*d-b*c+1]
sol = sp.solve(eqs + [b-1], [a, b, c, d], dict=True)  # gauge b=1
sols = []
for s in sol:
    M = S2.subs(s)
    if sp.simplify(s1*M*s1 - M*s1*M) == sp.zeros(2):
        sols.append(M)
s2 = sp.simplify(sols[0])
# Hecke relation check
assert sp.simplify(s2*s2 - (q-1/q)*s2 - I2) == sp.zeros(2)
y3 = (q**4+1)/(q**2+1)**2
y21 = q**2/(q**2+1)**2
tau = lambda m3, M21: sp.simplify(y3*m3 + y21*M21.trace())
z = tau(q, s1)
assert sp.simplify(z - q**3/(q**2+1)) == 0
e21 = s1*s2*s1
assert sp.simplify(e21.trace()) == 0          # chi_(2,1)(e) = 0
tr_e = tau(q**3, e21)
assert sp.simplify(tr_e - q**3*(q**4+1)/(q**2+1)**2) == 0
# f-sum candidate
X = sp.diag(-1, 1)                            # content of strand 3 on (2,1); scalar 2 on (3)
H = -((q*I2 - s1) + (q*I2 - s2))
C = sp.simplify(X*(H*X - X*H) - (H*X - X*H)*X)   # [X,[H,X]]
Lf_unw = sp.simplify(sp.Rational(1, 2)*tau(0, C))
Lf_e = sp.simplify(sp.Rational(1, 2)*tau(0, e21*C)/tr_e)
L_U1 = 1/(2*q**3*(q-1))
L_U2 = (q**2+1)**2/(2*q**5*(q**4+1))
rows = {'L_f (unweighted)': Lf_unw, 'L_f (electron-weighted)': Lf_e}
print('s2 =', s2)
for k, v in rows.items():
    print(f'{k}: {sp.factor(v)}  at q=1: {sp.simplify(v.subs(q,1))}')
    print(f'   / L_U2 = {sp.factor(sp.simplify(v/L_U2))};  equals L_U2: {sp.simplify(v-L_U2)==0};'
          f' equals L_U1: {sp.simplify(v-L_U1)==0}')
