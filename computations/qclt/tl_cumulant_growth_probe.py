"""Exact cumulant growth of S_n = sum_{i<n} (e_i - eps) under the Jones Markov trace
on the Temperley-Lieb algebra TL_{n+1}(delta), eps = 1/delta. Fractions only.

Diagram model: a basis diagram on m = n+1 strands is a perfect planar matching of
2m points (top 0..m-1, bottom m..2m-1); e_i^2 = delta e_i; Markov trace
tau(D) = delta^(loops(closure D) - m), which satisfies tau(e_{m-1} x) = eps tau(x).

Prints kappa_r(S_n) for n = r-1, r (affine from n >= r-1), the slope
c_r = kappa_r(S_r) - kappa_r(S_{r-1}), and ratios against r!, (r-1)!^2 and the
FMN form r^(r-2) (2D)^(r-1) A^r with D = 3, A = max(1,|delta|,|eps|) + |eps|.
usage: python3 tl_cumulant_growth_probe.py <delta> <rmax>
"""
import sys
from fractions import Fraction as F
import mpmath as mp

def comb(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    num = 1
    den = 1
    for i in range(1, k + 1):
        num *= n - k + i
        den *= i
    return num // den

def factorial(n: int) -> int:
    out = 1
    for i in range(2, n + 1):
        out *= i
    return out

def _fstr(x, sig: int = 8) -> str:
    if hasattr(x, "numerator") and hasattr(x, "denominator"):
        return mp.nstr(mp.mpf(x.numerator) / x.denominator, sig)
    return mp.nstr(mp.mpf(str(x)), sig)


def compose(d1, d2, m):
    """d1 on top of d2. returns (matching, loops)."""
    res = [None] * (2 * m)
    seen_mid = [False] * m

    def walk(start_layer, pt):
        # pt is an endpoint index in the layer's numbering
        layer, p = start_layer, pt
        while True:
            d = d1 if layer == 0 else d2
            q = d[p]
            if layer == 0:
                if q < m:
                    return ('T', q)
                j = q - m
                seen_mid[j] = True
                layer, p = 1, j
            else:
                if q >= m:
                    return ('B', q - m)
                j = q
                seen_mid[j] = True
                layer, p = 0, m + j

    for t in range(m):
        if res[t] is None:
            kind, k = walk(0, t)
            other = k if kind == 'T' else m + k
            res[t] = other
            res[other] = t
    for b in range(m):
        if res[m + b] is None:
            kind, k = walk(1, m + b)
            other = k if kind == 'T' else m + k
            res[m + b] = other
            res[other] = m + b
    loops = 0
    for j in range(m):
        if not seen_mid[j]:
            # trace a loop in the middle
            loops += 1
            layer, p = 1, j  # top of d2 at j
            seen_mid[j] = True
            while True:
                d = d1 if layer == 0 else d2
                q = d[p]
                if layer == 1:
                    jj = q  # must be top of d2
                    if seen_mid[jj]:
                        break
                    seen_mid[jj] = True
                    layer, p = 0, m + jj
                else:
                    jj = q - m
                    if seen_mid[jj]:
                        break
                    seen_mid[jj] = True
                    layer, p = 1, jj
    return tuple(res), loops


def identity(m):
    return tuple([m + j for j in range(m)] + [j for j in range(m)])


def gen(i, m):
    d = list(identity(m))
    d[i], d[i + 1] = i + 1, i
    d[m + i], d[m + i + 1] = m + i + 1, m + i
    return tuple(d)


def closure_loops(d, m):
    # connect top j with bottom j (points j and m+j)
    seen = [False] * (2 * m)
    loops = 0
    for s in range(2 * m):
        if seen[s]:
            continue
        loops += 1
        p = s
        while not seen[p]:
            seen[p] = True
            q = d[p]
            seen[q] = True
            p = q + m if q < m else q - m
    return loops


def moments(n, rmax, delta):
    m = n + 1
    eps = 1 / delta
    gens = [gen(i, m) for i in range(n)]
    cache = {}
    vec = {identity(m): F(1)}
    mom = [F(1)]
    for _ in range(rmax):
        new = {}
        for d, c in vec.items():
            for i in range(n):
                key = (d, i)
                if key not in cache:
                    cache[key] = compose(d, gens[i], m)
                dd, lp = cache[key]
                new[dd] = new.get(dd, F(0)) + c * delta ** lp
            new[d] = new.get(d, F(0)) - n * eps * c
        vec = {k: v for k, v in new.items() if v != 0}
        tr = sum(c * delta ** (closure_loops(d, m) - m) for d, c in vec.items())
        mom.append(tr)
    return mom


def cumulants(mo):
    k = [F(0)] * len(mo)
    for r in range(1, len(mo)):
        k[r] = mo[r] - sum(comb(r - 1, j - 1) * k[j] * mo[r - j] for j in range(1, r))
    return k


if __name__ == '__main__':
    delta = F(sys.argv[1]) if len(sys.argv) > 1 else F(2)
    rmax = int(sys.argv[2]) if len(sys.argv) > 2 else 8
    eps = 1 / delta
    A = max(F(1), abs(delta), abs(eps)) + abs(eps)
    ks = {}
    for n in range(0, rmax + 1):
        ks[n] = cumulants(moments(n, rmax, delta))
        print('n', n, 'done', flush=True)
    # sanity: affine check for n >= r-1
    for r in range(1, rmax + 1):
        if r + 1 <= rmax:
            d1 = ks[r][r] - ks[r - 1][r]
            d2 = ks[r + 1][r] - ks[r][r]
            assert d1 == d2, (r, d1, d2)
    print('delta', delta, 'eps', eps, 'A', A)
    print('r | slope c_r | |c_r|/r! | |c_r|/(r^(r-2) 6^(r-1) A^r) | max_{n<=rmax} |k_r(S_n)|/(n r^(r-2)6^(r-1)A^r)')
    for r in range(1, rmax + 1):
        c = ks[r][r] - ks[r - 1][r]
        fmn = F(r) ** (r - 2) * F(6) ** (r - 1) * A ** r if r >= 2 else F(1, 6) * A
        worst = max(abs(ks[n][r]) / (n * fmn) for n in range(1, rmax + 1))
        print(r, c, _fstr(abs(c) / factorial(r)), _fstr(abs(c) / fmn), _fstr(worst))
