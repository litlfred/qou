"""O1 (premise P): is bar covariance of the tower slot ratios derivable from def:mass-identity?

Pre-registered (F9 -> lead, 2026-11-30): H1 = x_k(bar W) == bar(x_k(W)) in Q(q) at k = 1 on H_3,
R^_1(W) = tau(W^dag W)/tau(W)^2, tau = the convention-D Markov trace (Wedderburn weights solved
from tau(1) = 1, tau(s) = z_D, tau(s0 s1) = z_D^2). bar: s_i^{+-1} -> s_i^{-+1}, q -> 1/q.
dagger: reverse the word, s_i^dag = s_i^{e} with e in {same (s^dag = s), inverse (s^dag = s^-1)}.
Exact arithmetic (sympy rationals in q). PASS = identity of rational functions for every word.
"""
import itertools
import sympy as sp

q = sp.symbols('q', positive=True)
u = 1 / q
b = 1 / (q + u)
h = q - u
T3 = q**2 + 1 + u**2
zD = q**3 / (q**2 + 1)

S = {  # (generator, sign) -> matrix in each irrep: sym, std, alt
    (0, 1): (q, sp.Matrix([[q, 0], [0, -u]]), -u),
    (1, 1): (q, sp.Matrix([[-u**2 * b, T3 * b], [b, q**2 * b]]), -u),
}
for g in (0, 1):
    a_, M, c_ = S[(g, 1)]
    S[(g, -1)] = (1 / a_, M - h * sp.eye(2), 1 / c_)

# Wedderburn weights of tau: tau = ws*chi_sym + wt*chi_std + wa*chi_alt
ws, wt, wa = sp.symbols('ws wt wa')
def chis(word):
    s, M, a = 1, sp.eye(2), 1
    for l in word:
        s *= S[l][0]; M = M * S[l][1]; a *= S[l][2]
    return s, M.trace(), a
eqs = []
for word, val in [((), 1), (((0, 1),), zD), (((0, 1), (1, 1)), zD**2)]:
    s, t, a = chis(word); eqs.append(sp.Eq(ws * s + wt * t + wa * a, val))
W = sp.solve(eqs, [ws, wt, wa], dict=True)[0]
W = {k: sp.simplify(v) for k, v in W.items()}
print("weights:", W)

def tau(word):
    s, t, a = chis(word)
    return sp.simplify(W[ws] * s + W[wt] * t + W[wa] * a)

# Markov check on a few words
for w in [((0, 1), (1, 1), (0, -1)), ((1, 1),), ((0, -1),)]:
    pass
print("check tau(s1) = zD:", sp.simplify(tau(((1, 1),)) - zD) == 0,
      " tau(s0^-1) = zD - h:", sp.simplify(tau(((0, -1),)) - (zD - h)) == 0)

def bar(word):
    return tuple((g, -e) for g, e in word)

def dag(word, mode):
    return tuple((g, e if mode == 'same' else -e) for g, e in reversed(word))

def Rhat(word, mode):
    t = tau(word)
    if sp.simplify(t) == 0:
        return None
    return sp.simplify(tau(dag(word, mode) + word) / t**2)

letters = [(0, 1), (0, -1), (1, 1), (1, -1)]
for mode in ('same', 'inverse'):
    n_ok = n_bad = n_skip = 0; bad = []
    for L in range(1, 5):
        for word in itertools.product(letters, repeat=L):
            r = Rhat(word, mode); rb = Rhat(bar(word), mode)
            if r is None or rb is None:
                n_skip += 1; continue
            if sp.simplify(rb - r.subs(q, 1 / q)) == 0:
                n_ok += 1
            else:
                n_bad += 1
                if len(bad) < 3: bad.append(word)
    print(f"dagger mode {mode!r}: words with R^(bar W)(q) == R^(W)(1/q): {n_ok}; fail: {n_bad}; "
          f"tau(W)=0 skipped: {n_skip}; first failures: {bad}")

# tau itself: bar covariance tau(bar W)(q) == tau(W)(1/q)?
n_ok = n_bad = 0
for L in range(1, 5):
    for word in itertools.product(letters, repeat=L):
        if sp.simplify(tau(bar(word)) - tau(word).subs(q, 1 / q)) == 0: n_ok += 1
        else: n_bad += 1
print(f"tau bar-covariant on all words of length <= 4: ok {n_ok}, fail {n_bad}")
