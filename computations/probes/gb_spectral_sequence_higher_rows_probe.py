#!/usr/bin/env python3
"""Higher rows of the length spectral sequence of H_n(q): HH^K(NC_n) by weight and the pages of row K.

Bean qou-533j. Arithmetic mod p = 2^61 - 1 at a random h (generic answer with high probability; not a
proof). For the row K, the classes of weight p0 surviving to E_r are computed as the image in HH^K(NC_n)
of the cochains c (weights p0 .. p0+r-1) with d c in F^{p0+r}, d the Hochschild differential of H_n.
Results for n = 3 (gap audit):
  HH^2(NC_3) = {weight 2: 2}; no class of row 2 supports a differential (all are targets).
  HH^3(NC_3) = {weight 2: 3}; all 3 lie in Z_2, 1 in Z_3 = Z_4, none in Z_5: d_2 has rank 2, d_4 rank 1.
  HH^4(NC_3) = {2: 1, 4: 2, 6: 1}  (run with K = 4 and --nopages; ~10 min).
Run: python3 <this> n K [seed] [--nopages]
"""
import itertools, random, sys
from flint import nmod_mat
sys.path.insert(0,'/home/claude/qou/computations/probes')
import gb_spectral_sequence_generic_exact_probe as P
p=(1<<61)-1
n=int(sys.argv[1]) if len(sys.argv)>1 else 3
K=int(sys.argv[2]) if len(sys.argv)>2 else 3
W,L,mult=P.structure(n); N=len(W)
random.seed(int(sys.argv[3]) if len(sys.argv)>3 else 1)
hv=random.randrange(2,p)
def tab(full):
    T={}
    for x in range(N):
        for y in range(N):
            d={}
            for v,pp in mult[x][y].items():
                if not full and L[v]!=L[x]+L[y]: continue
                c=sum(cf*pow(hv,k,p) for k,cf in pp.items())%p if full else pp.get(0,0)%p
                if c: d[v]=c
            T[(x,y)]=d
    return T
TH=tab(True); TN=tab(False)
def dmat(k,T):
    src=list(itertools.product(range(N),repeat=k)); si={s:i for i,s in enumerate(src)}
    tgt=list(itertools.product(range(N),repeat=k+1))
    rows=[];keys=[]
    col=lambda s,u: si[s]*N+u
    for t in tgt:
        out={}  # v -> {col:coef}
        def add(v,c_,coef):
            r=out.setdefault(v,{}); r[c_]=(r.get(c_,0)+coef)%p
        # a1 f(a2..)
        for u in range(N):
            for v,cf in T[(t[0],u)].items(): add(v,col(t[1:],u),cf)
        for i in range(k):
            for m,cf in T[(t[i],t[i+1])].items():
                s=t[:i]+(m,)+t[i+2:]
                for v in range(N): add(v,col(s,v),(-1)**(i+1)*cf)
        for u in range(N):
            for v,cf in T[(u,t[-1])].items(): add(v,col(t[:-1],u),(-1)**(k+1)*cf)
        for v,r in out.items():
            r={a:b for a,b in r.items() if b}
            if r: rows.append(r); keys.append((t,v))
    return src,rows,keys
wt=lambda s,u: sum(L[a] for a in s)-L[u]
src,rowsH,keysH=dmat(K,TH)
_,rowsN,keysN=dmat(K,TN)
cols_all=[(s,u) for s in src for u in range(N)]
colwt=[wt(s,u) for (s,u) in cols_all]
roww=[wt(t,v) for (t,v) in keysH]
# HH^K(NC) by weight: classes weight list
_,rowsP,keysP=dmat(K-1,TN)   # d_NC from (K-1)-cochains: rows indexed by K-cochain entries
def mat(rows,colsel,rowsel):
    ci={c:i for i,c in enumerate(colsel)}
    M=nmod_mat(max(len(rowsel),1),max(len(colsel),1),p)
    for i,r in enumerate(rowsel):
        for c,v in rows[r].items():
            if c in ci: M[i,ci[c]]=v
    return M
ws=sorted(set(colwt))
hh={}
for w in ws:
    cs=[i for i in range(len(cols_all)) if colwt[i]==w]
    rz=[i for i in range(len(rowsN)) if any(colwt[c]==w for c in rowsN[i])]
    Z=len(cs)-(mat(rowsN,cs,rz).rank() if rz else 0)
    # B: image of d_NC^{K-1} in weight w: rows of dmat(K-1) keyed by K-cochain entries (t,v); as matrix entries x cols
    br=[i for i,(t,v) in enumerate(keysP) if wt(t,v)==w]
    B=mat(rowsP,sorted(set(c for i in br for c in rowsP[i])),br).rank() if br else 0
    if Z-B: hh[w]=Z-B
print(f"n={n} HH^{K}(NC) by weight:",hh)
# pages: for leading weight p0, unknown cols weight in [p0, p0+r-1], constraints rows of dc with weight < p0+r
if "--nopages" in sys.argv: sys.exit(0)
for p0,dimc in hh.items():
    # functionals on weight-p0 part detecting HH classes: left kernel of B columns restricted ... use: classes = Z/B ; compute via survivors rank of projection
    csP=[i for i in range(len(cols_all)) if colwt[i]==p0]
    br=[i for i,(t,v) in enumerate(keysP) if wt(t,v)==p0]
    bcols=sorted(set(c for i in br for c in rowsP[i]))
    # B-span matrix (entries of weight p0) : columns = images of basis (K-1)-cochains
    ci={c:i for i,c in enumerate(csP)}
    Bm=nmod_mat(len(csP),max(len(bcols),1),p)
    bc={c:j for j,c in enumerate(bcols)}
    for i in br:
        t,v=keysP[i]; e=ci[cols_all.index((t,v))] if False else None
    # build entry index for (t,v)
    idx={cv:i for i,cv in enumerate(cols_all)}
    for i in br:
        t,v=keysP[i]
        for c,val in rowsP[i].items(): Bm[ci[idx[(t,v)]],bc[c]]=val
    rB=Bm.rank()
    prev=None
    for r in range(1,14):
        cs=[i for i in range(len(cols_all)) if p0<=colwt[i]<p0+r]
        rs=[i for i in range(len(rowsH)) if roww[i]<p0+r and any(c in set(cs) for c in rowsH[i])]
        M=mat(rowsH,cs,rs)
        ns,nd=M.nullspace() if rs else (None,None)
        if not rs:
            continue
        # basis vectors: columns of ns (first nd)
        # survivors = rank of [B | weight-p0 parts of V_r] - rank B
        Aug=nmod_mat(len(csP),rB*0+Bm.ncols()+nd,p)
        for i in range(len(csP)):
            for j in range(Bm.ncols()): Aug[i,j]=Bm[i,j]
        pos={c:i for i,c in enumerate(cs)}
        for j in range(nd):
            for i,c in enumerate(csP):
                Aug[i,Bm.ncols()+j]=ns[pos[c],j]
        surv=Aug.rank()-rB
        if surv!=prev: print(f"  weight {p0}: classes in Z_{r}: {surv}")
        prev=surv
        if surv==0: break
