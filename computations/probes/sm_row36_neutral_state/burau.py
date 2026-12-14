import sympy as sp
t=sp.symbols('t')
s1=sp.Matrix([[-t,1],[0,1]]); s2=sp.Matrix([[1,0],[t,-t]])
assert sp.simplify(s1*s2*s1-s2*s1*s2)==sp.zeros(2)
V=s1*s2.inv()
for k in (1,3,6):
    M=sp.simplify(V**k)
    print(k, [sp.factor(e) for e in M])
    print('  minus I:',[sp.factor(e) for e in (M-sp.eye(2))])
