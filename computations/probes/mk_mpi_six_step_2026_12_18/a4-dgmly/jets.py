import sympy as sp
q,e=sp.symbols('q e'); x=(2*q-1)/q
F=1+sp.log(x)
P=[('P11',(2*q-1)/q**2,1/q),('P12',(2*q-1)/q**3,q**-2),('P13',2*q-1,q),('P14',(2*q-1)**2/q**3,1/q)]
print('F  :',sp.series(F.subs(q,1+e),e,0,4))
for nm,XA,XV in P:
    D=sp.Rational(3,4)*XA*XV/(XA-XV)*sp.log(XA/XV)
    print(nm,':',sp.series(D.subs(q,1+e),e,0,3))
