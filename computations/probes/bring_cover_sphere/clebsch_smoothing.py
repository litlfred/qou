# X = {sum x = sum x^3 = 0, sum x^2 = 1} in C^5 : smoothness and Euler characteristics, exact
import itertools, sympy as sp
# singular points of (1),(2 x),(3 x^2): x has at most two values a (k times), b (5-k times)
a,b=sp.symbols('a b')
for e in (0,1):
  for k in range(1,5):
    s=sp.solve([k*a+(5-k)*b,k*a**3+(5-k)*b**3,k*a**2+(5-k)*b**2-e],[a,b],dict=True)
    print('eps',e,'k',k,s)
chi_cubic=9; chi_bring=2-2*4
print('chi(X)=',2*(chi_cubic-chi_bring),' real Clebsch chi = 1-2*3 =',1-6,'-> double cover chi',2*(1-6),'genus',(2+10)//2)
# Lefschetz check of S5 on X real surface: Morse count of cubic on S^3 not needed
# numerically check Euler char of real surface via Gauss-Bonnet-free triangulation count on S^3 grid sign changes
import numpy as np
from itertools import product
# orthonormal basis of sum=0
B=np.linalg.svd(np.ones((1,5)))[2][1:].T
N=24
# boundary of 4-cube grid, projected; count chi of {f<0} region by simplicial (Freudenthal) triangulation; closed surface chi = chi(bd)
h=np.linspace(-1,1,N+1)+0.0
def f(v): y=B@(np.array(v,float)/np.linalg.norm(v)); return (y**3).sum()
R=np.array([[ .93,.21,-.13,.17],[-.2,.95,.11,-.08],[.1,-.13,.97,.05],[-.15,.1,-.03,.96]])
vals={}
simp=[set(),set(),set(),set()]
pts={}
def key(p): return tuple(p)
perms=list(itertools.permutations(range(3)))
verts={}
for ax in range(4):
  oth=[i for i in range(4) if i!=ax]
  for s in (0,N):
    for c in product(range(N),repeat=3):
      for pm in perms:
        cur=list(c); chain=[]
        def full(cc):
          p=[0]*4; p[ax]=s
          for i,o in enumerate(oth): p[o]=cc[i]
          return tuple(p)
        chain.append(full(cur))
        for i in pm: cur[i]+=1; chain.append(full(cur))
        chain=tuple(sorted(chain))
        simp[3].add(chain)
def F(p):
  if p not in vals:
    v=R@np.array([2*x/N-1 for x in p]); vals[p]=f(v)>0
  return vals[p]
tri=set();ed=set()
for t in simp[3]:
  for i in range(4): tri.add(t[:i]+t[i+1:])
for t in tri:
  for i in range(3): ed.add(t[:i]+t[i+1:])
mix=lambda S:sum(1 for t in S if len({F(p) for p in t})==2)
print('numeric chi of real surface',mix(ed)-mix(tri)+mix(simp[3]))
