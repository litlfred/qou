#!/usr/bin/env python3
"""Word-length histogram of the quotient atom P_Z in the Hecke algebra, Z = 1..6.

Preregistered in PREREGISTRATION.md (same folder). Exact arithmetic only:
coefficients are Laurent polynomials in q with integer coefficients, stored as
{exponent: int}. No floating point.

P_Z = prod_{k=1}^{Z} ( N * s_1 s_2 ... s_{k-1} ),  N = (s_0^{-1})^Z,
in the Hecke algebra on strands 0..Z with s^2 = h s + 1, h = q - q^{-1}.
"""
import json
import sys
from collections import defaultdict


def padd(a, b):
    r = dict(a)
    for e, c in b.items():
        v = r.get(e, 0) + c
        if v:
            r[e] = v
        else:
            r.pop(e, None)
    return r


def pmul_h(a, sign=1):
    """a * (sign * h), h = q - q^{-1}."""
    r = defaultdict(int)
    for e, c in a.items():
        r[e + 1] += sign * c
        r[e - 1] -= sign * c
    return {e: c for e, c in r.items() if c}


def length(w):
    n = len(w)
    return sum(1 for i in range(n) for j in range(i + 1, n) if w[i] > w[j])


def right_mul(x, i, inverse):
    """x * T_{s_i} (or its inverse). x: {perm tuple: laurent}. Right action
    swaps positions i, i+1 of the one-line word."""
    out = {}

    def acc(w, p):
        if not p:
            return
        if w in out:
            s = padd(out[w], p)
            if s:
                out[w] = s
            else:
                del out[w]
        else:
            out[w] = p

    for w, c in x.items():
        ws = list(w)
        ws[i], ws[i + 1] = ws[i + 1], ws[i]
        ws = tuple(ws)
        up = w[i] < w[i + 1]  # l(w s_i) = l(w) + 1
        if up:
            acc(ws, c)  # T_w T_s = T_{ws}
            if inverse:
                acc(w, pmul_h(c, -1))  # T_s^{-1} = T_s - h
        else:
            acc(ws, c)  # T_w T_s = T_{ws} + h T_w
            if not inverse:
                acc(w, pmul_h(c, 1))
            # inverse: T_{ws} + h T_w - h T_w = T_{ws}
    return out


def atom(Z):
    n = Z + 1
    x = {tuple(range(n)): {0: 1}}
    for k in range(1, Z + 1):
        for _ in range(Z):
            x = right_mul(x, 0, True)
        for i in range(1, k):
            x = right_mul(x, i, False)
    return x


def main():
    res = {}
    for Z in range(1, 7):
        x = atom(Z)
        hist = defaultdict(int)
        for w in x:
            hist[length(w)] += 1
        lo, hi = min(hist), max(hist)
        lst = [hist.get(l, 0) for l in range(lo, hi + 1)]
        res[Z] = {
            "terms": len(x),
            "min_length": lo,
            "max_length": hi,
            "histogram": lst,
            "palindrome": lst == lst[::-1],
        }
        print(Z, res[Z])
    out = {
        "producer": "computations/probes/palindromicity_orbital_type/histogram_probe.py",
        "arithmetic": "exact integer Laurent polynomials; no floating point",
        "q0Anchor": "none",
        "q0AnchorNote": "symbolic in q; no numerical value of q is used",
        "definition": "P_Z = prod_{k=1..Z} (N s_1...s_{k-1}), N = (s_0^{-1})^Z, s^2 = h s + 1",
        "results": {str(k): v for k, v in res.items()},
    }
    if len(sys.argv) > 1:
        with open(sys.argv[1], "w") as f:
            json.dump(out, f, indent=2)
            f.write("\n")


if __name__ == "__main__":
    main()
