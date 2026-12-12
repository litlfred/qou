"""E3 two-vertex trace probe (exact Fraction). CONDITIONAL on E2, F2 acting on the flavour W.

PREREGISTRATION (before first evaluation), one trial, no scan:
Words fixed by the corpus generation words: d = sigma1^2, s = sigma1^4 on two strands of W (x) W,
W = C^3 with U_q(sl3) Hecke R-matrix. Vertex pair fixed: E2 = e23 and F2 = e32 on strand 1.
Quantity: N/D with N = tr[(K^{2rho} (x) K^{2rho}) sigma^4 (E2(x)1) sigma^2 (F2(x)1)],
D = tr[(K^{2rho} (x) K^{2rho}) sigma^4 sigma^2]. Compared with [3][4] at q = 1, 2.
Prediction: N/D is a ratio of small q-numbers, not [3][4]. Hit iff N/D == [3][4].
"""
from fractions import Fraction as Fr
def qint(n, q): return sum(q ** (n - 1 - 2 * k) for k in range(n))
def idx(i, j): return 3 * i + j
def zeros(): return [[Fr(0)] * 9 for _ in range(9)]
def mm(A, B): return [[sum(A[i][k] * B[k][j] for k in range(9)) for j in range(9)] for i in range(9)]
def eye(): 
    M = zeros()
    for i in range(9): M[i][i] = Fr(1)
    return M
def kron(a, b):
    M = zeros()
    for i in range(3):
        for j in range(3):
            for k in range(3):
                for l in range(3):
                    M[idx(i, k)][idx(j, l)] = a[i][j] * b[k][l]
    return M
def U(i, j): return [[Fr(int((a, b) == (i, j))) for b in range(3)] for a in range(3)]
I3 = [[Fr(int(a == b)) for b in range(3)] for a in range(3)]
def Rhat(q):
    M = zeros()
    for i in range(3):
        M[idx(i, i)][idx(i, i)] = q
    for i in range(3):
        for j in range(3):
            if i != j:
                M[idx(i, j)][idx(j, i)] += 1
                if i < j:   # off-diagonal q-correction
                    M[idx(j, i)][idx(j, i)] += q - 1 / q
    return M
def sub(A, B, a=1, b=1): return [[a * A[i][j] + b * B[i][j] for j in range(9)] for i in range(9)]
def pw(M, n):
    R = eye()
    for _ in range(n): R = mm(R, M)
    return R
def tr(M): return sum(M[i][i] for i in range(9))

def run(q):
    R = Rhat(q)
    # Hecke check (R - q)(R + 1/q) = 0
    H = mm(sub(R, eye(), 1, -q), sub(R, eye(), 1, 1 / q))
    if any(any(r) for r in H):
        R = Rhat(q); R = [[R[j][i] for j in range(9)] for i in range(9)]
        H = mm(sub(R, eye(), 1, -q), sub(R, eye(), 1, 1 / q))
    assert not any(any(r) for r in H), "Hecke relation fails"
    Kr = [[q ** 2 if (i == j == 0) else (Fr(1) if i == j == 1 else (q ** -2 if i == j == 2 else Fr(0))) for j in range(3)] for i in range(3)]
    KK = kron(Kr, Kr)
    E = kron(U(1, 2), I3); F = kron(U(2, 1), I3)
    N = tr(mm(KK, mm(pw(R, 4), mm(E, mm(pw(R, 2), F)))))
    D = tr(mm(KK, mm(pw(R, 4), pw(R, 2))))
    t = qint(3, q) * qint(4, q)
    print(f"q={q}: N={N} D={D} N/D={N / D if D else None}  [3][4]={t}  hit={D != 0 and N / D == t}")
    assert D == 0 or N / D != t
for q in (Fr(1), Fr(2)):
    run(q)
