# Higgs third-candidate search (S4, 2026-12-04; gap map §7). Exact sympy, no floats.
# Enumerates reduced 3-strand words of length <= 7 whose closure has two components and
# linking number 0, and tests the Jones (Kauffman bracket) symmetry A <-> 1/A, a necessary
# condition for amphichirality. Run: python3 -I computations/probes/higgs_lk0_two_component_search.py
import itertools, sympy as sp
A=sp.symbols('A')
def perm(w):
    p=[0,1,2]
    for (i,e) in w:
        p[i],p[i+1]=p[i+1],p[i]
    return p
def comps(w):
    # cycles of permutation strand positions
    pos=list(range(3)); 
    # track where strand at bottom goes
    p=[0,1,2]
    for (i,e) in w: p[i],p[i+1]=p[i+1],p[i]
    # p[pos]=strand label at pos after word; closure cycles
    seen=set();c=0
    sigma={p[k]:k for k in range(3)}
    for s in range(3):
        if s in seen: continue
        c+=1;x=s
        while x not in seen: seen.add(x); x=sigma[x]
    return c,sigma
def comp_of(w):
    c,sigma=comps(w); lab={};k=0
    for s in range(3):
        if s in lab: continue
        x=s
        while x not in lab: lab[x]=k; x=sigma[x]
        k+=1
    return lab
def linksum(w):
    lab=comp_of(w); p=[0,1,2]; tot=0
    for (i,e) in w:
        a,b=p[i],p[i+1]
        if lab[a]!=lab[b]: tot+=e
        p[i],p[i+1]=b,a
    return tot
def bracket(w):
    # Kauffman bracket of closure: arcs labelled; each crossing joins 4 endpoints
    n=3; k=len(w)
    # endpoints: level j (0..k) position i -> node id
    node=lambda j,i: j*3+i
    tot=0
    for st in itertools.product((0,1),repeat=k):
        par=list(range(3*(k+1)))
        def f(x):
            while par[x]!=x: par[x]=par[par[x]]; x=par[x]
            return x
        def u(a,b): par[f(a)]=f(b)
        for j,(i,e) in enumerate(w):
            for m in range(3):
                if m not in (i,i+1): u(node(j,m),node(j+1,m))
            a,b,c,d=node(j,i),node(j,i+1),node(j+1,i),node(j+1,i+1)
            # A-smoothing for positive crossing: vertical? choose convention: s=0 -> vertical (a-c,b-d), s=1 -> horizontal (a-b,c-d)
            s=st[j]
            if s==0: u(a,c);u(b,d)
            else: u(a,b);u(c,d)
        for m in range(3): u(node(k,m),node(0,m))
        loops=len({f(x) for x in range(3*(k+1))})
        # weight: for sigma (e=+1) vertical smoothing gets A, horizontal A^-1; reversed for e=-1
        wt=1
        for j,(i,e) in enumerate(w):
            wt*= A**(e if st[j]==0 else -e)
        tot+=wt*(-A**2-A**-2)**(loops-1)
    return sp.expand(tot)
def jones(w):
    wr=sum(e for _,e in w)
    return sp.expand((-A**3)**(-wr)*bracket(w))
letters=[(0,1),(0,-1),(1,1),(1,-1)]
seen={}
for L in range(2,8):
    for w in itertools.product(letters,repeat=L):
        if any(w[k][0]==w[k+1][0] and w[k][1]==-w[k+1][1] for k in range(L-1)): continue
        if not ({0,1} <= {i for i,_ in w}): continue
        c,_=comps(w)
        if c!=2 or linksum(w)!=0: continue
        J=jones(w)
        key=sp.srepr(J)
        if key in seen: continue
        seen[key]=w
        amph = sp.simplify(J - J.subs(A,1/A))==0
        trivial = sp.simplify(J-(-A**2-A**-2))==0
        print(L, w, 'Jones(A)=',J, 'amph-symmetric' if amph else 'chiral', 'UNLINK' if trivial else '')
