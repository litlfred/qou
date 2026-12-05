import sympy as sp, pickle, mpmath as mp, random
q=sp.symbols('q')
V=sp.symbols('f0 f1 f01 p0 p1 p01')
eqs=pickle.load(open('/tmp/g/eqs.pkl','rb'))
vals=[e.subs(q,2) for e in eqs]
F=sp.lambdify(V,vals,'mpmath')
mp.mp.dps=30
sols=[]
random.seed(1)
for t in range(400):
    x0=[mp.mpc(random.uniform(-4,4),random.uniform(-4,4)) for _ in range(6)]
    try:
        s=mp.findroot(lambda *a:F(*a),x0,tol=1e-20,maxsteps=60)
    except Exception: continue
    s=[mp.chop(v,1e-12) for v in s]
    if not any(all(abs(a-b)<1e-8 for a,b in zip(s,u)) for u in sols): sols.append(s)
print(len(sols))
for s in sols: print([mp.nstr(v,8) for v in s])
