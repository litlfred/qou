#!/usr/bin/env python3
"""S5 types of the Hodge Laplacian on Bring 1-cochains (bean qou-02zy).

Preregistered in PREREGISTRATION.md (commit 4c37757733). Exact arithmetic only:
Python integers, fractions.Fraction, and sympy for one 9x9 linear solve over Q(sqrt 5).
Writes probe.json next to this file.
"""
import json, pathlib
from sympy.combinatorics import Permutation, PermutationGroup
from fractions import Fraction as Fr
import sympy as sp
g0=Permutation([[0,1,2,3]],size=5); g1=Permutation([[0,4]],size=5)
G=PermutationGroup([g0,g1]); els=list(G.generate()); ix={e:i for i,e in enumerate(els)}
s0=[ix[d*g0] for d in els]; s1=[ix[d*g1] for d in els]
phi=[s0[s1[i]] for i in range(120)]
vert={};k=0
for i in range(120):
  if i not in vert:
    j=i
    while j not in vert: vert[j]=k; j=s0[j]
    k+=1
face={};k=0
for i in range(120):
  if i not in face:
    j=i
    while j not in face: face[j]=k; j=phi[j]
    k+=1
reps=sorted({min(i,s1[i]) for i in range(120)}); eix={r:n for n,r in enumerate(reps)}
def edge_of(d): r=min(d,s1[d]); return eix[r], (1 if d==r else -1)
nV,nE,nF=30,60,24
d0=[[0]*nV for _ in range(nE)]
for r in reps:
  e=eix[r]; d0[e][vert[s1[r]]]+=1; d0[e][vert[r]]-=1
d1=[[0]*nE for _ in range(nF)]
for d in range(120):
  e,s=edge_of(d); d1[face[d]][e]+=s
mm=lambda A,B:[[sum(A[i][k]*B[k][j] for k in range(len(B)) if A[i][k]) for j in range(len(B[0]))] for i in range(len(A))]
T=lambda A:[list(r) for r in zip(*A)]
assert all(v==0 for row in mm(d1,d0) for v in row)
L1=[[a+b for a,b in zip(r1,r2)] for r1,r2 in zip(mm(d0,T(d0)),mm(T(d1),d1))]
# S5 left action on edge cochains
def R(h):
  M=[[0]*nE for _ in range(nE)]
  for r in reps:
    e=eix[r]; e2,s=edge_of(ix[h*els[r]]); M[e2][e]=s
  return M
def ctype(p):
  cs=sorted([len(c) for c in p.cyclic_form],reverse=True); cs=cs+[1]*(5-sum(cs))
  return tuple(cs)
types=[(1,1,1,1,1),(2,1,1,1),(2,2,1),(3,1,1),(3,2),(4,1),(5,)]
tab={'1':[1,1,1,1,1,1,1],'sgn':[1,-1,1,1,-1,-1,1],'4':[4,2,0,1,-1,0,-1],"4'":[4,-2,0,1,1,0,-1],
     '5':[5,1,1,-1,1,-1,0],"5'":[5,-1,1,-1,-1,1,0],'6':[6,0,-2,0,0,0,1]}
Rs=[(types.index(ctype(h)),R(h)) for h in els]
# check representation commutes with L1
P1=all(mm(M,L1)==mm(L1,M) for _,M in Rs)
assert P1
chi=[0]*7; cnt=[0]*7
for t,M in Rs: chi[t]+=sum(M[i][i] for i in range(nE)); cnt[t]+=1
chi=[Fr(chi[i],cnt[i]) for i in range(7)]
print('C1 character',chi)
mult={n:sum(Fr(cnt[i])*chi[i]*v[i] for i in range(7))/120 for n,v in tab.items()}
print('C1 = ',mult)
eigs=[0,2,4,5,6,7,10]
x=sp.sqrt(5)
res={}
for name,v in tab.items():
  if mult[name]==0: continue
  P=[[Fr(0)]*nE for _ in range(nE)]
  for t,M in Rs:
    c=Fr(v[0]*v[t],120)
    for i in range(nE):
      for j in range(nE):
        if M[i][j]: P[i][j]+=c*M[i][j]
  # power traces tr(L1^k P)
  tr=[]; A=P
  for k_ in range(9):
    tr.append(sum(A[i][i] for i in range(nE))); A=mm(L1,A)
  ms=sp.symbols('m0:9')
  cand=eigs+[5+x,5-x]
  eqs=[sp.Eq(sum(ms[i]*sp.nsimplify(c)**k_ for i,c in enumerate(cand)) , sp.Rational(tr[k_].numerator,tr[k_].denominator)) for k_ in range(9)]
  sol=sp.solve(eqs,ms,dict=True)[0]
  d={str(cand[i]):sp.nsimplify(sol[ms[i]]) for i in range(9) if sol[ms[i]]!=0}
  res[name]=d; print(name,'mult',mult[name],'eigen(mult as dim count):',d)

total={}
for d in res.values():
  for k_,m in d.items(): total[k_]=total.get(k_,0)+int(m)
expected={'0':8,'2':11,'4':10,'5':4,'6':10,'7':4,'10':1,'sqrt(5) + 5':6,'5 - sqrt(5)':6}
P2= total==expected
P3= all(int(m)==m and int(m)%tab[n][0]==0 for n,d in res.items() for m in d.values())
harm=[n for n,d in res.items() if '0' in d]
P4= len(harm)==1 and tab[harm[0]][0]==4 and res[harm[0]]['0']==8
out={"bean":"qou-02zy","preregistration":"4c37757733",
 "C1_character_by_cycle_type":{str(t):str(c) for t,c in zip(types,chi)},
 "C1_isotypic_multiplicities":{n:int(m) for n,m in mult.items()},
 "eigen_dims_by_type":{n:{k_:int(m) for k_,m in d.items()} for n,d in res.items()},
 "eigen_dims_total":total,
 "harmonic_type":harm,
 "checks":{"P1_commutes_and_complex":bool(P1),"P2_spectrum":bool(P2),"P3_integral_isotypic":bool(P3),"P4_harmonic_single_4dim_type":bool(P4)}}
pathlib.Path(__file__).with_name("probe.json").write_text(json.dumps(out,indent=1,ensure_ascii=False)+"\n")
print(out["checks"])
