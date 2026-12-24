"""Four-strand tensor element X_q in H_4(q) (issue #11216, preregistration-4strand.md).

Exact sympy over Q(q). Works on the weight-zero subspace W of V^{(x)4} (states with two 0s and two
1s), which is invariant under every generator and meets each J = 0, 1, 2 sector of P V^{(x)4} once.
"""
import itertools, sympy as sp

q = sp.symbols('q', positive=True)
qi = 1 / q
two = q + qi                     # [2]
def qint(n): return sp.simplify((q**n - q**-n) / (q - qi))

R = sp.Matrix([[q, 0, 0, 0], [0, q - qi, 1, 0], [0, 1, 0, 0], [0, 0, 0, q]])
basis = [b for b in itertools.product([0, 1], repeat=4) if sum(b) == 2]
idx = {b: k for k, b in enumerate(basis)}

def gen(i):  # R on strands i, i+1 (0-based), restricted to W
    M = sp.zeros(6, 6)
    for b in basis:
        pair = 2 * b[i] + b[i + 1]
        for out in range(4):
            c = R[out, pair]
            if c != 0:
                nb = list(b); nb[i], nb[i + 1] = out // 2, out % 2
                M[idx[tuple(nb)], idx[b]] += c
    return M

s1, s2, s3 = gen(0), gen(1), gen(2)
I6 = sp.eye(6)
for a, b in [(s1, s2), (s2, s3)]:
    assert sp.simplify(a * b * a - b * a * b) == sp.zeros(6)
for s in (s1, s2, s3):
    assert sp.simplify(s * s - (q - qi) * s - I6) == sp.zeros(6)
e1, e3 = q * I6 - s1, q * I6 - s3
P = sp.simplify((I6 - e1 / two) * (I6 - e3 / two))
Delta = sp.simplify((s1 * s2 * s3) ** 4)
# full-twist eigenvalues on the three sectors (J=2: [4], J=1: [3,1], J=0: [2,2])
d = {2: q**12, 1: q**4, 0: sp.Integer(1)}
for J, v in d.items():
    assert sp.simplify((Delta - v * I6).det()) == 0, J
Pi = {}
for J in d:
    M = I6
    for K in d:
        if K != J:
            M = M * (Delta - d[K] * I6) / (d[J] - d[K])
    Pi[J] = sp.simplify(M)
assert sp.simplify(Pi[0] + Pi[1] + Pi[2] - I6) == sp.zeros(6)
PP = {J: sp.simplify(Pi[J] * P) for J in d}
for J in d:
    assert PP[J].rank() == 1, J
S = sp.simplify(P * s2 * P)
mu = {}
for J in d:
    v = PP[J].columnspace()[0]
    w = sp.simplify(S * v)
    k = next(i for i in range(6) if sp.simplify(v[i]) != 0)
    mu[J] = sp.simplify(w[k] / v[k])
    assert sp.simplify(w - mu[J] * v) == sp.zeros(6, 1)
dim = {J: qint(2 * J + 1) for J in d}
c0, c1, c2 = sp.symbols('c0 c1 c2')
c = {0: c0, 1: c1, 2: c2}
sol = sp.solve([sum(dim[J] * c[J] for J in d), sum(dim[J] * c[J] * mu[J] for J in d)], [c0, c1], dict=True)[0]
coef = {J: sp.factor(sp.simplify(c[J].subs(sol).subs(c2, 1))) for J in d}
X = sp.simplify(sum((coef[J] * PP[J] for J in d), sp.zeros(6)))
res = {}
res['mu'] = {J: sp.factor(mu[J]) for J in d}
res['coef'] = coef
res['coef_q1'] = {J: sp.nsimplify(sp.limit(coef[J], q, 1)) for J in d}
res['X_e1_zero'] = sp.simplify(X * e1) == sp.zeros(6) and sp.simplify(e1 * X) == sp.zeros(6)
res['X_e3_zero'] = sp.simplify(X * e3) == sp.zeros(6) and sp.simplify(e3 * X) == sp.zeros(6)
def comp(Wd):  # X_q component: tr_q(W X)/tr_q(X X) using sector weights on P-space lines
    num = 0; den = 0
    for J in d:
        v = PP[J].columnspace()[0]
        # diagonal element of P W P on the J line
        w = sp.simplify(PP[J] * Wd * v)
        k = next(i for i in range(6) if sp.simplify(v[i]) != 0)
        wJ = sp.simplify(w[k] / v[k])
        num += dim[J] * wJ * coef[J]; den += dim[J] * coef[J] ** 2
    return sp.factor(sp.simplify(num / den))
words = {
    's2': s2, 's2^-1': s2.inv(), 's2^2': s2**2, 's2^-2': s2.inv()**2, 's2^3': s2**3, 's2^-3': s2.inv()**3,
    's2 s3^-1': s2 * s3.inv(), '(s1 s2 s3)^2': (s1 * s2 * s3)**2, 's2 s1 s3 s2 (pair swap)': s2 * s1 * s3 * s2, 's2 s1 s3^-1 s2^-1': s2 * s1 * s3.inv() * s2.inv(), 's2 s2 (two inter-pair crossings, same place)': s2 * s2, 's1 (bond letter, strands 1-2)': s1,
}
res['components'] = {k: comp(sp.simplify(v)) for k, v in words.items()}
res['dims'] = dim
for k, v in res.items():
    print(k, ':', v)
