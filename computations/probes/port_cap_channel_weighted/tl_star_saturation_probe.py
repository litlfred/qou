#!/usr/bin/env python3
"""Closed-diagram binding of a nucleon star with cup-cap bonds (vacuum-ring picture).

Preregistration: PREREGISTRATION.md, Addendum A (committed before this file).

Setting. Temperley-Lieb diagrams on n strands with loop value d = [2]_q. The bond word is
the cup-cap e = q - sigma (owner ruling 2026-12-07), so sigma = q - e, sigma^-1 = q^-1 - e.
Under convention D the Markov trace is tr(D) = d^(loops(closure D) - n). A bond between
strands c < t is the band beta e_c beta^-1, beta = sigma_{t-1} ... sigma_{c+1}
(negative arm: inverse letters). Coefficients are exact Laurent polynomials in q with
integer coefficients; q0 enters only at the end, in mpmath, for display.

Star: centre nucleon strands 0,1,2; neighbour j (j = 1..k) strands 3j..3j+2; bond j joins
centre strand (j-1) mod 3 to strand 3j. L(k) = -ln tr(bond_1 ... bond_k).
"""
from __future__ import annotations

import json
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
import sys
import time
from collections import defaultdict
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
sys.path[:0] = [str(COMP / "substrate"), str(COMP)]
from q_parameter import Q_50_DIGIT_STR  # noqa: E402

from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps()
Q0 = mp.mpf(Q_50_DIGIT_STR)

# ---- Laurent polynomials in q: dict exponent -> int ----
def padd(a, b, s=1):
    r = dict(a)
    for e, c in b.items():
        r[e] = r.get(e, 0) + s * c
        if r[e] == 0:
            del r[e]
    return r


def pmul(a, b):
    r = defaultdict(int)
    for e1, c1 in a.items():
        for e2, c2 in b.items():
            r[e1 + e2] += c1 * c2
    return {e: c for e, c in r.items() if c}


ONE = {0: 1}
DLOOP = {1: 1, -1: 1}  # d = q + q^-1


def ppow(a, k):
    r = ONE
    for _ in range(k):
        r = pmul(r, a)
    return r


def peval(a, q):
    return mp.fsum(c * q ** e for e, c in a.items())


# ---- TL diagrams: tuple m of length 2n, m[p] = partner; top 0..n-1, bottom n..2n-1 ----
def identity(n):
    return tuple(list(range(n, 2 * n)) + list(range(n)))


def cupcap(n, i):
    m = list(identity(n))
    m[i], m[i + 1] = i + 1, i
    m[n + i], m[n + i + 1] = n + i + 1, n + i
    return tuple(m)


def compose(n, a, b):
    """a on top of b: bottom of a glued to top of b. Returns (diagram, closed loops)."""
    # nodes: ('a', p) and ('b', p); middle identification a-bottom i == b-top i
    res = [None] * (2 * n)
    def walk(side, p):
        # start at an outer point, follow until another outer point
        while True:
            if side == 'a':
                p2 = a[p]
                if p2 < n:
                    return p2  # top of a = outer top
                side, p = 'b', p2 - n  # into b top
            else:
                p2 = b[p]
                if p2 >= n:
                    return p2  # bottom of b = outer bottom
                side, p = 'a', p2 + n  # into a bottom
    for p in range(n):
        if res[p] is None:
            r = walk('a', p)
            res[p] = r
            res[r] = p
    for p in range(n, 2 * n):
        if res[p] is None:
            r = walk('b', p)
            res[p] = r
            res[r] = p
    # count closed loops among middle points
    seen = [False] * n
    # mark middle points visited by open strands
    def mark_open(side, p):
        while True:
            if side == 'a':
                p2 = a[p]
                if p2 < n:
                    return
                seen[p2 - n] = True
                side, p = 'b', p2 - n
            else:
                p2 = b[p]
                if p2 >= n:
                    return
                seen[p2] = True
                side, p = 'a', p2 + n
    for p in range(n):
        mark_open('a', p)
    for p in range(n, 2 * n):
        mark_open('b', p)
    loops = 0
    for i in range(n):
        if seen[i]:
            continue
        loops += 1
        # walk the loop: middle point i, go via b then a alternately
        j = i
        while True:
            seen[j] = True
            k = b[j]          # b-top j -> partner, must be b-top
            seen[k] = True
            j2 = a[k + n]     # a-bottom k -> partner, a-bottom
            j = j2 - n
            if seen[j]:
                break
    return tuple(res), loops


def emul(n, x, y):
    r = defaultdict(dict)
    out = {}
    for da, ca in x.items():
        for db, cb in y.items():
            dg, lp = compose(n, da, db)
            c = pmul(pmul(ca, cb), ppow(DLOOP, lp))
            out[dg] = padd(out.get(dg, {}), c)
            if not out[dg]:
                del out[dg]
    return out


def gen_sigma(n, i, sign):
    qc = {1: 1} if sign > 0 else {-1: 1}
    return {identity(n): qc, cupcap(n, i): {0: -1}}


def closure_loops(n, m):
    """Markov closure: top i joined to bottom i."""
    seen = [False] * (2 * n)
    loops = 0
    for s in range(2 * n):
        if seen[s]:
            continue
        loops += 1
        p = s
        while not seen[p]:
            seen[p] = True
            p2 = m[p]
            seen[p2] = True
            p = p2 + n if p2 < n else p2 - n
    return loops


def trace_num(n, x):
    """Return numerator T with tr(x) = T / d^n."""
    t = {}
    for dg, c in x.items():
        t = padd(t, pmul(c, ppow(DLOOP, closure_loops(n, dg))))
    return t


def band(n, c, t, sign):
    beta = [gen_sigma(n, i, sign) for i in range(t - 1, c, -1)]       # sigma_{t-1}...sigma_{c+1}
    binv = [gen_sigma(n, i, -sign) for i in range(c + 1, t)]         # inverse, reversed
    x = {cupcap(n, c): ONE}
    for g in reversed(beta):
        x = emul(n, g, x)
    for g in binv:
        x = emul(n, x, g)
    return x


def star_L(k, sign):
    n = 3 * (k + 1)
    x = {identity(n): ONE}
    for j in range(1, k + 1):
        x = emul(n, x, band(n, (j - 1) % 3, 3 * j, sign))
    tn = trace_num(n, x)
    trv = peval(tn, Q0) / peval(DLOOP, Q0) ** n
    return n, len(x), tn, -mp.log(trv)


def main():
    out = {"arms": {}}
    lnd = mp.log(Q0 + 1 / Q0)
    print(f"ln[2]_q0 = {mp.nstr(lnd, 20)}")
    kmax = int(sys.argv[1]) if len(sys.argv) > 1 else 5
    for sign, name in ((1, "positive_band"), (-1, "negative_band")):
        rows, prev = [], mp.mpf(0)
        for k in range(1, kmax + 1):
            t0 = time.time()
            n, nterms, tn, L = star_L(k, sign)
            dl = L - prev
            prev = L
            g = k * mp.sqrt(min(mp.mpf(1), mp.mpf(3) / k))
            mcount = min(k, 3)
            print(f"{name} k={k} n={n} terms={nterms} L/ln d={mp.nstr(L/lnd, 15)} "
                  f"dL/ln d={mp.nstr(dl/lnd, 15)} [G={mp.nstr(g, 6)} M=LP=ILP={mcount}] "
                  f"{time.time()-t0:.1f}s", flush=True)
            rows.append({"k": k, "n": n, "tl_terms": nterms,
                         "trace_numerator_laurent": {str(e): c for e, c in sorted(tn.items())},
                         "L_over_lnd": mp.nstr(L / lnd, 30), "dL_over_lnd": mp.nstr(dl / lnd, 30),
                         "classical_G": mp.nstr(g, 30), "classical_M_LP_ILP": mcount})
        out["arms"][name] = rows
    out["q0"] = Q_50_DIGIT_STR
    out["ln_d"] = mp.nstr(lnd, 30)
    from qou_substrate.constants import Q_50_DIGIT_STR as _Q0_STAMP  # noqa: E402
    out.update({"q0Anchor": "proton", "q0Value": _Q0_STAMP,
                 "q0AnchorReason": "evaluates at Q0 = Q_50_DIGIT_STR (proton pin)"})
    (HERE / "tl-star-saturation.witness.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")


if __name__ == "__main__":
    main()
