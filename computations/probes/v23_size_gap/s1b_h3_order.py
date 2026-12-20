"""S1b: why the V(2)^3 channel ratios start at order h^3 (#14487). Exact over Q(q).

T-basis identity in H_3(q) on strands 2,3,4 (a = sigma_2, b = sigma_3, eps = q - 1/q):
  V^3 = 1 + eps^2 (T_ab - T_ba) + eps^3 (T_b - T_a) + eps^4 (T_ab - 1) - eps^5 T_a.
So r_T - 1 = sum_k eps^k Phi_T(Y_k) with Phi_T(Y) = tr(G_T Y)/tr(G_T), G_T = Pi_T P_A P_B F.
Check A: the identity holds as 64x64 matrices.  Check B: r_T - 1 equals the expansion exactly.
Check C: Phi_T(T_ab - T_ba) vanishes at q = 1 (inversion symmetry of the q = 1 trace), so eps^2 drops out.
"""
import sys, json
from sympy import sympify, diff, symbols, QQ, Rational, series, log, factor, cancel, simplify, together, nsimplify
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
import pathlib
Fw = word(V(0)*3 + V(3)*3)
X = word(V(2)*3)
I = eye(); Ta = gen(2, False); Tb = gen(3, False)
Tab = Ta * Tb; Tba = Tb * Ta
eps = h
Ys = {2: Tab - Tba, 3: Tb - Ta, 4: Tab - I, 5: Ta * (-ONE)}
rhs = I
for k, Y in Ys.items(): rhs = rhs + Y * (eps ** k)
assert X == rhs, "check A failed"
print("check A: V^3 = 1 + e^2(T_ab - T_ba) + e^3(T_b - T_a) + e^4(T_ab - 1) - e^5 T_a  [64x64, exact]")
Ct = casimir(list(range(6))); CA = casimir([0,1,2]); CB = casimir([3,4,5])
PA = proj(CA, 1, [3]); PB = proj(CB, 1, [3])
R = json.load(open(pathlib.Path(__file__).parent / 's1-channel-ratios.result.json'))
out = {}
for T in (0, 1):
    Pi = proj(Ct, 2*T, [2*t for t in range(4) if t != T])
    G = Pi * PA * PB * Fw; tG = ktrace(G)
    phi = {k: K.to_sympy(ktrace(G * Y) / tG) for k, Y in Ys.items()}
    rT = sympify(R[str(T)], locals={'q': q})
    expansion = sum(phi[k] * (q - 1/q) ** k for k in phi)
    assert simplify(rT - 1 - expansion) == 0, "check B failed"
    phi2_at_1 = simplify(phi[2].subs(q, 1))
    assert phi2_at_1 == 0, "check C failed"
    lead = series((rT - 1).subs(q, 1 + symbols('t')), symbols('t'), 0, 4).removeO()
    tt = symbols('t')
    sa = simplify(K.to_sympy(ktrace(G * Ta) / tG).subs(q, 1)); sb = simplify(K.to_sympy(ktrace(G * Tb) / tG).subs(q, 1))
    out[T] = {"Phi(T_ab-T_ba) at q=1": str(phi2_at_1),
              "Phi(T_ab-T_ba) series in t=q-1": str(series(phi[2].subs(q, 1 + tt), tt, 0, 4)),
              "Phi(s_a) at q=1 (swap strands 2,3: across nucleons)": str(sa),
              "Phi(s_b) at q=1 (swap strands 3,4: inside nucleon B)": str(sb),
              "d/dq Phi(T_ab-T_ba) at q=1": str(simplify(diff(phi[2], q).subs(q, 1))),
              "Phi(T_b-T_a) at q=1": str(simplify(phi[3].subs(q, 1))),
              "r_T - 1 to order (q-1)^3": str(lead)}
    print(f"T={T}:", out[T])
json.dump(out, open(pathlib.Path(__file__).parent / 's1b-h3-order.result.json', 'w'), indent=1)
