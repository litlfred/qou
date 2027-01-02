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
import os; HERE=os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0,os.path.join(HERE,'..')); sys.argv=[sys.argv[0]]
import even_associator as E
d8=json.load(open(os.path.join(HERE,'..','even_natural_associator_deg8.json')))
r=json.load(open('psi10_natural.json'))
psi={}
def lie(ws,c):
    w=tuple(0 if ch=='X' else 1 for ch in ws)
    for ww,v in E.lyndon_bracket(w).items(): psi[ww]=psi.get(ww,0)+c*v
for n,m in d8['psi_lyndon_coeffs'].items():
    for w,c in m.items():
        if Fr(c): lie(w,Fr(c))
for w,c in zip(r['words'],r['coeffs']):
    if Fr(c): lie(w,Fr(c))
phi=E.fa_exp({w:c for w,c in psi.items() if c},10)
P10={w:c for w,c in phi.items() if len(w)==10}
den=lcm(*[c.denominator for c in P10.values()])
out={'common_denominator':den,'integer_numerators':{''.join('XY'[i] for i in w):int(c*den) for w,c in sorted(P10.items())},
     'psi10_lyndon_coeffs':dict(zip(r['words'],r['coeffs'])),'t_natural':r['t'],'null_vector_lyndon':r['null'],'particular_lyndon':r['part']}
json.dump(out,open(os.path.join(HERE,'..','even_natural_associator_deg10.json'),'w'),indent=1)
print(den,len(P10))
