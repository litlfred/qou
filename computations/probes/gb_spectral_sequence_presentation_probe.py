#!/usr/bin/env python3
"""Degree-one row of the length spectral sequence of H_n(q) from the Coxeter presentation (fast; n <= 6).

Bean qou-533j. Arithmetic mod p = 2^61 - 1 at a random h (generic with high probability; not a proof).
A 1-cochain is recorded by its values c_s on the generators T_s; d c is the Leibniz defect of c on the
Coxeter relations (T_s^2 = h T_s + 1, braid and commutation relations). Weight of c_s at T_v is 1 - l(v);
of a defect at T_u of a relation of length m, m - l(u). Membership in Z_r is "defect in F^{p+r}", the
same condition as in the bar complex (this reproduces the bar-complex pages for n = 3, 4, 5 exactly).
Degree 0: centre(NC_n) by length, and which central classes support a differential into degree 1.

Results (seed 1; the n = 6 run takes about 7 min):
  n = 3: E1 weights {-2:1, 0:1}; d_2, d_4.          n = 4: {-5:2, -4:1, 0:1}; d_2 (rank 3), d_6.
  n = 5: {-9:2, -8:1, -7:1, -6:2, 0:1}; d_2, d_4, d_10.
  n = 6: {-14:3, -13:4, -12:2, -10:2, -9:1, -8:2, 0:1}; d_2, d_4, d_6, d_14. One weight -12 class lies in
         every Z_r: it is hit by d_2 from a length-14 element of centre(NC_6), which has dimension 12 = p(6)+1
         (centre(NC_n) = p(n) for n <= 5).
  Longest differential out of row one, n = 2..6: d_2, d_4, d_6, d_10, d_14.
Run: python3 <this> n [seed]
"""
import itertools, random, sys, time
from flint import nmod_mat
p=(1<<61)-1
n=int(sys.argv[1]); random.seed(int(sys.argv[2]) if len(sys.argv)>2 else 1)
hv=random.randrange(2,p)
W=list(itertools.permutations(range(n))); N=len(W)
inv=lambda w: sum(1 for i in range(n) for j in range(i+1,n) if w[i]>w[j])
L=[inv(w) for w in W]; idx={w:i for i,w in enumerate(W)}
def comp(a,b): return tuple(a[b[i]] for i in range(n))
S=[]
for i in range(n-1):
    s=list(range(n)); s[i],s[i+1]=s[i+1],s[i]; S.append(tuple(s))
k=len(S)
# right/left mult by T_s on basis: returns list of (index,coef) ; full Hecke (h) and NC (weight-0) versions
def R(wi,si,full=True):
    w=W[wi]; ws=idx[comp(w,S[si])]
    if L[ws]>L[wi]: return [(ws,1)]
    return [(ws,1),(wi,hv)] if full else []
def Lm(si,wi,full=True):
    w=W[wi]; sw=idx[comp(S[si],w)]
    if L[sw]>L[wi]: return [(sw,1)]
    return [(sw,1),(wi,hv)] if full else []
# relations as list of (coef, word) ; Hecke: s s - h s - 1 ; NC: s s
def rels(full):
    out=[]
    for i in range(k):
        out.append([(1,(i,i))]+([(-hv%p,(i,)),(-1%p,())] if full else []))
    for i in range(k):
        for j in range(i+1,k):
            if j==i+1: out.append([(1,(i,j,i)),(p-1,(j,i,j))])
            else: out.append([(1,(i,j)),(p-1,(j,i))])
    return out
def wordlen(wd): return len(wd)
# Leibniz defect: for word s1..sm, D(word) = sum_t T_{s1..s_{t-1}} c_{s_t} T_{s_{t+1}..}
# as linear map from unknowns (s, v) -> output coordinate u.  Build via applying to unit vectors: column (s,v).
def apply_word_left(word, vec, full):  # T_word * vec  (vec dict idx->coef), word applied right-to-left
    for si in reversed(word):
        nv={}
        for wi,c in vec.items():
            for (u,cc) in Lm(si,wi,full): nv[u]=(nv.get(u,0)+c*cc)%p
        vec={a:b for a,b in nv.items() if b}
    return vec
def apply_word_right(vec, word, full):
    for si in word:
        nv={}
        for wi,c in vec.items():
            for (u,cc) in R(wi,si,full): nv[u]=(nv.get(u,0)+c*cc)%p
        vec={a:b for a,b in nv.items() if b}
    return vec
def defect_matrix(full):
    """rows: (relation r, output u); cols: (s, v). returns dict rows-> {col:coef}"""
    rows={}
    for ri,rel in enumerate(rels(full)):
        for coef,wd in rel:
            for t,si in enumerate(wd):
                pre,post=wd[:t],wd[t+1:]
                for v in range(N):
                    vec=apply_word_right(apply_word_left(pre,{v:1},full),post,full)
                    for u,cc in vec.items():
                        r=rows.setdefault((ri,u),{}); col=si*N+v
                        r[col]=(r.get(col,0)+coef*cc)%p
    return {key:{c:v for c,v in r.items() if v} for key,r in rows.items()}
t0=time.time()
RH=defect_matrix(True)
RN=defect_matrix(False)
rel_len=[max(len(wd) for _,wd in rel) for rel in rels(True)]
colwt=lambda col: 1-L[col%N]
rowwt=lambda key: rel_len[key[0]]-L[key[1]]
# coboundaries: d a (T_s) = T_s a - a T_s, NC version for B
def cob(full,wt_):
    vecs=[]
    for a in range(N):
        if L[a]!=None:
            v={}
            for si in range(k):
                for u,c in Lm(si,a,full): v[si*N+u]=(v.get(si*N+u,0)+c)%p
                for u,c in R(a,si,full): v[si*N+u]=(v.get(si*N+u,0)-c)%p
            v={c:x for c,x in v.items() if x and colwt(c)==wt_}
            if v: vecs.append(v)
    return vecs
print("built",round(time.time()-t0,1),"s; rows",len(RH),flush=True)
def nullspace_cols(rowsdict,cols,maxrowwt):
    cs=set(cols); ci={c:i for i,c in enumerate(cols)}
    rs=[r for key,r in rowsdict.items() if rowwt(key)<maxrowwt and any(c in cs for c in r)]
    # rows must only involve allowed cols (others are zero by filtration) -> restrict
    M=nmod_mat(max(len(rs),1),len(cols),p)
    for i,r in enumerate(rs):
        for c,v in r.items():
            if c in ci: M[i,ci[c]]=v
    ns,nd=M.nullspace()
    return ns,nd
allcols=list(range(k*N))
ws=sorted(set(colwt(c) for c in allcols))
# HH^1(NC) by weight: NC derivations (homogeneous) mod NC inner
E1={}
for w in ws:
    cols=[c for c in allcols if colwt(c)==w]
    ns,nd=nullspace_cols(RN,cols,10**9)
    B=cob(False,w)
    if B:
        ci={c:i for i,c in enumerate(cols)}
        Bm=nmod_mat(len(cols),len(B),p)
        for j,v in enumerate(B):
            for c,x in v.items(): Bm[ci[c],j]=x
        rb=Bm.rank()
    else: rb=0
    if nd-rb: E1[w]=nd-rb
print("E1^{*,1} by weight:",E1,round(time.time()-t0,1),"s",flush=True)
# pages
for w0 in sorted(E1):
    cols0=[c for c in allcols if colwt(c)==w0]; ci0={c:i for i,c in enumerate(cols0)}
    B=cob(False,w0)
    Bm=nmod_mat(len(cols0),max(len(B),1),p)
    for j,v in enumerate(B):
        for c,x in v.items(): Bm[ci0[c],j]=x
    rb=Bm.rank() if B else 0
    prev=E1[w0]; out=[]
    for r in range(1,40):
        cols=[c for c in allcols if w0<=colwt(c)<w0+r]
        ns,nd=nullspace_cols(RH,cols,w0+r)
        ci={c:i for i,c in enumerate(cols)}
        Aug=nmod_mat(len(cols0),Bm.ncols()+max(nd,1),p)
        for i in range(len(cols0)):
            for j in range(Bm.ncols()): Aug[i,j]=Bm[i,j]
        for j in range(nd):
            for i,c in enumerate(cols0): Aug[i,Bm.ncols()+j]=ns[ci[c],j]
        surv=Aug.rank()-rb
        if surv!=prev: out.append(f"d_{r-1} rank {prev-surv}")
        prev=surv
        if surv==0 or w0+r>max(ws)+max(rel_len)+2: break
    print(f"weight {w0} ({E1[w0]} classes): "+", ".join(out)+(f"; {prev} survive" if prev else ""),round(time.time()-t0,1),"s",flush=True)
# centre of NC by weight (weight of a = -L)
rowsC={}
for a in range(N):
    for si in range(k):
        for u,c in Lm(si,a,False): rowsC.setdefault((si,u),{})[a]=(rowsC.get((si,u),{}).get(a,0)+c)%p
        for u,c in R(a,si,False): rowsC.setdefault((si,u),{})[a]=(rowsC.get((si,u),{}).get(a,0)-c)%p
byw={}
for l in sorted(set(L)):
    cols=[a for a in range(N) if L[a]==l]; ci={c:i for i,c in enumerate(cols)}
    rs=[r for r in rowsC.values() if any(c in ci for c in r)]
    M=nmod_mat(max(len(rs),1),len(cols),p)
    for i,r in enumerate(rs):
        for c,v in r.items():
            if c in ci: M[i,ci[c]]=v
    d=len(cols)-M.rank()
    if d: byw[l]=d
print("centre(NC) by length:",byw,"total",sum(byw.values()))
# degree-0 pages: a with entries length <= l0 (weight >= -l0), d(a) entries (weight 1-L[u]) < -l0 + r vanish
rowsH={}
for a in range(N):
    for si in range(k):
        for u,c in Lm(si,a,True): rowsH.setdefault((si,u),{})[a]=(rowsH.get((si,u),{}).get(a,0)+c)%p
        for u,c in R(a,si,True): rowsH.setdefault((si,u),{})[a]=(rowsH.get((si,u),{}).get(a,0)-c)%p
for l0,dim0 in byw.items():
    cols0=[a for a in range(N) if L[a]==l0]
    prev=dim0; out=[]
    for r in range(1,30):
        cols=[a for a in range(N) if l0-r< L[a]<=l0]; ci={c:i for i,c in enumerate(cols)}
        rs=[r_ for key,r_ in rowsH.items() if 1-L[key[1]] < -l0+r and any(c in ci for c in r_)]
        M=nmod_mat(max(len(rs),1),len(cols),p)
        for i,r_ in enumerate(rs):
            for c,v in r_.items():
                if c in ci: M[i,ci[c]]=v
        ns,nd=M.nullspace()
        P=nmod_mat(len(cols0),max(nd,1),p)
        for j in range(nd):
            for i,c in enumerate(cols0): P[i,j]=ns[ci[c],j]
        s=P.rank() if nd else 0
        if s!=prev: out.append(f"d_{r-1} rank {prev-s}")
        prev=s
        if l0-r<0 and -l0+r>2: break
    print(f"centre length {l0} ({dim0}): "+(", ".join(out) or "survives"))
