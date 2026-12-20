"""S1: exact r_0(q), r_1(q) for the V(2)^3 edge over Q(q) (port of edge_isospin_channel_probe to exact arithmetic)."""
import sys, json
from sympy import symbols, QQ, Rational, series, log, factor, cancel, simplify, together, nsimplify
from sympy.polys.matrices import DomainMatrix
q = symbols('q')
K = QQ.frac_field(q)
Q = K.convert(q); ONE = K.one; ZERO = K.zero
n = 6; N = 2 ** n
def bits(i): return [(i >> (n - 1 - s)) & 1 for s in range(n)]
def dm(rows): return DomainMatrix(rows, (N, N), K)
def zeros(): return [[ZERO] * N for _ in range(N)]
def eye():
    r = zeros()
    for i in range(N): r[i][i] = ONE
    return dm(r)
h = Q - ONE / Q
def local(inv):
    R = [[ZERO]*4 for _ in range(4)]
    R[0][0] = Q; R[1][2] = ONE; R[2][1] = ONE; R[2][2] = h; R[3][3] = Q
    if inv:
        for a in range(4): R[a][a] = R[a][a] - h
    return R
def gen(s, inv):
    L = local(inv); r = zeros(); sh = n - 2 - s
    for i in range(N):
        a = (i >> sh) & 3; base = i & ~(3 << sh)
        for a2 in range(4):
            c = L[a2][a]
            if c != ZERO: r[base | (a2 << sh)][i] = r[base | (a2 << sh)][i] + c
    return dm(r)
def word(letters):
    M = eye()
    for s, inv in letters: M = M * gen(s, inv)
    return M
def V(s): return [(s, False), (s + 1, True)]
def kw(i):
    b = bits(i); e = b.count(0) - b.count(1)
    return Q ** e if e >= 0 else ONE / Q ** (-e)
def ktrace(M):
    rows = M.to_list() if hasattr(M,'to_list') else None
    t = ZERO
    for i in range(N): t += kw(i) * M[i, i].element
    return t
def casimir(strands):
    E = zeros(); F = zeros(); Kd = []
    for i in range(N):
        b = bits(i); k = ONE
        for s in strands: k = k * (Q if b[s] == 0 else ONE / Q)
        Kd.append(k)
    for pos, s in enumerate(strands):
        later = strands[pos+1:]; earlier = strands[:pos]
        for i in range(N):
            b = bits(i); j = i ^ (1 << (n - 1 - s))
            if b[s] == 1:
                c = ONE
                for t in later: c = c * (Q if b[t] == 0 else ONE / Q)
                E[j][i] += c
            else:
                c = ONE
                for t in earlier: c = c * (ONE / Q if b[t] == 0 else Q)
                F[j][i] += c
    C = dm(F) * dm(E); C = C.to_list() if False else C
    Cl = [[C[i, j].element for j in range(N)] for i in range(N)]
    for i in range(N): Cl[i][i] += (Q * Kd[i] + ONE / (Q * Kd[i])) / h ** 2
    return dm(Cl)
def cval(twoj):  # j = twoj/2
    e = twoj + 1
    return (Q ** e + ONE / Q ** e) / h ** 2
def proj(C, twoj, others):
    P = eye(); I = eye()
    for t in others:
        P = P * ((C - I * cval(t)) * (ONE / (cval(twoj) - cval(t))))
    return P
Fw = word(V(0)*3 + V(3)*3)
X = word(V(2)*3)
Ct = casimir(list(range(6))); CA = casimir([0,1,2]); CB = casimir([3,4,5])
PA = proj(CA, 1, [3]); PB = proj(CB, 1, [3])
out = {}
for T in (0, 1):
    Pi = proj(Ct, 2*T, [2*t for t in range(4) if t != T])
    G = Pi * PA * PB * Fw
    r = ktrace(G * X) / ktrace(G)
    out[T] = K.to_sympy(r)
    print(f"r_{T} =", factor(out[T]))
import pathlib; json.dump({k: str(v) for k, v in out.items()}, open(pathlib.Path(__file__).parent / 's1-channel-ratios.result.json', 'w'), indent=1)
