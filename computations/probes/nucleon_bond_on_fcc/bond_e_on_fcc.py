"""Counts for the sum of the bond e = q - sigma over FCC contacts at q = 1, beside today's bond count. See PREREGISTRATION_1_counts.md.
Run: python3 bond_e_on_fcc.py [path-to-qou]   (the path is only used for the code's site order and like/unlike ratio)"""
import sys, itertools
from fractions import Fraction as Fr
from collections import defaultdict
import numpy as np
D=[d for d in itertools.product((-1,0,1),repeat=3) if sum(map(abs,d))==2]
def edges(P): return [(i,j) for i in range(len(P)) for j in range(i) if tuple(a-b for a,b in zip(P[i],P[j])) in DS]
DS=set(D)
def sector(n,z): return [sum(1<<i for i in c) for c in itertools.combinations(range(n),z)]
class Op:
    """S on the states with z protons on n sites: (Sv)(x) = sum over unlike contacts of v(x) - v(x with the two exchanged)"""
    def __init__(s,n,E,z):
        s.st=np.array(sector(n,z),dtype=np.int64); s.ix=[]; s.dg=np.zeros(len(s.st),dtype=np.int64)
        o=np.argsort(s.st); srt=s.st[o]
        for i,j in E:
            m=np.nonzero(((s.st>>i)^(s.st>>j))&1)[0]; t=o[np.searchsorted(srt,s.st[m]^((1<<i)|(1<<j)))]
            s.ix.append((m,t)); s.dg[m]+=1
    def __call__(s,v):
        r=s.dg*v
        for m,t in s.ix: r[m]-=v[t]
        return r
def top(n,E,z):
    """top eigenvalue: Lanczos finds the vector, exact integers then give a lower bound and a residual"""
    if not E or z in(0,n): return 0.0,0.0
    S=Op(n,E,z); N=len(S.st); rng=np.random.default_rng(1); v=rng.standard_normal(N); v/=np.linalg.norm(v)
    if N<=600:
        M=np.array([S(c) for c in np.eye(N)]); w,V=np.linalg.eigh((M+M.T)/2); v=V[:,-1]
    else:
        for _ in range(3):
            Q=[v];a=[];b=[]
            for k in range(60):
                u=S(Q[-1]); a.append(u@Q[-1]); u=u-a[-1]*Q[-1]-(b[-1]*Q[-2] if b else 0)
                for q in Q: u-=(q@u)*q
                nb=np.linalg.norm(u)
                if nb<1e-9: break
                b.append(nb); Q.append(u/nb)
            T=np.diag(a)+np.diag(b[:len(a)-1],1)+np.diag(b[:len(a)-1],-1); w,V=np.linalg.eigh(T); v=sum(c*q for c,q in zip(V[:,-1],Q)); v/=np.linalg.norm(v)
    x=np.rint(v*10**6).astype(np.int64); y=S(x); xx=sum(int(c)**2 for c in x); xy=sum(int(c)*int(d) for c,d in zip(x,y)); yy=sum(int(c)**2 for c in y)
    r=Fr(xy,xx); res=float(Fr(yy,xx)-r*r)**.5
    return float(r),res
def spectrum_T(n,E):
    """largest eigenvalue for each isospin projection M = n/2 - z, and the isospin of the ground state"""
    t=[top(n,E,z) for z in range(n//2+1)]; best=t[-1][0]
    z=min(z for z,(e,_) in enumerate(t) if abs(e-best)<1e-4); return t,best,Fr(n-2*z,2)
def label(n,E,w,z=None):
    zs=range(n//2+1) if z is None else [z]; best=(-1,0,0)
    for k in zs:
        st=np.array(sector(n,k)); u=sum((((st>>i)^(st>>j))&1) for i,j in E) if E else np.zeros(1,int); m=int(u.max())
        best=max(best,(m+w*(len(E)-m),m,k))
    return best
def canon(P):
    P=np.array(P); out=[]
    for g in SYM:
        Q=P@g; Q=Q-Q.min(0); out.append(tuple(sorted(map(tuple,Q.tolist()))))
    return min(out)
SYM=[np.array([[s[i] if j==p[i] else 0 for j in range(3)] for i in range(3)]) for p in itertools.permutations(range(3)) for s in itertools.product((1,-1),repeat=3)]
def wl(n,E):
    A=np.zeros((n,n),dtype=np.int64)
    for i,j in E: A[i,j]=A[j,i]=1
    c=[int(x) for x in A.sum(0)]
    for _ in range(4): c=[hash((c[i],tuple(sorted(c[j] for j in range(n) if A[i,j])))) for i in range(n)]
    M=np.eye(n,dtype=np.int64);tr=[]
    for _ in range(n): M=M@A; tr.append(int(np.trace(M)))
    return tuple(sorted(c)),tuple(tr)
if __name__=="__main__":
    w=0.786; pts=None
    if len(sys.argv)>1:
        R=sys.argv[1]
        for p in("computations","computations/substrate","tools/qou-substrate/python"): sys.path.insert(0,f"{R}/{p}")
        import _path_bridge, mpmath as mp, tetrahedral_3d_simplicial_binding as T
        from q_parameter import q_at
        from codata_constants import M_E_MEV, M_P_MEV_VALIDATION
        ev=T.TetrahedralSimplicialEvaluator(q_at(60),mp.mpf(str(M_E_MEV)),mp.mpf(str(M_P_MEV_VALIDATION)),max_a=30); w=float(ev.w_like_ratio); pts=[tuple(int(c) for c in x) for x in T.build_fcc_shell_ordering(30)]
    print(f"like/unlike ratio of today's code {w:.4f}")
    print("\n1. every connected FCC cluster, best first (one line per contact graph)")
    cl={canon([(0,0,0)])}
    for A in range(2,8):
        cl={canon(list(P)+[q]) for P in cl for p in P for d in D for q in [tuple(a+b for a,b in zip(p,d))] if q not in P}
        G={}
        for P in cl:
            E=edges(P); G.setdefault(wl(A,E),(E,P))
        rows=[]
        for E,P in G.values(): rows.append((top(A,E,A//2)[0],len(E),label(A,E,w)[0],E,P))
        rows.sort(key=lambda r:(-round(r[0],6),-r[1])); emax=max(r[1] for r in rows); tb=max(r[2] for r in rows)
        s,e,l,E,P=rows[0]; t=spectrum_T(A,E)[2]
        print(f"A={A}: {len(cl)} clusters, {len(rows)} graphs | best S={s:.4f} ({s/2/A:.4f} pairs/nucleon) contacts {e} (most possible {emax}) T={t} | next S={rows[1][0] if len(rows)>1 else float('nan'):.4f} contacts {rows[1][1] if len(rows)>1 else 0} | today {l:.3f}, best today {tb:.3f}, same graph best: {abs(l-tb)<1e-9} | {P}")
    if pts:
        print("\n2. the code's site order"); prev=0;ds=[]
        for A in range(2,17):
            E=edges(pts[:A]); t,b,T0=spectrum_T(A,E); l=label(A,E,w); ds.append(b-prev)
            print(f"A={A}: contacts {len(E)} S={b:.4f} S/A={b/A:.4f} step {b-prev:.4f} T={T0} residual {t[-1][1]:.1e} | best labels: unlike {l[1]}, today {l[0]:.3f}, neutrons alone S=0, today {w*len(E):.3f}"); prev=b
        print("\n3. twelve nucleons, fixed isospin (first 12 sites)"); E=edges(pts[:12]); t,_,_=spectrum_T(12,E)
        for z in range(6,-1,-1): l=label(12,E,w,z); print(f"M={6-z}: S={t[z][0]:.4f} | today {l[0]:.3f} unlike {l[1]}")
