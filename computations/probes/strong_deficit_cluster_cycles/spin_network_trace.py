#!/usr/bin/env python3
"""Two-row (Convention D) Markov trace as a spin-1/2 tensor network.

The two-row Markov trace of H_n(q) factors through Temperley-Lieb with loop value d = [2]_q, so
it is the quantum trace on V^{(x)n}, V = C^2 (U_q(sl2) spin 1/2; Kauffman-Lins 1994, held:
Kauffman-Lomonaco arxiv-quant-ph-0606114v3):

    tau(x) = Tr(x . mu^{(x)n}) / [2]_q^n,   e = u u^T,  u = q^{1/2}|01> - q^{-1/2}|10>,

and every letter of the corpus words is c - e on two adjacent strands: S = q - e, I = q^{-1} - e
(sigma^{-1} = sigma - h), A = [2]_q/2 - e, E = e. A cup-cap E is rank one (cap tensor times cup
tensor), so it CUTS the two wires; a bond network under port rule P1 therefore becomes a tensor
network whose contraction cost is set by the bond graph, not by 2^n or by the two-row block
dimension (13260 at n = 18). The contraction order is chosen by opt_einsum on shapes only.

Arithmetic: mpmath at 60 digits (qou_substrate.precision) (no float64). validate() compares with the sparse two-row
engine of PR #13807 on 9- and 12-strand words.
"""
from __future__ import annotations

import itertools
import os
import sys

_R = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..")
sys.path[:0] = [os.path.join(_R, "tools", "qou-substrate", "python")]
import mpmath as mp  # noqa: E402
import numpy as np
import opt_einsum as oe  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402

set_compute_dps(60)


class SpinNetwork:
    def __init__(self, q):
        self.q = mp.mpf(q)
        q = self.q
        self.two = q + 1 / q
        # cap and cup with no square root: cap (x) cup = u (x) u entrywise (q, -1, -1, 1/q)
        cap = np.zeros((2, 2), dtype=object); cap[:, :] = mp.mpf(0)
        cap[0, 1] = q; cap[1, 0] = mp.mpf(-1)
        cup = np.zeros((2, 2), dtype=object); cup[:, :] = mp.mpf(0)
        cup[0, 1] = mp.mpf(1); cup[1, 0] = -1 / q
        self.cap, self.cup = cap, cup
        e = np.einsum("ab,cd->abcd", cap, cup)
        idt = np.zeros((2, 2, 2, 2), dtype=object); idt[:, :, :, :] = mp.mpf(0)
        for a, b in itertools.product(range(2), range(2)):
            idt[a, b, a, b] = mp.mpf(1)
        self.e, self.id4 = e, idt
        h = q - 1 / q
        self.coef = {"S": q, "I": q - h, "A": q - h / 2}
        mu = np.zeros((2, 2), dtype=object); mu[:, :] = mp.mpf(0)
        mu[0, 0], mu[1, 1] = 1 / q, q
        self.mu = mu

    def trace(self, word, n):
        """tau(L_1 L_2 ... L_m) for letters (kind, g) acting on strands g, g+1."""
        ops, tens = [], []
        cnt = itertools.count()
        first = [next(cnt) for _ in range(n)]
        cur = list(first)
        for kind, g in word:
            a, b = cur[g], cur[g + 1]
            na, nb = next(cnt), next(cnt)
            if kind == "E":
                ops += [(a, b), (na, nb)]
                tens += [self.cap, self.cup]
            else:
                c = self.coef[kind]
                ops.append((a, b, na, nb))
                tens.append(c * self.id4 - self.e)
            cur[g], cur[g + 1] = na, nb
        for i in range(n):
            ops.append((cur[i], first[i]))
            tens.append(self.mu)
        args = []
        for t, o in zip(tens, ops):
            args += [t, list(o)]
        val = oe.contract(*args, [], optimize=oe.RandomGreedy(max_repeats=128))
        return mp.mpf(np.asarray(val).item()) / self.two ** n


def validate():
    import sys
    from pathlib import Path
    here = Path(__file__).resolve().parent
    sys.path.insert(0, str(here.parent / "bond_word_cupcap"))
    sys.path.insert(0, str(here))
    import flint
    import bond_word_cupcap_probe as B
    from two_row_sparse import TwoRowSparse
    import cluster_coefficients as C  # noqa: E402
    flint.ctx.prec = 300
    net = SpinNetwork(mp.mpf(B.q.mid().str(80, radius=False)))
    r9, r12 = TwoRowSparse(9, B.q), TwoRowSparse(12, B.q)
    cases = [(r9, 9, C.k3_word("pnn", 0, 7, "over")), (r9, 9, C.k3_word("ppn", 1, 8, "under")),
             (r12, 12, C.k4_word("ppnn", "over")), (r12, 12, C.k4_word("ppnn", "over", False)),
             (r12, 12, C.k4_word("npnp", "under"))]
    worst = mp.mpf(0)
    for rep, n, w in cases:
        a = mp.mpf(rep.trace(w).mid().str(70, radius=False))
        b = net.trace(w, n)
        worst = max(worst, abs(a - b) / abs(a))
        print(f"n={n} letters={len(w):3d} engine {mp.nstr(a, 20)} network {mp.nstr(b, 20)}")
    print("max relative difference", mp.nstr(worst, 5))
    return worst


if __name__ == "__main__":
    validate()
