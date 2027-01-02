"""F10p: two-colour coloured Jones of 3-braid closures, exact in GF(P) (no floating point).

Kauffman-Lins recoupling on three strands whose colours follow the strands through the braid.
Variable A in GF(P); quantum integers [n] = (A^{2n} - A^{-2n}) / (A^2 - A^{-2}).
Pre-registration: briefs/f10p_two_colour_register.md (bean qou-mtrc).
"""
import sys


class Engine:
    def __init__(self, P, A, nmax):
        self.P, self.A = P, A % P
        self.Ai = pow(self.A, P - 2, P)
        a2, a2i = self.A * self.A % P, self.Ai * self.Ai % P
        hi = pow((a2 - a2i) % P, P - 2, P)
        N = nmax + 4
        self.qint = [0] * (N + 2)
        x, xi = 1, 1
        for n in range(N + 2):
            self.qint[n] = (x - xi) * hi % P
            x, xi = x * a2 % P, xi * a2i % P
        if any(self.qint[n] == 0 for n in range(1, N + 2)):
            raise ValueError("[n] = 0 mod P; choose another A or prime")
        self.fac = [1] * (N + 2)
        for n in range(1, N + 2):
            self.fac[n] = self.fac[n - 1] * self.qint[n] % P
        self.ifac = [pow(f, P - 2, P) for f in self.fac]
        self._F = {}

    def apow(self, e):
        return pow(self.A, e, self.P) if e >= 0 else pow(self.Ai, -e, self.P)

    def delta(self, n):
        return (-self.qint[n + 1] if n & 1 else self.qint[n + 1]) % self.P

    @staticmethod
    def adm(a, b, c):
        return (a + b + c) % 2 == 0 and abs(a - b) <= c <= a + b

    def theta(self, a, b, c):
        F, I, P = self.fac, self.ifac, self.P
        m, n, p = (a + b - c) // 2, (b + c - a) // 2, (a + c - b) // 2
        t = F[m + n + p + 1] * F[m] % P * F[n] % P * F[p] % P * I[m + n] % P * I[n + p] % P * I[p + m] % P
        return (-t if (m + n + p) & 1 else t) % P

    def tet(self, A_, B, E, C, D, Fc):
        """Kauffman-Lins Tet[A B E; C D F]."""
        F, I, P = self.fac, self.ifac, self.P
        a = ((A_ + D + E) // 2, (B + C + E) // 2, (A_ + B + Fc) // 2, (C + D + Fc) // 2)
        b = ((B + D + E + Fc) // 2, (A_ + C + E + Fc) // 2, (A_ + B + C + D) // 2)
        pref = 1
        for bj in b:
            for ai in a:
                pref = pref * F[bj - ai] % P
        for e in (A_, B, C, D, E, Fc):
            pref = pref * I[e] % P
        s = 0
        for z in range(max(a), min(b) + 1):
            t = F[z + 1]
            for ai in a:
                t = t * I[z - ai] % P
            for bj in b:
                t = t * I[bj - z] % P
            s = s - t if z & 1 else s + t
        return pref * (s % P) % P

    def lam(self, a, b, x):
        """Half twist of the vertex (a, b; x)."""
        v = self.apow((a * (a + 2) + b * (b + 2) - x * (x + 2)) // 2)
        return (-v if ((a + b - x) // 2) & 1 else v) % self.P

    def xs(self, a, b, c, m):
        return [x for x in range(abs(a - b), a + b + 1, 2) if self.adm(x, c, m)]

    def ys(self, a, b, c, m):
        return [y for y in range(abs(b - c), b + c + 1, 2) if self.adm(a, y, m)]

    def FG(self, a, b, c, m):
        """F[x][y]: ((ab)_x c)_m = sum_y F[x][y] (a (bc)_y)_m, and its inverse G[y][x]."""
        key = (a, b, c, m)
        if key in self._F:
            return self._F[key]
        P = self.P
        X, Y = self.xs(a, b, c, m), self.ys(a, b, c, m)
        T = [[self.tet(b, c, x, m, a, y) for y in Y] for x in X]
        ny = [self.delta(y) * pow(self.theta(b, c, y) * self.theta(a, y, m) % P, P - 2, P) % P for y in Y]
        nx = [self.delta(x) * pow(self.theta(a, b, x) * self.theta(x, c, m) % P, P - 2, P) % P for x in X]
        Fm = [[T[i][j] * ny[j] % P for j in range(len(Y))] for i in range(len(X))]
        Gm = [[T[i][j] * nx[i] % P for i in range(len(X))] for j in range(len(Y))]
        self._F[key] = (X, Y, Fm, Gm)
        return self._F[key]

    def mul(self, M, N):
        P = self.P
        Nt = list(zip(*N))
        return [[sum(x * y for x, y in zip(row, col)) % P for col in Nt] for row in M]

    def gen(self, cols, m, g, s):
        """Matrix of sigma_g^s from H(cols; m) (x-basis) to H(cols'; m); returns (matrix, cols')."""
        P = self.P
        a, b, c = cols
        if g == 0:
            X = self.xs(a, b, c, m)
            d = [self.lam(a, b, x) for x in X]
            if s < 0:
                d = [pow(v, P - 2, P) for v in d]
            n = len(X)
            return [[d[i] if i == j else 0 for j in range(n)] for i in range(n)], (b, a, c)
        X, Y, Fm, _ = self.FG(a, b, c, m)
        _, Y2, _, G2 = self.FG(a, c, b, m)
        assert Y == Y2
        d = [self.lam(b, c, y) for y in Y]
        if s < 0:
            d = [pow(v, P - 2, P) for v in d]
        FD = [[Fm[i][j] * d[j] % P for j in range(len(Y))] for i in range(len(X))]
        return self.mul(FD, G2), (a, c, b)

    def word_matrix(self, word, cols, m):
        M, cur = None, tuple(cols)
        for g, s in word:
            Mg, cur = self.gen(cur, m, g, s)
            M = Mg if M is None else self.mul(M, Mg)
        return M, cur

    def bracket(self, word, cols):
        """Kauffman bracket of the coloured framed closure; cols = colours of the strands at the top."""
        P = self.P
        a, b, c = cols
        tot = 0
        for m in range((a + b + c) % 2, a + b + c + 1, 2):
            if not self.xs(a, b, c, m):
                continue
            M, cur = self.word_matrix(word, cols, m)
            if cur != tuple(cols):
                raise ValueError("colouring not compatible with the closure")
            tot = (tot + self.delta(m) * sum(M[i][i] for i in range(len(M)))) % P
        return tot

    def curl(self, k):
        v = self.apow(k * (k + 2))
        return (-v if k & 1 else v) % self.P


def components(word):
    """Strand permutation, components (as position sets at the top) and self-writhe of each."""
    pos = [0, 1, 2]  # pos[i] = strand at position i
    cross = []
    for g, s in word:
        cross.append((pos[g], pos[g + 1], s))
        pos[g], pos[g + 1] = pos[g + 1], pos[g]
    comp = [-1] * 3
    nc = 0
    for i in range(3):
        if comp[i] < 0:
            j = i
            while comp[j] < 0:
                comp[j] = nc
                j = pos.index(j)  # strand j ends at position pos.index(j), glued to strand there
            nc += 1
    selfw = [0] * nc
    for s1, s2, s in cross:
        if comp[s1] == comp[s2]:
            selfw[comp[s1]] += s
    return comp, selfw


def jones2(eng, word, colour_of_comp):
    """Unframed two-colour (multi-colour) Jones: bracket with each component's self-writhe removed."""
    comp, selfw = components(word)
    cols = tuple(colour_of_comp[comp[i]] for i in range(3))
    v = eng.bracket(word, cols)
    P = eng.P
    for ci, w in enumerate(selfw):
        # the closure of a positive generator is a kink of value curl^{-1} (checked in f10p_validate V4, V5)
        f = eng.curl(colour_of_comp[ci])
        if w < 0:
            f = pow(f, P - 2, P)
        v = v * pow(f, abs(w), P) % P
    return v


HEAD = [(0, 1), (1, -1)] * 3
WORDS = {
    "a": HEAD + [(0, 1), (0, 1), (1, 1), (0, 1), (0, 1)],
    "b": HEAD + [(0, 1), (0, 1), (1, -1), (0, 1), (0, 1)],
    "c": HEAD + [(0, 1), (0, -1), (1, 1), (0, 1), (0, 1)],
    "d": HEAD + [(0, 1), (0, -1), (1, -1), (0, 1), (0, 1)],
    "e": HEAD + [(0, -1), (0, 1), (1, -1), (0, 1), (0, 1)],
    "f": HEAD + [(0, -1), (0, -1), (1, -1), (0, 1), (0, 1)],
}

if __name__ == "__main__":
    P, A = int(sys.argv[1]), int(sys.argv[2])
    name, amax, b = sys.argv[3], int(sys.argv[4]), int(sys.argv[5])
    eng = Engine(P, A, 2 * (amax + 2 * b) + 8)
    for a in range(amax + 1):
        print(a, jones2(eng, WORDS[name], (a, b)), flush=True)
