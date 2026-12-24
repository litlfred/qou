"""Is folding a dilation? (scope a, Conditional). Exact Fractions, q=11/10. See PREREGISTRATION_fold_dilation.md."""
import random, sys
from fractions import Fraction as F
sys.path.insert(0, '.')
from jm_branching_tracker_probe import build, content, matmul, partitions
random.seed(3)
q = F(11, 10); qi = 1/q; tau = q**-2
def ident(N): return [[F(int(i == j)) for j in range(N)] for i in range(N)]
def inv_sigma(s, N):  # sigma^-1 = sigma - (q - 1/q)
    I = ident(N); return [[s[i][j] - (q - qi)*I[i][j] for j in range(N)] for i in range(N)]
def scal(c, A): return [[c*x for x in r] for r in A]
def eq(A, B): return A == B
def det(A):
    n = len(A); M = [r[:] for r in A]; d = F(1)
    for i in range(n):
        p = next((r for r in range(i, n) if M[r][i] != 0), None)
        if p is None: return F(0)
        if p != i: M[i], M[p] = M[p], M[i]; d = -d
        d *= M[i][i]
        for r in range(i+1, n):
            f = M[r][i]/M[i][i]
            if f: M[r] = [M[r][c] - f*M[i][c] for c in range(n)]
    return d
def jm(sig, N):
    L = [ident(N)]
    for s in sig: L.append(matmul(matmul(s, L[-1], N), s, N))
    return L
# readout of betaFinalFold: (s0 s1^-1)^3 s3 s4^-1 s3 s4^-1 s4 s5^-1
word = [(0,1),(1,-1)]*3 + [(3,1),(4,-1),(3,1),(4,-1),(4,1),(5,-1)]
print("fold letters (side, orient):", word)
# D2 letters on irreps of H_9 and smaller
rows = []
for lam in [(8,1), (7,2), (3,3,3)]:
    T, N, sig = build(lam, q)
    L = jm(sig, N)
    shift_ok = all(matmul(matmul(sig[s], L[s], N), sig[s], N) == L[s+1] for s in range(len(sig)))
    ratios = {}
    for s in range(len(sig)):
        for i in range(N):
            r = L[s+1][i][i]/L[s][i][i]
            ratios[r] = ratios.get(r, 0) + 1
    tot = sum(ratios.values()); fq2 = ratios.get(q**2, 0)/tot; fqm2 = ratios.get(q**-2, 0)/tot
    print(f"D2 {lam} dim {N}: L_(s+1)=sigma L_s sigma exact: {shift_ok}; D_s==q^2 on {fq2:.3f}, ==q^-2 on {fqm2:.3f}, other {1-fq2-fqm2:.3f} of basis x steps")
    # D3: word operator
    X = ident(N)
    for s, e in word:
        X = matmul(X, sig[s] if e == 1 else inv_sigma(sig[s], N), N)
    dX = det(X)
    found = False
    for j in range(len(L)):
        # X L_j == t L_j X for some t? t read from first nonzero entry of the product
        XL = matmul(X, L[j], N); LX = matmul(L[j], X, N)
        ts = {XL[a][b]/LX[a][b] for a in range(N) for b in range(N) if LX[a][b] != 0 and XL[a][b] != 0}
        zero_pat = all((XL[a][b] == 0) == (LX[a][b] == 0) for a in range(N) for b in range(N))
        if zero_pat and len(ts) == 1 and next(iter(ts)) != 1: found = True
        if zero_pat and len(ts) == 1 and next(iter(ts)) == tau: found = True
    # D1 determinant obstruction: tau^N != 1
    print(f"D3 {lam}: word X, det X = {dX}; exists j with X L_j = t L_j X, t != 1: {found}; D1 tau^N == 1? {tau**N == 1}")
# D4 decoy: random invertible X on (8,1)
T, N, sig = build((8,1), q); L = jm(sig, N)
Xr = [[F(random.randint(-3, 3)) for _ in range(N)] for _ in range(N)]
for i in range(N): Xr[i][i] += 7
XL = matmul(Xr, L[3], N); LX = matmul(L[3], Xr, N)
print("D4 random invertible X: X L = tau L X?", eq(XL, scal(tau, LX)))
# infinite l^2(Z) control, truncated to [-m, m]
r = F(10, 11); t = r*r; m = 5; ks = list(range(-m, m+1)); l = 1
def Cm(f):  # truncated band operator
    g = lambda k: f.get(k, F(0)); return {k: t**-k*((1+t**-l)*g(k) - r**-l*g(k+1) - r**-l*g(k-1)) for k in ks}
def Tm(f): return {k-1: v for k, v in f.items() if k-1 in ks}
f = {k: F(1) for k in ks}
lhs = Cm(Tm(f)); rhs = {k: t*v for k, v in Tm(Cm(f)).items()}
bad = [k for k in ks if lhs.get(k, F(0)) != rhs.get(k, F(0))]
print("D4 finite truncation of the plane Casimir: C T = tau T C fails at boundary sites:", bad)
