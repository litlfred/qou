import sympy as sp, mpmath as mp, sys
mp.mp.dps = 50
q = sp.symbols('q', positive=True)
def J(N):
    # Le/Habiro form for the trefoil, in a = q^{-1}; checked against N=2,3 below
    a = 1/q
    s = sum(a**(-n*N) * sp.prod([(1 - a**(j-N)) for j in range(1, n+1)]) for n in range(N))
    return sp.expand(a**(1-N) * s)
assert sp.expand(J(2) - (q+q**3-q**4)) == 0
assert sp.expand(J(3) - (q**2+q**5-q**7+q**8-q**9-q**10+q**11)) == 0
q0 = mp.mpf('1.1099785827513808')
def brk(k): return (q**(k)-q**(-k))/(q-q**-1)
K = int(sys.argv[1]) if len(sys.argv) > 1 else 14
partial = mp.mpf(0)
for N in range(1, K+1):
    JN = J(N)
    num, den = sp.fraction(sp.together(JN))
    P = sp.Poly(num, q)
    roots = [r for r in sp.real_roots(P) if r > 1]
    val = sp.lambdify(q, JN, 'mpmath')(q0)
    k = N-1
    wk = sp.lambdify(q, brk(k+1)/brk(2)**k, 'mpmath')(q0)
    term = wk*mp.log(abs(val))
    partial += term
    print(f"N={N:2d} deg={int(sp.degree(P,q)):4d} roots>1={[sp.N(r,12) for r in roots]} J(q0)={mp.nstr(val,15)} log|J|={mp.nstr(mp.log(abs(val)),12)} w_k={mp.nstr(wk,10)} partial={mp.nstr(partial,20)}", flush=True)
