from qou_substrate.witness import q0_stamped  # noqa: E402
import json, os
import sympy as sp
q = sp.symbols('q', positive=True); h = q - 1/q
R = sp.zeros(4, 4); R[0,0] = q; R[3,3] = q; R[2,1] = 1; R[1,2] = 1; R[2,2] = h
assert sp.simplify(R*R - h*R - sp.eye(4)) == sp.zeros(4, 4)
I2 = sp.eye(2); K = sp.diag(q, 1/q)
S = {1: sp.kronecker_product(R, I2), 2: sp.kronecker_product(I2, R)}
Si = {k: sp.simplify(v.inv()) for k, v in S.items()}
K3 = sp.kronecker_product(K, K, K)
# Markov scalars: partial trace over the last strand of (1 x K) R^{+-1} on two strands
def ptr_scalar(M):
    M = M*sp.kronecker_product(I2, K)
    P = sp.Matrix(2, 2, lambda i, j: sum(M[2*i+a, 2*j+a] for a in range(2)))
    s = sp.simplify(P[0, 0]); assert sp.simplify(P - s*sp.eye(2)) == sp.zeros(2, 2); return s
a_, b_ = ptr_scalar(R), ptr_scalar(R.inv())
nu = lambda i: [(i >> 2) & 1, (i >> 1) & 1, i & 1].count(0)
def rep(word):
    M = sp.eye(8)
    for g, s in word: M = M * (S[g+1] if s > 0 else Si[g+1])
    return M
def fsec(word, sector):
    e = sum(s for _, s in word); M = K3 * rep(word)
    tr = sum(M[i, i] for i in range(8) if sector is None or nu(i) == sector)
    return sp.simplify(tr * (a_/b_)**sp.Rational(-e, 2) * (a_*b_)**sp.Rational(-2, 2))
words = {'electron s1 s2 s1': [(0,1),(1,1),(0,1)], 'trefoil s1^3 s2': [(0,1)]*3+[(1,1)],
         'V^3': [(0,1),(1,-1)]*3}
mir = lambda w: [(g, -s) for g, s in w]
res = {}; Q = {'Q1': True, 'Q2': True, 'Q3': True}
print('a, b =', sp.factor(a_), sp.factor(b_))
for name, w in words.items():
    row = {}
    for sec in (None, 2, 1):
        d = sp.simplify(fsec(w, sec) - fsec(mir(w), sec))
        row[str(sec)] = {'mirror_equal': bool(d == 0), 'diff_at_q1': str(sp.simplify(d.subs(q, 1))),
                         'diff_q=11/10': str(sp.N(d.subs(q, sp.Rational(11, 10)), 15))}
        if sp.simplify(d.subs(q, 1)) != 0: Q['Q3'] = False
    res[name] = row; print(name, row)
Q['Q1'] = all(not res[n]['None']['mirror_equal'] for n in ('electron s1 s2 s1', 'trefoil s1^3 s2'))
Q['Q2'] = res['V^3']['None']['mirror_equal'] and not res['V^3']['2']['mirror_equal'] and not res['V^3']['1']['mirror_equal']
print(Q)
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped({'markov_scalars': [str(sp.factor(a_)), str(sp.factor(b_))], 'results': res, 'predictions_held': Q,
           'scope': '(a) exact, no measured input, nothing wired'}, 'independent', 'symbolic in formal q; never reads the q0 anchor')
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="sympy", q0_anchor="independent")
json.dump(_payload, open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'mass-weights.witness.json'), 'w'), indent=1)
