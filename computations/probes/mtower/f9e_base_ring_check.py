"""F9e (d): exact check that the slot conditional expectation E_i has only q and [2] denominators (k = 1).

Pre-registration: computations/probes/mtower/briefs/f9e_port_colours_register.md.
Exact arithmetic: (i) the TL_3 Gram determinant over Q(q) (sympy); (ii) E_i(W) over Q at the specialisations
q = 2, 3, 5 (Fractions, exact), where a [2] = (q^2+1)/q denominator contributes only primes of q(q^2+1) and a [3]
denominator would contribute primes of q^4+q^2+1 (q = 2: 21 = 3*7; q = 3: 91 = 7*13; q = 5: 651 = 3*7*31). For random braid words W in sigma_g^(+-1) on n = 6 strands (the 2H shape) and
n = 9 (one word), E_i(W) in TL_3(slot i) is solved from the Gram system tau(E a) = tau(W a); every coefficient's
denominator is factored. Claim (register): E_i = left o right partial traces, so denominators divide q^a (q^2+1)^b.
The Gram matrix itself (TL_3 under the normalised Markov trace) is factored too: its determinant carries [3], which
must cancel in E_i(W).

Run from the repository root:
    python3 computations/probes/mtower/f9e_base_ring_check.py
"""
import random
import sys
from pathlib import Path

import sympy as sp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from f10j_cable_probe import link_states, e_act  # noqa: E402  (pure combinatorics)

q = sp.symbols("q", positive=True)
D = q + 1 / q                       # [2], the loop value


def qi(m):
    return sp.cancel((q ** m - q ** -m) / (q - 1 / q))


def letter(g, s):
    """sigma_g = q - e_g (corpus convention s = q - e); sigma^-1 = sigma - (q - 1/q). As (a0, ce): a0 + ce * e_g."""
    return (q, -1, g) if s == 1 else (1 / q, -1, g)


def E_(g):
    return (0, 1, g)


class Mod:
    def __init__(self, n, j):
        self.basis = link_states(n, j)
        self.index = {s: k for k, s in enumerate(self.basis)}

    def apply(self, vec, a0, ce, g):
        out = {}
        for k, v in vec.items():
            if a0 != 0:
                out[k] = out.get(k, 0) + a0 * v
            r = e_act(self.basis[k], g)
            if r is None:
                continue
            kind, s2 = r
            k2 = self.index[s2]
            out[k2] = out.get(k2, 0) + ce * (D if kind == "loop" else 1) * v
        return out


def tau(word, n):
    tot = 0
    for j in range(n // 2 + 1):
        M = Mod(n, j)
        ch = 0
        for k in range(len(M.basis)):
            vec = {k: sp.Integer(1)}
            for a0, ce, g in word:
                vec = {kk: sp.expand(vv) for kk, vv in M.apply(vec, a0, ce, g).items()}
            ch += vec.get(k, 0)
        tot += qi(n - 2 * j + 1) / D ** n * ch
    return sp.cancel(tot)


def slot_basis(a):
    return [[], [E_(a)], [E_(a + 1)], [E_(a), E_(a + 1)], [E_(a + 1), E_(a)]]


def condexp(word, n, i):
    bs = slot_basis(3 * i)
    G = sp.Matrix(5, 5, lambda x, y: tau(bs[x] + bs[y], n))
    b = sp.Matrix([tau(word + v, n) for v in bs])
    return [sp.factor(sp.cancel(x)) for x in G.LUsolve(b)], G


def bad_factors(expr):
    den = sp.denom(sp.together(expr))
    return [f for f, _ in sp.factor_list(den)[1] if sp.Poly(f, q).degree() > 0 and sp.expand(f - q) != 0
            and sp.expand(f - (q ** 2 + 1)) != 0]


def main_fraction(qv, trials, rng):
    """Exact E_i(W) over Q at q = qv: return the set of primes in all coefficient denominators."""
    from fractions import Fraction
    from sympy import factorint
    Q = Fraction(qv)
    Dv = Q + 1 / Q

    def qiF(m):
        return (Q ** m - Q ** -m) / (Q - 1 / Q)

    def apply(M, vec, a0, ce, g):
        out = {}
        for k, v in vec.items():
            if a0 != 0:
                out[k] = out.get(k, 0) + a0 * v
            r = e_act(M.basis[k], g)
            if r is None:
                continue
            kind, s2 = r
            k2 = M.index[s2]
            out[k2] = out.get(k2, 0) + ce * (Dv if kind == "loop" else 1) * v
        return out

    mods = {}

    def tauF(word, n):
        tot = Fraction(0)
        for j in range(n // 2 + 1):
            if (n, j) not in mods:
                mods[(n, j)] = Mod(n, j)
            M = mods[(n, j)]
            ch = Fraction(0)
            for k in range(len(M.basis)):
                vec = {k: Fraction(1)}
                for a0, ce, g in word:
                    vec = apply(M, vec, a0, ce, g)
                ch += vec.get(k, 0)
            tot += qiF(n - 2 * j + 1) / Dv ** n * ch
        return tot

    def letterF(g, s_):
        return (Q, -1, g) if s_ == 1 else (1 / Q, -1, g)

    primes = set()
    for n, tr in trials:
        for _ in range(tr):
            w = [(rng.randrange(n - 1), rng.choice((1, -1))) for _ in range(12 if n == 6 else 10)]
            word = [letterF(g, s_) for g, s_ in w]
            for i in range(n // 3):
                bs = [[(0, 1, g) for g in b] for b in ([], [3 * i], [3 * i + 1], [3 * i, 3 * i + 1], [3 * i + 1, 3 * i])]
                G = sp.Matrix(5, 5, lambda x, y: sp.Rational(tauF(bs[x] + bs[y], n)))
                b = sp.Matrix([sp.Rational(tauF(word + v, n)) for v in bs])
                c = G.LUsolve(b)
                ps = set()
                for x in c:
                    ps |= set(factorint(sp.denom(x)).keys())
                primes |= ps
                print(f"  q = {qv}, n = {n}, word {w}, slot {i}: denominator primes {sorted(ps)}", flush=True)
    return primes


def main():
    G3 = sp.Matrix(5, 5, lambda x, y: tau(slot_basis(0)[x] + slot_basis(0)[y], 3))
    print("Gram TL_3 (normalised Markov trace) det =", sp.factor(G3.det()), flush=True)
    print("  [3] q^2 =", sp.factor(qi(3) * q ** 2), flush=True)
    rng = random.Random(20261201)
    allowed = {2: {2, 5}, 3: {3, 2, 5}, 5: {5, 2, 13}}   # primes of q (q^2 + 1)
    bad = {}
    for qv in (2, 3, 5):
        ps = main_fraction(qv, ((6, 4), (9, 2)), rng)
        extra = ps - allowed[qv]
        bad[qv] = extra
        print(f"q = {qv}: all denominator primes {sorted(ps)}; outside q(q^2+1): {sorted(extra) if extra else 'none'}", flush=True)
    print("VERDICT:", "E_i has only q and [2] denominators at every specialisation tested"
          if not any(bad.values()) else f"extra denominator primes {bad}")


if __name__ == "__main__":
    main()
