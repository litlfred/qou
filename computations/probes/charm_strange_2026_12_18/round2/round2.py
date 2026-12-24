"""Round 2: electron-word and tau-word sensitivity of the route-2 C2 rule, framing check, bar/jet check.
Exact sympy, symbolic q. Empirical numbers appear ONLY in the final preregistered block.
Run: python3 -I round2.py > round2.out.txt
"""
import sympy as sp
from sympy import kronecker_product as kp

q = sp.symbols('q', positive=True)
h = q - 1/q
K = sp.diag(q, 1/q)
R = sp.Matrix([[q, 0, 0, 0], [0, 0, 1, 0], [0, 1, h, 0], [0, 0, 0, q]])   # Hecke-normalised R-check
assert sp.simplify((R - q*sp.eye(4))*(R + sp.eye(4)/q)) == sp.zeros(4)
Rinv = sp.simplify(R.inv())

def gen(n, i, inv):
    return kp(kp(sp.eye(2**i), Rinv if inv else R), sp.eye(2**(n - i - 2)))

def trM(n, word):
    M = sp.eye(2**n)
    for i, e in word:
        M = M*gen(n, i, e < 0)
    Kn = K
    for _ in range(n - 1):
        Kn = kp(Kn, K)
    return sp.factor(sp.simplify((Kn*M).trace()/(q + 1/q)**n))

def writhe(word): return sum(e for _, e in word)
def flip(word, pos):
    w = list(word); i, e = w[pos]; w[pos] = (i, -e); return w
def s0(n): return [(0, 1)]*n

z = trM(2, [(0, 1)]); zb = trM(2, [(0, -1)])
print('z =', z, ' zbar =', zb, ' z/zbar =', sp.factor(z/zb))
wp, wm = 1/q, q          # primary weight convention
wp2, wm2 = q, 1/q        # alternative

def region(expr):
    return sp.solve_univariate_inequality(sp.simplify(expr) > 0, q, relational=False).intersect(sp.Interval.open(1, sp.oo))

def evaluate(label, D, U, conv=(wp, wm), normalised=False):
    """D, U: dict k -> word in B3. Returns r_k, h12, h23 and ordering regions."""
    r = {}
    for k in D:
        ratio = trM(3, U[k])/trM(3, D[k])
        if normalised:   # Markov-invariant (framing-free) normalisation: factor (zbar/z)^{(e_U - e_D)/2}
            de = writhe(U[k]) - writhe(D[k]); assert de % 2 == 0
            ratio = ratio*(zb/z)**sp.Rational(de, 2)
        r[k] = sp.factor(sp.simplify(ratio*conv[0]/conv[1]))
    h12 = sp.factor(sp.simplify(r[2]/r[1])); h23 = sp.factor(sp.simplify(r[3]/r[2]))
    T1 = region(1 - r[1]); T2 = region(r[2] - 1); T3 = region(r[3] - 1)
    print(f'\n-- {label}')
    print('   r =', [r[k] for k in (1, 2, 3)], '\n   h12 =', h12, '  h23 =', h23)
    print('   u<d on', T1, '| c>s on', T2, '| t>b on', T3)
    return dict(r=r, h12=h12, h23=h23, T=(T1, T2, T3))

mu = s0(4) + [(1, -1)]; tauK5 = s0(6) + [(1, -1)]; tauK7 = s0(5) + [(1, 1), (0, 1)]
e = [(0, 1), (1, 1), (0, 1)]
# conjugacy / trace sanity
assert sp.simplify(trM(3, e) - trM(3, s0(2) + [(1, 1)])) == 0
assert sp.simplify(trM(3, [(1, 1), (0, 1), (1, 1)]) - trM(3, e)) == 0          # σ1σ0σ1 = σ0σ1σ0
assert sp.simplify(trM(3, tauK7) - trM(3, s0(6) + [(1, 1)])) == 0             # K7 ~ σ0^6 σ1
assert sp.simplify(trM(3, flip(e, 1)) - trM(3, s0(2) + [(1, -1)])) == 0       # σ0σ1⁻¹σ0 ~ σ0²σ1⁻¹
print('trace checks passed: e ~ σ0²σ1, σ1σ0σ1 = e, K7 ~ σ0⁶σ1, σ0σ1⁻¹σ0 ~ σ0²σ1⁻¹')
print('tr(σ0⁻¹σ1σ0) =', trM(3, flip(e, 0)), ' tr(σ0σ1σ0⁻¹) =', trM(3, flip(e, 2)), ' tr(σ1) in B3 =', trM(3, [(1, 1)]))

print('\n======== B. electron word sensitivity (C2: up = stabilising letter reversed) ========')
res = {}
D_E1 = {1: e, 2: mu, 3: tauK5}
U_base = {2: flip(mu, 4), 3: flip(tauK5, 6)}
res['E1'] = evaluate('E1 e=σ0σ1σ0, flip middle letter (N5) [PRIMARY]', D_E1, {1: flip(e, 1), **U_base})
evaluate('E1 alt weight convention', D_E1, {1: flip(e, 1), **U_base}, conv=(wp2, wm2))
res['E1first'] = evaluate("E1' flip first letter of σ0σ1σ0", D_E1, {1: flip(e, 0), **U_base})
res['E1last'] = evaluate("E1' flip last letter of σ0σ1σ0", D_E1, {1: flip(e, 2), **U_base})
e2 = s0(2) + [(1, 1)]
res['E2'] = evaluate('E2 e=σ0²σ1', {1: e2, 2: mu, 3: tauK5}, {1: flip(e2, 2), **U_base})
e3 = s0(2) + [(1, -1)]
res['E3'] = evaluate('E3 e=σ0²σ1⁻¹ (uniform ladder, hypothetical)', {1: e3, 2: mu, 3: tauK5}, {1: flip(e3, 2), **U_base})
assert res['E1']['h12'] == res['E2']['h12']
print('\nE4 (trefoil σ0³ ∈ B2), E5 (Hopf σ0² ∈ B2): no stabilising letter, C2 undefined. Not evaluated.')

print('\n-- general formula check: h_jk = (z/zbar)^(eps_j - eps_k) = q^(4(eps_j - eps_k))')
print('   z/zbar =', sp.factor(z/zb), '; E1 h12 =', res['E1']['h12'], '; E3 h12 =', res['E3']['h12'])

print('\n-- F. framing check: Markov-normalised (link-invariant) trace')
evaluate('E1 with normalised trace', D_E1, {1: flip(e, 1), **U_base}, normalised=True)

print('\n======== C. tau word under C2 ========')
res['K7'] = evaluate('tau = K7 = σ0⁵σ1σ0 (s=+1), flip its σ1', {1: e, 2: mu, 3: tauK7},
                     {1: flip(e, 1), 2: flip(mu, 4), 3: flip(tauK7, 5)})
print('\nC0 = σ0²σ1⁻¹σ0σ1⁻¹ has two σ1⁻¹ letters: rule undefined (and lk = 0, excluded by the Lean grading).')

print('\n-- binary-label obstruction: r takes values in', sp.FiniteSet(*set(res['E1']['r'].values())),
      '; ordering pattern (r1<1<r2, r3>1) with 2 values forces r2 = r3 => h23 = 1')

print('\n======== J. bar involution swaps the weights ========')
Kbar = K.subs(q, 1/q)
print('K(q^-1) =', Kbar, ' equals swap(K):', Kbar == sp.diag(1/q, q))
s = sp.symbols('s')
print('t = q + 1/q is bar-invariant:', sp.simplify((q + 1/q) - (1/q + q)) == 0,
      '; any f(s), s = t - 2, takes equal values on the two weights after bar => weight vector (1,1)')

print('\n######## E. PREREGISTERED DATA BLOCK ########')
# Prereg §E: only NEW candidates that are fully corpus-fixed AND pass KC5 for all q>1.
# Corpus-fixed status (decided in PREREGISTRATION.md §B/§C before running): E1' (outer-letter flip) is a
# sensitivity variant, not fixed (N5 fixes the middle letter); E3 is hypothetical (corpus electron is σ0σ1σ0);
# K7 is a corpus tau candidate with selection "none" (TauWordK5VsK7SelectionPremise). So no new candidate is fixed.
corpus_fixed_new = []
full = sp.Interval.open(1, sp.oo)
new_survivors = [k for k in corpus_fixed_new if all(T == full for T in res[k]['T'])]
for k in ('E1first', 'E1last', 'E3', 'K7'):
    print(f'{k}: KC5 all q>1 = {all(T == full for T in res[k]["T"])}; corpus-fixed = False -> not compared')
print('new corpus-fixed candidates passing KC5 for all q>1:', new_survivors)
q0 = sp.Rational('1.10997858275')
obs_m = dict(u=sp.Rational('1.38'), d=sp.Rational('2.82'), s=sp.Rational(57), c=sp.Rational(638),
             b=sp.Rational(2860), t=sp.Rational(172100))   # XZZ 1112.3112 at M_Z, as route 2 (unverified)
obs = {'h12': obs_m['c']*obs_m['d']/(obs_m['u']*obs_m['s']), 'h23': obs_m['t']*obs_m['s']/(obs_m['c']*obs_m['b']),
       'u/d': obs_m['u']/obs_m['d'], 'c/s': obs_m['c']/obs_m['s'], 't/b': obs_m['t']/obs_m['b']}
tol = sp.log(sp.Rational(5, 4))
for name in new_survivors + ['E1']:
    rr = res[name]
    pred = {'h12': rr['h12'], 'h23': rr['h23'], 'u/d': rr['r'][1], 'c/s': rr['r'][2], 't/b': rr['r'][3]}
    tag = '(reference, = route-2 C2, already compared in round 1)' if name == 'E1' else '(NEW)'
    ok = True; out = []
    for key in obs:
        p = sp.N(sp.sympify(pred[key]).subs(q, q0), 6); o = sp.N(obs[key], 6)
        good = bool(abs(sp.log(p/o)) <= tol); ok = ok and good
        out.append(f'{key}: pred {p} obs {o} {"ok" if good else "MISS"}')
    print(f'{name} {tag}: {"PASS" if ok else "FAIL"}'); [print('   ', l) for l in out]
