"""Exact check of tau(<photon, particle>) on three strands. Symbolic in q; no floats."""
import sympy as sp, itertools
q = sp.symbols('q'); h = q - 1/q
def build(n):
    """left regular representation of H_n; basis = permutations"""
    P = list(itertools.permutations(range(n))); ix = {p:i for i,p in enumerate(P)}
    ln = lambda p: sum(p[i] > p[j] for i in range(n) for j in range(i+1, n))
    S = []
    for s in range(n-1):
        M = sp.zeros(len(P))
        for p in P:
            r = tuple(s+1 if v == s else s if v == s+1 else v for v in p)  # s_i * p
            if ln(r) > ln(p): M[ix[r], ix[p]] = 1
            else: M[ix[r], ix[p]] = 1; M[ix[p], ix[p]] = h
        S.append(M)
    return P, ix, ln, S
P, ix, ln, (L0, L1) = build(3)
I = sp.eye(6); one = sp.Matrix([1]+[0]*5)
assert ix[(0,1,2)] == 0
simp = lambda M: M.applyfunc(sp.cancel)
assert simp(L0*L0 - h*L0 - I) == sp.zeros(6) and simp(L0*L1*L0 - L1*L0*L1) == sp.zeros(6)
L0i, L1i = L0 - h*I, L1 - h*I
z = q**3/(q**2+1)
words = {'1': I, 's0': L0, 's1': L1, 's0s1': L0*L1, 's1s0': L1*L0, 's0s1s0': L0*L1*L0}
trv = {'1': 1, 's0': z, 's1': z, 's0s1': z*z, 's1s0': z*z, 's0s1s0': z*(h*z + 1)}
tr = sp.zeros(1, 6)
for w, M in words.items():
    v = M*one; k = [i for i in range(6) if v[i] != 0]; assert len(k) == 1; tr[k[0]] = trv[w]
T = lambda M: sp.cancel((tr*M*one)[0])
B = list(words.values())
print("trace is cyclic:", all(T(a*b - b*a) == 0 for a in B for b in B))
G = sp.Matrix(6, 6, lambda i, j: T(B[i]*B[j]))
print("P1 rank of form:", G.rank(), " radical:", [sp.factor(x) for x in simp(G).nullspace()[0]])
nv = simp(G).nullspace()[0]; e = sum((nv[i]*B[i] for i in range(6)), sp.zeros(6))
print("P1 radical central:", simp(e*L0-L0*e) == sp.zeros(6), simp(e*L1-L1*e) == sp.zeros(6),
      " s0 e = -e/q:", simp(L0*e + e/q) == sp.zeros(6))
terms = [I, L0, L1, L0*L1i]
F = lambda X: sp.Matrix([[T(x*b) for b in B] for x in X])
print("P2 rank read at one position:", F(terms).rank())
allp = []
for u, ui in ((I, I), (L0, L0i), (L1, L1i), (L0*L1, L1i*L0i)): allp += [u*x*ui for x in terms]
print("P3 rank read at all positions tried:", F(allp).rank())
a = sp.Matrix([[q, 1], [0, -1/q]]); b = sp.Matrix([[-1/q, 0], [-1, q]])
E2 = sp.eye(2)
for m in (a, b): assert simp(m*m - h*m - E2) == sp.zeros(2)
for s in (1, -1):
    bb = sp.Matrix([[-1/q, 0], [s, q]])
    if simp(a*bb*a - bb*a*bb) == sp.zeros(2): b = bb; print("block (2,1): lower entry", s)
assert simp(a*b*a - b*a*b) == sp.zeros(2)
D4 = sp.Matrix([list(m) for m in (E2, a, b, a*(b - h*E2))]).det()
print("P4 determinant of the four terms:", sp.factor(D4))
x, y, c = sp.symbols('a b c'); ph = I + x*L0 + y*L1 + c*L0*L1i
for nm, Q in (("strand triple 1", I), ("electron s0s1s0", L0*L1*L0)):
    print("pairing with", nm, ":", sp.collect(sp.expand(sp.cancel(T(ph*Q))), (x, y, c), sp.factor))
# P5 at n = 4, exact rational q = 2 is enough to show a non-commuting pair
P4, ix4, ln4, S4 = build(4); S4 = [m.subs(q, 2) for m in S4]
def e3(s, t): return 8*sp.eye(24) - 4*s - 4*t + 2*(s*t + t*s) - s*t*s  # radical of P1 at q = 2
A3 = e3(S4[0], S4[1]); print("P5 at four strands s2 commutes with the antisymmetriser:", A3*S4[2] == S4[2]*A3)
print("   three-strand control:", A3*S4[0] == S4[0]*A3)
