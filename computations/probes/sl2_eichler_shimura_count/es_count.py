# H^1(PSL2(Z), V_{k-2}) via Mayer-Vietoris for Z/2 * Z/3: dim = dim V - dim V^S - dim V^U + dim V^G
from fractions import Fraction as F
from math import comb
def act(M,n):
    # action on homogeneous polys of degree n in X,Y: (P|g)(X,Y)=P(aX+bY,cX+dY)
    a,b,c,d=M
    cols=[]
    for i in range(n+1):  # basis X^i Y^(n-i)
        # (aX+bY)^i (cX+dY)^(n-i)
        p=[0]*(n+1)
        for r in range(i+1):
            for s in range(n-i+1):
                p[r+s]+=comb(i,r)*a**r*b**(i-r)*comb(n-i,s)*c**s*d**(n-i-s)
        cols.append(p)
    return [[cols[j][i] for j in range(n+1)] for i in range(n+1)]
def rank(A):
    A=[[F(x) for x in r] for r in A]; r=0
    for c in range(len(A[0])):
        piv=next((i for i in range(r,len(A)) if A[i][c]!=0),None)
        if piv is None: continue
        A[r],A[piv]=A[piv],A[r]
        for i in range(len(A)):
            if i!=r and A[i][c]!=0:
                f=A[i][c]/A[r][c]; A[i]=[x-f*y for x,y in zip(A[i],A[r])]
        r+=1
    return r
def fixdim(Ms,n):
    rows=[]
    for M in Ms:
        A=act(M,n)
        rows+= [[A[i][j]-(1 if i==j else 0) for j in range(n+1)] for i in range(n+1)]
    return n+1-rank(rows)
S=(0,-1,1,0); U=(0,-1,1,1)  # U = ST has order 6 in SL2, 3 in PSL2
def dimS(k):
    if k%2 or k<12: return 0 if k!=12 else 1
    return k//12-1 if k%12==2 else k//12
for k in range(4,40,2):
    n=k-2
    h1=(n+1)-fixdim([S],n)-fixdim([U],n)+fixdim([S,U],n)
    print(k,h1,2*dimS(k)+1)
