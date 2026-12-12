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

    @staticmethod
    def _block_rows(dim, gens, word, letters, rows):
        """Diagonal entries (i, i) of W = product of the word, for i in rows.

        Row i of W is e_i^T L_1 ... L_m and rows never mix, so a chunk of rows
        is processed independently; memory is len(rows) * dim, not dim^2."""
        P = PREC_BITS
        acc = np.zeros((len(rows), dim), dtype=object)
        for a, i in enumerate(rows):
            acc[a, i] = 1 << P
        ar = np.arange(dim)
        for kind, g in word:
            c, d = letters[kind]
            diag, off, perm = gens[g]
            dcoef = c + d * diag
            new = acc * dcoef[None, :]
            ks = np.nonzero(perm != ar)[0]
            if len(ks):
                new[:, ks] = new[:, ks] + acc[:, perm[ks]] * (d * off[ks])[None, :]
            acc = new >> P
        return sum(int(acc[a, i]) for a, i in enumerate(rows))

    def trace(self, word, chunk=1500, processes=1):
        P = PREC_BITS
        tot = arb(0)
        letters = {k: self._letter(k) for k in "SIAE"}
        for dim, gens, weight in self.blocks:
            chunks = [range(s, min(s + chunk, dim)) for s in range(0, dim, chunk)]
            if processes > 1 and len(chunks) > 1:
                import multiprocessing as mpr
                global _JOB
                _JOB = (dim, gens, word, letters)
                with mpr.get_context("fork").Pool(processes) as pool:
                    parts = pool.map(_run_chunk, [list(c) for c in chunks])
            else:
                parts = [self._block_rows(dim, gens, word, letters, list(c)) for c in chunks]
            tot += weight * (arb(sum(parts)) / arb(2) ** P)
        return tot


_JOB = None


def _run_chunk(rows):
    dim, gens, word, letters = _JOB
    return TwoRowSparse._block_rows(dim, gens, word, letters, rows)
