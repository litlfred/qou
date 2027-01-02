"""Exact joint cumulants cum(w) of single words w in X_i = e_i - eps under the Jones
Markov trace on TL(delta), eps = 1/delta. Fractions only.

For every gapless word of length r (index set an interval) with min index 0 it compares
  |cum(w)|                       (first-letter recursion, as in QCltMarkovCumulantsAllOrders.cum)
against
  A^r * P(w),  P(w) = prod_{p != root} deg_<(p),
where < is the (index, position) order and deg_<(p) counts earlier letters at index
distance <= 1 (the linear coefficient of the chromatic polynomial of the unit-interval
dependency graph of w; the increasing-tree count in a perfect elimination order),
and against the FMN tree bound 2^(r-1) A^r ST(w).
It also sums |cum| over the window words of D_r.
usage: python3 tl_word_cumulant_probe.py <delta> <rmax>
"""
import sys, itertools
from fractions import Fraction as F
from functools import lru_cache
import mpmath as mp

def factorial(n: int) -> int:
    out = 1
    for i in range(2, n + 1):
        out *= i
    return out

def _fstr(x, sig: int = 8) -> str:
    if hasattr(x, "numerator") and hasattr(x, "denominator"):
        return mp.nstr(mp.mpf(x.numerator) / x.denominator, sig)
    return mp.nstr(mp.mpf(str(x)), sig)
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from tl_cumulant_growth_probe import compose, identity, gen, closure_loops

delta = F(sys.argv[1]) if len(sys.argv) > 1 else F(2)
rmax = int(sys.argv[2]) if len(sys.argv) > 2 else 6
eps = 1 / delta
A = max(F(1), abs(delta), abs(eps)) + abs(eps)


@lru_cache(None)
def M(w):
    """tau(X_{w1} ... X_{wk}); w normalised so min index 0 (translation invariance)."""
    if not w:
        return F(1)
    m = max(w) + 2  # strands
    gens = {}
    vec = {identity(m): F(1)}
    for i in w:
        if i not in gens:
            gens[i] = gen(i, m)
        new = {}
        for d, c in vec.items():
            dd, lp = compose(d, gens[i], m)
            new[dd] = new.get(dd, F(0)) + c * delta ** lp
            new[d] = new.get(d, F(0)) - eps * c
        vec = {k: v for k, v in new.items() if v != 0}
    return sum(c * delta ** (closure_loops(d, m) - m) for d, c in vec.items())


def norm(w):
    if not w:
        return w
    mn = min(w)
    return tuple(x - mn for x in w)


def Mn(w):
    return M(norm(w))


@lru_cache(None)
def cum(w):
    # first-letter recursion: cum(a::l) = M(a::l) - sum_{(u,v) proper} cum(a::u) M(v)
    a, l = w[0], w[1:]
    k = len(l)
    tot = Mn(w)
    for mask in range(2 ** k - 1):
        u = tuple(l[i] for i in range(k) if mask >> i & 1)
        v = tuple(l[i] for i in range(k) if not mask >> i & 1)
        tot -= cum(norm((a,) + u)) * Mn(v)
    return tot


def gapless(w):
    s = set(w)
    return max(s) - min(s) + 1 == len(s)


def P(w):
    order = sorted(range(len(w)), key=lambda p: (w[p], p))
    rank = {p: i for i, p in enumerate(order)}
    out = 1
    for p in range(len(w)):
        if rank[p] == 0:
            continue
        out *= sum(1 for q in range(len(w)) if rank[q] < rank[p] and abs(w[q] - w[p]) <= 1)
    return out


if __name__ == '__main__':
    print('delta', delta, 'A', A)
    for r in range(1, rmax + 1):
        worst = (F(0), None)
        tot = F(0)
        for w in itertools.product(range(r), repeat=r):
            if not gapless(w):
                continue
            c = cum(norm(w))
            if r - 1 in w:
                tot += abs(c)
            if min(w) == 0:
                x = abs(c) / (A ** r * P(w))
                if x > worst[0]:
                    worst = (x, w)
        fmn = F(r) ** max(r - 2, 0) * 6 ** (r - 1) * A ** r
        print(r, 'max |cum|/(A^r P) =', _fstr(worst[0]), worst[1],
              '| sum_window |cum| / (r! A^r) =', _fstr(tot / (factorial(r) * A ** r)),
              '| / FMN(D=3) =', _fstr(tot / fmn), flush=True)
