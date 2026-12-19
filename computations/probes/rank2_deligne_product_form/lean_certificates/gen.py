import sympy as sp, pickle, json, sys
q,p,s=sp.symbols('q p s')
s11,s12,s21,s22=sp.symbols('s11 s12 s21 s22')
YB=pickle.load(open('/tmp/ijqk/yb4.pkl','rb'))
exec(open('/tmp/ijqk/cert.py').read().split("c=sys.argv")[0].split("YB=pickle")[1].split("\n",1)[1])
certs={}
for line in open('/tmp/ijqk/certs.jsonl'):
    if line.startswith('{'):
        d=json.loads(line); certs[tuple(d['case'])]=d
for c in [("A","B","A"),("A","B","B"),("B","A","A"),("B","A","B")]:
    certs[c]=json.loads(sp.sstr(0) and __import__('subprocess').run(['python3','/tmp/ijqk/cert.py',*c],capture_output=True,text=True).stdout)
L={'col0':{'eq':s21-s11,'A':q**2*s11+s21,'B':q**2*s21+s11},
   'col1':{'eq':s22-s12,'A':q**2*s12+s22,'B':q**2*s22+s12},
   'row':{'eq':s12-s11,'A':p**2*s11+s12,'B':p**2*s12+s11}}
ATOMS=[(p,'p'),(q,'q'),(p**2-1,'(p^2-1)'),(q**2-1,'(q^2-1)'),(p**2+1,'(p^2+1)'),(q**2+1,'(q^2+1)'),(p**4+p**2+1,'(p^4+p^2+1)'),(q**4+q**2+1,'(q^4+q^2+1)')]
def atomize(R):
    # find exponents e and extra so R*extra = prod atom^e
    c,fl=sp.factor_list(R); ex={}
    irr={p:p,q:q,p-1:p**2-1,p+1:p**2-1,q-1:q**2-1,q+1:q**2-1,p**2+1:p**2+1,q**2+1:q**2+1,
         p**2-p+1:p**4+p**2+1,p**2+p+1:p**4+p**2+1,q**2-q+1:q**4+q**2+1,q**2+q+1:q**4+q**2+1}
    cnt={}
    for f,m in fl:
        key=None
        for k in irr:
            if sp.expand(f-k)==0: key=k;sg=1
            elif sp.expand(f+k)==0: key=k;sg=-1
            if key is not None: break
        assert key is not None,(f,R)
        if sg==-1: c=-c
        cnt[key]=cnt.get(key,0)+m
    extra=sp.Integer(1); atomexp={}
    for k,v in cnt.items(): atomexp[irr[k]]=max(atomexp.get(irr[k],0),v)
    for k,v in cnt.items(): pass
    # extra: for each atom product of its irreducible parts each to atomexp
    full=sp.Integer(1)
    for a,e in atomexp.items(): full*=a**e
    extra=sp.cancel(full*c/R)
    return c,atomexp,sp.factor(extra)
def lean(e): 
    s_=sp.sstr(sp.expand(e)).replace('**','^')
    return s_
def idx(k):
    r,cc=divmod(k,4); return f"({r//2}, {r%2}) ({cc//2}, {cc%2})"
out=[]
for c,d in sorted(certs.items()):
    sub=sub_for(*c)
    if d['kind']=='single':
        i=d['k']; Ei=YB[i]; P=Ei; ks=[(i,1)]
    else:
        i,j=d['i'],d['j']
        ki=strip(sp.expand(YB[i].subs(sub)))[1]/s**3
        kj=strip(sp.expand(YB[j].subs(sub)))[1]/s**3
        a,b=sp.sympify(d['a']),sp.sympify(d['b'])
        ks=[(i,sp.expand(a*kj)),(j,sp.expand(b*ki))]
        P=sum(m*YB[k] for k,m in ks)
    Ls=[L['col0'][c[0]],L['col1'][c[1]],L['row'][c[2]]]
    # reduce P modulo Ls over Q(p,q) with base s11 last
    G=sp.groebner(Ls,s22,s21,s12,s11,order='lex',domain='QQ(p,q)')
    Q_,r=sp.reduced(P,list(G.exprs),s22,s21,s12,s11,order='lex',domain='QQ(p,q)')
    r=sp.factor(r)
    # express P - r = sum Q_k G_k ; then G_k in terms of Ls: G are linear combos; recompute directly cofactors of Ls by solving
    cof=sp.symbols('c0:3')
    # solve for cofactors as quadratic forms: P - r = sum C_i L_i ; do via reduced with Ls themselves in suitable order fails; use linear algebra
    mons=[s11**2,s12**2,s21**2,s22**2,s11*s12,s11*s21,s11*s22,s12*s21,s12*s22,s21*s22]
    unk=[sp.Symbol(f'u{n}') for n in range(30)]
    Cs=[sum(unk[10*t+m]*mons[m] for m in range(10)) for t in range(3)]
    expr=sp.expand(P-r-sum(Cs[t]*Ls[t] for t in range(3)))
    eqs=sp.Poly(expr,s11,s12,s21,s22).coeffs()
    sol=sp.solve(eqs,unk,dict=True)[0]
    Cs=[sp.together(C.subs(sol).subs({u:0 for u in unk})) for C in Cs]
    rcoef=sp.cancel(r/s11**3)
    den=sp.lcm([sp.denom(sp.together(x)) for x in Cs+[rcoef]])
    R=sp.factor(sp.cancel(rcoef*den))
    cst,atomexp,extra=atomize(R)
    mult=sp.expand(den*extra)
    ks2=[(k,sp.expand(m*mult)) for k,m in ks]
    Cs2=[sp.expand(sp.cancel(C*den)*extra) for C in Cs]
    prod_=' * '.join(f'{n}^{atomexp[a]}' for a,n in ATOMS if a in atomexp and atomexp[a]>0) or '1'
    check=sp.expand(sum(m*YB[k] for k,m in ks2)-sum(Cs2[t]*Ls[t] for t in range(3))-cst*sp.Mul(*[a**e for a,e in atomexp.items()])*s11**3)
    out.append(dict(case=c,entries=[(idx(k),lean(m)) for k,m in ks2],cofs=[lean(-C) for C in Cs2],const=str(cst),prod=prod_,ok=check==0))
    print(c,check==0,cst,prod_,flush=True)
json.dump(out,open('/tmp/ijqk/lean_certs.json','w'))
