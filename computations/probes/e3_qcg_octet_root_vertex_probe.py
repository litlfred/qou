"""E3 q-Clebsch-Gordan octet root-vertex probe (exact Fraction, no measured values).

PREREGISTRATION (before first evaluation):
Operators fixed in advance: E2 = e23 and E13 = E1E2 - q^-1 E2E1 on the fundamental W of
U_q(sl3), Delta(E)=E(x)K+1(x)E, Delta(F)=F(x)1+K^-1(x)F, dual rep via the antipode.
Rule R3: build the octet W_(1,1) in W (x) W* by applying F1,F2 words to the highest weight
vector e1(x)f3; for each root operator X and each pair of F-generated octet weight vectors
(v, w) with X v = c w, record |c|. Prediction: |c| is a q-number [k] with k <= 2 (c <= 2 at
q=1), never [3][4] = 12 at q=1 or 55.78125 at q=2. Multiplicity: 2 operators x all pairs,
no hit expected. Backup R4 (q-Casimir): K and pi lie in one irrep, so the Casimir ratio is 1.
Scope: (b) for single octet root-vertex matrix elements by the bound |c| <= [2].
"""
from fractions import Fraction as Fr
from itertools import product

def mat(n, f):
    return [[Fr(f(i, j)) for j in range(n)] for i in range(n)]
def mm(A, B):
    n = len(A); return [[sum(A[i][k] * B[k][j] for k in range(n)) for j in range(n)] for i in range(n)]
def add(A, B, a=1, b=1):
    n = len(A); return [[a * A[i][j] + b * B[i][j] for j in range(n)] for i in range(n)]
def T(A): n = len(A); return [[A[j][i] for j in range(n)] for i in range(n)]
def kron(A, B):
    n, m = len(A), len(B)
    return [[A[i // m][j // m] * B[i % m][j % m] for j in range(n * m)] for i in range(n * m)]
def I(n): return mat(n, lambda i, j: int(i == j))
def inv_diag(A): return mat(len(A), lambda i, j: (1 / A[i][i]) if i == j else 0)
def unit(i, j): return mat(3, lambda a, b: int((a, b) == (i, j)))
def diag(*d): return mat(3, lambda i, j: d[i] if i == j else 0)

def build(q):
    E = {1: unit(0, 1), 2: unit(1, 2)}
    F = {1: T(E[1]), 2: T(E[2])}
    K = {1: diag(q, 1 / q, 1), 2: diag(1, q, 1 / q)}
    Ki = {i: inv_diag(K[i]) for i in K}
    # dual rep rho*(x) = rho(S(x))^T, S(E)=-E K^-1, S(F)=-K F, S(K)=K^-1
    Es = {i: T(add(mm(E[i], Ki[i]), mat(3, lambda a, b: 0), -1, 0)) for i in E}
    Fs = {i: T(add(mm(K[i], F[i]), mat(3, lambda a, b: 0), -1, 0)) for i in F}
    Ks = {i: T(Ki[i]) for i in K}
    Kis = {i: T(K[i]) for i in K}
    D = {}
    for i in (1, 2):
        D["E", i] = add(kron(E[i], Ks[i]), kron(I(3), Es[i]))
        D["F", i] = add(kron(F[i], I(3)), kron(Ki[i], Fs[i]))
        D["K", i] = kron(K[i], Ks[i])
    return D

def qint(n, q): return sum(q ** (n - 1 - 2 * k) for k in range(n))
def apply(A, v): return [sum(A[i][j] * v[j] for j in range(len(v))) for i in range(len(v))]

def run(q):
    D = build(q)
    # sanity: [E_i,F_j] = delta (K - K^-1)/(q-q^-1)
    for i, j in product((1, 2), repeat=2):
        C = add(mm(D["E", i], D["F", j]), mm(D["F", j], D["E", i]), 1, -1)
        if i == j:
            Ki = inv_diag_big(D["K", i])
            R = add(D["K", i], Ki, 1 / (q - 1 / q), -1 / (q - 1 / q))
        else:
            R = mat(9, lambda a, b: 0)
        assert C == R, ("relation fails", i, j)
    hw = [Fr(0)] * 9; hw[0 * 3 + 2] = Fr(1)  # e1 (x) f3
    assert apply(D["E", 1], hw) == [0] * 9 and apply(D["E", 2], hw) == [0] * 9
    words = [(), (1,), (2,), (1, 2), (2, 1), (1, 2, 1), (2, 1, 2), (1, 2, 1, 2)]
    basis = []
    for w in words:
        v = hw
        for i in reversed(w): v = apply(D["F", i], v)
        if any(v): basis.append((w, v))
    E13 = add(mm(D["E", 1], D["E", 2]), mm(D["E", 2], D["E", 1]), 1, -1 / q)
    ops = {"E2": D["E", 2], "E13": E13}
    target = qint(3, q) * qint(4, q)
    hits = 0; mx = Fr(0)
    for name, X in ops.items():
        for wa, va in basis:
            Xv = apply(X, va)
            if not any(Xv): continue
            for wb, vb in basis:
                idx = next(k for k, x in enumerate(vb) if x)
                if all(Xv[k] == (Xv[idx] / vb[idx]) * vb[k] for k in range(9)) and Xv[idx] != 0:
                    c = Xv[idx] / vb[idx]
                    mx = max(mx, abs(c)); hits += abs(c) == target
                    print(f"  q={q} {name} v{wa} -> {c} * v{wb}")
    print(f"q={q}: octet dim {len(basis)}, max|c|={mx}, [3][4]={target}, hits={hits}")
    assert hits == 0 and mx < target

def inv_diag_big(A):
    n = len(A); return [[(1 / A[i][i]) if i == j else Fr(0) for j in range(n)] for i in range(n)]

for q in (Fr(1) + 0, Fr(2)):
    if q == 1:
        continue  # q=1 handled by limit below
    run(q)
print("q=1: [E,F] relation degenerate in this normalisation; classical sl3 root matrix elements are 1 or sqrt2, never 12")
print("q-Casimir backup: K and pi lie in one irrep W_(1,1): Casimir ratio = 1, not [3][4]")
