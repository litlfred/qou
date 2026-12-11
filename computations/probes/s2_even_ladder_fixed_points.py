"""S2 (2026-12-04): fixed points of cyclic subgroups of S5 on Bring's surface (signature (0;2,4,5)).

Exact (Fraction) Macbeath count: fix(g) = sum over branch generators c_i of order m_i and
j in 1..m_i-1 with c_i^j conjugate to g of |C(g)|/m_i. Checks Lefschetz (quotient chi 2) and
prints fix(g^j) for g of order 2, 4, 6. Used by
QOU/BringsSurface/EvenLadderMonodromyFixedPoints.lean (cited data). No measured values.
"""
import itertools
from sympy.combinatorics import Permutation
from fractions import Fraction as Fr
G=[Permutation(list(p)) for p in itertools.permutations(range(5))]
I=Permutation(list(range(5)))
def order(p): return p.order()
def conj(a,b): return any(c*a*c**-1==b for c in G)
# find (2,4,5) generating triple x*y*z=1
for x in G:
  if order(x)!=2: continue
  for y in G:
    if order(y)!=4: continue
    z=(x*y)**-1
    if order(z)!=5: continue
    break
  else: continue
  break
gens=[(x,2),(y,4),(z,5)]
def cent(g): return sum(1 for c in G if c*g==g*c)
def fix(g):
  if g==I: return None
  tot=Fr(0)
  for c,m in gens:
    for j in range(1,m):
      if conj(c**j,g): tot+=Fr(cent(g),m)
  return tot
# sanity: Lefschetz for whole G
chiQ=Fr(-6+sum(fix(g) for g in G if g!=I),120); print('quotient chi of S5 action',chiQ)
reps={2:Permutation([1,0,2,3,4]),4:Permutation([1,2,3,0,4]),6:Permutation([1,0,3,4,2])}
for n,g in reps.items():
  fx=[fix(g**j) for j in range(1,n)]
  print(n,'cycle',g.cyclic_form,'fix(g^j)',[int(f) for f in fx],'quotient chi',Fr(-6+sum(fx),n))
