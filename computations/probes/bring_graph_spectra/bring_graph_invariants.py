"""Exact invariants of the Bring map {5,4}: vertex graph, dual graph, spanning trees.

Graph-theory analysis of 2026-11-29 (rem:bring-tree-cotree, BringGraphRamanujan.lean).
The neighbour table is nbrT of QOU/BringsSurface/BringDiscreteSunset.lean. Everything is
exact integer or symbolic arithmetic (sympy); no floating point enters a reported number.
Run: python3 -I bring_graph_invariants.py
"""
import sympy as sp
from sympy.matrices.normalforms import smith_normal_form

N = [[6,15,22,24],[7,17,28,18],[8,21,16,25],[9,23,26,12],[10,27,14,19],[11,29,20,13],[0,12,20,27],[1,13,26,21],[2,18,14,29],[3,19,28,15],[4,24,16,23],[5,25,22,17],[3,6,18,25],[5,7,24,19],[4,20,8,28],[0,21,29,9],[2,26,10,22],[1,27,23,11],[1,8,12,24],[4,9,25,13],[5,14,6,26],[2,15,27,7],[0,28,11,16],[3,29,17,10],[0,10,13,18],[2,11,19,12],[3,16,7,20],[4,17,21,6],[1,22,9,14],[5,23,15,8]]

V = 30
A = sp.zeros(V, V)
for i in range(V):
    for j in N[i]:
        A[i, j] += 1
assert A == A.T and all(sum(A.row(i)) == 4 for i in range(V))
print("charpoly(A) =", sp.factor(A.charpoly().as_expr()))
L = 4 * sp.eye(V) - A
tau = L[1:, 1:].det()
print("tau(Gamma) =", tau, sp.factorint(tau))
S = smith_normal_form(L[1:, 1:], domain=sp.ZZ)
print("Jac(Gamma) invariant factors =", [abs(S[i, i]) for i in range(V - 1) if abs(S[i, i]) != 1])

# Faces: the 5-cycles of Gamma (girth 5); each edge lies in exactly two.
def five_cycles():
    out = set()
    for a in range(V):
        for b in N[a]:
            for c in N[b]:
                if c == a: continue
                for d in N[c]:
                    if d in (a, b): continue
                    for e in N[d]:
                        if e in (a, b, c) or a not in N[e]: continue
                        cyc = (a, b, c, d, e)
                        out.add(frozenset(frozenset((cyc[k], cyc[(k + 1) % 5])) for k in range(5)))
    return list(out)
F = five_cycles()
assert len(F) == 24
D = sp.zeros(24, 24)
for i in range(24):
    for j in range(24):
        if i != j:
            D[i, j] = len(F[i] & F[j])
assert all(sum(D.row(i)) == 5 for i in range(24))
print("charpoly(A*) =", sp.factor(D.charpoly().as_expr()))
taud = (5 * sp.eye(24) - D)[1:, 1:].det()
print("tau(Gamma*) =", taud, sp.factorint(taud))
print("tau(Gamma)/tau(Gamma*) =", sp.Rational(tau, taud))

# Closed non-backtracking dart cycles N_m = tr(B^m), m = 1..6 (Hashimoto operator on 120 darts).
darts = [(i, j) for i in range(V) for j in N[i]]
idx = {d: k for k, d in enumerate(darts)}
B = sp.zeros(120, 120)
for (a, b) in darts:
    for c in N[b]:
        if c != a:
            B[idx[(a, b)], idx[(b, c)]] = 1
P, Nm = sp.eye(120), []
for m in range(1, 7):
    P = P * B
    Nm.append(P.trace())
print("N_1..N_6 =", Nm)
assert Nm == [0, 0, 0, 0, 240, 1080]
