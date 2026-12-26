#!/usr/bin/env python3
"""Generate the bit tables of `QOU/BringsSurface/BringH1ModTwo.lean` and `BringH1Cup.lean`.

H^1 of Bring's regular map {5,4} over F_2: reads the dart tables of
`QOU/BringsSurface/BringH1Standard.lean`, computes eight F_2-cycles adapted to the action
sgn (x) (std + std) of the generators S, A, eight dual cocycles, and the face-chain
certificates for injectivity and equivariance, checks every certificate in exact integer
arithmetic, and prints the Lean `def`s of the packed tables (bit `n` of a table `T` is
`(T >>> n) % 2`).

The last five tables (`arcT` onwards) belong to `BringH1Cup.lean`; they triangulate each pentagon by the fan from its least vertex.

Usage: python3 scripts/bring-h1/gen_bring_h1_mod_two.py > tables.lean
Needs: numpy, galois (pip install galois).
"""
import os, sys
ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
SRC = os.path.join(ROOT, "folio/quantum-observable-universe/lean/QOU/BringsSurface/BringH1Standard.lean")
import re, numpy as np, galois, itertools
GF=galois.GF(2)
src=open(SRC).read()
def tab(name):
    m=re.search(r'def %s : ℕ :=\s*\n\s*(0x[0-9a-f]+|\d+)'%name,src); return int(m.group(1),0)
def byte(t,n): return (t>>(8*n))%256
def sb(t,n): return byte(t,n)-128
T={k:tab(k) for k in ['rAT','rST','rFT','lST','lAT','vtT','ftT','pVT','cTab']}
rA=[byte(T['rAT'],n) for n in range(120)]; rS=[byte(T['rST'],n) for n in range(120)]; rF=[byte(T['rFT'],n) for n in range(120)]
lS=[byte(T['lST'],n) for n in range(120)]; lA=[byte(T['lAT'],n) for n in range(120)]
vt=[byte(T['vtT'],n) for n in range(120)]; ft=[byte(T['ftT'],n) for n in range(120)]
pVt=lambda v,m: sb(T['pVT'],120*v+m)
ix=lambda a,j:4*a+j
cT=lambda a,j,n: sb(T['cTab'],120*ix(a,j)+n)
assert all(rA[rA[n]]==n and rA[n]!=n for n in range(120))
wE=[1 if n<rA[n] else 0 for n in range(120)]
orbS=lambda n:[n,rS[n],rS[rS[n]],rS[rS[rS[n]]]]
wV=[1 if n==min(orbS(n)) else 0 for n in range(120)]
assert all(sum(wV[m] for m in orbS(n))==1 for n in range(120))
c2=lambda p,n: wE[n]*(cT(p//4,p%4,n)-cT(p//4,p%4,rA[n]))

reps=[n for n in range(120) if wE[n]]; eidx={n:i for i,n in enumerate(reps)}
erep=lambda n: n if wE[n] else rA[n]
# boundary d1 (edges->vertices) and faces->edges over F2, edges = reps
Vrep=sorted(set(vt)); vid={v:i for i,v in enumerate(Vrep)}
d1=np.zeros((30,60),int)
for e in reps: d1[vid[vt[e]],eidx[e]]^=1; d1[vid[vt[rA[e]]],eidx[e]]^=1
faces={}
for n in range(120): faces.setdefault(ft[n],[]).append(n)
d2=np.zeros((60,24),int)
for f,ds in faces.items():
    for m in ds: d2[eidx[erep(m)],f]^=1
assert not ((d1@d2)%2).any()
Z=GF(d1).null_space(); B=GF(d2.T)
def rk(M): return np.linalg.matrix_rank(M)
basis=[];cur=B.copy()
for z in Z:
    t=GF(np.vstack([np.array(cur),np.array(z)[None]]))
    if rk(t)>rk(cur): basis.append(np.array(z)); cur=t
basis=np.array(basis); assert basis.shape[0] == 8
A_=GF(np.vstack([basis,np.array(B)])).T
def coords(c):
    aug=GF(np.hstack([np.array(A_),np.array(c).reshape(-1,1)%2])).row_reduce(); k=A_.shape[1]; x=np.zeros(k,int)
    for row in aug:
        nz=np.nonzero(np.array(row[:k]))[0]
        if len(nz)==0: assert int(row[k])==0; continue
        x[nz[0]]=int(row[k])
    return x
def pullL(c,Lt):  # (c∘L_h)(edge e) = c(edge of h·e)
    return np.array([c[eidx[erep(Lt[e])]] for e in reps])
def Tm(Lt): return np.array([coords(pullL(basis[p],Lt))[:8] for p in range(8)])  # row p: T c_p = sum_r T[p,r] c_r
TS,TA=Tm(lS),Tm(lA)
# model matrices: Phi on V4xV4; S and A as perms of Fin 5 (main): S=(1 2 3 4) means? get from lean: S,A defs
def swap(i,j): return tuple(j if x==i else i if x==j else x for x in range(5))
def comp(p,q): return tuple(p[q[x]] for x in range(5))
def pinv(p):
    r=[0]*5
    for i,x in enumerate(p): r[x]=i
    return tuple(r)
Sp=comp(comp(swap(1,2),swap(2,3)),swap(3,4)); Ap=swap(0,1)
def rho(g):
    gi=pinv(g); M=np.zeros((4,4),int)
    for j in range(4):
        x=[0]*5; x[j]=1; x[4]=1
        y=[x[gi[k]] for k in range(5)]
        M[:,j]=y[:4]
    return M%2
def model(g):
    return np.block([[rho(g),np.zeros((4,4),int)],[np.zeros((4,4),int),rho(pinv(g)).T%2]])
stdS=np.array([[1,0,0,0],[1,1,1,1],[0,1,0,0],[0,0,1,0]]); stdA=np.array([[0,1,0,0],[1,0,0,0],[0,0,1,0],[0,0,0,1]])
Z4=np.zeros((4,4),int)
MS=np.block([[stdS,Z4],[Z4,stdS]]); MA=np.block([[stdA,Z4],[Z4,stdA]])
# check lS table means left mult by S: verify via code? trust names.
# Solve Y T(h) = M(h) Y
rows=[]
for Th,Mh in ((TS,MS),(TA,MA)):
    for p in range(8):
        for r in range(8):
            v=np.zeros(64,int)
            for q in range(8): v[p*8+q]^=int(Th[q,r])
            for k in range(8): v[k*8+r]^=int(Mh[p,k])
            rows.append(v)
N=GF(np.array(rows)).null_space(); 
Y=None
for co in itertools.product([0,1],repeat=N.shape[0]):
    Yc=np.array(GF(np.array(co))@N).reshape(8,8)
    if rk(GF(Yc))==8: Y=Yc;break
assert Y is not None
cyc=(Y@basis)%2  # new cycles on edges (8 x 60)

c2=lambda p,n: wE[n]*int(cyc[p][eidx[erep(n)]])
for p in range(8):
    for n in range(120): assert sum(c2(p,rA[m])-c2(p,m) for m in orbS(n))%2==0
Cmat=np.array([[c2(p,n) for n in reps] for p in range(8)])
Dmat=np.zeros((24,60),int)
for f,ds in faces.items():
    for m in ds: Dmat[f,eidx[erep(m)]]^=1
Zsp=GF(Dmat).null_space()
M=GF(Cmat)@Zsp.T
def solve(Mx,t):
    aug=GF(np.hstack([np.array(Mx),np.array(t).reshape(-1,1)%2])).row_reduce(); k=Mx.shape[1]; x=np.zeros(k,int)
    for row in aug:
        nz=np.nonzero(np.array(row[:k]))[0]
        if len(nz)==0: assert int(row[k])==0,"unsolvable"; continue
        x[nz[0]]=int(row[k])
    return x
zT2=[]
for q in range(8):
    t=np.zeros(8,int); t[q]=1
    z=np.array(GF(solve(M,t))@Zsp); zT2.append([int(z[eidx[erep(n)]]) for n in range(120)])
for q in range(8):
    assert all(zT2[q][rA[n]]==zT2[q][n] for n in range(120))
    for f,ds in faces.items(): assert sum(zT2[q][m] for m in ds)%2==0
    for p in range(8): assert sum(c2(p,n)*zT2[q][n] for n in range(120))%2==(p==q)
Fd=np.array([[ (sum(1 for m in (e,rA[e]) if ft[m]==f))%2 for e in reps] for f in range(24)])
Basis=GF(np.vstack([Cmat%2,Fd]))
kap=[];bet=[]
for n in range(120):
    s=lambda m: (1 if m==n else 0)+pVt(vt[n],m)-pVt(vt[rA[n]],m)
    v=np.array([(s(e)+s(rA[e]))%2 for e in reps])
    x=solve(Basis.T,v); kap.append(list(x[:8])); bet.append(list(x[8:]))
for n in range(120):
    def r(m): return (1 if m==n else 0)+pVt(vt[n],m)-pVt(vt[rA[n]],m)-sum(kap[n][p]*c2(p,m) for p in range(8))-bet[n][ft[m]]
    assert all((r(m)+r(rA[m]))%2==0 for m in range(120))
gam={}
for nm,Lt,Mh in (('S',lS,MS),('A',lA,MA)):
    G_=[]
    for p in range(8):
        v=np.array([(c2(p,Lt[e])+c2(p,Lt[rA[e]]) - sum(int(Mh[p,k])*(c2(k,e)+c2(k,rA[e])) for k in range(8)))%2 for e in reps])
        x=solve(GF(Fd).T,v); G_.append(list(x))
        def r(m): return c2(p,Lt[m])-sum(int(Mh[p,k])*c2(k,m) for k in range(8))-x[ft[m]]
        assert all((r(m)+r(rA[m]))%2==0 for m in range(120))
    gam[nm]=G_

def pack(bits):
    v=0
    for i,b in enumerate(bits): v|=(int(b)&1)<<i
    return v
tabs={'wET':pack(wE),'wVT':pack(wV),
 'cyT':pack([c2(p,n) for p in range(8) for n in range(120)]),
 'zyT':pack([zT2[q][n] for q in range(8) for n in range(120)]),
 'kyT':pack([kap[n][p] for n in range(120) for p in range(8)]),
 'byT':pack([bet[n][f] for n in range(120) for f in range(24)]),
 'gST':pack([gam['S'][p][f] for p in range(8) for f in range(24)]),
 'gAT':pack([gam['A'][p][f] for p in range(8) for f in range(24)])}

# ---- cup form tables ----
def vrep(n):
    o=[n]; 
    for _ in range(3): o.append(rS[o[-1]])
    return min(o)
seq={}
for f in range(24):
    d=min(faces[f]); s=[d]
    while rF[s[-1]]!=d: s.append(rF[s[-1]])
    seq[f]=s
for f,s in seq.items():
    assert len(set(vrep(g) for g in s))==5
    for i,g in enumerate(s): assert vrep(rA[g])==vrep(s[(i+1)%5])
edges=[]; eid={}
def addE(key,arc,u,v):
    if key not in eid:
        eid[key]=len(edges); a,b=sorted((u,v)); edges.append((arc,a,b))
    return eid[key]
for n in range(120):
    if wE[n]: addE(('e',n),[n],vrep(n),vrep(rA[n]))
tris=[]; triface=[]
for f,s in seq.items():
    vs=[vrep(g) for g in s]; k=vs.index(min(vs)); s2=s[k:]+s[:k]; vs2=vs[k:]+vs[:k]
    def edge(i,j):  # vertices positions i<j in face
        if j==i+1: return eid[('e',erep(s2[i]))]
        if i==0 and j==4: return eid[('e',erep(s2[4]))]
        assert i==0
        return addE(('d',f,j),s2[0:j],vs2[0],vs2[j])
    for i in range(1,4):
        pos=sorted([0,i,i+1],key=lambda p: vs2[p])
        a,b,c=pos
        tris.append((vs2[a],vs2[b],vs2[c],edge(min(a,b),max(a,b)),edge(min(b,c),max(b,c)),edge(min(a,c),max(a,c))))
        triface.append(f)
assert len(edges)==108 and len(tris)==72
arc=[[1 if n in edges[e][0] else 0 for n in range(120)] for e in range(108)]
for t,(a,b,c,e1,e2,e3) in enumerate(tris):
    assert edges[e1][1:]==(a,b) and edges[e2][1:]==(b,c) and edges[e3][1:]==(a,c)
from collections import Counter
cnt=Counter(e for t in tris for e in t[3:]); assert all(cnt[e]==2 for e in range(108))
# F1 face certificate
Fd2=np.array([[ (sum(1 for m in (e,rA[e]) if ft[m]==f))%2 for e in reps] for f in range(24)])
phi=[]
for t,(a,b,c,e1,e2,e3) in enumerate(tris):
    r=lambda n: arc[e1][n]+arc[e2][n]+arc[e3][n]
    v=np.array([(r(e)+r(rA[e]))%2 for e in reps])
    x=solve(GF(Fd2).T,v); phi.append(list(x))
    rr=lambda n: r(n)-x[ft[n]]
    assert all((rr(n)+rr(rA[n]))%2==0 for n in range(120))
# F2 orbit certificate
for e,(ar,tl,hd) in enumerate(edges):
    X=lambda n: arc[e][rA[n]]-arc[e][n]-(n==tl)-(n==hd)
    for n in range(120):
        assert (X(n)+X(rS[n])+X(rS[rS[n]])+X(rS[rS[rS[n]]]))%2==0
# U table and Omega
zyb=[[c for c in zT2[q]] for q in range(8)]
U=[[sum(arc[e][n]*zyb[p][n] for n in range(120))%2 for e in range(108)] for p in range(8)]
Om=[[sum(U[p][t[3]]*U[q][t[4]] for t in tris)%2 for q in range(8)] for p in range(8)]
for p in range(8):
    for q in range(8): assert Om[p][q]==(1 if (p//4!=q//4 and p%4!=q%4) else 0)
def packB(vals):
    v=0
    for i,b in enumerate(vals): v|=(int(b)&255)<<(8*i)
    return v
tabs.update({
 'arcT':pack([arc[e][n] for e in range(108) for n in range(120)]),
 'phT':pack([phi[t][f] for t in range(72) for f in range(24)]),
 'uT':pack([U[p][e] for p in range(8) for e in range(108)]),
 'triT':packB([x for t in tris for x in t]),
 'edgT':packB([x for (_,a,b) in edges for x in (a,b)]),
})

DOCS = {
    "wET": "Edge representatives: bit `n` is `1` exactly when `n < rA n`.",
    "wVT": "Vertex representatives: bit `n` is `1` for the least index in its `⟨S⟩`-orbit.",
    "cyT": "The eight cycles over `𝔽₂`, on edge representatives (bit `120 · ix p + n`).",
    "zyT": "The eight cocycles over `𝔽₂` (bit `120 · ix q + n`).",
    "kyT": "Cycle coefficients of the injectivity certificate (bit `8 n + i`).",
    "byT": "Face coefficients of the injectivity certificate (bit `24 n + f`).",
    "gST": "Face coefficients of the equivariance certificate for `S` (bit `24 · ix p + f`).",
    "gAT": "Face coefficients of the equivariance certificate for `A` (bit `24 · ix p + f`).",
    "arcT": "Arcs of the 108 edges of the fan triangulation, on darts (bit `120 e + n`).",
    "phT": "Face coefficients of the triangle certificate (bit `24 t + f`).",
    "uT": "Values of the eight cocycles on the 108 edges, modulo `2` (bit `108 · ix p + e`).",
    "triT": "The 72 triangles: vertices `a < b < c` and edges `ab`, `bc`, `ac` (byte `6 t + i`).",
    "edgT": "Ends of the 108 edges, smaller first, as vertex representatives (byte `2 e + i`).",
}
print("\n".join(f"/-- {DOCS[k]} -/\ndef {k} : ℕ :=\n  {hex(v)}\n" for k, v in tabs.items()))
