"""Spectrum of a 5-cycle on H^0(B, K^N): exact, from the graded ring k[x0..x4]/(e1,e2,e3)."""
import sympy as sp
t = sp.symbols('t'); M = 24
z = sp.symbols('z')
def trunc(p): return [sp.Poly(p, t).coeff_monomial(t**k) for k in range(M+1)]
# multiplicity m_j(N): grade generators x_a (a=1..4) in Z/5; relations of degree 2,3 are invariant
ser = [[0]*5 for _ in range(M+1)]; ser[0][0] = 1
for a in (1, 2, 3, 4):
    for N in range(1, M+1):
        for j in range(5): ser[N][j] += ser[N-1][(j-a) % 5]
for d in (2, 3):
    for N in range(M, d-1, -1):
        for j in range(5): ser[N][j] -= ser[N-d][j]
ok = True
for N in range(1, M+1):
    chi = {1: -2, 2: -1, 3: 0, 4: 1, 0: 2}[N % 5]; dim = 6*N-3
    if N >= 2:
        ok &= ser[N] == [(dim+4*chi)//5]+[(dim-chi)//5]*4 and sum(ser[N]) == dim
    if N <= 7: print(N, ser[N], sum(ser[N]))
print("formula m_0=(6N-3+4x)/5, m_j=(6N-3-x)/5 for 2<=N<=%d:" % M, ok)
# tangent weights at the four fixed points P_a=(z^{aj})_j: tangent direction v_b, b not in {0,a,-a,-2a}
print("tangent weight at P_a:", {a: [(b-a) % 5 for b in range(1, 5) if b != a and (a+b) % 5 and (2*a+b) % 5] for a in range(1, 5)})
