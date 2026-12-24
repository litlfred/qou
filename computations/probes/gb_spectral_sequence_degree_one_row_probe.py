#!/usr/bin/env python3
"""Degree-one row of the length-filtered Hochschild spectral sequence of H_n(q), n = 2..5.

Bean qou-533j (red-team gap 6, front F). Same filtration as gb_spectral_sequence_generic_exact_probe.py:
the cochain T_w1 (x) ... (x) T_wk -> T_v has weight sum l(w_i) - l(v).

For each weight p it computes
  1. E_1^{p,1} = HH^1(NC_n) in weight p (NC-cocycles of weight p modulo NC-coboundaries), and the
     centre of NC_n (degree 0; it equals p(n), the rank of HH^0(H_n), so nothing leaves degree 0);
  2. s_r(p) = dim of the classes of E_1^{p,1} that survive to E_r, i.e. lie in Z_r: some cochain c
     with that weight-p part and other parts of weight > p has d c in F^{p+r}.
Then d_r has rank s_r - s_{r+1} on weight p, and a degree-one class dies only by the differential it
supports.

Reduction used for speed: for a 1-cochain c, d c lies in
F^m iff its rows (x, y) with x = 1 or x a simple reflection do. Proof: f = d c satisfies the cocycle
identity f(xy, z) = x f(y, z) + f(x, yz) - f(x, y) z, the filtration is multiplicative, and
T_s T_w = T_{sw} when l(sw) = l(w) + 1; induct on l(x).

Arithmetic: exact mod a prime P at a random h (two primes and two seeds agree). This is the
specialisation of the system over Q(q); a rank can only drop at special h, so agreement at random
points is strong evidence but not a proof.  Run: python3 -u <this> [nmax] (default 5, ~1 min).
"""
import json
from pathlib import Path

import sys, itertools, random, time
sys.path.insert(0,'/home/claude/qou/computations/probes')
import gb_spectral_sequence_generic_exact_probe as P
PR=2**31-1
def inv(a): return pow(a,PR-2,PR)

class Ech:
    """incremental sparse echelon mod PR; columns ordered by key (smaller = higher priority)."""
    def __init__(s): s.piv={}
    def add(s,row):
        row={k:v%PR for k,v in row.items() if v%PR}
        while row:
            c=min(row)
            if c in s.piv:
                pr=s.piv[c]; f=row[c]
                for k,v in pr.items():
                    nv=(row.get(k,0)-f*v)%PR
                    if nv: row[k]=nv
                    else: row.pop(k,None)
            else:
                iv=inv(row[c]); s.piv[c]={k:v*iv%PR for k,v in row.items()}; return c
        return None

def run(n, hval=None, rmax=None, prime=None):
    global PR
    if prime: PR=prime
    t0=time.time()
    W,L,mult=P.structure(n); N=len(W)
    S=[i for i in range(N) if L[i]==1]; e=0
    if hval is None: hval=random.randrange(2,PR-1)
    M=[[{c:sum(v*pow(hval,k,PR) for k,v in p.items())%PR for c,p in mult[a][b].items()} for b in range(N)] for a in range(N)]
    NC=[[{c:1 for c,p in mult[a][b].items() if L[c]==L[a]+L[b]} for b in range(N)] for a in range(N)]
    # preimage tables: for fixed x,v: list of (z,coef) with T_x T_z ∋ T_v ; for fixed y,v: (z,coef) T_z T_y ∋ T_v
    def pre_left(T):
        P_={}
        for x in range(N):
            for z in range(N):
                for v,cf in T[x][z].items(): P_.setdefault((x,v),[]).append((z,cf))
        return P_
    def pre_right(T):
        P_={}
        for z in range(N):
            for y in range(N):
                for v,cf in T[z][y].items(): P_.setdefault((y,v),[]).append((z,cf))
        return P_
    rows_x=[e]+S
    Lmax=max(L)
    # centre of NC
    ech=Ech()
    for s_ in S:
        for v in range(N):
            row={}
            for y in range(N):
                cf=NC[s_][y].get(v,0)-NC[y][s_].get(v,0)
                if cf: row[y]=row.get(y,0)+cf
            if row: ech.add(row)
    centre=N-len(ech.piv)
    # HH^1(NC) by weight p: unknown entries (w,v) with L[w]-L[v]==p
    def d1_rows(T,PL,PRt,cvar,p_lo,p_hi):
        """rows (x,y,v) x in rows_x, weight in [p_lo,p_hi): yields dict var->coef. cvar(w,v)->var key or None."""
        for x in rows_x:
            for y in range(N):
                for v in range(N):
                    wt=L[x]+L[y]-L[v]
                    if not (p_lo<=wt<p_hi): continue
                    row={}
                    for z,cf in PL.get((x,v),[]):
                        k=cvar(y,z)
                        if k is not None: row[k]=row.get(k,0)+cf
                    for u,cf in T[x][y].items():
                        k=cvar(u,v)
                        if k is not None: row[k]=row.get(k,0)-cf
                    for z,cf in PRt.get((y,v),[]):
                        k=cvar(x,z)
                        if k is not None: row[k]=row.get(k,0)+cf
                    row={k:c%PR for k,c in row.items() if c%PR}
                    if row: yield row
    NPL,NPR=pre_left(NC),pre_right(NC)
    HPL,HPR=pre_left(M),pre_right(M)
    res={'n':n,'centre_NC':centre,'classes':{}}
    for p in range(-Lmax,Lmax+1):
        ents=[(w,v) for w in range(N) for v in range(N) if L[w]-L[v]==p]
        idx={en:i for i,en in enumerate(ents)}
        ech=Ech()
        for row in d1_rows(NC,NPL,NPR,lambda w,v: idx.get((w,v)),p,p+1): ech.add(row)
        # nullspace basis: free columns
        piv=ech.piv; free=[i for i in range(len(ents)) if i not in piv]
        # back-substitute to get full reduced form
        basis=[]
        pcols=sorted(piv,reverse=True)
        for f in free:
            vec={f:1}
            for pc in pcols:
                r=piv[pc]; val=-sum(cf*vec.get(k,0) for k,cf in r.items() if k!=pc)%PR
                if val: vec[pc]=val
            basis.append(vec)
        # coboundaries: x of length -p
        cob=[]
        for y in range(N):
            if L[y]!=-p: continue
            vec={}
            for (w,v),i in idx.items():
                cf=NC[w][y].get(v,0)-NC[y][w].get(v,0)
                if cf%PR: vec[i]=cf%PR
            if vec: cob.append(vec)
        # quotient: choose cocycle basis vectors independent mod coboundaries
        ech2=Ech()
        for vec in cob: ech2.add(vec)
        nb=len(ech2.piv); reps=[]
        for vec in basis:
            if ech2.add(dict(vec)) is not None: reps.append(vec)
        k=len(reps)
        if k==0: continue
        # survival: for r=1.. compute s_r = dim of classes in Z_r
        surv={}
        r=1
        while True:
            # variables: a_i -> key (1, i) ; c entries weight in (p, p+r) -> key (0, idx)
            centries={}
            for w in range(N):
                for v in range(N):
                    if p< L[w]-L[v] < p+r: centries[(w,v)]=len(centries)
            def cvar(w,v):
                if (w,v) in centries: return ('c',centries[(w,v)])
                return None
            # rows: dc with c = sum a_i D_i + unknowns
            ech3=Ech()
            # key ordering: c vars first: use tuples (0,i) for c, (1,i) for a
            for x in rows_x:
                for y in range(N):
                    for v in range(N):
                        wt=L[x]+L[y]-L[v]
                        if wt>=p+r: continue
                        row={}
                        def addc(w,z,cf):
                            if (w,z) in centries:
                                kk=(0,-(L[w]-L[z]),centries[(w,z)]); row[kk]=row.get(kk,0)+cf
                            elif L[w]-L[z]==p:
                                i=idx[(w,z)]
                                for j,rep in enumerate(reps):
                                    if i in rep:
                                        kk=(1,0,j); row[kk]=row.get(kk,0)+cf*rep[i]
                        for z,cf in HPL.get((x,v),[]): addc(y,z,cf)
                        for u,cf in M[x][y].items(): addc(u,v,-cf)
                        for z,cf in HPR.get((y,v),[]): addc(x,z,cf)
                        row={kk:c%PR for kk,c in row.items() if c%PR}
                        if row: ech3.add(row)
            cons=sum(1 for kk in ech3.piv if kk[0]==1)
            surv[r]=k-cons
            if surv[r]==0 or (rmax and r>=rmax): break
            r+=1
        res['classes'][p]={'dim':k,'survives_to':surv}
        pass
    return res
def summary(res):
    d = {}
    for p, cl in res['classes'].items():
        s = cl['survives_to']
        for r in sorted(s):
            nxt = s.get(r + 1, 0)
            if s[r] - nxt > 0:
                d.setdefault(int(p), {})[f"d_{r}"] = s[r] - nxt
    last = max(int(k[2:]) for v in d.values() for k in v)
    return {"E1_deg1_by_weight": {int(p): cl['dim'] for p, cl in res['classes'].items()},
            "differentials_from_deg1": d, "last_nonzero_differential": f"d_{last}",
            "centre_NC": res['centre_NC']}


if __name__ == '__main__':
    nmax = int(sys.argv[1]) if len(sys.argv) > 1 else 5
    out = {}
    for n in range(2, nmax + 1):
        runs = []
        for seed, prime in ((1, 2**31 - 1), (7, 1_000_003)):
            random.seed(seed)
            runs.append(summary(run(n, prime=prime)))
        assert runs[0] == runs[1], runs
        out[n] = runs[0]
        print(n, out[n], flush=True)
    out["partitions_check"] = {n: out[n]["centre_NC"] for n in out}
    out["note"] = ("last nonzero differential out of degree 1: d_2, d_4, d_6, d_10 for n = 2, 3, 4, 5; "
                   "the d_{2(n-1)} guess fails at n = 5. All differentials are even.")
    Path(__file__).with_name("gb-spectral-sequence-degree-one-row.result.json").write_text(
        json.dumps(out, indent=1) + "\n")
