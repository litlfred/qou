"""F10p: the polynomial factor R_n of the Habiro coefficients and a three-term (q-Askey type) test. Exact, GF(P).

rho_n(b) = (-1)^b omega_n(b) [b-n]! / [b+n+1]!  (word of wrapping number 2).
Test T1 (window): rho_n(b) = sum_{|k| <= n} r_{n,k} u^k, u = A^{4b}  -- fixed annihilator prod_k (E - A^{4k}).
Test T2 (three-term): for each n, rho_{n+1}(b) = (al u + al' / u + be) rho_n(b) + ga rho_{n-1}(b) for all b > n,
   4 unknowns, solved exactly and over-determined by every further b.
"""
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from f10p_h1_beta import solve  # noqa: E402


def setup(T):
    P, A = T["P"], T["A"]
    Ai = pow(A, P - 2, P)
    hi = pow((A * A - Ai * Ai) % P, P - 2, P)
    ap = lambda e: pow(A, e, P) if e >= 0 else pow(Ai, -e, P)  # noqa: E731
    qi = [(ap(2 * n) - ap(-2 * n)) * hi % P for n in range(1200)]
    fac = [1]
    for n in range(1, 1200):
        fac.append(fac[-1] * qi[n] % P)
    return P, A, ap, fac


def rho_table(T, nm):
    P, A, ap, fac = setup(T)
    tab = T["omega"][nm]
    bmax = max(map(int, tab))
    rho = {}
    for b in range(0, bmax + 1):
        for n in range(0, b + 1):
            v = tab[str(b)][n] * fac[b - n] % P * pow(fac[b + n + 1], P - 2, P) % P
            rho[(n, b)] = (-v if b & 1 else v) % P
    return rho, bmax


if __name__ == "__main__":
    T = json.loads(Path(sys.argv[1]).read_text())
    nm = sys.argv[2]
    P, A, ap, fac = setup(T)
    rho, bmax = rho_table(T, nm)
    print(f"word {nm}, A = {A}, b <= {bmax}")
    okw = 0
    for n in range(0, bmax + 1):
        s = [rho[(n, b)] for b in range(n, bmax + 1)]
        if len(s) < 2 * n + 1 + 5:
            break
        for k in range(-n, n + 1):
            r = ap(4 * k)
            s = [(s[i + 1] - r * s[i]) % P for i in range(len(s) - 1)]
        if not all(v == 0 for v in s):
            print(f"T1 FAILS at n = {n}"); break
        okw = n
    print(f"T1 window [-n, n] holds for every n <= {okw} (at least 5 spare values each)")
    for shape, cols in (("al*u + al'/u + be, ga", 4), ("al*(u + 1/u) + be, ga", 3)):
        good, bad = [], []
        for n in range(1, bmax - 12):
            rows, rhs = [], []
            for b in range(n + 1, bmax + 1):
                u, ui = ap(4 * b), ap(-4 * b)
                if cols == 4:
                    rows.append([u * rho[(n, b)] % P, ui * rho[(n, b)] % P, rho[(n, b)], rho[(n - 1, b)]])
                else:
                    rows.append([(u + ui) * rho[(n, b)] % P, rho[(n, b)], rho[(n - 1, b)]])
                rhs.append(rho[(n + 1, b)])
            sol, cons = solve(rows, rhs, P)
            (good if (sol is not None and cons) else bad).append(n)
        print(f"T2 three-term, coefficient shape [{shape}]: holds for n in {good[:6]}{'...' if len(good) > 6 else ''} "
              f"({len(good)} values), fails for {len(bad)} values {bad[:8]}")
