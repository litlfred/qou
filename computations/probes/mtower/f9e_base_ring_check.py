"""F9e (d): exact check that the slot conditional expectation E_i has only q and [2] denominators (k = 1).

Pre-registration: computations/probes/mtower/briefs/f9e_port_colours_register.md.
Exact arithmetic over Q(q) (sympy). For random braid words W in sigma_g^(+-1) on n = 6 strands (the 2H shape) and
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


def main():
    random.seed(20261201)
    G3 = sp.Matrix(5, 5, lambda x, y: tau(slot_basis(0)[x] + slot_basis(0)[y], 3))
    print("Gram TL_3 det =", sp.factor(G3.det()))
    print("  [3] q^2 =", sp.factor(qi(3) * q ** 2))
    worst = []
    for n, trials in ((6, 6), (9, 1)):
        for t in range(trials):
            L = 10 if n == 6 else 8
            w = [(random.randrange(n - 1), random.choice((1, -1))) for _ in range(L)]
            word = [letter(g, s) for g, s in w]
            for i in range(n // 3):
                c, _ = condexp(word, n, i)
                bad = sorted({str(f) for x in c for f in bad_factors(x)})
                worst += bad
                print(f"  n = {n} word {w} slot {i}: extra denominator factors {bad if bad else 'none'}", flush=True)
    print("VERDICT:", "only q and q^2+1 denominators" if not worst else f"extra factors {sorted(set(worst))}")


if __name__ == "__main__":
    main()
