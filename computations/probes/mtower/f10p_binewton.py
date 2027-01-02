"""F10p: double Newton (two-variable Habiro) coefficients C_{n,m} for a word of even wrapping number. Exact, GF(P).

J_{a,b} / (Delta_a Delta_b) = sum_{n,m} C_{n,m} h_n(X_a) h_m(X_b),  h_n(X) = prod_{i<n} (X - X_i),
X_a = (A^{2(a+1)} + A^{-2(a+1)})^2.  C is an exact change of basis of the omega table; nothing is fitted.
"""
import json
import sys
from pathlib import Path


def binewton(T, nm):
    P, A = T["P"], T["A"]
    Ai = pow(A, P - 2, P)
    hi = pow((A * A - Ai * Ai) % P, P - 2, P)
    tab = T["omega"][nm]
    bmax = max(map(int, tab))
    X = [pow((pow(A, 2 * (a + 1), P) + pow(Ai, 2 * (a + 1), P)) % P, 2, P) for a in range(bmax + 1)]
    idel = [pow(((pow(A, 2 * (b + 1), P) - pow(Ai, 2 * (b + 1), P)) * hi * (-1) ** b) % P, P - 2, P) for b in range(bmax + 1)]
    C = {}
    nmax = max(len(v) for v in tab.values()) - 1
    for n in range(nmax + 1):
        d = [(tab[str(b)][n] if n < len(tab[str(b)]) else 0) * idel[b] % P for b in range(bmax + 1)]
        for m in range(1, bmax + 1):
            for b in range(bmax, m - 1, -1):
                d[b] = (d[b] - d[b - 1]) * pow((X[b] - X[b - m]) % P, P - 2, P) % P
        for m in range(bmax + 1):
            C[(n, m)] = d[m]
    return C, bmax, nmax


if __name__ == "__main__":
    T = json.loads(Path(sys.argv[1]).read_text())
    nm = sys.argv[2]
    C, bmax, nmax = binewton(T, nm)
    for n in range(0, 13):
        print("%2d" % n, "".join("x" if C[(n, m)] else "." for m in range(0, 26)))
    supp_ok = all((C[(n, m)] != 0) == (n <= m <= 2 * n) for n in range(bmax // 2 + 1) for m in range(bmax + 1))
    print("support exactly n <= m <= 2n for n <=", bmax // 2, ":", supp_ok)
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    from f10n_guess import guess
    P, A = T["P"], T["A"]

    def rep(label, s, q, rmax=4):
        res = guess(s, q, P, rmax=rmax)
        print(label, "none (K=%d)" % len(s) if res is None else
              "order %d, z-degree %d, nullity %d, held-out %d, K=%d" % (res[0], res[1], res[3], res[4], len(s)))
    for j in range(0, 4):
        rep(f"  line m = n + {j}:", [C[(n, n + j)] for n in range(max(j, 1), bmax - j + 1)], pow(A, 4, P))
    for j in range(0, 4):
        rep(f"  line m = 2n - {j}:", [C[(n, 2 * n - j)] for n in range(max(j, 1), (bmax + j) // 2 + 1)], pow(A, 4, P))
