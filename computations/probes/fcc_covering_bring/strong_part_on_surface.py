"""Production strong part and site Coulomb mean on graphs that lie on Bring's surface.
Exploratory (see PREREGISTRATION.md). Production constants and FCC placement are imported, only the graph changes.
Run from the qou checkout: python3 strong_part_on_surface.py <path-to-qou>"""
import sys, itertools, math, json, random
from collections import Counter
ROOT=sys.argv[1]
for p in ("computations","computations/substrate","tools/qou-substrate/python"): sys.path.insert(0,f"{ROOT}/{p}")
import _path_bridge, mpmath as mp
mp.mp.dps=40
import tetrahedral_3d_simplicial_binding as T
from q_parameter import q_at
from codata_constants import M_E_MEV, M_P_MEV_VALIDATION
ev=T.TetrahedralSimplicialEvaluator(q_at(60),mp.mpf(str(M_E_MEV)),mp.mpf(str(M_P_MEV_VALIDATION)),max_a=280)
b,w,rho,wh=[float(x) for x in (ev.b_pair_mev,ev.w_like_ratio,ev.rho_q1,ev.w_hinge)]
print(f"b={b:.4f} MeV  like/unlike={w:.4f}  rho={rho:.4f}  hinge={wh:.4f} MeV")

def cliques(n,E):
    adj=[set() for _ in range(n)]
    for u,v in E: adj[u].add(v); adj[v].add(u)
    tri=[(u,v,x) for u,v in E for x in adj[u]&adj[v] if u<v<x]
    tet=[(*t,x) for t in tri for x in adj[t[0]]&adj[t[1]]&adj[t[2]] if x>t[2]]
    return adj,tri,tet
def strong(n,E,p):
    """returns (R-b total, capped-bond total, dict of parts) in MeV; production label rules"""
    E=[tuple(sorted(e)) for e in E]; adj,tri,tet=cliques(n,E)
    cap=[min(1,3/max(1,len(a))) for a in adj]
    gm=lambda c: math.prod(cap[i] for i in c)**(1/len(c))
    bw=lambda u,v: b if p[u]!=p[v] else b*w
    e_rb=sum(bw(*e) for e in E)/2; e_cap=sum(bw(*e)*gm(e) for e in E)
    f=b*rho*sum(gm(t) for t in tri if sum(p[i] for i in t) in (1,2))
    t4=b*rho**2*sum(gm(t) for t in tet if sum(p[i] for i in t)==2)
    per=Counter(e for t in tet if sum(p[i] for i in t)==2 for e in itertools.combinations(sorted(t),2))
    h=wh*sum(gm(e)*k*(k-1)/2 for e,k in per.items())
    return e_rb+f+t4+h, e_cap+f+t4+h, dict(E=len(E),F=len(tri),T=len(tet),bonds=e_rb,bonds_cap=e_cap,faces=f,tets=t4,hinges=h)
def best_cut(n,E,z,tries=300):
    rnd=random.Random(1); best=(-1,None); adj=[[] for _ in range(n)]
    for u,v in E: adj[u].append(v); adj[v].append(u)
    for _ in range(tries):
        s=[1]*z+[0]*(n-z); rnd.shuffle(s); imp=True
        while imp:
            imp=False
            for i in range(n):
                for j in range(i+1,n):
                    if s[i]!=s[j]:
                        g=lambda i: sum(1 if s[i]==s[k] else -1 for k in adj[i])
                        if g(i)+g(j)+(2 if j in adj[i] else 0)*1>0:
                            old=sum(s[u]!=s[v] for u,v in E); s[i],s[j]=s[j],s[i]
                            if sum(s[u]!=s[v] for u,v in E)>old: imp=True
                            else: s[i],s[j]=s[j],s[i]
        c=sum(s[u]!=s[v] for u,v in E)
        if c>best[0]: best=(c,s[:])
    return best
show=lambda name,n,r: print(f"{name:34s} A={n:3d} E={r[2]['E']:4d} F={r[2]['F']:4d} T={r[2]['T']:4d} | per nucleon: Rb {r[0]/n:7.3f}  cap {r[1]/n:7.3f} | bonds {r[2]['bonds']/n:6.3f} faces {r[2]['faces']/n:6.3f} tets {r[2]['tets']/n:6.3f} hinges {r[2]['hinges']/n:6.3f}")

print("\n== 1. FCC control, production placement, Z=N"); pts=T.build_fcc_shell_ordering(420)
def fcc(A):
    P=pts[:A]; E=[(i,j) for i in range(A) for j in range(i+1,A) if sum((a-c)**2 for a,c in zip(P[i],P[j]))==2]
    pr=[i for i,x in enumerate(P) if tuple(c%2 for c in x) in ((0,0,0),(1,1,0))]; pr+= [i for i in range(A) if i not in pr]
    s=[0]*A
    for i in pr[:A//2]: s[i]=1
    return E,s
for A in (4,6,8,10,12,16,28,30,40,60,80,120,208):
    E,s=fcc(A); r=strong(A,E,s); show("FCC",A,r)
    if A in (4,40,208): print("     check against production:",float(ev.strong_contact_budget_mev(A//2,A-A//2))/A, float(ev.evaluate(A//2,A-A//2)['b_strong_MeV'])/A)
bulk=dict(FCC=(6,2/3,8,.25,2,.25,6*.25), tri=(3,2/3,2,.5,0,0,0), chain=(3,None,None,None,None,None,None))
def bulkval(nb,un,nf,cf,nt,ct,nh,cb):
    e=b*(un+(1-un)*w)*nb; return e/2+b*rho*nf*cf+b*rho**2*nt*ct+wh*nh, e*cb+b*rho*nf*cf+b*rho**2*nt*ct+wh*nh, e/2, b*rho*nf*cf, b*rho**2*nt*ct, wh*nh
print("\n== bulk limits per nucleon (R-b, capped bonds, then parts)")
print("FCC interior           ",*(f"{x:.3f}" for x in bulkval(6,2/3,8,.25,2,.25,1.5,.25)))
print("degree-6 triangulation ",*(f"{x:.3f}" for x in bulkval(3,2/3,2,.5,0,0,0,.5)))
print("\n== 2. planar chain of tetrahedra (i ~ i+1,i+2,i+3), labels by i mod 4")
for A in (4,8,12,16,30,60,120,208):
    E=[(i,i+k) for i in range(A) for k in (1,2,3) if i+k<A]; assert len(E)<=3*A-6
    show("chain",A,strong(A,E,[1 if i%4 in(0,1) else 0 for i in range(A)]))
print("\n== 3. complete graphs, all pairs touching")
for A in range(4,11):
    E=list(itertools.combinations(range(A),2)); show("K_A",A,strong(A,E,[1 if i<A//2 else 0 for i in range(A)]))

print("\n== 4. tilings, one nucleon on every site")
def comp(a,c): return tuple(a[i] for i in c)     # apply c then a
def inv(a): r=[0]*len(a); [r.__setitem__(x,i) for i,x in enumerate(a)]; return tuple(r)
idp=tuple(range(5)); a=(1,2,3,4,0)               # rotation about a pentagon centre
def order(x): k,y=1,x
while False: pass
def order(x):
    k,y=1,x
    while y!=idp: y=comp(x,y);k+=1
    return k
t=next(p for p in itertools.permutations(range(5)) if order(p)==2 and order(comp(inv(a),p))==4 and sum(p[i]!=i for i in range(5))==2)
c=comp(inv(a),t)                                  # a*c = t : a order 5, c order 4 (corner), t order 2 (edge)
def closure(gens,mul,e):
    S={e};fr=[e]
    while fr:
        fr=[y for x in fr for g in gens for y in [mul(x,g)] if y not in S and not S.add(y)]
    return S
def coset_graph(G,mul,stab,edge):
    cos={}; reps=[]
    for g in sorted(G):
        if g in cos: continue
        for s in stab: cos[mul(g,s)]=len(reps)
        reps.append(g)
    E={tuple(sorted((cos[g],cos[mul(g,edge)]))) for g in G}; return reps,cos,[e for e in E if e[0]!=e[1]]
S5=closure([a,c],comp,idp); assert len(S5)==120
m2=lambda x,y:(comp(x[0],y[0]),(x[1]+y[1])%2); G2=closure([(a,1),(c,0)],m2,(idp,0)); assert len(G2)==240
graphs={}
r,cv,E54=coset_graph(S5,comp,closure([c],comp,idp),t); graphs['{5,4}']=(len(r),E54)
r,cf,E45=coset_graph(S5,comp,closure([a],comp,idp),t); graphs['{4,5}']=(len(r),E45)
r,cc,Ec=coset_graph(G2,m2,closure([(c,0)],m2,(idp,0)),(t,1)); graphs['double cover']=(len(r),Ec)
ph=(1+5**.5)/2; ico=[p for s1 in(1,-1) for s2 in(ph,-ph) for p in((0,s1,s2),(s1,s2,0),(s2,0,s1))]
graphs['{5,5}']=(12,[(i,j) for i in range(12) for j in range(i+1,12) if abs(sum((x-y)**2 for x,y in zip(ico[i],ico[j]))-4)<1e-9])
for k,(n,E) in graphs.items():
    cut,s=best_cut(n,E,n//2,60); rr=strong(n,E,s); print(f"unlike bonds {cut}/{len(E)}  ",end=""); show(k,n,rr)
print("-- four per site: 6 on-site bonds and no others, so B = n * He4:", strong(4,list(itertools.combinations(range(4),2)),[1,1,0,0])[0]/4,"MeV per nucleon (R-b)")
# four per site with every pair on neighbouring sites touching
for k,(n,E) in graphs.items():
    E4=[(4*i+x,4*i+y) for i in range(n) for x in range(4) for y in range(x+1,4)]+[(4*u+x,4*v+y) for u,v in E for x in range(4) for y in range(4)]
    if len(E4)<=1400: show(k+" x4, all touch",4*n,strong(4*n,E4,[1,1,0,0]*n))
# smallest clusters on {5,4}: He-4 as the best 4 connected sites (a tree, since no 3- or 4-cycles)
for z,A,E in ((1,3,[(0,1),(1,2)]),(2,4,[(0,1),(1,2),(2,3)])): show("tree on {5,4}/cover",A,strong(A,E,[1,0,1,0][:A] if A==4 else [0,1,0]))
for z,A in ((1,2),(1,3),(2,4)): show("all touch (production)",A,strong(A,list(itertools.combinations(range(A),2)),[1]*z+[0]*(A-z)))

print("\n== 5. how large an FCC cluster the bond count allows: E <= 3A - 6 + 6g")
for name,g in (("Bring, genus 4",4),("double cover, genus 19",19)):
    ok=[A for A in range(4,280) if len(fcc(A)[0])<=3*A-6+6*g]; first=next(A for A in range(4,280) if len(fcc(A)[0])>3*A-6+6*g)
    def layer(n): return (2*n*(n+1)*(n+2)//3, 2*n*(2*n-1)*(n+2))
    print(name,"production (radial) FCC first fails at A =",first,"; closed layers allowed:",[layer(n)[0] for n in range(1,9) if layer(n)[1]<=3*layer(n)[0]-6+6*g], "; largest complete graph:",max(n for n in range(4,40) if math.ceil((n-3)*(n-4)/12)<=g))

print("\n== 6. Coulomb: mean site-pair energy at bond length d = 3/2 lambda_pi (production V), distances along the surface")
import coulomb_energy as ce
lam=float(ce.R0_FM); ahc=float(ce.alpha_em_hbar_c_mev_fm()); d=1.5*lam; ar=lam/2
V=lambda r: ahc/r*(1-math.exp(-r/ar)*(1+r/(2*ar)))
import numpy as np
def dists(p,qv,mulperm,A_,C_,T_,coset,n,maxd):
    """triangle group (2,p,q): rotation by 2pi/p at origin (face), 2pi/q at a corner; vertex distances on the quotient"""
    R=lambda th:np.array([[math.cos(th),-math.sin(th),0],[math.sin(th),math.cos(th),0],[0,0,1]])
    X=lambda s:np.array([[math.cosh(s),0,math.sinh(s)],[0,1,0],[math.sinh(s),0,math.cosh(s)]])
    L=math.acosh(1/(math.tan(math.pi/p)*math.tan(math.pi/qv)))      # centre to corner
    A=R(2*math.pi/p); C=X(L)@R(2*math.pi/qv)@X(-L); v0=X(L)@np.array([0,0,1.])
    edge=math.acosh((C@np.linalg.matrix_power(A,1)@v0*np.array([-1,-1,1])).dot(v0)) if False else 2*math.acosh(math.cos(math.pi/p)/math.sin(math.pi/qv))
    assert np.allclose((A@C)@(A@C),np.eye(3),atol=1e-7)
    gens=[(A,A_),(np.linalg.inv(A),INV(A_)),(C,C_),(np.linalg.inv(C),INV(C_))]
    best={}; seen={}; fr=[(np.eye(3),E0)]
    key=lambda M:tuple(np.round((M@np.array([0.3,0.1,math.sqrt(1.1)])),4))
    seen={key(np.eye(3))}
    while fr:
        nf=[]
        for M,g in fr:
            v=M@v0; dist=math.acosh(max(1,-(v0[0]*v[0]+v0[1]*v[1]-v0[2]*v[2]))); k=coset[g]
            if dist<best.get(k,1e9)-1e-9: best[k]=dist
            for S,h in gens:
                N=M@S; vv=N@v0
                if -(v0[0]*vv[0]+v0[1]*vv[1]-v0[2]*vv[2])>math.cosh(maxd): continue
                kk=key(N)
                if kk not in seen: seen.add(kk); nf.append((N,mulperm(g,h)))
        fr=nf
    return edge,sorted(best.values())
INV=inv; E0=idp; e54,D54=dists(5,4,comp,a,c,t,cv,30,4.6)
order2=lambda x:next(y for y in G2 if m2(x,y)==(idp,0)); INV=order2; E0=(idp,0); ec,Dc=dists(10,4,m2,(a,1),(c,0),(t,1),cc,60,6.4)
print("{5,4} edge",round(e54,4),"distance classes / edge:",sorted(Counter(round(x/e54,3) for x in D54).items()))
print("cover edge",round(ec,4),"distance classes / edge:",sorted(Counter(round(x/ec,3) for x in Dc).items()))
def fccmean(A): return float(ce._site_pair_sum_mev(A,30))/(A*(A-1)/2)
for nm,n,ed,D in (("{5,4}",30,e54,D54),("cover",60,ec,Dc)):
    assert len(D)==n; m=sum(V(x/ed*d) for x in D if x>1e-6)/(n-1); f=fccmean(n)
    print(f"{nm}: A={n} mean pair energy {m:.4f} MeV, FCC ball {f:.4f}, ratio {m/f:.3f};  Z={n//2}: E_C {m*(n//2)*(n//2-1)/2:.1f} against {f*(n//2)*(n//2-1)/2:.1f} MeV")
