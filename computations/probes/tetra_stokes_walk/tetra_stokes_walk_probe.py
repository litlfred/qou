"""Per-shape walk of cell words through the Markov pairing. See PREREGISTRATION.md. Exact Fractions, no float64."""
from fractions import Fraction as F
from itertools import product
q = F("1.1099785827513808"); qi = 1/q
zD = q**3/(q**2+1)

def partitions(n, m=None):
    m = m or n
    if n == 0: yield (); return
    for k in range(min(n, m), 0, -1):
        for p in partitions(n-k, k): yield (k,)+p

def syt(lam):
    n = sum(lam); res = []
    def rec(shape, k, tab):
        if k > n: res.append(tuple(tab)); return
        for r in range(len(lam)):
            if shape[r] < lam[r] and (r == 0 or shape[r-1] > shape[r]):
                shape[r] += 1; tab.append((r, shape[r]-1))
                rec(shape, k+1, tab)
                tab.pop(); shape[r] -= 1
    rec([0]*len(lam), 1, []); return res

def hooks(lam):
    conj = [sum(1 for x in lam if x > j) for j in range(lam[0])]
    return [(lam[i]-j-1)+(conj[j]-i-1)+1 for i in range(len(lam)) for j in range(lam[i])]

def mat_mul(A, B):
    n = len(A); return [[sum(A[i][k]*B[k][j] for k in range(n) if A[i][k] != 0) for j in range(n)] for i in range(n)]
def ident(n): return [[F(int(i == j)) for j in range(n)] for i in range(n)]
def add(A, B, c=1): return [[A[i][j]+c*B[i][j] for j in range(len(A))] for i in range(len(A))]
def tr(A): return sum(A[i][i] for i in range(len(A)))

def rep(lam):
    """sigma_i matrices (i=1..n-1) on standard tableaux, gauge fixed by a global scale s_T = product over tableau steps."""
    T = syt(lam); n = sum(lam); idx = {t: i for i, t in enumerate(T)}
    cont = lambda t, k: t[k-1][1]-t[k-1][0]
    mats = []
    for i in range(1, n):
        M = [[F(0)]*len(T) for _ in T]
        for t in T:
            d = cont(t, i+1)-cont(t, i)
            a = (q-qi)/(1-q**(-2*d))
            M[idx[t]][idx[t]] = a
            if abs(d) != 1:
                u = list(t); u[i-1], u[i] = u[i], u[i-1]; u = tuple(u)
                if u in idx and idx[t] < idx[u]:
                    ap = (q-qi)/(1-q**(2*d))
                    M[idx[t]][idx[u]] = F(1); M[idx[u]][idx[t]] = a*ap+1
        mats.append(M)
    return mats

def check_rep(lam, S):
    d = len(S[0]); n = len(S)+1; I = ident(d)
    for M in S:
        P = mat_mul(add(M, I, -q), add(M, I, qi))
        assert all(x == 0 for r in P for x in r), "Hecke relation"
    for i in range(len(S)-1):
        L = mat_mul(mat_mul(S[i], S[i+1]), S[i]); R = mat_mul(mat_mul(S[i+1], S[i]), S[i+1])
        assert L == R, "braid relation"
    for i in range(len(S)):
        for j in range(i+2, len(S)): assert mat_mul(S[i], S[j]) == mat_mul(S[j], S[i]), "far commute"

def y(lam, z):
    num = F(1); den = F(1); h = hooks(lam)
    for i in range(len(lam)):
        for j in range(lam[i]):
            num *= q**(2*i)*(q**2-1-q*z)+q**(2*j+1)*z
    for x in h: den *= q**(2*x)-1
    return num/den

def run(n):
    data = {}
    for lam in partitions(n):
        S = rep(lam); check_rep(lam, S); data[lam] = S
    return data

def word_matrix(S, word, n_sh):
    d = len(S[0]); inv = lambda M: add(M, ident(d), -(q-qi)); W = ident(d)
    for g in word:
        W = mat_mul(W, S[g-1] if g > 0 else inv(S[-g-1]))
    return W

def report(name, n, data, word):
    T2 = F(0); D3 = F(0); N = F(0); rows = []
    for lam, S in data.items():
        W = word_matrix(S, word, n); chi = tr(W); dim = len(S[0])
        T2 += y(lam, zD)*chi if len(lam) <= 2 else 0
        N += dim*abs(chi)
        if len(lam) >= 3: D3 += dim*abs(chi)
        rows.append((lam, dim, chi))
    # normalise y-weighted: tr_M = sum y chi (dimension-free); the f-weighted |chi| below is regular-representation size
    print(f"== {name} n={n} word={word}")
    for lam, dim, chi in rows: print(f"  {lam} f={dim} chi={float(chi):.10g}")
    print(f"  T2 (tr_M at z_D, <=2-row) = {float(T2):.12g}")
    print(f"  D3={float(D3):.10g} N={float(N):.10g} D3/N={float(D3/N):.10g}")
    return T2, D3/N

# validation
for n in (3, 6):
    d = run(n)
    assert sum(len(S[0])*y(l, zD) for l, S in d.items()) == 1, "sum f y = 1"
    for i in range(n-1):
        assert sum(y(l, zD)*tr(S[i]) for l, S in d.items()) == zD, "tr_M(sigma_i)=z"
    print(f"validation n={n} OK ({len(d)} shapes)")
d3 = run(3); d6 = run(6)
bor = [1, -2]*3
W1 = bor; W2 = bor + [4, -5]*3; W3 = W2 + [3]; W4 = W2 + [-3]
t1, r1 = report("W1", 3, d3, W1)
t2, r2 = report("W2", 6, d6, W2)
t3, r3 = report("W3", 6, d6, W3)
t4, r4 = report("W4", 6, d6, W4)
print("P2 tr_M(W2)==tr_M(W1)^2:", t2 == t1*t1, float(t2), float(t1*t1))
print("P3 bond changes tr_M(W2):", t3 != t2 and t4 != t2, float(t3), float(t4))
print("P4 D3/N nonzero:", all(r != 0 for r in (r1, r2, r3, r4)))
