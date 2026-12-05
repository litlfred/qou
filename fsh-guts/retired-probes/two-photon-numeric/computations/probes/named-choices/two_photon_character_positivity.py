from qou_substrate.precision import set_compute_dps  # noqa: E402
import sympy as sp, pickle, mpmath as mp, random
q=sp.symbols('q'); V=sp.symbols('f0 f1 f01 p0 p1 p01')
eqs=pickle.load(open('/tmp/g/eqs.pkl','rb'))
import importlib.util,sys
for qq in [sp.Integer(2),sp.Rational(111,100)]:
    vals=[e.subs(q,qq) for e in eqs]; F=sp.lambdify(V,vals,'mpmath'); set_compute_dps(30)
    qf=mp.mpf(qq.p)/qq.q; h=qf-1/qf
    # characters of photon on irreps: trivial, sign, 2dim trace
    # sigma0->q,sigma1->q ; V->1 ; sign: -1/q,-1/q, V->1; 2dim: need traces of s0,s1,V
    a=-1/(qf*(qf**2+1)); c=(qf**2-qf+1)*(qf**2+qf+1)/(qf**2+1)**2; d=qf**3/(qf**2+1)
    S0=mp.matrix([[qf,0],[0,-1/qf]]); S1=mp.matrix([[a,1],[c,d]])
    Vm=S0*mp.inverse(S1)
    tr=lambda M:M[0,0]+M[1,1]
    def chars(x0,x1,x01):
        return (1+x0*qf+x1*qf+x01, 1-(x0+x1)/qf+x01, 2+x0*tr(S0)+x1*tr(S1)+x01*tr(Vm))
    sols=[];random.seed(2)
    for t in range(300):
        x0=[mp.mpc(random.uniform(-4,4),random.uniform(-4,4))*(1 if qq==2 else 0.2) for _ in range(6)]
        try: s=mp.findroot(lambda *z:F(*z),x0,tol=1e-20,maxsteps=60)
        except Exception: continue
        s=[mp.chop(v,1e-12) for v in s]
        if not any(all(abs(x-y)<1e-8 for x,y in zip(s,u)) for u in sols): sols.append(s)
    print('q=',qq)
    for s in sols:
        real=all(abs(mp.im(v))<1e-12 for v in s)
        ca=chars(s[0],s[1],s[2]); cb=chars(s[3],s[4],s[5])
        if real:
            print('real', 'neutral' if abs(s[0])+abs(s[1])+abs(s[3])+abs(s[4])<1e-10 else 'non-neutral',
              [mp.nstr(mp.re(x),5) for x in ca],[mp.nstr(mp.re(x),5) for x in cb])
        else: print('complex')

print('--- exchange symmetry test')
for qq in [sp.Integer(2),sp.Rational(111,100)]:
    vals=[e.subs(q,qq) for e in eqs]; F=sp.lambdify(V,vals,'mpmath')
    sols=[];random.seed(3)
    for t in range(300):
        x0=[mp.mpc(random.uniform(-4,4),random.uniform(-4,4))*(1 if qq==2 else 0.2) for _ in range(6)]
        try: s=mp.findroot(lambda *z:F(*z),x0,tol=1e-20,maxsteps=60)
        except Exception: continue
        s=[mp.chop(v,1e-12) for v in s]
        if not any(all(abs(x-y)<1e-8 for x,y in zip(s,u)) for u in sols): sols.append(s)
    n=0
    for s in sols:
        sw=s[3:]+s[:3]
        ok=max(abs(v) for v in F(*sw))<1e-15
        n+=ok
    print(qq,len(sols),'closed under exchange:',n)
