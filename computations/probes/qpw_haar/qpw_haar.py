"""Exact jet expansions of quantum Peter-Weyl Haar weights for SU(2), SU(3). Fractions only."""
from fractions import Fraction as F
from math import factorial
N = 9  # keep jets 0..N-1 in hbar

def mul(a, b):
    r = [F(0)] * N
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                if i + j < N:
                    r[i + j] += x * y
    return r
def add(a, b): return [x + y for x, y in zip(a, b)]
def scal(c, a): return [c * x for x in a]
def expo(c):  # exp(c*hbar)
    return [F(c) ** k / factorial(k) for k in range(N)]
def inv(a):
    assert a[0] != 0
    r = [F(0)] * N; r[0] = 1 / a[0]
    for k in range(1, N):
        r[k] = -sum(a[j] * r[k - j] for j in range(1, k + 1)) / a[0]
    return r
ONE = [F(1)] + [F(0)] * (N - 1)
def qint(n):  # [n] = sum_{k} q^{n-1-2k}
    s = [F(0)] * N
    for k in range(n):
        s = add(s, expo(n - 1 - 2 * k))
    return s
def odd_zero(a): return all(a[k] == 0 for k in range(1, N, 2))

def gt_weights(a, b):  # SU(3) irrep (a,b); GT top row (a+b, b, 0)
    m1, m2 = a + b, b
    out = []
    for p in range(m2, m1 + 1):       # row2: p>=m2, q2<=... interlacing
        for r in range(0, m2 + 1):
            for s in range(r, p + 1):  # row1 s in [r,p]
                mu1, mu2, mu3 = s, p + r - s, m1 + m2 - p - r
                out.append((mu1, mu2, mu3))
    return out

def run():
    ok = True
    # P5 control
    assert qint(2)[:4] == [2, 0, 1, 0], qint(2)[:4]
    assert qint(3)[:4] == [3, 0, 4, 0], qint(3)[:4]
    print("P5 ok: [2]=2+h^2, [3]=3+4h^2 (exact)")
    nblocks = 0
    for tot in range(0, 7):
        for a in range(tot + 1):
            b = tot - a
            ws = gt_weights(a, b)
            K = [F(0)] * N
            for mu in ws:
                K = add(K, expo(2 * (mu[0] - mu[2])))
            dimq = mul(mul(qint(a + 1), qint(b + 1)), mul(qint(a + b + 2), inv(qint(2))))
            p1 = K == dimq
            p2 = odd_zero(dimq)
            inv_d = inv(dimq)
            p3 = odd_zero(inv_d)
            # P4: single-weight diagonal weights with mu1-mu3 != 0 have odd jets
            p4 = True
            for mu in ws:
                w = mul(expo(2 * (mu[0] - mu[2])), inv_d)
                if mu[0] != mu[2] and odd_zero(w):
                    p4 = False
            ok &= p1 and p2 and p3 and p4
            nblocks += 1
            print(f"(a,b)=({a},{b}) dim={int(dimq[0])} nweights={len(ws)} "
                  f"P1={p1} P2={p2} P3={p3} P4={p4} 1/dim_q jets0,2,4 = "
                  f"{inv_d[0]}, {inv_d[2]}, {inv_d[4]}")
    print("blocks", nblocks, "ALL PASS" if ok else "FALSIFIED")
if __name__ == "__main__":
    run()
