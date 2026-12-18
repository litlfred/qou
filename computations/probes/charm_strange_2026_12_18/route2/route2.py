"""Route 2: separate up-type words. Exact sympy. PDG/XZZ numbers appear ONLY in the final block.
Run: python3 -I route2.py > route2.out.txt
"""
import sympy as sp
from sympy import kronecker_product as kp

q = sp.symbols('q', positive=True)
h = q - 1/q
I2 = sp.eye(2)
K = sp.diag(q, 1/q)
# Hecke-normalised R-check on V⊗V, basis (++, +-, -+, --): (R - q)(R + 1/q) = 0
R = sp.Matrix([[q, 0, 0, 0], [0, 0, 1, 0], [0, 1, h, 0], [0, 0, 0, q]])
assert sp.simplify((R - q*sp.eye(4))*(R + sp.eye(4)/q)) == sp.zeros(4)
Rinv = sp.simplify(R.inv())

def gen(n, i, inv=False):
    """sigma_i (0-based) acting on V^{⊗n}."""
    M = Rinv if inv else R
    left = sp.eye(2**i); right = sp.eye(2**(n - i - 2))
    return kp(kp(left, M), right)

def rho(n, word):
    """word: list of (i, ±1)."""
    M = sp.eye(2**n)
    for i, e in word:
        M = M * gen(n, i, e < 0)
    return M

def trM(n, word):
    Kn = K
    for _ in range(n - 1):
        Kn = kp(Kn, K)
    return sp.factor(sp.simplify((Kn*rho(n, word)).trace() / (q + 1/q)**n))

# Markov checks
z = sp.factor(trM(2, [(0, 1)])); zb = sp.factor(trM(2, [(0, -1)]))
print('z  =', z, '  check q^3/(q^2+1):', sp.simplify(z - q**3/(q**2+1)) == 0)
print('zb =', zb, '  check z - h:', sp.simplify(zb - (z - h)) == 0)
assert sp.simplify(trM(3, [(0, 1)]) - z) == 0  # inclusion B2 -> B3 keeps tr_M

def s0(n): return [(0, 1)]*n
e  = [(0, 1), (1, 1), (0, 1)]
mu = s0(4) + [(1, -1)]
tau = s0(6) + [(1, -1)]
D = {1: e, 2: mu, 3: tau}
# conjugacy check e ~ sigma0^2 sigma1 (trace level)
assert sp.simplify(trM(3, e) - trM(3, s0(2) + [(1, 1)])) == 0
A = {k: sp.factor(trM(2, s0(2*k))) for k in (1, 2, 3)}
print('A_k = tr_M(sigma0^{2k}) in B2:', A)
mD = {k: sp.factor(trM(3, D[k])) for k in D}
for k in D:
    eps = 1 if k == 1 else -1
    print(f'tr(D_{k}) =', mD[k], ' == (z or zb)*A_k:', sp.simplify(mD[k] - (z if eps > 0 else zb)*A[k]) == 0)

cands = {
    'C0 U=D':              {k: D[k] for k in D},
    'C1 U=nu (sigma0)':    {k: [(0, 1)] for k in D},
    'C2 complement stab':  {1: s0(2) + [(1, -1)], 2: s0(4) + [(1, 1)], 3: s0(6) + [(1, 1)]},
    'C3 boson core B2':    {k: s0(2*k) for k in D},
}
results = {}
for conv, (wp, wm) in [('primary w+=1/q,w-=q', (1/q, q)), ('alt w+=q,w-=1/q', (q, 1/q))]:
    print('\n==== weight convention:', conv)
    for name, U in cands.items():
        mU = {k: trM(3, U[k]) for k in U}
        Mp = {k: sp.factor(mU[k]*wp) for k in U}
        Mm = {k: sp.factor(mD[k]*wm) for k in U}
        h12 = sp.factor(sp.simplify(Mp[2]*Mm[1]/(Mp[1]*Mm[2])))
        h23 = sp.factor(sp.simplify(Mp[3]*Mm[2]/(Mp[2]*Mm[3])))
        minor12 = sp.factor(sp.simplify(Mp[2]*Mm[1] - Mp[1]*Mm[2]))
        rat = {k: sp.factor(sp.simplify(Mp[k]/Mm[k])) for k in U}
        print(f'\n-- {name}')
        for k in U:
            print(f'   M({k},+) = {Mp[k]}    M({k},-) = {Mm[k]}    up/down = {rat[k]}')
        print('   h12 =', h12, '   h23 =', h23, '   minor12 =', minor12)
        # orderings at q>1: solve sign of (ratio-1) and monotonicity
        def region(expr):
            return sp.solve_univariate_inequality(sp.simplify(expr) > 0, q, relational=False).intersect(sp.Interval.open(1, sp.oo))
        T1 = region(1 - rat[1]); T2 = region(rat[2] - 1); T3 = region(rat[3] - 1)
        S1 = region(Mm[2] - Mm[1]).intersect(region(Mm[3] - Mm[2]))
        S2 = region(Mp[2] - Mp[1]).intersect(region(Mp[3] - Mp[2]))
        print('   T1 u<d on', T1, '| T2 c>s on', T2, '| T3 t>b on', T3)
        print('   S1 d<s<b on', S1, '| S2 u<c<t on', S2)
        results[(conv, name)] = dict(h12=h12, h23=h23, rat=rat, Mp=Mp, Mm=Mm)

# ---------------------------------------------------------------------------------------------
print('\n\n######## PREREGISTERED DATA COMPARISON (PREREGISTRATION.md §5) ########')
q0 = sp.Rational('1.10997858275')
# Xing, Zhang, Zhou, arXiv:1112.3112, running MS-bar masses at mu = M_Z (central values; MeV)
obs_m = dict(u=sp.Rational('1.38'), d=sp.Rational('2.82'), s=sp.Rational(57), c=sp.Rational(638),
             b=sp.Rational(2860), t=sp.Rational(172100))
obs = {'h12': obs_m['c']*obs_m['d']/(obs_m['u']*obs_m['s']), 'h23': obs_m['t']*obs_m['s']/(obs_m['c']*obs_m['b']),
       'u/d': obs_m['u']/obs_m['d'], 'c/s': obs_m['c']/obs_m['s'], 't/b': obs_m['t']/obs_m['b']}
tol = sp.log(sp.Rational(5, 4))
for name in cands:
    r = results[('primary w+=1/q,w-=q', name)]
    pred = {'h12': r['h12'], 'h23': r['h23'], 'u/d': r['rat'][1], 'c/s': r['rat'][2], 't/b': r['rat'][3]}
    ok = True
    line = []
    for key in obs:
        p = sp.N(sp.sympify(pred[key]).subs(q, q0), 8); o = sp.N(obs[key], 6)
        dev = sp.N(sp.log(p/o), 4) if p > 0 else sp.oo
        good = p > 0 and abs(sp.log(p/o)) <= tol
        ok = ok and bool(good)
        line.append(f'{key}: pred {p} obs {o} ln-dev {dev} {"ok" if good else "MISS"}')
    print(f'\n{name}: ' + ('PASS' if ok else 'FAIL'))
    for l in line:
        print('   ', l)
