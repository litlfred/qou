import sympy as sp, pickle, itertools, sys, json
q,p,s,Q=sp.symbols('q p s Q')
s11,s12,s21,s22=sp.symbols('s11 s12 s21 s22')
YB=pickle.load(open('/tmp/ijqk/yb4.pkl','rb'))
ALLOWED=[p-1,p+1,p,q,q-1,q+1,q**2+1,p**2+1,p**2+p+1,p**2-p+1,q**2+q+1,q**2-q+1,s]
def sub_for(c1,c2,c3):
    r={'eq':(1,1),'A':(1,-p**2),'B':(-p**2,1)}[c3]
    col={'eq':(1,1),'A':(1,-q**2),'B':(-q**2,1)}
    a,b=col[c1]; c,d=col[c2]
    return {s11:r[0]*a*c*s,s21:r[0]*b*c*s,s12:r[1]*a*c*s,s22:r[1]*a*d*s}
def strip(e):
    c,fl=sp.factor_list(e)
    keep=sp.Integer(1); rem=sp.Integer(c)
    for f,m in fl:
        if any(sp.expand(f-g)==0 or sp.expand(f+g)==0 for g in ALLOWED): rem*=f**m
        else: keep*=f**m
    return sp.expand(keep), rem
def extgcd_cof(f,g,x):
    # returns (a,b,h) with a f + b g = h, h = gcd*const, over Q(p) cleared... univariate in x with coeffs in Q[other]
    # use sympy over fraction field then clear denominators
    a,b,h=sp.gcdex(f,g,x)
    den=sp.lcm([sp.denom(sp.together(t)) for t in (a,b,h)])
    return [sp.expand(sp.cancel(t*den)) for t in (a,b,h)]
def run(c):
    sub=sub_for(*c)
    E={}
    for k in range(16):
        e=sp.expand(YB[k].subs(sub))
        if e==0: continue
        kp,rem=strip(e)
        if kp.free_symbols-{p,q}: raise Exception('s left')
        E[k]=(kp,rem)
    # all entries stripped to keep parts; if any keep==1, single-entry contradiction
    for k,(kp,rem) in E.items():
        if kp==1: return {'kind':'single','k':k,'rem':str(rem)}
    ks=list(E)
    # eliminate q via resultant (use q directly)
    best=None
    for i,j in itertools.combinations(ks,2):
        fi,fj=E[i][0],E[j][0]
        if sp.degree(sp.gcd(fi,fj),q)>0 or sp.gcd(fi,fj).free_symbols: 
            if sp.gcd(fi,fj)!=1: continue
        # a fi + b fj = h(p) in Q[p,q]: gcdex over Q(p)[q]
        a,b,h=extgcd_cof(fi,fj,q)
        if h.has(q): continue
        hk,hr=strip(h)
        if hk==1: return {'kind':'pair','i':i,'j':j,'a':str(a),'b':str(b),'h':str(sp.factor(h))}
        if best is None: best=(i,j,a,b,hk)
    return {'kind':'none','best':str(best[4]) if best else None}
c=sys.argv[1:4]
print(json.dumps({'case':c,**run(c)}))
