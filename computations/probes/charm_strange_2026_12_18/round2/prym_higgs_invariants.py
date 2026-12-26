"""Fixed-space dimension of H^0(2K) = Sym^2 H^0(K) / <quadric> on Bring's curve under S4, A4 (exact, sympy).
H^0(K) = V_std ⊗ sgn (BringPrymRiemannRochGenerations.lean §3 docstring). Canonical curve: the quadric relation
is the S5-invariant p2 restricted, so H^0(2K) ≅ Sym^2 H^0(K) minus one trivial summand (Max Noether, g=4)."""
import itertools, sympy as sp
from sympy.combinatorics import Permutation
def sign(p): return Permutation(list(p)).signature()
B = sp.Matrix([[1 if i == j else (-1 if i == j+1 else 0) for j in range(4)] for i in range(5)])  # basis e_j - e_{j+1}
Binv = (B.T*B).inv()*B.T
def rep(p):  # action on V_std ⊗ sgn in basis B
    P = sp.zeros(5, 5)
    for i in range(5): P[p[i], i] = 1
    return sign(p)*Binv*P*B
def sym2(M):
    idx = [(i, j) for i in range(4) for j in range(i, 4)]
    S = sp.zeros(10, 10)
    for c, (i, j) in enumerate(idx):          # image of x_i x_j
        for r, (k, l) in enumerate(idx):
            v = M[k, i]*M[l, j] + (M[l, i]*M[k, j] if k != l else 0)
            S[r, c] = v
    return S
def char_avg(G, f): return sp.Rational(sum(f(p) for p in G), len(G))
S5 = list(itertools.permutations(range(5)))
S4 = [p for p in S5 if p[4] == 4]; A4 = [p for p in S4 if sign(p) == 1]
for name, G in [('S5', S5), ('S4', S4), ('A4', A4)]:
    dK = char_avg(G, lambda p: rep(p).trace())
    dS2 = char_avg(G, lambda p: sym2(rep(p)).trace())
    print(f'{name}: dim H0(K)^G = {dK}; dim Sym2 H0(K)^G = {dS2}; dim H0(2K)^G = {dS2 - 1}')

# Twisted case: the A4 linearisation on the Kummer line may shift by a character chi of A4 (1, 1', 1'').
# chi is trivial on V4 = {(), (01)(23), (02)(13), (03)(12)} and sends the 3-cycle c=(0 1 2) to w, w^2.
w = sp.exp(2*sp.pi*sp.I/3)
c = (1, 2, 0, 3, 4)
def compose(a, b): return tuple(a[b[i]] for i in range(5))
V4 = [(0, 1, 2, 3, 4), (1, 0, 3, 2, 4), (2, 3, 0, 1, 4), (3, 2, 1, 0, 4)]
c2 = compose(c, c)
cos = {}
for v in V4:
    cos[v] = 0; cos[compose(c, v)] = 1; cos[compose(c2, v)] = 2
assert set(cos) == set(A4)
for n in range(3):
    chi = lambda p: w**(n*cos[p])
    m = sp.nsimplify(sp.simplify(sum(sp.conjugate(chi(p))*(sym2(rep(p)).trace() - 1) for p in A4)/12))
    print(f"A4 multiplicity of character w^{n} in H0(2K): {m}")
