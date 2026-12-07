"""Exact check for PREREG.md (sympy, q symbolic). Prints PASS/FAIL per claim."""
import itertools, sympy as sp
q = sp.symbols('q', nonzero=True)
qi = 1/q
def kron(*Ms):
    out = Ms[0]
    for M in Ms[1:]:
        out = sp.kronecker_product(out, M)
    return out
def levi_jimbo(n):
    # Levi convention (ColourLeviA2.jimbo): column (a,b) image; (q-q^-1) at a > b
    N = n*n; R = sp.zeros(N, N)
    idx = lambda a, b: a*n + b
    for a, b in itertools.product(range(n), repeat=2):
        c = idx(a, b)
        if a == b: R[c, c] = q
        else:
            R[idx(b, a), c] = 1
            if a > b: R[c, c] += q - qi
    return R
def rcheckN(n):
    # TensorEmbeddingGL.rCheckN: (q-q^-1) at b.1 < b.2
    N = n*n; R = sp.zeros(N, N)
    idx = lambda a, b: a*n + b
    for a, b in itertools.product(range(n), repeat=2):
        c = idx(a, b)
        if a == b: R[c, c] = q
        else:
            R[idx(b, a), c] = 1
            if a < b: R[c, c] += q - qi
    return R
ok = True
# C1: jimbo n = reindex(rev x rev) rCheckN
for n in (2, 3, 4):
    P = sp.zeros(n*n, n*n)
    for a, b in itertools.product(range(n), repeat=2):
        P[(n-1-a)*n + (n-1-b), a*n + b] = 1
    d = sp.simplify(levi_jimbo(n) - P * rcheckN(n) * P.T)
    good = d == sp.zeros(n*n, n*n); ok &= good
    print(f"C1 n={n}:", "PASS" if good else "FAIL")
# C3: three strands, Levi convention, U_q(gl3) via coproduct
I3 = sp.eye(3); R = levi_jimbo(3)
R12 = kron(R, I3); R23 = kron(I3, R)
def unit(i, j):
    M = sp.zeros(3, 3); M[i, j] = 1; return M
L = [sp.diag(*[q if k == j else 1 for k in range(3)]) for j in range(3)]
Linv = [sp.diag(*[qi if k == j else 1 for k in range(3)]) for j in range(3)]
for i in range(2):
    E, F = unit(i, i+1), unit(i+1, i)
    K = L[i] * Linv[i+1]; Ki = Linv[i] * L[i+1]
    D3E = kron(E, K, K) + kron(I3, E, K) + kron(I3, I3, E)
    D3F = kron(F, I3, I3) + kron(Ki, F, I3) + kron(Ki, Ki, F)
    for name, X in (("E", D3E), ("F", D3F)):
        for rn, Rm in (("R12", R12), ("R23", R23)):
            c = sp.simplify(Rm*X - X*Rm); good = c.is_zero_matrix; ok &= good
            print(f"C3 [{rn}, Δ²{name}_{i}]:", "PASS" if good else "FAIL")
for j in range(3):
    X = kron(L[j], L[j], L[j])
    for rn, Rm in (("R12", R12), ("R23", R23)):
        c = sp.simplify(Rm*X - X*Rm); good = c.is_zero_matrix; ok &= good
        print(f"C3 [{rn}, Δ²L_{j}]:", "PASS" if good else "FAIL")
print("ALL PASS" if ok else "SOME FAIL")
