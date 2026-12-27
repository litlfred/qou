import sympy as sp
q,t1,t2,t=sp.symbols('q t1 t2 t')
M=sp.Matrix
# ---------- words: (gen, sign)
wE=[(0,1),(1,1),(0,1)]; wMu=[(0,1)]*4+[(1,-1)]; wC0=[(0,1),(0,1),(1,-1),(0,1),(1,-1)]
wTau=[(0,1)]*6+[(1,-1)]
words={'e':wE,'mu':wMu,'C0':wC0,'tau':wTau}
writhe={k:sum(s for _,s in w) for k,w in words.items()}
print('writhe',writhe)
# ---------- genZ / imgZ
genZ={(0,1):M([[1,1],[0,1]]),(0,-1):M([[1,-1],[0,1]]),(1,1):M([[1,0],[-1,1]]),(1,-1):M([[1,0],[1,1]])}
def img(gen,w):
    R=sp.eye(2)
    for x in w: R=R*gen[x]
    return R
for k,w in words.items(): Z=img(genZ,w); print('imgZ',k,Z.tolist(),'tr',Z.trace())
# PSL(2,5) order
def psl5(Z):
    A=Z.applyfunc(lambda x:x%5); P=sp.eye(2)
    for n in range(1,11):
        P=(P*A).applyfunc(lambda x:x%5)
        if P==sp.eye(2) or P==M([[4,0],[0,4]]): return n
for k,w in words.items(): print('pslOrder',k,psl5(img(genZ,w)))
# linking numbers: components via permutation
def perm(w):
    p=[0,1,2]
    for g,_ in w:
        p=[ (p[i]) for i in range(3)]
    return None
def lk(w):
    # track strand positions; crossing between strands of different components
    import itertools
    pos=list(range(3)); traj=[]
    # permutation
    perm=list(range(3))
    for g,s in w:
        perm[g],perm[g+1]=perm[g+1],perm[g]
    # strand starting at position i ends at position perm.index(i)? compute cycles of map start->end
    st=list(range(3)); end={}
    cur=list(range(3))  # cur[pos]=strand id
    for g,s in w: cur[g],cur[g+1]=cur[g+1],cur[g]
    f={cur[p]:p for p in range(3)}  # strand starting at cur[p] ends at p -> next strand starts at p
    comp={};c=0
    for i in range(3):
        if i in comp: continue
        j=i
        while j not in comp: comp[j]=c; j=f[j]
        c+=1
    cur=list(range(3)); tot=0
    for g,s in w:
        a,b=cur[g],cur[g+1]
        if comp[a]!=comp[b]: tot+=s
        cur[g],cur[g+1]=cur[g+1],cur[g]
    return c, sp.Rational(tot,2)
for k,w in words.items(): print('components,lk',k,lk(w))
# ---------- massWord (MassReadingForced)
r21a=M([[q,1],[0,-1/q]]); r21b=M([[-1/q,0],[1,q]]); r21bI=M([[-q,0],[1,1/q]])
r21aI=r21a.inv()
gH={(0,1):r21a,(1,1):r21b,(1,-1):r21bI,(0,-1):r21aI}
y3=(q**4+1)/(q**2+1)**2; y21=q**2/(q**2+1)**2
def mass(w,wr): Mx=img(gH,w); return sp.factor(sp.simplify((q+1/q)**3*q**(-2*wr)*(y3*q**wr+y21*Mx.trace())))
m={k:mass(w,writhe[k]) for k,w in words.items()}
for k in m: print('mass',k,m[k])
ref={'e':(q**2+1)*(q**4+1)/q**6,'mu':(q**2+1)*(q**8+q**4-q**2+1)/q**12,'C0':(q**2+1)*(q**10-q**8+2*q**6-q**4+2*q**2-1)/q**8}
for k in ref: assert sp.simplify(m[k]-ref[k])==0, k
print('SANITY mass e,mu,C0 reproduce Lean: OK')
mt=m['tau']
print('q^? * m_tau numerator:', sp.factor(sp.together(mt)))
print('m(1):',{k:m[k].subs(q,1) for k in m})
vals=[m['e'].subs(q,1),m['mu'].subs(q,1),m['tau'].subs(q,1)]
Q=sum(vals)/sum(sp.sqrt(v) for v in vals)**2; print('Koide Q(1) e,mu,tau =',sp.nsimplify(Q))
for a,b in [('tau','mu'),('tau','e'),('mu','e')]:
    print('m_%s - m_%s ='%(a,b), sp.factor(sp.simplify(m[a]-m[b])))
print('C0 rel check: m_C0-m_e - q^4(m_e-m_mu)=',sp.simplify(m['C0']-m['e']-q**4*(m['e']-m['mu'])))
r=sp.factor(sp.simplify((m['tau']-m['mu'])/(m['mu']-m['e']))); print('(m_tau-m_mu)/(m_mu-m_e)=',r)
r2=sp.factor(sp.simplify((m['tau']-m['e'])/(m['e']-m['mu']))); print('(m_tau-m_e)/(m_e-m_mu)=',r2)
# ---------- J at i
I=sp.I
J={k:sp.simplify(m[k]/(q**2+1)) for k in m}
for k in J: print('J',k,sp.factor(J[k]),' J(i)=',sp.simplify(J[k].subs(q,I)),' 2-tr=',2-img(genZ,words[k]).trace())
print('J_tau(i)/J_mu(i)=',sp.simplify(J['tau'].subs(q,I)/J['mu'].subs(q,I)))
print('J(-i):',{k:sp.simplify(J[k].subs(q,-I)) for k in J})
