#!/usr/bin/env python3
"""Exact modular check of the TL star traces (Addendum A, larger k).

The full diagram expansion in tl_star_saturation_probe.py is exact but slow past k = 3. Here the
Markov trace is computed through the TL standard modules (link states, generic q):
    tr(X) = d^-n * sum_m [m+1]_q * chi_m(X),
with every entry an integer residue mod a prime p and q a residue. A Laurent-polynomial identity
tr(X) * d^r = 1 that holds at many random residues q for two primes holds as a rational identity
with overwhelming probability (Schwartz-Zippel). No float enters.
"""
from __future__ import annotations

import json
import random
import sys
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent


def link_states(n):
    out = []
    def rec(i, a, opn):
        # opn: stack of unmatched openers; defects only allowed when the stack is empty
        if i == n:
            if not opn:
                out.append(tuple(a))
            return
        # defect
        if not opn:
            a.append(-1); rec(i + 1, a, opn); a.pop()
        # open
        a.append(None); opn.append(i); rec(i + 1, a, opn); opn.pop(); a.pop()
        # close
        if opn:
            j = opn.pop(); a.append(j); a[j] = i
            rec(i + 1, a, opn)
            a.pop(); a[j] = None; opn.append(j)
    rec(0, [], [])
    return out


def e_action(a, i):
    """e_i . a -> (state, kind) with kind 'd' (loop), 'one', or None (zero)."""
    x, y = a[i], a[i + 1]
    if x == i + 1:
        return a, 'd'
    if x == -1 and y == -1:
        return None, None
    b = list(a)
    if x == -1:            # y arc partner becomes defect
        b[y] = -1
    elif y == -1:
        b[x] = -1
    else:
        b[x], b[y] = y, x
    b[i], b[i + 1] = i + 1, i
    return tuple(b), 'one'


def module_data(n):
    by_m = {}
    for s in link_states(n):
        m = sum(1 for v in s if v == -1)
        by_m.setdefault(m, []).append(s)
    data = {}
    for m, sts in by_m.items():
        idx = {s: k for k, s in enumerate(sts)}
        emaps = []
        for i in range(n - 1):
            src, dst, kind = [], [], []
            for s in sts:
                t, kd = e_action(s, i)
                if t is None:
                    continue
                src.append(idx[s]); dst.append(idx[t]); kind.append(kd == 'd')
            emaps.append((np.array(src, dtype=np.int64), np.array(dst, dtype=np.int64),
                          np.array(kind, dtype=bool)))
        data[m] = (len(sts), emaps)
    return data


def word_band(c, t, sign):
    w = [('s', i, sign) for i in range(t - 1, c, -1)]
    w.append(('e', c, 0))
    w += [('s', i, -sign) for i in range(c + 1, t)]
    return w


def star_word(k, sign):
    w = []
    for j in range(1, k + 1):
        w += word_band((j - 1) % 3, 3 * j, sign)
    return w


def trace_mod(n, word, data, q, p):
    qi = pow(q, -1, p)
    d = (q + qi) % p
    def qint(k):
        return (pow(q, k, p) - pow(qi, k, p)) * pow((q - qi) % p, -1, p) % p
    total = 0
    for m, (dim, emaps) in data.items():
        M = np.eye(dim, dtype=np.int64)
        for kind, i, sg in reversed(word):   # X = L1 L2 ... LN; apply LN first
            src, dst, isd = emaps[i]
            EM = np.zeros_like(M)
            coef = np.where(isd, d, 1).astype(np.int64)
            np.add.at(EM, dst, (M[src] * coef[:, None]) % p)
            EM %= p
            if kind == 'e':
                M = EM
            else:
                a = q if sg > 0 else qi
                M = (a * M - EM) % p
        total = (total + qint(m + 1) * (int(np.trace(M) % p))) % p
    return total * pow(pow(d, n, p), -1, p) % p, d


def main():
    kmax = int(sys.argv[1]) if len(sys.argv) > 1 else 4
    primes = [2147483647, 2147483629]
    rng = random.Random(20261213)
    res = {}
    for k in range(1, kmax + 1):
        n = 3 * (k + 1)
        data = module_data(n)
        for sign, name in ((1, "positive_band"), (-1, "negative_band")):
            word = star_word(k, sign)
            hits = {r: 0 for r in range(0, k + 2)}
            trials = 0
            for p in primes:
                for _ in range(6):
                    q = rng.randrange(2, p - 1)
                    t, d = trace_mod(n, word, data, q, p)
                    trials += 1
                    for r in hits:
                        if t * pow(d, r, p) % p == 1:
                            hits[r] += 1
            match = [r for r, h in hits.items() if h == trials]
            print(f"{name} k={k} n={n} letters={len(word)} tr*d^r==1 for r in {match} "
                  f"({trials} residue tests)", flush=True)
            res[f"{name}_k{k}"] = {"n": n, "letters": len(word), "r_matching": match,
                                   "tests": trials}
    res.update({"q0Anchor": "independent", "q0AnchorReason": "Markov traces at random residues q mod primes; no q0"})
    (HERE / "tl-star-modular.witness.json").write_text(json.dumps(res, indent=1) + "\n")


if __name__ == "__main__":
    main()
