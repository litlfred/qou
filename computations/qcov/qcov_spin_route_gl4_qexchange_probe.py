"""qou-qcov spin route, stage 3: q-deformed spin exchange (preregistered in the qou-qcov audit).

gl4 Hecke braiding; the spin swap of stage 2 is replaced by q^{-1} times the U_q(gl2) Hecke exchange on the
spin factors (pair (1,3) by conjugation, inverse via the Hecke relation). Exact Fractions at rational q,
exact Fractions at the proton pin (read from its 50-digit string), square root by integer isqrt. No witness; no measured input.
"""
import itertools
from fractions import Fraction as Fr
def build(q, mk, one, zero):
    h=q-one/q
    def R(n):
        M=[[zero]*(n*n) for _ in range(n*n)]
        for a in range(n):
            for b in range(n):
                i=a*n+b
                if a==b: M[i][i]=q
                elif a<b: M[b*n+a][i]=one
                else: M[b*n+a][i]=one; M[i][i]=h
        return M
    return h,R(4),R(2)
def matmul(A,B,zero):
    n=len(A);m=len(B[0]);k=len(B)
    return [[sum((A[i][t]*B[t][j] for t in range(k)),zero) for j in range(m)] for i in range(n)]
def run(q,one,zero,nu):
    h,R4,R2=build(q,None,one,zero)
    words=[w for w in itertools.product(range(4),repeat=3) if sum(1 for x in w if x<2)==nu and sum(1 for x in w if x%2==0)==2]
    n=len(words); pos={w:i for i,w in enumerate(words)}
    def op(k,mode):
        M=[[zero]*n for _ in range(n)]
        for w in words:
            c=pos[w]
            if mode=='full':
                a,b=w[k],w[k+1]; vin=a*4+b; Rm,base=R4,4
            else:
                a,b=w[k]%2,w[k+1]%2; vin=a*2+b; Rm,base=R2,2
            for vout in range(base*base):
                x=Rm[vout][vin]
                if x==zero: continue
                a2,b2=divmod(vout,base); w2=list(w)
                if mode=='full': w2[k],w2[k+1]=a2,b2
                else: w2[k]=(w[k]//2)*2+a2; w2[k+1]=(w[k+1]//2)*2+b2
                M[pos[tuple(w2)]][c]+=x
        return M
    I=[[one if i==j else zero for j in range(n)] for i in range(n)]
    s1,s2=op(0,'full'),op(1,'full')
    T=[I,s1,s2,matmul(s1,s2,zero),matmul(s2,s1,zero),matmul(matmul(s1,s2,zero),s1,zero)]; L=[0,1,1,2,2,3]
    Z=sum((q**(2*l) for l in L),zero)
    e=[[sum((q**l*Tm[i][j] for l,Tm in zip(L,T)),zero)/Z for j in range(n)] for i in range(n)]
    a0,a1=op(0,'spin'),op(1,'spin')
    a1inv=[[a1[i][j]-h*I[i][j] for j in range(n)] for i in range(n)]
    Qf=[Fr(2,3),Fr(-1,3)]
    X={(0,1):a0,(1,2):a1,(0,2):matmul(matmul(a1,a0,zero),a1inv,zero)}
    H=[[zero]*n for _ in range(n)]
    for (i,j),Xm in X.items():
        for r in range(n):
            for c in range(n):
                qq=Qf[words[r][i]//2]*Qf[words[r][j]//2]
                H[r][c]+=qq*(2*Xm[r][c]/q-I[r][c])
    C=matmul(matmul(e,H,zero),e,zero)
    # on image of e (rank 2): trace and trace of square give eigenvalues
    tr=sum((C[i][i] for i in range(n)),zero); C2=matmul(C,C,zero); tr2=sum((C2[i][i] for i in range(n)),zero)
    return tr,(tr*tr-tr2)/2
for q in [Fr(1),Fr(2),Fr(3,2)]:
    for nu,l in [(2,'p'),(1,'n')]:
        t,d=run(q,Fr(1),Fr(0),nu); print('q=',q,l,'trace',t,'det',d)
# q0: the proton pin read as an exact rational from its decimal string; then exact Fractions,
# with the square root taken by integer isqrt at 30 digits (display only).

def isqrt(n: int) -> int:
    if n < 0:
        raise ValueError("isqrt() argument must be nonnegative")
    if n < 2:
        return n
    x = 1 << ((n.bit_length() + 1) >> 1)
    while True:
        y = (x + n // x) >> 1
        if y >= x:
            return x
        x = y
from qou_substrate.constants import Q_50_DIGIT_STR
q0=Fr(Q_50_DIGIT_STR)
def dec(x, d=30):
    n=abs(x.numerator)*10**d//x.denominator
    return ('-' if x<0 else '')+str(n//10**d)+'.'+str(n%10**d).zfill(d)
def sqrtfr(x, d=30):
    return Fr(isqrt(x.numerator*10**(2*d)//x.denominator), 10**d)
res={}
for nu,l in [(2,'p'),(1,'n')]:
    t,d=run(q0,Fr(1),Fr(0),nu); s_=sqrtfr(t*t-4*d); res[l]=((t-s_)/2,(t+s_)/2)
    print('q0',l,str(dec(res[l][0],12)), str(dec(res[l][1],12)))
print('q0 n-p (J=1/2 branch):', str(dec(res['n'][1]-res['p'][1],12)))
