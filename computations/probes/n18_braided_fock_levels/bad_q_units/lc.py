import sympy as sp, sys
from sympy.polys.matrices import DomainMatrix
q=sp.symbols('q'); K=sp.QQ.frac_field(q); Q=K.gens[0]; b=Q**2
def qp(a,m):
    r=K.one
    for k in range(m): r*=(1-a*b**k)
    return r
def R(n,y,x):
    al=be=ga=de=b**(-n-1)
    return sum((qp(b**(-y),m)*qp(al*be*b**(y+1),m)*qp(b**(-x),m)*qp(ga*de*b**(x+1),m)/(qp(al*b,m)*qp(be*de*b,m)*qp(ga*b,m)*qp(b,m))*b**m for m in range(min(x,y)+1)),K.zero)
for n in map(int,sys.argv[1:]):
    E=[k for k in range(n+1) if k%2==0]; O=[k for k in range(n+1) if k%2]
    M=DomainMatrix([[R(n,j,i) for i in O] for j in E],(len(E),len(O)),K)
    G=M if n%2 else M.transpose()*M
    d=G.det(); num,den=K.to_sympy(d).as_numer_denom()
    P=sp.Poly(num,q)
    c=P.all_coeffs(); nz=[x for x in c if x!=0]
    print(n,'deg',P.degree(),'LC',nz[0],'TC',nz[-1],'content',P.content(),flush=True)
    ev=[e for e in range(-3,4) if e not in (-1,0,1)]
