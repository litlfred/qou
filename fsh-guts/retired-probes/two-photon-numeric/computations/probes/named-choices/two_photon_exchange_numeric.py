from qou_substrate.precision import set_compute_dps  # noqa: E402
import sympy as sp, pickle, mpmath as mp, random
q=sp.symbols('q'); V=sp.symbols('f0 f1 f01 p0 p1 p01')
eqs=pickle.load(open('/tmp/g/eqs.pkl','rb')); set_compute_dps(30)
for qq in [sp.Integer(2),sp.Rational(111,100)]:
    F=sp.lambdify(V,[e.subs(q,qq) for e in eqs],'mpmath')
    sols=[];random.seed(3)
    for t in range(250):
        x0=[mp.mpc(random.uniform(-4,4),random.uniform(-4,4))*(1 if qq==2 else 0.2) for _ in range(6)]
        try: s=mp.findroot(lambda *z:F(*z),x0,tol=1e-20,maxsteps=60)
        except Exception: continue
        s=[mp.chop(v,1e-12) for v in s]
        if not any(all(abs(x-y)<1e-8 for x,y in zip(s,u)) for u in sols): sols.append(s)
    n=sum(1 for s in sols if max(abs(v) for v in F(*(s[3:]+s[:3])))<1e-12)
    print(qq,len(sols),'closed under exchange:',n,flush=True)
