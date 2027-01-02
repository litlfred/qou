# Exact cumulants of S=sum_i (sigma_i - z) under omega (U_q(sl2) product state), q rational. Fractions only.
import sys
from fractions import Fraction as F

def comb(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    num = 1
    den = 1
    for i in range(1, k + 1):
        num *= n - k + i
        den *= i
    return num // den
q=F(sys.argv[1]) if len(sys.argv)>1 else F(2)
R={ (0,0):[(0,0,q)], (1,1):[(1,1,q)], (0,1):[(0,1,q-1/q),(1,0,F(1))], (1,0):[(0,1,F(1))] }
# R acting: basis pair (a,b) -> list of (a',b',coef) ; Ř|01> = (q-q^-1)|01> + |10>, Ř|10>=|01>
mu=[F(1),q**-2]; trmu=sum(mu)
z=q**3/(q**2+1)
def apply_sigma(vec,i,n):
    out={}
    for b,c in vec.items():
        a1=(b>>i)&1; a2=(b>>(i+1))&1
        for x,y,co in R[(a1,a2)]:
            nb=(b&~(3<<i))|(x<<i)|(y<<(i+1))
            out[nb]=out.get(nb,0)+c*co
    return out
def applyS(vec,n):
    out={}
    for i in range(n-1):
        for b,c in apply_sigma(vec,i,n).items(): out[b]=out.get(b,0)+c
    for b,c in vec.items(): out[b]=out.get(b,0)-(n-1)*z*c
    return out
def moments(n,rmax):
    m=[F(0)]*(rmax+1)
    for b in range(2**n):
        w=F(1)
        for j in range(n): w*=mu[(b>>j)&1]
        w/=trmu**n
        v={b:F(1)}
        for r in range(1,rmax+1):
            v=applyS(v,n); m[r]+=w*v.get(b,0)
    m[0]=F(1); return m
def cumulants(m):
    k=[F(0)]*len(m)
    for r in range(1,len(m)):
        k[r]=m[r]-sum(comb(r-1,j-1)*k[j]*m[r-j] for j in range(1,r))
    return k
rmax=int(sys.argv[2]) if len(sys.argv)>2 else 5
nmax=int(sys.argv[3]) if len(sys.argv)>3 else 9
rows=[]
for n in range(2,nmax+1):
    kk=cumulants(moments(n,rmax)); rows.append((n-1,kk))
    print(n-1,[str(x) for x in kk[1:]],flush=True)
print("first differences in k:")
for r in range(1,rmax+1):
    print(r,[str(rows[i+1][1][r]-rows[i][1][r]) for i in range(len(rows)-1)])
