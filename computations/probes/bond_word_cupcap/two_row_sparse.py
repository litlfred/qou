#!/usr/bin/env python3
"""Sparse two-row (Convention D) Markov trace for A >= 5 (15 and 18 strands).

Drop-in replacement for bond_word_cupcap_probe.TwoRow.trace: same seminormal
representation, same Markov weights, same word letters (S, I, A, E). Nothing is
fitted and no value of the dense probe is changed; the dense class stays the
reference and is used to validate this one.

Why it is faster. Each generator of the two-row seminormal representation has at
most two nonzero entries per row (a diagonal entry and one swap entry), so a letter
c*1 + d*s_g acts on the running matrix by two column gathers, not a dense
product. Cost per letter falls from dim^3 to dim^2.

Arithmetic. Exact integers at scale 2^PREC_BITS (fixed point), numpy object arrays,
no float64 anywhere. Entries of every generator are rounded once from arb at
PREC_BITS + 64 bits. The error after L letters is at most about L*dim*2^-PREC_BITS
(each multiply truncates once), far below the 1e-20 digits printed by the dense
probe; validate() compares against the dense arb trace.
"""
from __future__ import annotations

import numpy as np
from flint import arb, fmpz

PREC_BITS = 300


def _to_fix(x: arb, bits: int) -> int:
    """Nearest-below integer multiple of 2^-bits of arb x (midpoint), as int."""
    return int((x * (arb(2) ** bits)).mid().floor().unique_fmpz())


class TwoRowSparse:
    def __init__(self, n: int, q: arb):
        self.n = n
        self.q = q
        h = q - 1 / q
        self.h = h
        two = q + 1 / q
        P = PREC_BITS
        self.blocks = []
        for r in range(n // 2 + 1):
            syts = []

            def rec(pos, c0, c1, cur):
                if pos == n:
                    syts.append(tuple(cur)); return
                if c0 < n - r:
                    rec(pos + 1, c0 + 1, c1, cur + [0])
                if c1 < r and c1 < c0:
                    rec(pos + 1, c0, c1 + 1, cur + [1])

            rec(0, 0, 0, [])
            idx = {s: i for i, s in enumerate(syts)}
            cts = []
            for s in syts:
                c0 = c1 = 0; ct = []
                for row in s:
                    if row == 0:
                        ct.append(c0); c0 += 1
                    else:
                        ct.append(c1 - 1); c1 += 1
                cts.append(ct)
            dim = len(syts)
            gens = []
            for g in range(n - 1):
                diag = np.empty(dim, dtype=object)
                off = np.empty(dim, dtype=object)
                perm = np.arange(dim)
                for i in range(dim):
                    d = cts[i][g + 1] - cts[i][g]
                    off[i] = 0
                    if d == 1:
                        diag[i] = _to_fix(q, P)
                    elif d == -1:
                        diag[i] = _to_fix(-1 / q, P)
                    else:
                        diag[i] = _to_fix(h / (1 - q ** (-2 * d)), P)
                        sw = list(syts[i]); sw[g], sw[g + 1] = sw[g + 1], sw[g]
                        perm[i] = idx[tuple(sw)]
                        qd = (q ** abs(d) - q ** (-abs(d))) / h
                        off[i] = _to_fix((1 - 1 / (qd * qd)).sqrt(), P)
                gens.append((diag, off, perm))
            mq = n - 2 * r + 1
            weight = ((q ** mq - q ** (-mq)) / h) / two ** n
            self.blocks.append((dim, gens, weight))

    def _letter(self, kind):
        q, h = self.q, self.h
        P = PREC_BITS
        if kind == "S":
            c, d = arb(0), 1
        elif kind == "I":
            c, d = -h, 1
        elif kind == "A":
            c, d = -h / 2, 1
        elif kind == "E":
            c, d = q, -1
        else:
            raise ValueError(kind)
        return _to_fix(c, P), d

    def trace(self, word):
        P = PREC_BITS
        tot = arb(0)
        letters = {k: self._letter(k) for k in "SIAE"}
        for dim, gens, weight in self.blocks:
            acc = np.zeros((dim, dim), dtype=object)
            for i in range(dim):
                acc[i, i] = 1 << P
            one = 1 << P
            for kind, g in word:
                c, d = letters[kind]
                diag, off, perm = gens[g]
                dcoef = c + d * diag  # at scale 2^P (c is scale 2^P, diag scale 2^P)
                # acc*(c*1 + d*s): column k gets acc[:,k]*(c + d*diag[k]) + acc[:,perm[k]]*d*off[k]
                moved = perm != np.arange(dim)
                new = acc * dcoef[None, :]
                if moved.any():
                    ks = np.nonzero(moved)[0]
                    new[:, ks] = new[:, ks] + acc[:, perm[ks]] * (d * off[ks])[None, :]
                acc = new >> P
            t = sum(int(acc[i, i]) for i in range(dim))
            tot += weight * (arb(t) / arb(2) ** P)
        return tot
