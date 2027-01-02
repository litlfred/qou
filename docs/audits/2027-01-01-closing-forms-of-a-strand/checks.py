"""Exact checks (arithmetic modulo the prime 1000003) for docs/audits/2027-01-01-closing-forms-of-a-strand.md.

Each check confirms a statement argued in the audit; none of them selects a value. Run: python3 checks.py (under a minute).
1. degree 2, dicyclic group of order 12;  2. degree 3, Heisenberg group of order 27 with Sklyanin's form;
3. SO_q(3) with a charge of order 3;  4. SO_q(4);  5. the twisted two-eigenvalue crossing in degree 3;
6. the twelve excluded points of Sklyanin's family.
"""
import itertools, random
P=1000003
def order_root(n,P):
    for g in range(2,1000):
        z=pow(g,(P-1)//n,P)
        if all(pow(z,n//f,P)!=1 for f in range(2,n+1) if n%f==0): return z
def rank(rows):
    piv={}
    for r in rows:
        r={k:v%P for k,v in r.items() if v%P}
        while r:
            k=min(r)
            if k in piv:
                f=r[k]
                for kk,v in piv[k].items():
                    w=(r.get(kk,0)-f*v)%P
                    if w: r[kk]=w
                    else: r.pop(kk,None)
            else:
                i=pow(r[k],P-2,P); piv[k]={a:b*i%P for a,b in r.items()}; break
    return len(piv),list(piv.values())
def act(mats,t):  # mats: list of n x n, one per factor; t dict word->coef
    out={}
    for w,c in t.items():
        for v in itertools.product(range(len(mats[0])),repeat=len(w)):
            x=c
            for m,a,b in zip(mats,v,w):
                x=x*m[a][b]%P
                if not x: break
            if x: out[v]=(out.get(v,0)+x)%P
    return {k:v for k,v in out.items() if v}
def cross(beta,t,i):
    out={}
    for w,c in t.items():
        for (a,b),x in beta[(w[i],w[i+1])].items():
            v=w[:i]+(a,b)+w[i+2:]; out[v]=(out.get(v,0)+c*x)%P
    return {k:v for k,v in out.items() if v}
def check(name,n,k,gens,beta,s,c,pi,eta,maxdeg):
    print('==',name)
    W=lambda m: itertools.product(range(n),repeat=m)
    print(' braid relation',all(cross(beta,cross(beta,cross(beta,{w:1},0),1),0)==cross(beta,cross(beta,cross(beta,{w:1},1),0),1) for w in W(3)))
    print(' crossing commutes with group',all(act([g,g],cross(beta,{w:1},0))==cross(beta,act([g,g],{w:1}),0) for g in gens for w in W(2)))
    print(' eta invariant',all(act([g]*k,eta)==eta for g in gens))
    ev=lambda t: sum(pi.get(w,0)*x for w,x in t.items())%P
    print(' pi invariant',all(ev(act([g]*k,{w:1}))==pi.get(w,0)%P for g in gens for w in W(k)))
    print(' W2 pi.crossing=c pi',all(ev(cross(beta,{w:1},i))==c*pi.get(w,0)%P for i in range(k-1) for w in W(k)),' (-c)^(k-1)s=1:',pow(-c%P,k-1,P)*s%P==1,' 1-c!=0:',(1-c)%P!=0)
    print(' W3 crossing^2!=1',any(cross(beta,cross(beta,{w:1},0),0)!={w:1} for w in W(2)))
    # antisymmetric quotients: rank of V^j / (beta_i - c)
    for j in range(2,k+2):
        rel=[]
        for w in W(j):
            for i in range(j-1):
                r=cross(beta,{w:1},i); r[w]=(r.get(w,0)-c)%P; rel.append(r)
        print('  rank Lambda^%d ='%j,n**j-rank(rel)[0],end='')
    print()
    # commutant of the group on V
    eq=[]
    for g in gens:
        for a in range(n):
            for b in range(n):
                r={}
                for m in range(n):
                    r[(a,m)]=(r.get((a,m),0)+g[m][b])%P; r[(m,b)]=(r.get((m,b),0)-g[a][m])%P
                eq.append(r)
    print(' dim End(V) =',n*n-rank(eq)[0])
    eq=[]
    for g in gens:
        for w in W(2):
            r=act([g,g],{w:1}); 
            eq.append({u:(r.get(u,0)-(u==w))%P for u in set(r)|{w}})
    print(' dim of invariant forms on V*V =',n*n-rank(eq)[0])
    # mixed partials from the left
    part={k:[eta]}
    for m in range(k-1,0,-1):
        L=[]
        for t in part[m+1]:
            for a in range(n): L.append({w[1:]:x for w,x in t.items() if w[0]==a})
        part[m]=rank(L)[1]
    pd=[1]+[len(part[m]) for m in range(1,k+1)]; print(' mixed partials by length',pd)
    # Hilbert series of T(V)/(d2 eta); I_t=V I_{t-1}+R V^{t-2}
    I=part[2]; dims=[1,n,n*n-len(I)]
    for t in range(3,maxdeg+1):
        L=[{(a,)+w:x for w,x in r.items()} for a in range(n) for r in I]+[{w+u:x for w,x in r.items()} for r in part[2] for u in W(t-2)]
        I=rank(L)[1]; dims.append(n**t-len(I))
    print(' vacuum ring ranks',dims)
    print(' alternating sums',[sum((-1)**j*pd[j]*(dims[t-j] if t>=j else 0) for j in range(k+1)) for t in range(1,maxdeg+1)])
# 1. dicyclic group of order 4m, t of order 2m
P=1000003
m=3; t=order_root(2*m,P); ti=pow(t,P-2,P)
gens=[[[t,0],[0,ti]],[[0,1],[P-1,0]]]
beta={(i,j):{(j,i): t if i==j else ti} for i in range(2) for j in range(2)}
check('degree 2, dicyclic group of order 12, antisymmetric form',2,2,gens,beta,t,(-ti)%P,{(0,1):1,(1,0):P-1},{(0,1):1,(1,0):P-1},8)
# 2. Heisenberg group of order 27
w=order_root(3,P)
g1=[[1,0,0],[0,w,0],[0,0,w*w%P]]; g2=[[0,0,1],[1,0,0],[0,1,0]]; z=[[w if i==j else 0 for j in range(3)] for i in range(3)]
beta={(i,j):{(j,i):w} for i in range(3) for j in range(3)}
def sgn(p): return 1 if p in((0,1,2),(1,2,0),(2,0,1)) else P-1
pi={p:sgn(p) for p in itertools.permutations(range(3))}
a,b,c=random.Random(1).sample(range(2,P),3)
eta={p:(a if sgn(p)==1 else b) for p in itertools.permutations(range(3))}; eta.update({(i,i,i):c for i in range(3)})
check('degree 3, Heisenberg group of order 27, Sklyanin form a,b,c=%s'%((a,b,c),),3,3,[g1,g2,z],beta,w,(-w)%P,pi,eta,6)
inv=lambda x: pow(x%P,P-2,P)
def null(rows,cols):
    _,pv=rank(rows); pv={min(r):r for r in pv}
    free=[c for c in cols if c not in pv]; out=[]
    for f in free:
        v={f:1}
        for c in sorted(pv,reverse=True):
            s=-sum(x*v.get(k,0) for k,x in pv[c].items() if k!=c)%P
            if s: v[c]=s
        out.append(v)
    return out
def analyse(name,n,k,beta,s,c,maxdeg,eigs):
    W=lambda m:list(itertools.product(range(n),repeat=m))
    print('==',name)
    print(' braid relation',all(cross(beta,cross(beta,cross(beta,{w:1},0),1),0)==cross(beta,cross(beta,cross(beta,{w:1},1),0),1) for w in W(3)))
    def poly(es):
        for w in W(2):
            t={w:1}
            for e in es:
                u=cross(beta,t,0)
                for a,x in t.items(): u[a]=(u.get(a,0)-e*x)%P
                t={a:b for a,b in u.items() if b}
            if t: return False
        return True
    print(' eigenvalues: all kill',poly(eigs),'; no proper subset kills',not any(poly(eigs[:i]+eigs[i+1:]) for i in range(len(eigs))))
    # left null: pi with pi beta_i=c pi ; right null: eta with beta_i eta=c eta
    L=[];Rr={}
    for i in range(k-1):
        for w in W(k):
            r=cross(beta,{w:1},i); r[w]=(r.get(w,0)-c)%P; L.append(r)
            for v,x in r.items(): Rr.setdefault((i,v),{})[w]=x
    pis=null(L,W(k)); etas=null(list(Rr.values()),W(k))
    print(' antisymmetric forms of degree k:',len(pis),' antisymmetric coforms:',len(etas),' (-c)^(k-1)s=1:',pow(-c%P,k-1,P)*s%P==1,' W3:',any(cross(beta,cross(beta,{w:1},0),0)!={w:1} for w in W(2)))
    rel=[]
    for w in W(k+1):
        for i in range(k):
            r=cross(beta,{w:1},i); r[w]=(r.get(w,0)-c)%P; rel.append(r)
    print(' rank Lambda^(k+1) =',n**(k+1)-rank(rel)[0])
    eta=etas[0]; part={k:[eta]}
    for m in range(k-1,0,-1):
        part[m]=rank([{w[1:]:x for w,x in t.items() if w[0]==a} for t in part[m+1] for a in range(n)])[1]
    pd=[1]+[len(part[m]) for m in range(1,k+1)]; I=part[2]; dims=[1,n,n*n-len(I)]
    for t in range(3,maxdeg+1):
        I=rank([{(a,)+w:x for w,x in r.items()} for a in range(n) for r in I]+[{w+u:x for w,x in r.items()} for r in part[2] for u in W(t-2)])[1]; dims.append(n**t-len(I))
    print(' mixed partials',pd,' ring ranks',dims,' alternating sums',[sum((-1)**j*pd[j]*(dims[t-j] if t>=j else 0) for j in range(k+1)) for t in range(1,maxdeg+1)])
    print(' eta',{w:x for w,x in eta.items()} if k==3 else len(eta))
def so(N,h,zeta):  # q=h^2
    q=h*h%P; qi=inv(q); hi=inv(h); d=(q-qi)%P; p=lambda i:N-1-i
    m=N//2; two=[ (N-2-2*i) for i in range(m)]; two=two+([0] if N%2 else [])+[-x for x in reversed(two)]  # 2 rho
    R={}
    def add(i,a,j,b,x): # e_{ia} (x) e_{jb}: maps x_a x_b -> x_i x_j
        R.setdefault((a,b),{}); R[(a,b)][(i,j)]=(R[(a,b)].get((i,j),0)+x)%P
    for i in range(N):
        for j in range(N):
            if i==j: add(i,i,i,i,q if i!=p(i) else 1)
            elif j!=p(i): add(i,i,j,j,1)
            else: add(i,i,j,j,qi)
            if i>j:
                add(i,j,j,i,d)
                e=two[i]-two[j]; add(i,j,p(i),p(j),-d*(pow(h,e,P) if e>=0 else pow(hi,-e,P)))
    beta={w:{(b,a):x*zeta%P for (a,b),x in R[w].items() if x} for w in R}
    return beta,q,qi
zz=order_root(3,P); h=12345
b,q,qi=so(3,h,zz)
analyse('SO_q(3) times charge of order 3, degree 3',3,3,b,zz*q*q%P,-zz*qi%P,6,[zz*q%P,-zz*qi%P,zz*qi*qi%P])
b,q,qi=so(4,h,1)
analyse('SO_q(4), degree 4 (no charge)',4,4,b,pow(q,3,P),-qi%P,5,[q,-qi%P,pow(qi,3,P)])
# twisted Hecke, r^3 q = 1
r=777; q=inv(pow(r,3,P)); qi=inv(q); p=4321; pij={(0,1):p,(1,2):p,(0,2):inv(p)}
b={}
for i in range(3):
    b[(i,i)]={(i,i):r*q%P}
    for j in range(i+1,3):
        b[(i,j)]={(j,i):r*pij[i,j]%P}; b[(j,i)]={(i,j):r*inv(pij[i,j])%P,(j,i):r*(q-qi)%P}
analyse('twisted two-eigenvalue crossing, degree 3',3,3,b,q*inv(r)*q*inv(r)%P,-r*qi%P,6,[r*q%P,-r*qi%P])
print(' q,p =',q,p)
# 6. the twelve points of Sklyanin's family at which the vacuum ring grows like 2^t (w is the primitive cube root from check 2)
print('== twelve points: ring ranks and mixed partials')
def family(a,b,c,maxdeg):
    eta={p:(a if sgn(p)==1 else b) for p in itertools.permutations(range(3))}; eta.update({(i,i,i):c for i in range(3)})
    I=rank([{u[1:]:x for u,x in eta.items() if u[0]==i} for i in range(3)])[1]; rel=I; dims=[1,3,9-len(I)]
    for t in range(3,maxdeg+1):
        I=rank([{(a,)+u:x for u,x in r.items()} for a in range(3) for r in I]+[{u+v:x for u,x in r.items()} for r in rel for v in itertools.product(range(3),repeat=t-2)])[1]; dims.append(3**t-len(I))
    return dims
twelve=[(1,0,0),(0,1,0),(0,0,1)]+[(1,pow(w3,i,P),pow(w3,j,P)) for w3 in [order_root(3,P)] for i in range(3) for j in range(3)]
print(' every ring has ranks 1,3,6,12,24,48,96:',all(family(*t,6)==[1]+[3*2**m for m in range(6)] for t in twelve))
