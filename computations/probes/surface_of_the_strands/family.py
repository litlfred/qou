"""Parameters of the curves that a datum of strands allows (exact integers).

Curves in P^(N-1) cut by one equation of each degree 1..N-2, invariant under the
permutations inside each strand (degrees k_i >= 2, N = sum k_i), near the power-sum curve.
Tangent space: sum over d of the invariants of degree d in C[x]/(p_1..p_{N-2}),
minus the invariant linear changes of coordinates that move the curve:
(s^2 + s) - 1 (scalar) - s (maps v -> p_1(v) w). For N >= 5.
"""
from math import factorial


def mul(a, b, n):
    c = [0] * (n + 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            if i + j <= n:
                c[i + j] += x * y
    return c


def family(ks):
    N = sum(ks)
    n = N - 2
    h = [1] + [0] * n
    for d in range(1, n + 1):
        h = mul(h, [1 if i == 0 else -1 if i == d else 0 for i in range(n + 1)], n)
    for k in ks:
        for j in range(1, k + 1):
            h = mul(h, [int(i % j == 0) for i in range(n + 1)], n)
    return sum(h[1:]) - (len(ks) ** 2 - 1)


def genus(N):
    return 1 + factorial(N - 2) * (N * N - 5 * N + 2) // 4


if __name__ == "__main__":
    for ks in [(5,), (3, 2), (6,), (4, 2), (3, 3), (2, 2, 2), (7,), (5, 2), (4, 3), (3, 2, 2)]:
        print(ks, "genus", genus(sum(ks)), "parameters", family(ks))
    # second route for (3,2): the quotient orbifold on the page is (0; 2^5)
    assert family((3, 2)) == 3 * 0 - 3 + 5
