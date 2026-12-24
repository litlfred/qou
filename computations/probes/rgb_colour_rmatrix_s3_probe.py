"""Preregistered (thread, 2026-12-06).  Define the S3 action on the colour sector of the labelled trace:
colour space C^3 with basis R,G,B, braid generators = Jimbo R-matrix of U_t(sl3) fundamental (3 strands),
S3 = permutation matrices P_pi applied to every strand (relabelling R,G,B = Weyl group of A2).
Predictions (written before the run):
 P1 weight (triality / R+G+B neutrality) is conserved by every braid generator for all t, so the
    neutral grading is exact.  P2 Weyl-S3 relabelling commutes with the braid generators only at t=1;
    for t != 1 the commutator is nonzero on the weight-zero (6-dim) sector.  P3 the t-singlet
    (common eigenvector of both generators with the antisymmetric Hecke eigenvalue -1/t) is unique in the
    weight-zero sector, and P_pi maps it to +/- itself only at t=1.  Exact Fractions, t = 3/2 and 2, plus t=1.
Scope (a): colour sector only; weak sector / N30 pair channels not included."""
from fractions import Fraction as F
from itertools import permutations, product
def run(t):
    ti=1/t; n=3
    idx=list(product(range(n),repeat=3))
    pos={s:i for i,s in enumerate(idx)}
    def Rcheck(i):
        M=[[F(0)]*27 for _ in range(27)]
        for s in idx:
            a,b=s[i],s[i+1]
            outs=[]
            if a==b: outs=[((a,a),t)]
            elif a<b: outs=[((b,a),F(1))]
            else: outs=[((b,a),F(1)),((a,b),t-ti)]
            for (x,y),c in outs:
                u=list(s); u[i],u[i+1]=x,y
                M[pos[tuple(u)]][pos[s]]+=c
        return M
    def mul(A,B): return [[sum(A[i][k]*B[k][j] for k in range(27) if A[i][k]) for j in range(27)] for i in range(27)]
    S1,S2=Rcheck(0),Rcheck(1)
    # P1: weight conservation
    wt=lambda s:tuple(sum(1 for x in s if x==c) for c in range(3))
    cons=all(wt(idx[i])==wt(idx[j]) for M in (S1,S2) for i in range(27) for j in range(27) if M[i][j]!=0)
    # weight-zero sector = one of each colour (6 states)
    W0=[s for s in idx if wt(s)==(1,1,1)]
    # braid relation sanity
    br=mul(mul(S1,S2),S1)==mul(mul(S2,S1),S2)
    # P2: commutator of P_pi with S1,S2 on whole space and W0
    def Pmat(p):
        M=[[F(0)]*27 for _ in range(27)]
        for s in idx: M[pos[tuple(p[x] for x in s)]][pos[s]]=F(1)
        return M
    comm=[]
    for p in permutations(range(3)):
        P=Pmat(p)
        for S in (S1,S2):
            C=[[a-b for a,b in zip(r1,r2)] for r1,r2 in zip(mul(P,S),mul(S,P))]
            comm.append(any(C[pos[a]][pos[b]]!=0 for a in W0 for b in W0))
    # P3: t-singlet in W0: solve (S1+ti)v=0,(S2+ti)v=0 on W0 by Gaussian elimination
    rows=[]
    for S in (S1,S2):
        for a in W0: rows.append([ (S[pos[a]][pos[b]]+(ti if a==b else 0)) for b in W0])
    # nullspace
    m=[r[:] for r in rows]; piv=[]; r=0
    for c in range(6):
        p=next((i for i in range(r,len(m)) if m[i][c]!=0),None)
        if p is None: continue
        m[r],m[p]=m[p],m[r]; m[r]=[x/m[r][c] for x in m[r]]
        for i in range(len(m)):
            if i!=r and m[i][c]!=0: m[i]=[x-m[i][c]*y for x,y in zip(m[i],m[r])]
        piv.append(c); r+=1
    free=[c for c in range(6) if c not in piv]
    vecs=[]
    for f in free:
        v=[F(0)]*6; v[f]=F(1)
        for i,c in enumerate(piv): v[c]=-m[i][f]
        vecs.append(v)
    out={"t":t,"weight_conserved":cons,"braid_relation":br,"commutator_nonzero_on_W0_count":sum(comm),"of":len(comm),"singlet_dim":len(vecs)}
    if len(vecs)==1:
        v=vecs[0]; sgn=[]
        for p in permutations(range(3)):
            w=[v[W0.index(tuple(p[x] for x in s))] for s in W0]
            ratio={ (w[i]/v[i]) for i in range(6) if v[i]!=0}
            sgn.append(len(ratio)==1 and next(iter(ratio)) in (1,-1) and all(w[i]==0 for i in range(6) if v[i]==0))
        out["P_pi_maps_singlet_to_pm_itself"]=sum(sgn); out["of_perms"]=6
        out["singlet"]=[str(x) for x in v]
    return out
for t in (F(1),F(3,2),F(2)): print(run(t))
