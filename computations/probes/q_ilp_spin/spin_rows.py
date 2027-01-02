# exact rationals: the present rows (isospin, colour) plus spin rows with the inverse crossing, for two nucleon cores
import os, sys, itertools, collections
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'q_ilp_exchange'))
from inserted_crossings import *
mir=lambda p: tuple(tuple((i,-e) for i,e in s) for s in p)
W={'apart':list(words(0)),'two crossings':[p for p in words(2) if ctype(perm(sum(p,())))==(2,2)],
   'four crossings':[(((2,a),(1,b),(3,c),(2,d)),tuple((A*2)[ra:ra+6]),tuple((B*2)[rb:rb+6]))
      for a,b,c,d in itertools.product((1,-1),repeat=4) for ra in (0,1) for rb in (0,1)]}
for x in (101,111,116,118,120,128,138):
    R=Rep(fmpq(x,100)); o={}
    for k,ps in W.items():
        n=m=0
        for p in ps:
            ok=min(R.chars(p))>=0; n+=ok; m+=ok and min(R.chars(mir(p))[:4])>=0
        o[k]=f'{n}/{m} of {len(ps)}'
    print(x/100,'present rows / with spin rows:',o)
# one nucleon: 3 strands
from flint import fmpq_mat
q=fmpq(111,100); G=gens((2,1),q); I=inv(G[0],q)*G[0]
def tr(M): return M[0,0]+M[1,1]
M=I; N=I
for _ in range(3): M=M*G[0]*inv(G[1],q); N=N*inv(G[0],q)*G[1]
print('one core, (2,1) character, both directions:',float(int(tr(M).p)/int(tr(M).q)),float(int(tr(N).p)/int(tr(N).q)))
