"""F12f fast modular coloured Jones for 3-braid closures (exact in GF(P), q = Q0 in GF(P)).

Same recoupling engine as f12f_coloured_jones_exact.py (sqrt-free G R G form), specialised to
Python ints mod P and numpy-free. Used only to guess recursions in k; every guessed recursion is
re-verified on held-out colours and with a second prime.  Pre-registration: f12f_stokes_preregistration.md.
"""
import sys


def reduce_word(w):
    out = []
    for g, s in w:
        if out and out[-1][0] == g and out[-1][1] == -s:
            out.pop()
        else:
            out.append((g, s))
    return out


class Engine:
    def __init__(self, P, q, kmax):
        self.P, self.q = P, q % P
        N = 3 * kmax + 4
        inv = lambda a: pow(a, P - 2, P)
        qi_inv = inv(self.q)
        self.qpow = lambda e: pow(self.q, e, P) if e >= 0 else pow(qi_inv, -e, P)
        h = (self.q - qi_inv) % P
        hi = inv(h)
        self.qint = [((self.qpow(n) - self.qpow(-n)) * hi) % P for n in range(N + 2)]
        if any(self.qint[n] == 0 for n in range(1, N + 2)):
            raise ValueError("[n] = 0 mod P; choose another prime")
        self.fac = [1] * (N + 2)
        for n in range(1, N + 2):
            self.fac[n] = self.fac[n - 1] * self.qint[n] % P
        self.ifac = [inv(f) for f in self.fac]

    def tri2(self, a, b, c):
        F, I = self.fac, self.ifac
        return F[(a + b - c) // 2] * F[(a - b + c) // 2] * F[(-a + b + c) // 2] * I[(a + b + c) // 2 + 1] % self.P

    def sixj(self, a, b, e, c, d, f):
        P, F, I = self.P, self.fac, self.ifac
        A = ((a + b + e) // 2, (e + c + d) // 2, (b + c + f) // 2, (a + f + d) // 2)
        B = ((a + b + c + d) // 2, (a + c + e + f) // 2, (b + d + e + f) // 2)
        s = 0
        for z in range(max(A), min(B) + 1):
            t = F[z + 1] * I[z - A[0]] % P * I[z - A[1]] % P * I[z - A[2]] % P * I[z - A[3]] % P
            t = t * I[B[0] - z] % P * I[B[1] - z] % P * I[B[2] - z] % P
            s = s - t if z & 1 else s + t
        return s % P

    def mats(self, k, m):
        P = self.P
        ch = [c for c in range(2 * k, -1, -2) if abs(c - k) <= m <= c + k and (c + k + m) % 2 == 0]
        n = len(ch)
        lam = [(-1) ** ((2 * k - c) // 2) * self.qpow((c // 2) ** 2 - (2 * k - c) // 2) % P for c in ch]
        lami = [pow(x, P - 2, P) for x in lam]
        G2 = [self.qint[c + 1] * self.tri2(k, k, c) % P * self.tri2(c, k, m) % P for c in ch]
        sg = -1 if ((3 * k + m) // 2) % 2 else 1
        R = [[sg * self.sixj(k, k, x, k, m, y) % P for y in ch] for x in ch]

        def s1(L):
            RL = [[R[i][t] * G2[t] % P * L[t] % P for t in range(n)] for i in range(n)]
            return [[sum(RL[i][t] * R[j][t] for t in range(n)) % P * G2[j] % P for j in range(n)] for i in range(n)]
        return lam, lami, s1(lam), s1(lami)

    def jones_many(self, words, k):
        """Framed J_k for several 3-braid words at once (shared recoupling data)."""
        P = self.P
        words = [reduce_word(w) for w in words]
        tot = [0] * len(words)
        for m in range(k % 2, 3 * k + 1, 2):
            lam, lami, S1, S1i = self.mats(k, m)
            n = len(lam)
            for wi, w in enumerate(words):
                M = None
                for g, s in w:
                    if g == 0:
                        L = lam if s > 0 else lami
                        M = [[L[i] if i == j else 0 for j in range(n)] for i in range(n)] if M is None else \
                            [[row[j] * L[j] % P for j in range(n)] for row in M]
                    else:
                        S = S1 if s > 0 else S1i
                        if M is None:
                            M = [r[:] for r in S]
                        else:
                            St = list(zip(*S))
                            M = [[sum(a * b for a, b in zip(row, col)) % P for col in St] for row in M]
                tr = sum(M[i][i] for i in range(n)) % P if M is not None else n
                tot[wi] = (tot[wi] + self.qint[m + 1] * tr) % P
        out = []
        for w, t in zip(words, tot):
            wr = sum(s for _, s in w)
            out.append(self.qpow(-k * (k + 1) * wr) * t % P)
        return out
