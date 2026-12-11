#!/usr/bin/env python3
"""Exact cocycle witnesses for QOU/BraidsAndKnots/LengthSpectralSequenceH4SpecialQ{2,3,4}.lean.

Bean qou-533j, review lead B2 (Dec 11 2026). For k = 2, 3, 4 (h^2 = -k, i.e. [4]_q, [3]_q,
[2]_q = 0) solves, over Q(sqrt(-k)) written as pairs (a, b) = a + b h, for a 1-cochain c of
H_4(q) with weight -4 part eps = E_{5,23} + E_{4,23} + E_{1,21}, all other parts of weight
> -4, and d c = 0 on every entry. Independent rows are chosen mod P, the system is solved
exactly over Q (python-flint), and the solution is re-checked on EVERY equation over Q.
Prints the Lean row lists (scaled by the common denominator) with --lean.
Result (Dec 11 2026): witnesses exist for all three k, denominators 2, 2, 4. Requires
sympy, python-flint. Run: python3 -u <this> [--lean]  (~1 min)
"""
import sys, json, time
from pathlib import Path
sys.path.insert(0, str(Path(__file__).parent))
from flint import fmpq_mat, fmpq, nmod_mat
import gb_spectral_sequence_generic_exact_probe as P
n=4; W,L,mult=P.structure(n); N=len(W)
EPS={(5,23):1,(4,23):1,(1,21):1}
def red(pp,k):  # poly dict -> (a,b) with h^2=-k
    a=b=0
    for d,cf in pp.items():
        s=(-k)**(d//2)
        if d%2==0: a+=cf*s
        else: b+=cf*s
    return (a,b)
def mul(x,y,k): return (x[0]*y[0]-k*x[1]*y[1], x[0]*y[1]+x[1]*y[0])
def run(k):
    T=[[{v:red(pp,k) for v,pp in mult[x][y].items()} for y in range(N)] for x in range(N)]
    var=[(w,z) for w in range(N) for z in range(N) if L[w]-L[z]>-4]
    col={vz:i for i,vz in enumerate(var)}; nv=len(var)
    rows=[]
    for x in range(N):
      for y in range(N):
        for v in range(N):
          # row: dict var-> (a,b) coef; rhs (a,b)
          row={}; rhs=[0,0]
          def add(key,c):
            if key in col:
              o=row.get(col[key],(0,0)); row[col[key]]=(o[0]+c[0],o[1]+c[1])
            elif key in EPS:
              rhs[0]-=c[0]*EPS[key]; rhs[1]-=c[1]*EPS[key]
          for z in range(N):
            if v in T[x][z]: add((y,z),T[x][z][v])
            if v in T[z][y]: add((x,z),T[z][y][v])
          for u,cf in T[x][y].items(): add((u,v),(-cf[0],-cf[1]))
          if any(c!=(0,0) for c in row.values()) or rhs!=[0,0]:
            rows.append((row,tuple(rhs)))
    # real system: unknown var i = (U_i + V_i h); coef (a+bh)(U+Vh) = aU - k bV + (aV + bU) h
    R=[]
    for row,rhs in rows:
      r1=[0]*(2*nv+1); r2=[0]*(2*nv+1)
      for i,(a,b) in row.items():
        r1[i]+=a; r1[nv+i]+=-k*b
        r2[i]+=b; r2[nv+i]+=a
      r1[-1]=rhs[0]; r2[-1]=rhs[1]
      for r in (r1,r2):
        if any(r): R.append(r)
    # pick independent rows mod p to shrink
    PR=1000081
    M=nmod_mat(len(R),2*nv+1,[x%PR for r in R for x in r],PR)
    # greedy: rref of transpose to find pivot rows
    Mt=M.transpose(); Rt,rk=Mt.rref()
    piv=[];j=0
    for i in range(rk):
      while int(Rt[i,j])==0: j+=1
      piv.append(j)
    sub=[R[i] for i in piv]
    A=fmpq_mat(len(sub),2*nv+1,[fmpq(x) for r in sub for x in r])
    t=time.time(); Rm,rk2=A.rref(); print('rref',time.time()-t,rk2,len(sub))
    sol=[fmpq(0)]*(2*nv); j=0
    for i in range(rk2):
      while Rm[i,j]==0: j+=1
      assert j<2*nv, "inconsistent"
      sol[j]=Rm[i,2*nv]
    # verify on all rows exactly
    for r in R:
      s=sum((fmpq(r[i])*sol[i] for i in range(2*nv) if r[i]!=0),fmpq(0))
      assert s==fmpq(r[-1]), "verify failed"
    c={}
    for (w,z),i in col.items():
      if sol[i]!=0 or sol[nv+i]!=0: c[(w,z)]=(sol[i],sol[nv+i])
    for kk,v in EPS.items(): c[kk]=(fmpq(v),fmpq(0))
    from math import lcm
    den=1
    for a,b in c.values(): den=lcm(den,int(a.q),int(b.q))
    print('k',k,'nonzero',len(c),'den',den)
    return c,den
out={}
for k in (2,3,4):
  c,den=run(k)
  out[k]={'den':den,'c':{f"{w},{z}":[str(a*den),str(b*den)] for (w,z),(a,b) in c.items()}}
Path(__file__).with_suffix('.json').write_text(json.dumps(out, indent=0))
