"""Sharp affinity threshold, slopes and top-window cumulants of S_n = sum_{i<n} (e_i - eps)
under the Jones Markov trace on TL_{n+1}(delta), eps = 1/delta. Exact: every quantity is a
Laurent polynomial in delta with integer coefficients (dict exponent -> int); no floats.

Write W_r(s) for the sum of the joint cumulants of the words of length r whose index set is
exactly {0, ..., s-1}. Then D_r(n) = kappa_r(S_{n+1}) - kappa_r(S_n) = sum_{s <= n+1} W_r(s),
so kappa_r is affine on n >= n0 exactly when W_r(s) = 0 for s >= n0 + 2.

Checked here, for r <= rmax:
  (1) W_r(s) = 0 for s > floor(r/2)  (Lean: QCltMarkovCumulantSlopeSharp.kap_affine_sharp);
  (2) W_r(floor(r/2)) != 0, so the least threshold is n0(r) = floor(r/2) - 1 (r >= 2);
  (3) conjecture: W_{2k}(k) = (-1)^(k-1) k T_{2k-1} / 2^(k-1) (delta^2 - 1)/delta^2,
      T_{2k-1} the tangent numbers, i.e. sum_k W_{2k}(k) t^(2k)/(2k)! = (1 - delta^-2) u tanh u
      with u = t/sqrt 2; and W_{2k+1}(k) = (-1)^(k-1) b_k (delta^2-1)(delta^2-2)/delta^3.
It prints the slope c_r and intercept d_r (kappa_r(S_n) = n c_r + d_r for n >= n0).
usage: python3 tl_cumulant_sharp_threshold_probe.py <rmax>   (rmax = 12: ~1 s; 17: ~10 s)
"""
import sys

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
from fractions import Fraction as F
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from tl_cumulant_growth_probe import compose, identity, gen, closure_loops


def padd(a, b, s=1):
    r = dict(a)
    for k, v in b.items():
        r[k] = r.get(k, 0) + s * v
        if r[k] == 0:
            del r[k]
    return r


def pmul(a, b):
    r = {}
    for k, v in a.items():
        for l, w in b.items():
            r[k + l] = r.get(k + l, 0) + v * w
    return {k: v for k, v in r.items() if v}


def psc(a, c, sh=0):
    return {k + sh: v * c for k, v in a.items() if v * c}


def moments(n, rmax):
    """tau_n(S_n^k), k <= rmax, as Laurent polynomials in delta (eps = delta^-1)."""
    m = n + 1
    gens = [gen(i, m) for i in range(n)]
    cache = {}
    vec = {identity(m): {0: 1}}
    mom = [{0: 1}]
    for _ in range(rmax):
        new = {}
        for d, c in vec.items():
            for i in range(n):
                if (d, i) not in cache:
                    cache[(d, i)] = compose(d, gens[i], m)
                dd, lp = cache[(d, i)]
                new[dd] = padd(new.get(dd, {}), psc(c, 1, lp))
            new[d] = padd(new.get(d, {}), psc(c, -n, -1))
        vec = {k: v for k, v in new.items() if v}
        tr = {}
        for d, c in vec.items():
            tr = padd(tr, psc(c, 1, closure_loops(d, m) - m))
        mom.append(tr)
    return mom


def cumulants(mo):
    k = [{} for _ in mo]
    for r in range(1, len(mo)):
        t = dict(mo[r])
        for j in range(1, r):
            t = padd(t, psc(pmul(k[j], mo[r - j]), comb(r - 1, j - 1)), -1)
        k[r] = t
    return k


def show(p):
    if not p:
        return '0'
    return ' + '.join(f'{v}*d^{k}' for k, v in sorted(p.items(), reverse=True))


def tangent(n):
    """Tangent numbers T_n (odd n) from the Euler zigzag recursion; exact integers."""
    a = [1, 1]
    for k in range(1, n + 1):
        a.append(sum(comb(k, j) * a[j] * a[k - j] for j in range(k + 1)) // 2)
    return a[n]


if __name__ == '__main__':
    rmax = int(sys.argv[1]) if len(sys.argv) > 1 else 12
    nmax = rmax // 2 + 1
    ks = {n: cumulants(moments(n, rmax)) for n in range(nmax + 1)}
    base = {0: 1, -2: -1}  # (delta^2 - 1)/delta^2
    odd = pmul(base, {1: 1, -1: -2})  # (delta^2 - 1)(delta^2 - 2)/delta^3
    for r in range(2, rmax + 1):
        h = r // 2
        D = [padd(ks[n + 1][r], ks[n][r], -1) for n in range(nmax)]
        W = [D[0]] + [padd(D[s], D[s - 1], -1) for s in range(1, nmax)]
        # W[s-1] is W_r(s); sizes above nmax are covered by Lean (kap_affine_sharp)
        nz = [s + 1 for s in range(nmax) if W[s]]
        assert max(nz) == h, (r, nz)
        n0 = h - 1
        c = D[n0]
        dr = padd(ks[n0][r], psc(c, -n0))
        top = W[h - 1]
        if r % 2 == 0:
            k = h
            pred = psc(base, (-1) ** (k - 1) * k * tangent(2 * k - 1) // 2 ** (k - 1))
            tag = 'tangent conj OK' if top == pred else 'tangent conj FAILS'
            coef = F(top.get(0, 0))
        else:
            coef = F(top.get(1, 0))
            tag = 'shape OK' if top == psc(odd, int(coef)) else 'shape FAILS'
        print(f'r={r} n0={n0} nonzero window sizes={nz}')
        print(f'   slope c_r = {show(c)}')
        print(f'   intercept d_r = {show(dr)}')
        print(f'   W_r(floor(r/2)) coefficient = {coef}  [{tag}]', flush=True)
