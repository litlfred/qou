# Exact rank of the lambda=-1 block of the q-Racah recoupling matrix at the 16-digit decimal value of q0
from fractions import Fraction as Fr
import sys
q=Fr('1.109978582751381')
def rank(M):
    M=[r[:] for r in M]; rk=0; cols=len(M[0]) if M else 0
    for c in range(cols):
        p=next((i for i in range(rk,len(M)) if M[i][c]!=0),None)
        if p is None: continue
        M[rk],M[p]=M[p],M[rk]
        for i in range(len(M)):
            if i!=rk and M[i][c]!=0:
                f=M[i][c]/M[rk][c]; M[i]=[a-f*b for a,b in zip(M[i],M[rk])]
        rk+=1
    return rk
def block_full(n):
    b=q*q; lam=-1
    al=be=b**(-lam-1); ga=b**(-n-1); de=b**(n-1-2*lam)
    def qp(a,m):
        r=Fr(1)
        for k in range(m): r*=(1-a*b**k)
        return r
    def R(y,x):
        return sum(qp(b**(-y),m)*qp(al*be*b**(y+1),m)*qp(b**(-x),m)*qp(ga*de*b**(x+1),m)/(qp(al*b,m)*qp(be*de*b,m)*qp(ga*b,m)*qp(b,m))*b**m for m in range(min(x,y)+1))
    E=[k for k in range(n+1) if k%2==0]; O=[k for k in range(n+1) if k%2]
    return rank([[R(j,i) for i in O] for j in E])==len(O)
N=int(sys.argv[1]) if len(sys.argv)>1 else 23
for n in range(1,N+1): print(n,'full column rank' if block_full(n) else 'RANK DEFICIENT',flush=True)
