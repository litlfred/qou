"""Counting returns. Exact: power series in s = q^-2 with whole coefficients, compared with closed forms."""
from fractions import Fraction as Fr
N = 140
def mats(n):
    V = [[int(i == j)-int(j == i+1) for j in range(n)] for i in range(n)]
    Vi = [[int(j >= i) for j in range(n)] for i in range(n)]      # inverse of V
    return V, [list(r) for r in zip(*V)], Vi, [list(r) for r in zip(*Vi)]
mul = lambda A, B: [[sum(a*b for a, b in zip(r, c)) for c in zip(*B)] for r in A]
def histories(n, back, start):
    """end entry of (-M)^k W, k = 0..N; M = V^-1 V^T, or its inverse V^-T V; W = V^-1 or V^-T"""
    V, VT, Vi, VTi = mats(n)
    assert mul(V, Vi) == [[int(i == j) for j in range(n)] for i in range(n)]
    M = mul(VTi, V) if back else mul(Vi, VT); M = [[-x for x in r] for r in M]
    W = Vi if start == "V^-1" else VTi; out = []
    for _ in range(N): out.append(W[0][0]); W = mul(M, W)
    return out
def order(n):
    V, VT, Vi, VTi = mats(n); M = mul(Vi, VT); E = [[int(i == j) for j in range(n)] for i in range(n)]
    X, k = M, 1
    while X != E: X, k = mul(M, X), k+1
    return k
def ser(shift):
    """(1-s)^2 s^shift / ((1-s^9)(1-s^10)); q^(17-2 shift)/([9][10]) for s = q^-2"""
    c = [0]*N
    for a in range(0, N, 9):
        for b in range(0, N-a, 10): c[a+b] += 1
    c = [c[i]-2*(c[i-1] if i else 0)+(c[i-2] if i > 1 else 0) for i in range(N)]
    return [0]*shift+c[:N-shift]
if __name__ == "__main__":
    print("order of M for 8 and 9 curves:", order(8), order(9))
    for back in (False, True):
        for st in ("V^-1", "V^-T"):
            a, b = histories(9, back, st), histories(8, back, st); d = [x-y for x, y in zip(a, b)]
            first = next(i for i, x in enumerate(d) if x)
            fit = [(sg, 17-2*k) for k in range(12) for sg in (1, -1) if d == [sg*x for x in ser(k)]]
            print("returns", "M^-1" if back else "M", "start", st, ": first ten terms", d[:10],
                  "| no-return terms", a[0], b[0], "| first history that counts has", first, "returns | (sign, power of q):", fit)
