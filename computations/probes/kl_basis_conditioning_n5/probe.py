import sys, os, random, time
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "../.."))
import numpy as np, mpmath as mp, sympy as sp
import kazhdan_lusztig as K
QR = sp.Rational(110997858275138, 10**14)
DPS, SC = 200, 10**80
def build(n):
    with mp.workdps(max(DPS, mp.mp.dps)):
        q = mp.mpf(110997858275138) / mp.mpf(10)**14; h = q - 1/q
        perms = K.permutations_S_n(n); idx = {p: i for i, p in enumerate(perms)}; N = len(perms)
        T = []
        for i in range(n-1):
            M = mp.zeros(N, N)
            for p in perms:
                r = list(p); r[i], r[i+1] = r[i+1], r[i]; xs = tuple(r)
                if p[i] < p[i+1]: M[idx[p], idx[xs]] = 1
                else: M[idx[p], idx[p]] = h; M[idx[p], idx[xs]] = 1
            T.append(M)
        P = mp.zeros(N, N)
        for w in perms:
            for x in perms:
                if K.bruhat_le(x, w):
                    v = sp.N(K.kl_polynomial(x, w).subs(K.q, QR**2), DPS + 10)
                    P[idx[w], idx[x]] = mp.mpf(v) * q**(K.length(x) - K.length(w))
        Pinv = P**-1
        GT = [t + mp.eye(N) / q for t in T]
        GC = [P * g * Pinv for g in GT]
        return N, GT, GC
def tof(M): return np.array([[float(M[i, j]) for j in range(M.cols)] for i in range(M.rows)])
def toint(M):
    with mp.workdps(max(DPS, mp.mp.dps)):
        a = np.empty((M.rows, M.cols), dtype=object)
        for i in range(M.rows):
            for j in range(M.cols): a[i, j] = int(mp.nint(M[i, j] * SC))
        return a
def run(n, L, trials, seed=1):
    with mp.workdps(max(DPS, mp.mp.dps)):
        t0 = time.time(); N, GT, GC = build(n)
        print(f"n={n} built in {time.time()-t0:.0f}s", flush=True)
        neg = {}
        for name, G in (("T", GT), ("C", GC)):
            neg[name] = sum(1 for g in G for i in range(N) for j in range(N) if g[i, j] < -mp.mpf(10)**-40)
        print(f"n={n} negative entries in G_i: T {neg['T']}, C {neg['C']}", flush=True)
        res = {}
        random.seed(seed); words = [[random.randrange(n-1) for _ in range(L)] for _ in range(trials)]
        for name, G in (("T", GT), ("C", GC)):
            F = [tof(g) for g in G]; I = [toint(g) for g in G]; out = []
            for w in words:
                A = np.eye(N); Z = np.eye(N, dtype=object) * SC
                for g in w:
                    A = A @ F[g]; Z = (Z.dot(I[g])) // SC
                Zf = np.array([[float(mp.mpf(int(Z[i, j])) / SC) for j in range(N)] for i in range(N)])
                m = np.abs(Zf).max(); mask = np.abs(Zf) > m * 1e-30
                e = np.max(np.abs(A[mask] - Zf[mask]) / np.abs(Zf[mask]))
                out.append(float(-np.log10(e)) if e > 0 else 99.0)
            res[name] = (min(out), sum(out) / len(out))
            print(f"n={n} {name}: min {res[name][0]:.2f} mean {res[name][1]:.2f}  ({time.time()-t0:.0f}s)", flush=True)
        return res
if __name__ == "__main__":
    n = int(sys.argv[1]); trials = int(sys.argv[2]); print(run(n, 40, trials))
