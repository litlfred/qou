"""F6b: divide out the growth of the colour tower (owner ruling 2026-11-30, "Divide out growth").

The framed coloured Jones value J_k(q) of a nucleon (sign-weighted lift, weights 1/2: q-independent)
is a Laurent polynomial in q. Its maximal q-degree delta(k) is read off exactly by evaluating the same
U_q(sl2) engine at large q: delta(k) = round(ln|J_k(Q)| / ln Q) for Q = 10^6, checked at Q = 10^8 and
against the integer-ness of the result. The leading coefficient is lim J_k(Q) Q^-delta.
Normalised tower ratio at the pin: rhat_k = (J_k / J_(k-1)) q0^-(delta(k) - delta(k-1)).

Run from the repository root:
    python3 computations/probes/mtower/f6b_growth_probe.py [KMAX]
"""
import sys
from functools import lru_cache
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f3_presentation_invariance_probe as F  # noqa: E402
import f6b_colored_trace_probe as C  # noqa: E402
import f6b_colour_tower_probe as T  # noqa: E402

mp, X, M = F.mp, F.X, F.M
q0 = X.q
ONE, ZERO = mp.mpf(1), mp.mpf(0)
KMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 5


class Engine:
    """Same construction as f6b_colour_tower_probe, at an arbitrary q."""

    def __init__(self, q):
        self.q = q
        self.h = q - 1 / q
        self.E2 = mp.matrix([[0, 0, 0, 0], [0, q, -1, 0], [0, -1, 1 / q, 0], [0, 0, 0, 0]])
        self.RP = q * mp.eye(4) - self.E2
        self.RM = (1 / q) * mp.eye(4) - self.E2
        self.K1 = mp.matrix([[1, 0], [0, q ** -2]])
        self._jw = {}; self._cd = {}

    def qint(self, k):
        return (self.q ** k - self.q ** (-k)) / self.h

    def JW(self, k):
        if k not in self._jw:
            if k == 1:
                self._jw[k] = mp.eye(2)
            else:
                Pk1 = T.kron(self.JW(k - 1), mp.eye(2))
                ek = T.op_on(self.E2, k - 2, k, 2)
                self._jw[k] = Pk1 - (self.qint(k - 1) / self.qint(k)) * Pk1 * ek * Pk1
        return self._jw[k]

    def colour(self, k):
        if k in self._cd:
            return self._cd[k]
        P = self.JW(k)
        Bm = mp.matrix(2 ** k, k + 1)
        for m in range(k + 1):
            v = mp.matrix(2 ** k, 1); v[(1 << m) - 1, 0] = 1
            col = P * v
            for i in range(2 ** k):
                Bm[i, m] = col[i, 0]
        Bi = (Bm.T * Bm) ** -1 * Bm.T
        BB = T.kron(Bm, Bm); BBi = T.kron(Bi, Bi)
        seq = [k - 1 - a + b for a in range(k) for b in range(k)]
        Rk = {}
        for sg, R in ((1, self.RP), (-1, self.RM)):
            out = mp.matrix(BB.rows, BB.cols)
            for j in range(BB.cols):
                v = [BB[i, j] for i in range(BB.rows)]
                for pos in reversed(seq):
                    v = T.apply_local(R, pos, 2 * k, 2, v)
                for i in range(BB.rows):
                    out[i, j] = v[i]
            Rk[sg] = BBi * out
        Kk = Bi * T.kron_pow(self.K1, k) * Bm
        self._cd[k] = (Rk, [Kk[i, i] for i in range(k + 1)])
        return self._cd[k]

    def W(self, word, n, k):
        Rk, Kd = self.colour(k)
        d = k + 1; N = d ** n
        tr = ZERO
        for i0 in range(N):
            kv = ONE; t = i0
            for _ in range(n):
                t, r = divmod(t, d); kv *= Kd[r]
            v = [ZERO] * N; v[i0] = ONE
            for g, sg in reversed(word):
                v = T.apply_local(Rk[sg], g, n, d, v)
            tr += kv * v[i0]
        return tr / (1 + self.q ** -2) ** (k * n)

    def J(self, terms, n, k):
        """framed: [2]^(kn) q^(-k(k+1) wr) W (framing verified at q0 in f6b_colour_tower_probe)."""
        a = ((self.q + 1 / self.q) ** k)
        return mp.fsum(c * a ** n * self.q ** (-k * (k + 1) * sum(sg for _, sg in w)) * self.W(w, n, k)
                       for c, w in terms)


def main():
    E0 = Engine(q0)
    big = {6: Engine(mp.mpf(10) ** 6), 8: Engine(mp.mpf(10) ** 8)}
    print(f"q0 = {mp.nstr(q0, 25)}  dps = {mp.mp.dps}  KMAX = {KMAX}")
    terms = {nm: C.lift(M.atom_braid_word_3A(Z, N, q=q0)) for nm, Z, N in (("p", 1, 0), ("n", 0, 1))}
    for nm in terms:
        assert all(abs(c - mp.mpf(1) / 4) < mp.mpf(10) ** -60 for c, _ in terms[nm]), "lift weights not 1/4"
    print("lift weights: 4 braid terms of weight 1/4 each (q-independent) for p and n")
    unk = [(ONE, [])]
    for nm, tm in list(terms.items()) + [("unknot", unk)]:
        n = 3 if nm != "unknot" else 1
        print(f"\n== {nm} ==")
        J0, deg, lead = [ONE], [ZERO], [ONE]
        for k in range(1, KMAX + 1):
            j = E0.J(tm, n, k)
            ds = {e_: mp.log(abs(big[e_].J(tm, n, k))) / (e_ * mp.log(10)) for e_ in big}
            dk = mp.nint(2 * ds[8]) / 2
            lc = big[8].J(tm, n, k) / (mp.mpf(10) ** 8) ** dk
            J0.append(j); deg.append(dk); lead.append(lc)
            r = j / J0[k - 1]
            rh = r * q0 ** (-(dk - deg[k - 1]))
            print(f"  k = {k}: J_k(q0) = {mp.nstr(j, 16):>22}  delta = {mp.nstr(dk, 6):>6} "
                  f"(est. 1e6: {mp.nstr(ds[6], 8)}, 1e8: {mp.nstr(ds[8], 10)})  lead coeff ~ {mp.nstr(lc, 8)}  "
                  f"r_k = {mp.nstr(r, 12)}  rhat_k = {mp.nstr(rh, 14)}  J_k q0^-delta = {mp.nstr(j * q0 ** -dk, 12)}")


if __name__ == "__main__":
    main()
