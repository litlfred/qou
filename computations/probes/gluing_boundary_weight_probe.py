# Exact (sympy) check: the gluing law det(L - tM) = det(int1)det(int2)det(Lam1+Lam2 - tM_B)
# holds for ANY positive diagonal boundary metric M_B, so the law does not fix it
# (N15 trace-layer question). Two triangle cells glued at one vertex p.
import sympy as sp
t,m=sp.symbols('t m')  # m: boundary weight (1 classical; other values = another layer)
a1,b1,c1,a2,b2,c2=sp.symbols('a1 b1 c1 a2 b2 c2',positive=True)
def lap(a,b,c):  # triangle edges 01:a 02:b 12:c ; vertex 0 = p
    return sp.Matrix([[a+b,-a,-b],[-a,a+c,-c],[-b,-c,b+c]])
L1,L2=lap(a1,b1,c1),lap(a2,b2,c2)
# glued: vertices p,1,2,1',2'
L=sp.zeros(5,5)
for (L_,idx) in ((L1,[0,1,2]),(L2,[0,3,4])):
    for i in range(3):
        for j in range(3): L[idx[i],idx[j]]+=L_[i,j]
M=sp.eye(5); M[0,0]=m
lhs=(L-t*M).det()
def resp(L_):
    I=L_[1:,1:]-t*sp.eye(2); B=L_[0,1:]
    return (L_[0,0]-(B*I.inv()*B.T)[0,0]), I.det()
l1,d1=resp(L1); l2,d2=resp(L2)
rhs=d1*d2*(l1+l2-t*m)
print(sp.simplify(lhs-rhs)==0)
