"""Exact: for each excluded value pair on the four-dimensional blocks, a certificate entry and cofactors. Reads ops.pkl, writes cases.pkl. Run second."""
import sympy as sp, pickle, itertools
q=sp.symbols('q'); B=sp.symbols('bSSS bAAS bASA bSAA')
ops=pickle.load(open('ops.pkl','rb'))
def rel(v,typ):
    return {'one':v-1,'up':v+q**2,'dn':q**2*v+1}[typ]
excl=[('one','up'),('one','dn'),('up','one'),('dn','one'),('up','up'),('dn','dn')]
ok_factors={q,q**2+1,q**4+q**2+1,q**2-1,q-1,q+1,q**2-q+1,q**2+q+1}
def reduce_in(E,v,typ):
    r=sp.Poly(rel(v,typ),v); P=sp.Poly(E,v); d=P.degree()
    lcpow = 0 if typ!='dn' else 2*d
    Pm=sp.Poly(sp.expand(q**lcpow*E),v)
    Q,Rm=sp.div(Pm,r)
    assert sp.expand(Q.as_expr()*rel(v,typ)+Rm.as_expr()-q**lcpow*E)==0
    return lcpow,sp.expand(Q.as_expr()),sp.expand(Rm.as_expr())
out={}
for nm in ['p1','p2','p3','p4']:
    T1,T2,D=ops[nm]
    syms=sorted(set().union(*[D[i,j].free_symbols for i in range(4) for j in range(4)])-{q},key=str)
    x,y=syms
    for cx,cy in excl:
        found=None
        for i in range(4):
            for j in range(4):
                E=D[i,j]
                if E==0: continue
                m1,A,R1=reduce_in(E,x,cx)
                m2,Bq,R2=reduce_in(R1,y,cy)
                R2=sp.expand(R2)
                if R2==0: continue
                c,fl=sp.factor_list(R2)
                if all(f in ok_factors for f,_ in fl) and R2.free_symbols<= {q}:
                    # total: q^(m1+m2) E = q^m2 A rx + Bq ry + R2
                    found=(i,j,m1,m2,A,Bq,R2,c,fl); break
            if found: break
        assert found, (nm,cx,cy)
        out[(nm,cx,cy)]=(x,y)+found
        print(nm,cx,cy,found[:4],found[7],found[8])
pickle.dump(out,open('cases.pkl','wb'))
