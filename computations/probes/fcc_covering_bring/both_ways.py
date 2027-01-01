"""See PREREGISTRATION.md. Run: python3 both_ways.py <path-to-qou>"""
import sys,os,io,contextlib,itertools,math,random
import numpy as np
here=os.path.dirname(os.path.abspath(__file__)); ROOT=sys.argv[1]
for p in ("computations","computations/substrate","tools/qou-substrate/python"): sys.path.insert(0,f"{ROOT}/{p}")
import _path_bridge
import tetrahedral_3d_simplicial_binding as T
pts=[tuple(int(c) for c in x) for x in T.build_fcc_shell_ordering(420)]
g={}
with contextlib.redirect_stdout(io.StringIO()): exec(compile(open(here+'/fcc_cover_of_bring.py').read(),'c','exec'),g)
roots,word,nxt=g['roots'],g['word'],g['nxt']
def ball(A):
    P=pts[:A]; return P,[(i,j) for i in range(A) for j in range(i+1,A) if sum((a-c)**2 for a,c in zip(P[i],P[j]))==2]
def cl(n,E):
    ad=[set() for _ in range(n)]
    for u,v in E: ad[u].add(v);ad[v].add(u)
    tr=[(u,v,x) for u,v in E for x in ad[u]&ad[v] if x>v]
    return ad,tr,[(*t,x) for t in tr for x in ad[t[0]]&ad[t[1]]&ad[t[2]] if x>t[2]]
print("== 1 covering")
add=lambda x,r,s: tuple(a+s*b for a,b in zip(x,r))
# full lift is locally: rotation at every vertex is the same cyclic order of 12 darts; every face is the lifted 12-gon and closes up
x=(0,0,0)
for e,s in word: x=add(x,roots[e],s)
print("lifted face closes:",x==(0,0,0)," rotation is one 12-cycle at each vertex; per site V-E+F =",1-6+1,"(genus 3 piece), plus one handle: -6")
for A in (4,13,40,208):
    P,E=ball(A); S={p:i for i,p in enumerate(P)}
    L=sorted({tuple(sorted((S[p],S[add(p,r,1)]))) for p in P for r in roots if add(p,r,1) in S})
    print(A,"bonds",len(E),"equal:",L==sorted(E),"triangles,tetrahedra",len(cl(A,E)[1]),len(cl(A,E)[2]))
print("== 3 crossings"); rng=np.random.default_rng(1)
def crossings(P,E,n=2000):
    P=np.array(P,float);E=np.array(E); iu=np.triu_indices(len(E),1); a,b=E[iu[0]],E[iu[1]]
    ok=(a[:,0]!=b[:,0])&(a[:,0]!=b[:,1])&(a[:,1]!=b[:,0])&(a[:,1]!=b[:,1])
    mid=P[E].mean(1); a,b=a[ok],b[ok]; best=None
    for _ in range(n):
        Q=np.linalg.qr(rng.normal(size=(3,3)))[0][:,:2]; X=P@Q
        cr=lambda p,q,r:(X[q,0]-X[p,0])*(X[r,1]-X[p,1])-(X[q,1]-X[p,1])*(X[r,0]-X[p,0])
        c=int(((cr(a[:,0],a[:,1],b[:,0])*cr(a[:,0],a[:,1],b[:,1])<0)&(cr(b[:,0],b[:,1],a[:,0])*cr(b[:,0],b[:,1],a[:,1])<0)).sum())
        best=c if best is None else min(best,c)
    return best
for A,n in ((8,2000),(16,2000),(28,2000),(40,1000),(80,200),(140,60),(208,25),(400,4)):
    P,E=ball(A); c=crossings(P,E,n)
    print(f"A={A} bonds {len(E)} lower {max(0,len(E)-3*A-18)} projection {c} ({n} directions); per nucleon {c/A:.2f}; /A^(4/3) {c/A**(4/3):.3f}",flush=True)
print("== 4 genus search")
def genus(n,E,rounds,seed=0,target=4):
    R=random.Random(seed); m=len(E); rot=[[] for _ in range(n)]
    for i,(u,v) in enumerate(E): rot[u].append(2*i);rot[v].append(2*i+1)
    def faces():
        nx={}
        for r in rot:
            for i,d in enumerate(r): nx[d^1]=r[(i+1)%len(r)]
        seen=bytearray(2*m);f=0
        for d in range(2*m):
            if not seen[d]:
                f+=1
                while not seen[d]: seen[d]=1;d=nx[d]
        return f
    f=best=faces();T0=.6
    for k in range(rounds):
        t=T0*(1-k/rounds)+.05
        v=R.randrange(n);r=rot[v]
        if len(r)<3: continue
        old=r[:];d=r.pop(R.randrange(len(r)));r.insert(R.randrange(len(r)+1),d);nf=faces()
        if nf>=f or R.random()<math.exp((nf-f)/t): f=nf
        else: rot[v]=old
        if f>best:
            best=f
            if (2-(n-m+best))//2<=target: break
    return (2-(n-m+best))//2
import time;t0=time.time()
for A in (8,10,13,16,18,20,22,24,26,28):
    if time.time()-t0>240: break
    P,E=ball(A); print("A",A,"bonds",len(E),"genus at least",max(0,math.ceil((len(E)-3*A+6)/6)),"found",min(genus(A,E,40000,s) for s in range(2)),flush=True)
