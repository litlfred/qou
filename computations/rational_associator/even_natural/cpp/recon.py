import sys,glob
from fractions import Fraction as Fr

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

def _int_gcd(a: int, b: int) -> int:
    a, b = abs(a), abs(b)
    while b:
        a, b = b, a % b
    return a


def lcm(*args: int) -> int:
    out = 1
    for a in args:
        a = abs(a)
        if a == 0:
            return 0
        out = out // _int_gcd(out, a) * a
    return out
files=sys.argv[1:]
data=[]
for f in files:
    L=open(f).read().split('\n')
    p=int(f.split('sol10_')[1].split('.')[0]) if 'p1' not in f else 2305843009213693951
    part=[int(x) for x in L[1].split()[1:]]
    nulls=[[int(x) for x in l.split()[1:]] for l in L if l.startswith('NULL')]
    words=[l for l in L if l.startswith('WORDS')][0].split()[1:]
    data.append((p,part,nulls,words))
def crt(rs,ps):
    M=1
    for p in ps: M*=p
    x=0
    for r,p in zip(rs,ps):
        m=M//p; x+=r*m*pow(m,-1,p)
    return x%M,M
def ratrec(a,M):
    # find n/d with |n|,d < sqrt(M/2)
    B=isqrt(M//2)
    r0,r1=M,a; s0,s1=0,1
    while r1>B:
        q=r0//r1; r0,r1=r1,r0-q*r1; s0,s1=s1,s0-q*s1
    if s1==0 or abs(s1)>B: return None
    return Fr(r1,s1)
def recon(vecs_and_ps):
    ps=[p for p,_ in vecs_and_ps]
    n=len(vecs_and_ps[0][1]); out=[]
    for j in range(n):
        a,M=crt([v[j] for _,v in vecs_and_ps],ps); out.append(ratrec(a,M))
    return out
use=data[:3]; test=data[3]
part=recon([(p,pt) for p,pt,_,_ in use]); null=recon([(p,nl[0]) for p,_,nl,_ in use])
ok=all(x is not None for x in part+null)
def red(x,p): return x.numerator*pow(x.denominator,-1,p)%p
ok2=all(red(x,test[0])==y for x,y in zip(part,test[1])) and all(red(x,test[0])==y for x,y in zip(null,test[2][0]))
print('reconstructed',ok,'consistent with 4th prime',ok2)
import json
json.dump({'words':data[0][3],'part':[str(x) for x in part],'null':[str(x) for x in null]},open('psi10_raw.json','w'),indent=1)
print('part lcm den',lcm(*[x.denominator for x in part]),'null lcm den',lcm(*[x.denominator for x in null]))
