"""Exact checks for docs/audits/2027-01-02-circle-and-real-line.md (sympy, fractions; no floating point)."""
from fractions import Fraction as Fr
from itertools import product

import sympy as sp

q, t, x = sp.symbols("q t x")


def qi(n):
    return sp.expand(sum(q ** (n - 1 - 2 * k) for k in range(n)))


# 1. Zeros on the circle and values on the real line; the turn of a row of loops.
for n in range(1, 11):  # n loops, n + 1 strands
    adj = sp.Matrix(n, n, lambda i, j: int(abs(i - j) == 1))
    p = (t * sp.eye(n) - adj).det(method="berkowitz")
    assert sp.expand(p.subs(t, q + 1 / q) - qi(n + 1)) == 0
    # 2 cos(pi k/(n+1)) are the roots, so [n+1] = prod (t - 2 cos(pi k/(n+1)))
    V = sp.Matrix(n, n, lambda i, j: 1 if i == j else (-1 if j == i + 1 else 0))
    turn = V.inv() * V.T
    order = next(k for k in range(1, 60) if turn**k == sp.eye(n))
    assert n == 1 or order == (n + 1 if n % 2 else 2 * (n + 1))
    assert (-turn) ** (n + 1) == sp.eye(n)
    # at every zero of [n+1]: [n]^2 = 1
    zero = sp.Poly(sum(x**j for j in range(n + 1)), x)  # x = q^2
    sq = sp.Poly(sum(x**j for j in range(n)) ** 2 - x ** (n - 1), x)
    assert sq.rem(zero).is_zero
assert sp.gcd(sp.Poly(sum(x**j for j in range(9)), x), sp.Poly(sum(x**j for j in range(10)), x)).degree() == 0


# 2. A row of n sorted strands, one letter changed on a row of equal letters, and back.
def rows(n, Q):
    words = list(product("ud", repeat=n))
    ix = {w: i for i, w in enumerate(words)}

    def act(i, vec):  # crossing: q on uu, dd; ud -> du, du -> ud + (q - 1/q) du
        out = [Fr(0)] * len(words)
        for w, c in zip(words, vec):
            if not c:
                continue
            a, b = w[i], w[i + 1]
            sw = w[:i] + (b, a) + w[i + 2:]
            if a == b:
                out[ix[w]] += Q * c
            else:
                out[ix[sw]] += c
                if (a, b) == ("d", "u"):
                    out[ix[w]] += (Q - 1 / Q) * c
        return out

    def sort(vec):  # product over m of (1 + q T_{m-1} + q^2 T_{m-1}T_{m-2} + ...) / (q^(m-1)[m])
        for m in range(2, n + 1):
            tot, cur, norm = list(vec), vec, Fr(1)
            for s in range(1, m):
                cur = act(m - 1 - s, cur)
                tot = [u + Q**s * v for u, v in zip(tot, cur)]
                norm += Q ** (2 * s)
            vec = [u / norm for u in tot]
        return vec

    def e(w):
        return [Fr(int(v == w)) for v in words]

    diag = {w: sort(e(w))[ix[w]] for w in words}
    weight = {w: Q ** (w.count("u") - w.count("d")) for w in words}
    return diag, weight


for Q in (Fr(3, 2), Fr(5, 3)):
    num = lambda m: sum(Q ** (m - 1 - 2 * k) for k in range(m))
    for n in (2, 3, 4, 5):
        diag, weight = rows(n, Q)
        assert sum(diag[w] * weight[w] for w in diag) == num(n + 1)
        down, up = ("d",) * n, ("u",) * n
        seq = []
        for k in range(n):
            f = down[:k] + ("u",) + down[k + 1:]
            g = up[:k] + ("d",) + up[k + 1:]
            sd = weight[down] * diag[f] / num(n + 1)
            su = weight[up] * diag[g] / num(n + 1)
            assert sd == Q ** (2 * k + 1 - 2 * n) / (num(n) * num(n + 1))
            assert su == Q ** (2 * n - 1 - 2 * k) / (num(n) * num(n + 1))
            seq.append((sd, su))
        assert seq[-1][0] == 1 / (Q * num(n) * num(n + 1))
        assert max(s[0] for s in seq) == seq[-1][0]   # all d: the last place is the most likely
        assert min(s[1] for s in seq) == seq[-1][1]   # all u: the last place is the least likely
print("all checks passed")
