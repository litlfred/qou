"""Top-window cumulants of S_n = sum_i (e_i - eps), eps = 1/delta, under the Jones Markov
trace on TL(delta): the crossing-chain formula. Exact: Laurent polynomials in delta with
integer coefficients (dict exponent -> int) and Python ints; no floats.

A pair word is a word in which each index 0..k-1 occurs exactly twice; chord i joins the
two positions of index i, and chi_i(w) = 1 when chords i-1 and i cross (interleave), else 0.
With beta = 1 - delta^-2 this checks, for every pair word with k <= kmax:
  (1) moment:   tau(X_w) = beta * prod_{i=1}^{k-1} (beta - chi_i(w));
  (2) cumulant: cum(w)   = (-1)^(k-1) * beta * prod_{i=1}^{k-1} chi_i(w)
                (first-letter recursion, as QCltMarkovCumulantsAllOrders.cum);
and, for k <= nmax, by a dynamic programme over positions,
  (3) count:    N_k = #{pair words with every chi_i = 1} = k T_{2k-1} / 2^(k-1),
so W_{2k}(k) = sum of cum over pair words = (-1)^(k-1) N_k (delta^2 - 1)/delta^2.
usage: python3 tl_top_window_crossing_probe.py <kmax> <nmax>   (4 14: ~10 s)
"""
import sys
from functools import lru_cache
from itertools import permutations
from math import comb
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from tl_cumulant_growth_probe import compose, identity, gen, closure_loops
from tl_cumulant_sharp_threshold_probe import padd, pmul, psc, tangent

BETA = {0: 1, -2: -1}


@lru_cache(None)
def M(w):
    """tau(X_{w_1} ... X_{w_r}) in Z[delta, 1/delta]; w normalised to min index 0."""
    if not w:
        return {0: 1}
    m = max(w) + 2
    vec = {identity(m): {0: 1}}
    for i in w:
        g = gen(i, m)
        new = {}
        for d, c in vec.items():
            dd, lp = compose(d, g, m)
            new[dd] = padd(new.get(dd, {}), psc(c, 1, lp))
            new[d] = padd(new.get(d, {}), psc(c, -1, -1))
        vec = {k: v for k, v in new.items() if v}
    tr = {}
    for d, c in vec.items():
        tr = padd(tr, psc(c, 1, closure_loops(d, m) - m))
    return tr


def norm(w):
    if not w:
        return w
    mn = min(w)
    return tuple(x - mn for x in w)


@lru_cache(None)
def cum(w):
    a, l = w[0], w[1:]
    r = len(l)
    tot = M(norm(w))
    for mask in range(2 ** r - 1):
        u = tuple(l[i] for i in range(r) if mask >> i & 1)
        v = tuple(l[i] for i in range(r) if not mask >> i & 1)
        tot = padd(tot, pmul(cum(norm((a,) + u)), M(norm(v))), -1)
    return tot


def chi(w, i):
    """1 when the chords of i - 1 and i interleave in w."""
    s = ''.join('a' if x == i - 1 else 'b' for x in w if x in (i - 1, i))
    return int(s in ('abab', 'baba'))


def pair_words(k):
    return sorted(set(permutations([i for i in range(k) for _ in range(2)])))


def crossing_chain_count(k):
    """N_k by a DP over positions. State: counts (0/1/2) per index and, for each adjacent
    pair both open, which opened first. The chords of a, b cross iff at the first close
    among them, the other is open and the closing one opened first."""
    states = {((0,) * k, (None,) * max(k - 1, 0)): 1}
    for _ in range(2 * k):
        new = {}
        for (cnt, first), c in states.items():
            for i in range(k):
                if cnt[i] == 2:
                    continue
                f = list(first)
                ok = True
                if cnt[i] == 0:
                    for p in (i - 1, i):  # pairs (p, p+1) containing i
                        if 0 <= p < k - 1:
                            j = p if p != i else p + 1
                            if cnt[j] == 1:
                                f[p] = j  # j opened first
                else:
                    for p in (i - 1, i):
                        if 0 <= p < k - 1:
                            j = p if p != i else p + 1
                            if cnt[j] == 0 or (cnt[j] == 1 and f[p] != i):
                                ok = False
                if ok:
                    nc = cnt[:i] + (cnt[i] + 1,) + cnt[i + 1:]
                    key = (nc, tuple(f))
                    new[key] = new.get(key, 0) + c
        states = new
    return sum(states.values())


if __name__ == '__main__':
    kmax = int(sys.argv[1]) if len(sys.argv) > 1 else 4
    nmax = int(sys.argv[2]) if len(sys.argv) > 2 else 14
    for k in range(1, kmax + 1):
        W, n = {}, 0
        for w in pair_words(k):
            ch = [chi(w, i) for i in range(1, k)]
            pm = BETA
            for x in ch:
                pm = pmul(pm, padd(BETA, {0: x}, -1))
            assert M(w) == pm, ('moment', w)
            pc = psc(BETA, (-1) ** (k - 1) * (1 if all(ch) else 0))
            assert cum(w) == pc, ('cumulant', w)
            W = padd(W, cum(w))
            n += all(ch)
        assert W == psc(BETA, (-1) ** (k - 1) * n)
        print(f'k={k}: moment and cumulant formulas hold on all pair words; N_k = {n}',
              flush=True)
    for k in range(1, nmax + 1):
        n = crossing_chain_count(k)
        a = k * tangent(2 * k - 1)
        assert a % 2 ** (k - 1) == 0
        a //= 2 ** (k - 1)
        print(f'k={k}: N_k = {n}, k T_(2k-1)/2^(k-1) = {a}, {"OK" if n == a else "FAIL"}',
              flush=True)
        assert n == a
