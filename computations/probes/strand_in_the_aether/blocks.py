"""Exact checks for docs/audits/2027-01-02-strand-of-n-states-in-the-aether.md. No measured value."""
from collections import Counter
from math import gcd
from sympy import Matrix, Rational, cancel, eye, symbols, zeros

q = symbols("q", positive=True)


def br(n):
    return sum(q**(n - 1 - 2*i) for i in range(n))


def eq(a, b):
    return cancel(a - b) == 0


def hom(a, b):
    """Numbers of states of the pieces of Hom(X_a, X_b), X_n with n states."""
    return list(range(abs(a - b) + 1, a + b, 2))


def split(weights):
    """Split a symmetric multiset of weights into strands; returns numbers of states."""
    c, out = Counter(weights), []
    while +c:
        top = max(k for k, v in c.items() if v > 0)
        out.append(top + 1)
        for w in range(-top, top + 1, 2):
            c[w] -= 1
    return sorted(out)


def sums():
    for n in range(1, 13):
        for charge, other in [(0, n), (1, n + 1), (-1, n - 1)]:
            pieces = hom(n, other) if other else []
            assert pieces == [2*k + 1 + charge for k in range(n) if 2*k + 1 + charge > 0]
            assert eq(sum(br(k) for k in pieces), br(n) * (br(other) if other else 0))
        # one V next to the block: both neighbours
        assert eq(br(2)*br(n)**2, br(n)*br(n + 1) + (br(n)*br(n - 1) if n > 1 else 0))
        # sphere of self-intersection -1, thickened to order n: pieces 1, 2, ..., n
        assert sum(range(1, n + 1)) == n*(n + 1)//2
    print("charges 0, +1, -1 give [n]^2, [n][n+1], [n][n-1]; n = 1..12")


def strand_w():
    """V (x) Sym^(n-1) W: value with W independent of V, and pieces when W = Sym^2 V."""
    for n in range(1, 13):
        m = n - 1
        val = sum(q**(2*(a - c)) for a in range(m + 1) for c in range(m + 1 - a))
        assert eq(br(2)*val, br(n)*br(n + 1))
        ws = [2*(a - c) + e for a in range(m + 1) for c in range(m + 1 - a) for e in (1, -1)]
        assert split(ws) == hom(n, n + 1)
    print("[2] * value of Sym^(n-1) W = [n][n+1] for W of degree 3 with its own values; n = 1..12")


def newest():
    """The divisor made one step before the last has self-intersection -2."""
    count = 0
    for p in range(2, 30):
        for m in range(p + 1, 31):
            if gcd(p, m) > 1:
                continue
            left, r, made, self_int = (1, 0), (0, 1), [], {}
            while True:
                v = (left[0] + r[0], left[1] + r[1])
                for u in (left, r):
                    if u in self_int:
                        self_int[u] -= 1
                self_int[v] = -1
                made.append(v)
                d = p*v[0] - m*v[1]
                if d == 0:
                    break
                left, r = (v, r) if d > 0 else (left, v)
            assert self_int[made[-2]] == -2
            count += 1
    print("newest neighbour has self-intersection -2:", count, "curves")


def matrix_sphere(n):
    """n x n matrices z, up, down with z up = q^2 up z and two roots a, b of up*down: needs b = q^(2n) a."""
    Q = Rational(3, 2)
    z = Matrix(n, n, lambda i, j: Q**(2*i) if i == j else 0)        # eigenvalues 1, q^2, ...
    a, b = 1, Q**(2*n)
    up = zeros(n, n)
    for i in range(n - 1):
        up[i + 1, i] = (Q**(2*(i + 1)) - a)*(Q**(2*(i + 1)) - b)
    down = Matrix(n, n, lambda i, j: 1 if j == i + 1 else 0)
    assert z*up == Q**2*up*z and down*z == Q**2*z*down
    assert up*down == (z - a*eye(n))*(z - b*eye(n))
    assert down*up == (Q**2*z - a*eye(n))*(Q**2*z - b*eye(n))


if __name__ == "__main__":
    sums()
    strand_w()
    newest()
    for n in range(2, 8):
        matrix_sphere(n)
    print("matrix quotient exists when the two roots differ by q^(2n); n = 2..7")
