import sympy as sp
from sympy.physics.quantum import TensorProduct as TP
a,b,m=sp.symbols('a b m',positive=True)
I2=sp.eye(2); Z=sp.zeros(2)
s=[sp.Matrix([[0,1],[1,0]]),sp.Matrix([[0,-sp.I],[sp.I,0]]),sp.Matrix([[1,0],[0,-1]])]
beta=sp.diag(1,1,-1,-1)
alpha=[sp.Matrix(sp.BlockMatrix([[Z,si],[si,Z]])) for si in s]
# operators on functions: represent via symbolic commutators acting on test function f(x,y,z)
x,y,z=sp.symbols('x y z',real=True)
f=sp.Function('f')(x,y,z)
X=[x,y,z]
def p(k,F): return -sp.I*sp.diff(F,X[k])   # hbar=1
def D(psi):
    out=sp.zeros(4,1)
    for k in range(3):
        out+=alpha[k]*(a*p(k,psi)) if False else alpha[k]*(psi.applyfunc(lambda e:a*p(k,e)) - sp.I*b*m*X[k]*(beta*psi))
    return out+m*beta*psi
psi=sp.Matrix(sp.symbols('f0:4',cls=sp.Function)).applyfunc(lambda F:F(x,y,z))
D2=D(D(psi))
# nonrelativistic split: compare with prediction a^2 p^2 + b^2 m^2 r^2 + m^2 - a b m beta (3 + 2 sigma.L)
Sig=[sp.diag(si,si) if False else sp.Matrix(sp.BlockMatrix([[si,Z],[Z,si]])) for si in s]
def L(k,F):
    i,j=[(1,2),(2,0),(0,1)][k]
    return -sp.I*(X[i]*sp.diff(F,X[j])-X[j]*sp.diff(F,X[i]))
pred=sp.zeros(4,1)
r2=x**2+y**2+z**2
for i in range(4):
    e=psi[i]
    pred[i]=-a**2*sum(sp.diff(e,v,2) for v in X)+b**2*m**2*r2*e+m**2*e
sl=sp.zeros(4,1)
for k in range(3):
    Lpsi=psi.applyfunc(lambda e:L(k,e))
    sl+=Sig[k]*Lpsi
pred-= a*b*m*beta*(3*psi+2*sl)
diff=(D2-pred).applyfunc(sp.simplify)
print(diff.T)
