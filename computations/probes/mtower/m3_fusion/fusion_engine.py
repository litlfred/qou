"""M3 (Dec 4 2026): polynomial-cost colour-k engine for 3-strand framed coloured traces.

J^fr_k(beta) = sum_j [j+1] tr_{M_j}(rho(beta)) in the comb (fusion-path) basis of V_k^{(x)3}:
paths (a, j), a in k(x)k, j in a(x)k (integer labels = 2 x spin). sigma_1 is diagonal,
lambda_a = (-1)^(k - a/2) q^(a(a+2)/4 - k) (the Hecke-normalised R of the cabled engine:
lambda = q, -1/q at k = 1); sigma_2 = F^T diag(lambda_b) F with F the unitary q-6j recoupling
((k k)_a k)_j -> (k (k k)_b)_j. Cost O(k^4 L) instead of the (k+1)^(2n) of f6b_growth_probe.Engine.
Same normalisation as f6b_framed_mass_probe.Jfr: J^fr = [2]^(kn) W_k (no writhe correction).
"""
import sys
from functools import lru_cache
import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402


class Fusion:
    def __init__(self, q):
        self.q = mp.mpf(q) if not isinstance(q, mp.mpf) else q
        self._qf = {0: mp.mpf(1)}
        self._blk = {}

    def qi(self, n):
        q = self.q
        return (q ** n - q ** (-n)) / (q - 1 / q)

    def qfac(self, n):
        if n < 0:
            raise ValueError
        if n not in self._qf:
            self._qf[n] = self.qfac(n - 1) * self.qi(n)
        return self._qf[n]

    # integer labels (2 x spin)
    def tri(self, a, b, c):
        return (a + b + c) % 2 == 0 and abs(a - b) <= c <= a + b

    def delta(self, a, b, c):
        return mp.sqrt(self.qfac((a + b - c) // 2) * self.qfac((a - b + c) // 2) * self.qfac((-a + b + c) // 2)
                       / self.qfac((a + b + c) // 2 + 1))

    def sixj(self, a, b, e, d, c, f):
        """q-6j {a b e; d c f} (Kirillov-Reshetikhin), integer labels."""
        if not (self.tri(a, b, e) and self.tri(a, c, f) and self.tri(c, d, e) and self.tri(b, d, f)):
            return mp.mpf(0)
        t1 = (a + b + e) // 2; t2 = (a + c + f) // 2; t3 = (b + d + f) // 2; t4 = (d + c + e) // 2
        p1 = (a + b + c + d) // 2; p2 = (a + d + e + f) // 2; p3 = (b + c + e + f) // 2
        s = mp.mpf(0)
        for z in range(max(t1, t2, t3, t4), min(p1, p2, p3) + 1):
            s += (-1) ** z * self.qfac(z + 1) / (self.qfac(z - t1) * self.qfac(z - t2) * self.qfac(z - t3)
                                                  * self.qfac(z - t4) * self.qfac(p1 - z) * self.qfac(p2 - z)
                                                  * self.qfac(p3 - z))
        return self.delta(a, b, e) * self.delta(a, c, f) * self.delta(c, d, e) * self.delta(b, d, f) * s

    def F(self, j1, j2, j3, j, j12, j23):
        """<((j1 j2)j12 j3) j | (j1 (j2 j3) j23) j>, unitary."""
        ph = (-1) ** ((j1 + j2 + j3 + j) // 2)
        return ph * mp.sqrt(self.qi(j12 + 1) * self.qi(j23 + 1)) * self.sixj(j1, j2, j12, j3, j, j23)

    def lam(self, k, a, sg):
        v = (-1) ** (k - a // 2) * self.q ** (mp.mpf(a * (a + 2)) / 4 - k)
        return v if sg > 0 else 1 / v

    def blocks(self, k):
        """j -> (list of a, F matrix rows a, cols b, generator matrices); cached per k."""
        if k in self._blk:
            return self._blk[k]
        out = {}
        for j in range(k % 2, 3 * k + 1, 2):
            A = [a for a in range(0, 2 * k + 1, 2) if self.tri(a, k, j)]
            if not A:
                continue
            Fm = mp.matrix(len(A), len(A))
            for r, a in enumerate(A):
                for c, b in enumerate(A):
                    Fm[r, c] = self.F(k, k, k, j, a, b)
            D = {}
            for sg in (1, -1):
                d = mp.matrix(len(A), len(A))
                for r, a in enumerate(A):
                    d[r, r] = self.lam(k, a, sg)
                D[(0, sg)] = d
                D[(1, sg)] = Fm * d * Fm.T
            out[j] = (A, Fm, D)
        self._blk[k] = out
        return out

    def Jfr(self, word, k):
        """word: list of (g, sign), g in {0, 1} (sigma_1, sigma_2 of B_3); read left to right."""
        tot = mp.mpf(0)
        for j, (A, Fm, D) in self.blocks(k).items():
            n = len(A)
            Mx = mp.eye(n)
            for g, sg in word:
                Mx = Mx * D[(g, sg)]
            tot += self.qi(j + 1) * sum(Mx[i, i] for i in range(n))
        return tot


if __name__ == "__main__":
    set_compute_dps(40)
    E = Fusion(mp.mpf(Q_50_DIGIT_STR))
    # orthogonality check
    for k in (1, 2, 3):
        for j, (A, Fm, _) in E.blocks(k).items():
            dev = mp.mnorm(Fm * Fm.T - mp.eye(len(A)), 1)
            assert dev < mp.mpf(10) ** -30, (k, j, dev)
    print("F orthogonal for k <= 3")
