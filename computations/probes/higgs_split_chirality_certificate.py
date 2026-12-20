#!/usr/bin/env python3
"""Chirality certificate for the Higgs split-class candidates (S4, gap map 7h). Exact integers.

For each SYMMETRIC two-component class found by the Temperley-Lieb search, delete the strand that
closes on its own (a braid with one strand deleted is a braid, so this gives the other component
K exactly), compute the Jones polynomial V_K, and evaluate V_K(-1) = Delta_K(-1) (Conway
normalisation). By Murasugi, Delta_K(-1) has sign (-1)^(sigma/2) and is 1 mod 4, so
V_K(-1) < 0 forces signature sigma(K) != 0, hence K is chiral. If K is chiral and the other
component is an unknot, the link K ⊔ O is chiral: an isotopy to its mirror must send K to K*.

Split test: if the closure were K ⊔ O its Jones polynomial would be d·V(K), d = -A^2 - A^-2.
A mismatch proves the closure is not split, even though d divides V and Alexander is 0.

Usage: python3 -I higgs_split_chirality_certificate.py OUTPUT_FILE...
"""
import ast
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from higgs_lk0_tl_search_resumable import load  # noqa: E402


def components(w, n):
    pos = list(range(n))
    for g, _ in w:
        pos[g], pos[g + 1] = pos[g + 1], pos[g]
    perm = {i: pos.index(i) for i in range(n)}
    lab, k = {}, 0
    for s in range(n):
        if s in lab:
            continue
        x = s
        while x not in lab:
            lab[x] = k
            x = perm[x]
        k += 1
    return [sorted(x for x in lab if lab[x] == c) for c in range(k)]


def delete_strand(w, n, drop):
    pos, out = list(range(n)), []
    for g, s in w:
        a, b = pos[g], pos[g + 1]
        if drop not in (a, b):
            out.append((g - 1 if pos.index(drop) < g else g, s))
        pos[g], pos[g + 1] = b, a
    return out


def main():
    for path in sys.argv[1:]:
        for line in open(path):
            if "SYMMETRIC" not in line:
                continue
            w = ast.literal_eval(line[line.index("(("):line.index("))") + 2])
            n = max(i for i, _ in w) + 2
            comps = components(w, n)
            single = [c[0] for c in comps if len(c) == 1]
            if len(comps) != 2 or not single:
                print("skip (no one-strand component):", w)
                continue
            k = delete_strand(w, n, single[0])
            m = n - 1
            if not k:
                print(f"{w}: knot part trivial (unlink)")
                continue
            g = load(m)
            wr = sum(s for _, s in k)
            J = g["pmul"](g["bracket"](tuple(k)), {-3 * wr: (-1) ** (wr % 2)})
            gl = load(n)
            wl = sum(s for _, s in w)
            JL = gl["pmul"](gl["bracket"](tuple(w)), {-3 * wl: (-1) ** (wl % 2)})
            split_ok = JL == g["pmul"](J, {2: -1, -2: -1})
            tag = "consistent with K ⊔ O" if split_ok else "NOT SPLIT (V(L) != d·V(K))"
            v1 = sum(c for e, c in J.items())
            vm1 = sum(c if (e // 4) % 2 == 0 else -c for e, c in J.items())
            verdict = "CHIRAL (signature != 0)" if vm1 < 0 else "signature test passes"
            print(f"{w}: knot part on {m} strands, V(1) = {v1}, det = {abs(vm1)}, "
                  f"V(-1) = {vm1}: {verdict}; {tag}")


if __name__ == "__main__":
    main()
