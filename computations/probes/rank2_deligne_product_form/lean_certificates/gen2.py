import sympy as sp, pickle, json
q,p,s=sp.symbols('q p s')
s11,s12,s21,s22=sp.symbols('s11 s12 s21 s22')
YB=pickle.load(open('/tmp/ijqk/yb4.pkl','rb'))
certs={tuple(c['case']):c for c in json.load(open('/tmp/ijqk/lean_certs.json'))}
old={}
for line in open('/tmp/ijqk/certs.jsonl'):
    if line.startswith('{'): dd=json.loads(line); old[tuple(dd['case'])]=dd
exec(open('/tmp/ijqk/gen.py').read().split("def lean(e)")[0].split("ATOMS=")[0].split("certs={}")[0].replace("YB=pickle.load(open('/tmp/ijqk/yb4.pkl','rb'))",""))
exec("ATOMS="+open('/tmp/ijqk/gen.py').read().split("ATOMS=")[1].split("def lean(e)")[0])
def lean(e): return sp.sstr(sp.expand(e)).replace('**','^')
def idx(k):
    r,cc=divmod(k,4); return f"({r//2}, {r%2}) ({cc//2}, {cc%2})"
import subprocess
for c in [("A","B","A"),("A","B","B"),("B","A","A"),("B","A","B")]:
    old[c]=json.loads(subprocess.run(['python3','/tmp/ijqk/cert.py',*c],capture_output=True,text=True).stdout)
out=[]
for c in sorted(old):
    dd=old[c]; sub=sub_for(*c)
    if dd['kind']=='single': ks=[(dd['k'],sp.Integer(1))]
    else:
        i,j=dd['i'],dd['j']
        ki=strip(sp.expand(YB[i].subs(sub)))[1]/s**3; kj=strip(sp.expand(YB[j].subs(sub)))[1]/s**3
        ks=[(i,sp.expand(sp.sympify(dd['a'])*kj)),(j,sp.expand(sp.sympify(dd['b'])*ki))]
    # substitutions
    S={}; steps=[]
    if c[0]=='eq': S[s21]=s11; steps.append(('s21','s11','hc0'))
    elif c[0]=='A': S[s21]=-q**2*s11; steps.append(('s21','-q^2 * s11','hc0'))
    else: S[s11]=-q**2*s21; steps.append(('s11','-q^2 * s21','hc0'))
    if c[1]=='eq': S[s22]=s12; steps.append(('s22','s12','hc1'))
    elif c[1]=='A': S[s22]=-q**2*s12; steps.append(('s22','-q^2 * s12','hc1'))
    else: S[s12]=-q**2*s22; steps.append(('s12','-q^2 * s22','hc1'))
    row={'eq':s12-s11,'A':p**2*s11+s12,'B':p**2*s12+s11}[c[2]]
    r=sp.expand(row.subs(S))
    u=[v for v in (s11,s21) if v not in S][0]; v=[w for w in (s12,s22) if w not in S][0]
    P=sp.expand(sum(m*YB[k] for k,m in ks).subs(S))
    # try to subst via row if coefficient of v or u is ±1
    cu=r.coeff(u); cv=r.coeff(v); rowsub=None
    if cv in (1,-1): rowsub=(v, sp.expand(-(r-cv*v)/cv)); 
    elif cu in (1,-1): rowsub=(u, sp.expand(-(r-cu*u)/cu))
    if rowsub:
        P2=sp.expand(P.subs({rowsub[0]:rowsub[1]})); base=u if rowsub[0]==v else v
        C=sp.factor(sp.cancel(P2/base**3)); cof=sp.Integer(0); mult=sp.Integer(1)
    else:
        # r = cu*u + cv*v ; eliminate v: cu*u = -cv*v. P(u,v) homogeneous cubic. multiply by cv^3: substitute v -> -cu u / cv
        base=u
        P2=sp.expand(P.subs({v:-cu*u/cv})*cv**3)
        C=sp.factor(sp.cancel(P2/base**3)); mult=cv**3
        cof=sp.cancel((P*cv**3 - C*base**3)/r); assert sp.denom(sp.together(cof))==1
    cst,atomexp,extra=atomize(C)
    ks2=[(k,sp.expand(m*mult*extra)) for k,m in ks]
    cofs=sp.expand(cof*extra)
    prod_=' * '.join(f'{n}^{atomexp[a]}' for a,n in ATOMS if a in atomexp and atomexp[a]>0) or '1'
    # verify
    P3=sp.expand(sum(m*YB[k] for k,m in ks2).subs(S))
    if rowsub: P3=sp.expand(P3.subs({rowsub[0]:rowsub[1]})); chk=sp.expand(P3-cst*sp.Mul(*[a**e for a,e in atomexp.items()])*base**3)
    else: chk=sp.expand(P3-cofs*r-cst*sp.Mul(*[a**e for a,e in atomexp.items()])*base**3)
    rs=None if not rowsub else (str(rowsub[0]),lean(rowsub[1]))
    out.append(dict(case=c,steps=steps,rowsub=rs,rowcof=lean(-cofs) if not rowsub else None,base=str(base),
        entries=[(idx(k),lean(m)) for k,m in ks2],const=str(cst),prod=prod_,ok=chk==0,
        size=sum(len(lean(m)) for _,m in ks2)+(0 if rowsub else len(lean(cofs)))))
    print(c,chk==0,out[-1]['size'],flush=True)
json.dump(out,open('/tmp/ijqk/lean_certs2.json','w'))
