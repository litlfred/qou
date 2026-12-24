"""Exact check: joint SU(2)xBring structure and what a generation label could be.
Std rep V of S5 (dim 4) = perm rep minus trivial. Lambda^2 V = (3,1,1), dim 6.
Restrict to A5; decompose against the A5 character table (exact, sympy sqrt5).
Then restrict the two triplets to Z3 and to V4. No empirical input."""
import itertools
from fractions import Fraction as Rational
# Q(sqrt5) numbers as (a,b) = a + b*sqrt5, exact
class Q5:
    def __init__(s,a,b=0): s.a=Rational(a); s.b=Rational(b)
    def __add__(s,o): o=o if isinstance(o,Q5) else Q5(o); return Q5(s.a+o.a,s.b+o.b)
    __radd__=__add__
    def __mul__(s,o):
        o=o if isinstance(o,Q5) else Q5(o); return Q5(s.a*o.a+5*s.b*o.b,s.a*o.b+s.b*o.a)
    __rmul__=__mul__
    def __repr__(s): return f'{s.a}' if s.b==0 else f'({s.a}+{s.b}*sqrt5)'

S5=list(itertools.permutations(range(5)))
def sign(p):
    s=1
    for i in range(5):
        for j in range(i+1,5):
            if p[i]>p[j]: s=-s
    return s
def comp(p,q): return tuple(p[q[i]] for i in range(5))
def cyc(p):
    seen=set();t=[]
    for i in range(5):
        if i in seen: continue
        l=0;j=i
        while j not in seen: seen.add(j);j=p[j];l+=1
        t.append(l)
    return tuple(sorted(t,reverse=True))
def fix(p): return sum(1 for i in range(5) if p[i]==i)
def chiV(p): return fix(p)-1
def chiL2(p):
    p2=comp(p,p); return Rational(chiV(p)**2-chiV(p2),2)
A5=[p for p in S5 if sign(p)==1]
phi=Q5(Rational(1,2),Rational(1,2)); phib=Q5(Rational(1,2),Rational(-1,2))
# A5 classes: e, (12)(34), (123), (12345), (13524)
# 5-cycles split in two classes; separate by p ~ conj class in A5: use p^2 relation to a fixed rep
rep5=(1,2,3,4,0)
def conj(g,x):
    gi=tuple(sorted(range(5),key=lambda i:g[i])); return comp(comp(g,x),gi)
cls5a={conj(g,rep5) for g in A5}
def cl(p):
    t=cyc(p)
    if t==(1,1,1,1,1): return 'e'
    if t==(2,2,1): return '2'
    if t==(3,1,1): return '3'
    return '5a' if p in cls5a else '5b'
tab={'1':{'e':1,'2':1,'3':1,'5a':1,'5b':1},
 '3':{'e':3,'2':-1,'3':0,'5a':phi,'5b':phib},
 "3'":{'e':3,'2':-1,'3':0,'5a':phib,'5b':phi},
 '4':{'e':4,'2':0,'3':1,'5a':-1,'5b':-1},
 '5':{'e':5,'2':1,'3':-1,'5a':0,'5b':0}}
def decomp(chi):
    out={}
    for n,c in tab.items():
        s=Q5(0)
        for p in A5: s=s+chi(p)*(c[cl(p)] if isinstance(c[cl(p)],Q5) else Q5(c[cl(p)]))
        out[n]=s*Rational(1,60)
    return out
print('V|A5 =',decomp(chiV))
print('Lambda2 V|A5 =',decomp(chiL2))
# Z3 in the triplet: eigenvalue multiset of order-3 element = chi(g),chi(g^2)=0,0 -> regular rep of Z3
print('chi_3(g)=0 for g of order 3 => eigenvalues {1,w,w^2} (regular rep of Z3): trace 0, det 1 in SO(3)')
# V4 in the triplet: element of order 2 has chi=-1 => eigenvalues (1,-1,-1); V4 gives 3 distinct nontrivial characters
print('chi_3((12)(34)) = -1 => V4 acts on 3 by the three distinct nontrivial characters')
# normaliser of Z3 in A5 and its action on Z3-characters
z=(1,2,0,3,4); N=[g for g in A5 if conj(g,z) in (z,comp(z,z))]
print('|N_A5(Z3)|=',len(N),' elements inverting z:',sum(1 for g in N if conj(g,z)==comp(z,z)))
# odd elements swap the two triplets
odd=[p for p in S5 if sign(p)==-1]
print('odd elements: chi_{(3,1,1)}(5-cycle-class swap) ->', 'chi(5-cycle)=',chiL2(rep5),' (=1, equal on both classes; sum T1+T2 invariant)')
