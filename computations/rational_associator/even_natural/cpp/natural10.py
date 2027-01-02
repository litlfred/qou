import json,sys
from fractions import Fraction as Fr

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
import os; HERE=os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0,os.path.join(HERE,'..'))
sys.argv=[sys.argv[0]]
import even_associator as E
def b(p,n): return (p*n-(p-1))//(p-1)**2
def primes(m): return [p for p in range(2,m+1) if all(p%q for q in range(2,p))]
def D(n):
    r=1
    for p in primes(n+1): r*=p**b(p,n)
    return r
d8=json.load(open(os.path.join(HERE,'..','even_natural_associator_deg8.json')))
r=json.load(open('psi10_raw.json'))
def lie(wordstr,c,acc):
    w=tuple(0 if ch=='X' else 1 for ch in wordstr)
    for ww,v in E.lyndon_bracket(w).items(): acc[ww]=acc.get(ww,0)+c*v
psi={}
for n,m in d8['psi_lyndon_coeffs'].items():
    for w,c in m.items():
        if Fr(c): lie(w,Fr(c),psi)
psi10p={}; psi10n={}
for w,c,nn in zip(r['words'],r['part'],r['null']):
    if Fr(c): lie(w,Fr(c),psi10p)
    if Fr(nn): lie(w,Fr(nn),psi10n)
phi=E.fa_exp(E.fa_add(psi,psi10p),10)
P10={w:c for w,c in phi.items() if len(w)==10}
N10={w:c for w,c in psi10n.items() if c}
D10=D(10); print('D(10)=',D10)
from sympy import factorint
print(factorint(D10))
words=set(P10)|set(N10)
den0=lcm(*[c.denominator for c in P10.values()]); print('t=0 lcm den',den0,factorint(den0))
def ok(t): return all(((P10.get(w,0)+t*N10.get(w,0))*D10).denominator==1 for w in words)
best=None
for den in range(1,3001):
    sols=[Fr(a,den) for a in range(-2*den,2*den+1) if Fr(a,den).denominator==den and ok(Fr(a,den))]
    if sols: best=min(sols,key=lambda t:(abs(t.numerator),t)); print('den',den,'sols',sols[:6]); break
print('best',best)
if best is not None:
    dd=lcm(*[(P10.get(w,0)+best*N10.get(w,0)).denominator for w in words]); print('lcm at best',dd,factorint(dd),'D/den',D10//dd)
    coeffs=[str(Fr(c)+best*Fr(nn)) for c,nn in zip(r['part'],r['null'])]
    json.dump({'words':r['words'],'coeffs':coeffs,'t':str(best),'null':r['null'],'part':r['part']},open('psi10_natural.json','w'),indent=1)
