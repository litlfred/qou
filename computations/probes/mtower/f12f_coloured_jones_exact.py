"""F12f exact coloured Jones engine for 3-braid closures (all strands colour k).

Pre-registration: computations/probes/mtower/f12f_stokes_preregistration.md (H7).

Recoupling engine for U_q(sl2) at an exact field value q (Fraction, or mpmath for cross-checks).
No square roots: the unitary 6j matrix U = G R G (G diagonal, R rational) is conjugated by G,
so sigma_0 -> D (diagonal in the (12) fusion channel), sigma_1 -> R G^2 D R^T G^2.

Corpus crossing (F6b engine, T(sigma) = q - e on V (x) V, eigenvalues q and -q^-1), cabled to
colour k, acts on the V_{2k-2i} summand of V_k (x) V_k by (-1)^i q^{(k-i)^2 - i}.
Framed J_k = q^{-k(k+1) wr} * sum_m [m+1] tr_{Mult_m}(rho(beta)); unknot -> [k+1].

Run from the repository root:
    python3 computations/probes/mtower/f12f_coloured_jones_exact.py
"""
from fractions import Fraction
from functools import lru_cache


class Ring:
    """Quantum integers / factorials at a fixed q in a given number type."""

    def __init__(self, q):
        self.q = q
        self.one = q / q

    @lru_cache(maxsize=None)
    def qi(self, n):  # [n]
        q = self.q
        return (q ** n - q ** (-n)) / (q - q ** (-1)) if n else 0 * self.one

    @lru_cache(maxsize=None)
    def qf(self, n):  # [n]!
        if n < 0:
            raise ValueError(n)
        r = self.one
        for i in range(1, n + 1):
            r = r * self.qi(i)
        return r

    def tri2(self, a, b, c):
        """Delta(a,b,c)^2 for colours a, b, c (twice spins)."""
        return (self.qf((a + b - c) // 2) * self.qf((a - b + c) // 2) * self.qf((-a + b + c) // 2)
                / self.qf((a + b + c) // 2 + 1))

    def sixj_core(self, a, b, e, c, d, f):
        """Racah sum of {a b e; c d f} (colours), without the four Delta factors."""
        A = [(a + b + e) // 2, (e + c + d) // 2, (b + c + f) // 2, (a + f + d) // 2]
        B = [(a + b + c + d) // 2, (a + c + e + f) // 2, (b + d + e + f) // 2]
        s = 0 * self.one
        for z in range(max(A), min(B) + 1):
            t = self.qf(z + 1)
            for x in A:
                t = t / self.qf(z - x)
            for y in B:
                t = t / self.qf(y - z)
            s = s + (-1) ** z * t
        return s


def channels(k, m):
    """Intermediate colours c in k (x) k with m in c (x) k."""
    return [c for c in range(2 * k, -1, -2) if abs(c - k) <= m <= c + k and (c + k + m) % 2 == 0]


def mats(Rg, k, m):
    """Return (D0, D0inv, S1, S1inv) on Mult_m, sqrt-free basis. Lists of lists."""
    q = Rg.q
    ch = channels(k, m)
    n = len(ch)
    lam = [(-1) ** ((2 * k - c) // 2) * q ** ((c // 2) ** 2 - (2 * k - c) // 2) for c in ch]
    # g(c)^2 = Delta(k,k,c)^2 Delta(c,k,m)^2 ; G^2 = [c+1] g(c)^2
    G2 = [Rg.qi(c + 1) * Rg.tri2(k, k, c) * Rg.tri2(c, k, m) for c in ch]
    sgn = (-1) ** ((3 * k + m) // 2)
    R = [[sgn * Rg.sixj_core(k, k, x, k, m, y) for y in ch] for x in ch]
    D0 = [[lam[i] if i == j else 0 * Rg.one for j in range(n)] for i in range(n)]
    D0i = [[1 / lam[i] if i == j else 0 * Rg.one for j in range(n)] for i in range(n)]

    def s1(L):
        # R G^2 diag(L) R^T G^2
        return [[sum(R[i][t] * G2[t] * L[t] * R[j][t] for t in range(n)) * G2[j] for j in range(n)]
                for i in range(n)]
    return D0, D0i, s1(lam), s1([1 / x for x in lam]), R, G2


def matmul(A, B):
    n, p = len(A), len(B[0])
    Bt = list(zip(*B))
    return [[sum(a * b for a, b in zip(A[i], Bt[j])) for j in range(p)] for i in range(n)]


def jones3(Rg, word, k):
    """Framed J_k of the closure of a 3-braid word [(g, sign)], g in {0, 1}."""
    q = Rg.q
    tot = 0 * Rg.one
    for m in range(k % 2, 3 * k + 1, 2):
        D0, D0i, S1, S1i, _, _ = mats(Rg, k, m)
        n = len(D0)
        P = [[Rg.one if i == j else 0 * Rg.one for j in range(n)] for i in range(n)]
        for g, s in word:
            P = matmul(P, (D0 if s > 0 else D0i) if g == 0 else (S1 if s > 0 else S1i))
        tot = tot + Rg.qi(m + 1) * sum(P[i][i] for i in range(n))
    wr = sum(s for _, s in word)
    return q ** (-k * (k + 1) * wr) * tot


def jones2(Rg, e, k):
    """Framed J_k of the closure of sigma^e in B_2 (all-colour k)."""
    q = Rg.q
    tot = 0 * Rg.one
    for i in range(k + 1):
        c = 2 * k - 2 * i
        lam = (-1) ** i * q ** ((k - i) ** 2 - i)
        tot = tot + Rg.qi(c + 1) * lam ** e
    return q ** (-k * (k + 1) * e) * tot


def selfcheck(Rg, kmax=4):
    out = []
    for k in range(1, kmax + 1):
        # orthogonality: R G^2 R^T = G^-2, braid relation, unknot
        worst = 0
        for m in range(k % 2, 3 * k + 1, 2):
            D0, D0i, S1, S1i, R, G2 = mats(Rg, k, m)
            n = len(R)
            for i in range(n):
                for j in range(n):
                    v = sum(R[i][t] * G2[t] * R[j][t] for t in range(n)) - (1 / G2[i] if i == j else 0)
                    worst = max(worst, abs(v))
            a = matmul(matmul(D0, S1), D0)
            b = matmul(matmul(S1, D0), S1)
            worst = max(worst, max(abs(a[i][j] - b[i][j]) for i in range(n) for j in range(n)))
        u1 = jones2(Rg, 1, k) - Rg.qi(k + 1)
        u3 = jones3(Rg, [(0, 1), (1, -1)], k) - Rg.qi(k + 1)
        out.append((k, worst, u1, u3))
    return out


if __name__ == "__main__":
    Rg = Ring(Fraction(2))
    for k, w, u1, u3 in selfcheck(Rg, 4):
        print(f"k={k}: orthogonality+braid relation defect {w}; unknot(B2) {u1}; unknot(B3 s0 s1^-1) {u3}")


class Fp:
    """Element of GF(P); exact modular arithmetic used for recursion guessing."""
    P = (1 << 61) - 1  # overwritten by set_prime

    __slots__ = ("v",)

    def __init__(self, v):
        self.v = v % Fp.P

    @staticmethod
    def _c(o):
        return o.v if isinstance(o, Fp) else o % Fp.P

    def __add__(self, o): return Fp(self.v + Fp._c(o))
    __radd__ = __add__
    def __sub__(self, o): return Fp(self.v - Fp._c(o))
    def __rsub__(self, o): return Fp(Fp._c(o) - self.v)
    def __mul__(self, o): return Fp(self.v * Fp._c(o))
    __rmul__ = __mul__
    def __neg__(self): return Fp(-self.v)

    def __truediv__(self, o):
        d = Fp._c(o)
        if d == 0:
            raise ZeroDivisionError("division by 0 mod P")
        return Fp(self.v * pow(d, -1, Fp.P))

    def __rtruediv__(self, o): return Fp(Fp._c(o)) / self

    def __pow__(self, e): return Fp(pow(self.v, e, Fp.P)) if e >= 0 else Fp(pow(pow(self.v, -1, Fp.P), -e, Fp.P))

    def __eq__(self, o): return self.v == Fp._c(o)
    def __hash__(self): return hash(self.v)
    def __repr__(self): return f"Fp({self.v})"
