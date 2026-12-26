"""The muon argument applied to the proton word: which rule v(w) G(w)/(1-p)^2 gives both slopes?
PREREGISTRATION.md. Exact: rational functions of p = 1/q as pairs of integer polynomials. Standard library only.
"""
from itertools import product


def padd(a, b, s=1):
    n = max(len(a), len(b))
    return [(a[i] if i < len(a) else 0) + s * (b[i] if i < len(b) else 0) for i in range(n)]


def pmul(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += x * y
    return out


class Rat:
    """num/den in Z(p), never reduced; equality by cross multiplication."""

    def __init__(self, num, den=(1,)):
        self.n, self.d = list(num), list(den)

    def __add__(self, o):
        return Rat(padd(pmul(self.n, o.d), pmul(o.n, self.d)), pmul(self.d, o.d))

    def __sub__(self, o):
        return self + Rat([-x for x in o.n], o.d)

    def __mul__(self, o):
        return Rat(pmul(self.n, o.n), pmul(self.d, o.d))

    def inv(self):
        return Rat(self.d, self.n)

    def __eq__(self, o):
        return not any(padd(pmul(self.n, o.d), pmul(o.n, self.d), -1))

    def at_one(self):
        """Value at p = 1 (common zeros divided out)."""
        n, d = self.n, self.d
        while sum(d) == 0:
            n, d = [[sum(x[: i + 1]) for i in range(len(x) - 1)] for x in (n, d)]
        return sum(n) / sum(d)

    def series(self, terms):
        """(lowest degree, coefficients) in Z((p)); the lowest coefficient of the denominator must be +-1."""
        v = next(i for i, x in enumerate(self.n) if x) - next(i for i, x in enumerate(self.d) if x)
        n, d = [x[next(i for i, c in enumerate(x) if c):] for x in (self.n, self.d)]
        out, rem = [], n + [0] * terms
        for k in range(terms):
            c, r = divmod(rem[k], d[0])
            assert r == 0, "not a whole number"
            out.append(c)
            for i, x in enumerate(d):
                if k + i < len(rem):
                    rem[k + i] -= c * x
        return v, out


K = lambda k: Rat([k])
P, Q = Rat([0, 1]), Rat([1], [0, 1])
H, Q2 = Q - P, Q + P
Q3, Q4 = Q * Q + K(1) + P * P, Q * Q * Q + Q + P + P * P * P


def trace(word):
    """Markov trace on H_3 (convention D, tr 1 = 1), from the characters of (3) and (2,1)."""
    g = {1: [[Q, K(1)], [K(0), K(0) - P]], 2: [[K(0) - P, K(0)], [K(1), Q]]}
    for i in (1, 2):
        g[-i] = [[g[i][a][b] - (H if a == b else K(0)) for b in range(2)] for a in range(2)]
    m = [[K(1), K(0)], [K(0), K(1)]]
    one = K(1)
    for s in word:
        m = [[m[i][0] * g[s][0][j] + m[i][1] * g[s][1][j] for j in range(2)] for i in range(2)]
        one = one * (Q if s > 0 else P)
    return (Q4 * one + Q2 * (m[0][0] + m[1][1])) * (Q2 * Q2 * Q2).inv()


def mat(word):
    """Image in SL(2,Z): s1 -> R, s2 -> L^-1."""
    g = {1: (1, 1, 0, 1), -1: (1, -1, 0, 1), 2: (1, 0, -1, 1), -2: (1, 0, 1, 1)}
    a, b, c, d = 1, 0, 0, 1
    for s in word:
        e, f, x, y = g[s]
        a, b, c, d = a * e + b * x, a * f + b * y, c * e + d * x, c * f + d * y
    return a, b, c, d


def main():
    v, bor, einv = [1, -2], [1, -2] * 3, [-1, -2, -1]
    norm = P * P * P * Q2 * Q3
    fbor = trace(bor) * norm
    print("check tr(V^3) = 1 - h^4 [3]/[2]^2:", trace(bor) == K(1) - H * H * H * H * Q3 * (Q2 * Q2).inv(), " F_Bor(1) =", fbor.at_one())
    print("V^3 e^-1 in SL(2,Z):", mat(bor + einv), "trace", mat(bor + einv)[0] + mat(bor + einv)[3], "(finite order, volume 0)")
    print("V^n e^-1 trace, n = 1..6:", [mat(v * n + einv)[0] + mat(v * n + einv)[3] for n in range(1, 7)])
    vols = {"T": (1, 3), "D": (2, 6), "T1": (1, 1), "D1": (2, 2), "C": (1, 0)}
    counts = {"N": (K(1), K(1)), "F": (trace(v) * norm, fbor), "J": (Q2 * Q2 * trace(v), Q2 * Q2 * trace(bor))}
    print(f"\n{'rule':8} {'muon':>6} {'proton':>7}   value at q = 1: muon (1 needed), proton (12 needed)")
    for (a, (vm, vp)), (b, (gm, gp)) in product(vols.items(), counts.items()):
        m, pr = K(vm) * gm, K(vp) * gp
        print(f"{a + ',' + b:8} {str(m == K(1)):>6} {str(pr == K(2) * fbor):>7}   {m.at_one():g}, {pr.at_one():g}")
    print("\nF_Bor in Z((p)): lowest degree, coefficients:", fbor.series(24))
    cone = (Rat([1, -1]) * Rat([1, -1])).inv()
    low, cs = (fbor * cone).series(60)
    print("F_Bor/(1-p)^2:", low, cs[:24])
    print("  negative coefficients in degrees", [low + i for i, c in enumerate(cs) if c < 0], "among the first 60")
    print("normaliser [3]!/q^3:", norm.series(8))
    print("numerator of tr(V^3) [2]^2 mod [2]: 16, so F_Bor is a series and not a polynomial:", fbor.series(60)[1][-4:])


if __name__ == "__main__":
    main()
