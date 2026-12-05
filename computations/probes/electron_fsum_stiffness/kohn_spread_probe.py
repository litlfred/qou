"""G2 qou-2k68 second pass: Kohn/Resta localisation spread of the strand-3 content in the
electron-weighted convention-D state. Exact (sympy). Preregistered in PREREGISTRATION.md §2nd pass."""
import sympy as sp
q = sp.symbols('q', positive=True)
s1 = sp.diag(q, -1/q)
s2 = sp.Matrix([[-1/(q**3+q), 1], [(q**4+q**2+1)/(q**2+1)**2, q**3/(q**2+1)]])
e21 = s1*s2*s1
y3, y21 = (q**4+1)/(q**2+1)**2, q**2/(q**2+1)**2
def st(f3, F21):  # electron-weighted state
    num = y3*q**3*f3 + y21*(e21*F21).trace()
    den = y3*q**3
    return sp.simplify(num/den)
X21 = sp.diag(-1, 1)
for name, (x3, X) in {'content c3': (2, X21), 'J3 = q^(2c3)': (q**4, sp.diag(q**-2, q**2))}.items():
    m1 = st(x3, X); m2 = st(x3**2, X*X)
    var = sp.factor(sp.simplify(m2 - m1**2))
    print(f'{name}: <X> = {sp.factor(m1)}, Var = {var}')
L_U2 = (q**2+1)**2/(2*q**5*(q**4+1))
print('L_U2 =', L_U2)
