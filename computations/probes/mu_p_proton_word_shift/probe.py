"""Can the proton word itself correct the 6 in m_p/m_e = 2(M F_Bor - 6)?

Preregistration: PREREGISTRATION.md (same folder). Audit: docs/audits/2026-12-26-mu-p-proton-word-shift.md
Exact rational arithmetic only (standard library). q is the coloured-trace variable, v = sqrt(q).
The pins are read as exact rationals and enter only the comparison column.
"""
from fractions import Fraction as F
from itertools import product
from math import isqrt

Q_P = F("1.109978582751380807591669")   # proton pin
NEED = F("2.2388e-4")                    # 6 - S at the muon pin (audit 2026-12-05)
REL_SIGMA = F("22.2") / F("211.2")       # 1 sigma of the muon ratio over the gap


def rsqrt(x, digits=30):
    s = 10 ** digits
    return F(isqrt(x.numerator * s * s // x.denominator), s)


def qint(n, q):
    return sum(q ** (n - 1 - 2 * k) for k in range(n))


def matmul(A, B):
    """Sparse product, matrices as {row: {col: value}}."""
    out = {}
    for i, row in A.items():
        acc = {}
        for k, a in row.items():
            for j, b in B.get(k, {}).items():
                acc[j] = acc.get(j, 0) + a * b
        out[i] = {j: c for j, c in acc.items() if c}
    return out


def rep(n, q):
    """Weights, E and F of the n-dimensional representation of U_q(sl2)."""
    wt = [n - 1 - 2 * i for i in range(n)]
    E = {(i - 1, i): qint(n - i, q) for i in range(1, n)}   # E e_i = [n-i] e_{i-1}
    Fm = {(i + 1, i): qint(i + 1, q) for i in range(n - 1)}  # F e_i = [i+1] e_{i+1}
    return wt, E, Fm


def power(op, k, n):
    cur = {(i, i): F(1) for i in range(n)}
    for _ in range(k):
        new = {}
        for (i, j), a in op.items():
            for (j2, l), b in cur.items():
                if j == j2:
                    new[i, l] = new.get((i, l), 0) + a * b
        cur = new
    return cur


def rcheck(m, n, v):
    """Braiding V_m (x) V_n -> V_n (x) V_m: flip after q^{H(x)H/2} sum c_k E^k (x) F^k."""
    q = v * v
    wm, Em, _ = rep(m, q)
    wn, _, Fn = rep(n, q)
    out = {}
    fact = F(1)
    for k in range(min(m, n)):
        if k:
            fact *= qint(k, q)
        c = (q - 1 / q) ** k * q ** (k * (k - 1) // 2) / fact
        for (i, a), x in power(Em, k, m).items():
            for (j, b), y in power(Fn, k, n).items():
                val = c * x * y * v ** (wm[i] * wn[j])
                out.setdefault((j, i), {})
                out[j, i][a, b] = out[j, i].get((a, b), 0) + val
    return out


def inverse_rcheck(m, n, v):
    """Inverse of rcheck(n, m): V_m (x) V_n -> V_n (x) V_m, by exact elimination."""
    R = rcheck(n, m, v)
    rows, cols = list(R), list(product(range(n), range(m)))
    A = [[R[r].get(c, F(0)) for c in cols] + [F(int(i == j)) for j in range(len(rows))]
         for i, r in enumerate(rows)]
    N = len(rows)
    for c in range(N):
        p = next(r for r in range(c, N) if A[r][c])
        A[c], A[p] = A[p], A[c]
        d = A[c][c]
        A[c] = [x / d for x in A[c]]
        for r in range(N):
            if r != c and A[r][c]:
                f = A[r][c]
                A[r] = [x - f * y for x, y in zip(A[r], A[c])]
    return {cols[i]: {rows[j]: A[i][N + j] for j in range(N) if A[i][N + j]} for i in range(N)}


def tau_sl2(colours, v):
    """Quantum trace of (s1 s2^-1)^3 on V_a (x) V_b (x) V_c over the product of quantum dimensions."""
    q, cur = v * v, list(colours)
    M = {t: {t: F(1)} for t in product(*(range(n) for n in cur))}
    for _ in range(3):
        for pos in (0, 1):
            m, n = cur[pos], cur[pos + 1]
            B = (rcheck if pos == 0 else inverse_rcheck)(m, n, v)
            other = 2 if pos == 0 else 0
            G = {}
            for (a, b), row in B.items():
                for s in range(cur[other]):
                    key = (a, b, s) if pos == 0 else (s, a, b)
                    G[key] = {((c, d, s) if pos == 0 else (s, c, d)): x for (c, d), x in row.items()}
            M = matmul(G, M)
            cur[pos], cur[pos + 1] = n, m
    assert cur == list(colours)
    tr = sum(row.get(t, 0) * q ** sum(n - 1 - 2 * i for n, i in zip(cur, t)) for t, row in M.items())
    dim = F(1)
    for n in colours:
        dim *= qint(n, q)
    return tr / dim


def main():
    q, v = Q_P, rsqrt(Q_P)
    h = q - 1 / q
    x, w = h * h, q + 1 / q - 2
    assert x == w * (w + 4)
    print(f"w = {float(w):.9f}, x = h^2 = {float(x):.9f}; needed 6 - S = {float(NEED):.4e}"
          f" = {float(NEED / w**2):.3f} w^2 = {float(NEED / x**2):.4f} x^2 = {float(NEED / x**3):.3f} x^3")

    print("\nClass A, sl_N, fundamental colours: 1 - tau = x^2 (1 - 1/[N]^2)")
    for N in (2, 3, 4, 10):
        d = x**2 * (1 - 1 / qint(N, q) ** 2)
        print(f"  N={N:2d}: 6(1-tau) = {float(6*d):.4e} = {float(6*d/NEED):6.1f} x needed;"
              f"  m=1: {float(d/NEED):5.2f} x needed")

    print("\nClass A, sl_2, colours (a,b,c): x^2 coefficient, and 1 - tau at the pin")
    near = 1 + F(1, 2000)
    xn = (near**2 - near**-2) ** 2
    for col in ((1, 2, 2), (2, 2, 2), (2, 2, 3), (2, 3, 3), (3, 3, 3), (2, 2, 4), (2, 3, 4)):
        lead = (1 - tau_sl2(col, near)) / xn**2
        pred = F((col[0]**2 - 1) * (col[1]**2 - 1) * (col[2]**2 - 1), 36)
        at = 1 - tau_sl2(col, v)
        print(f"  {col}: coefficient {float(lead):8.5f}, formula prod(n^2-1)/36 = {float(pred):8.5f};"
              f"  m=1 at the pin {float(at / NEED):8.2f} x needed")
        if col == (2, 2, 2):
            exact = x**2 * (1 - 1 / qint(2, q) ** 2)
            assert abs(at - exact) < F(1, 10**25)

    print("\nClass B: smallest move of an integral lift whose first nonzero term is x^k, coefficients <= H")
    for k in (1, 2, 3):
        for H in (1, 6, 12):
            print(f"  k={k} H={H:2d}: >= {float(x**k * (1 - H*x/(1-x)) / NEED):8.3f} x needed")

    print("\nLook-elsewhere: rationals p/r, r <= 12, within 1 sigma of the needed coefficient")
    for name, c in (("w^2", NEED / w**2), ("x^2", NEED / x**2), ("x^3", NEED / x**3)):
        hits = sorted({F(p, r) for r in range(1, 13) for p in range(1, 40)
                       if abs(F(p, r) / c - 1) <= REL_SIGMA})
        print(f"  {name}: {len(hits)} hits: {', '.join(map(str, hits))}")

    print("\nForm C (audit 2026-12-23 part D): proton pin - alpha pin = -0.0035 +- 0.0224 ppb")
    print(f"  moving the proton pin by +11.614 ppb leaves {float((F('11.614')-F('0.0035'))/F('0.0224')):.0f} sigma")


if __name__ == "__main__":
    main()
