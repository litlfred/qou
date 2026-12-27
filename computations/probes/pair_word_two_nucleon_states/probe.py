#!/usr/bin/env python3
"""Which flavour states the pair weights average over (bean qou-o16c).

Diagnostic only. Rebuilds production's like and unlike pair weights from the
braid word on six flavour doublets, then keeps only the states in which both
nucleons are isospin doublets.

Exact route (bean qou-ad4t, 2026-12-27): mpmath at the compute precision end
to end, q0 from the proton 50-digit pin. The first version was numpy double
precision and read q0 as a float from the isospin_symmetric_symmetry_term
witness, which has since been retired to fsh-guts (it held the same proton
pin, 1.1099785827513808076); the raw-float64 ratchet flagged its witness.

Usage: python3 probe.py
"""
from __future__ import annotations

import itertools
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
sys.path[:0] = [str(REPO / "computations")]

import _path_bridge  # noqa: E402, F401
from _precision import fmt, set_compute_dps  # noqa: E402
from mpmath import mp  # noqa: E402
from q_parameter import Q_50_DIGIT_STR  # noqa: E402
from qou_substrate.witness import atomic_write_json, q0_stamped  # noqa: E402

set_compute_dps()

OUT = HERE / "pair-word-two-nucleon-states.witness.json"
Q = mp.mpf(Q_50_DIGIT_STR)
H = Q - 1 / Q
TINY = mp.mpf(10) ** (-(mp.dps // 2))  # eigenvalue cut; the spectra are separated by O(1)
NUCLEON = [(0, 1), (1, -1)] * 3
PAIR = NUCLEON + [(2, 1), (3, -1)] * 3 + [(3, 1), (4, -1)] * 3  # production's w_p2_chain

R = mp.matrix([[Q, 0, 0, 0], [0, H, 1, 0], [0, 1, 0, 0], [0, 0, 0, Q]])
R_INV = mp.inverse(R)


def apply_crossing(n: int, place: int, sign: int, m: mp.matrix) -> mp.matrix:
    """(1^place (x) r^sign (x) 1^(n-place-2)) @ m, by index arithmetic."""
    r = R if sign > 0 else R_INV
    low = 2 ** (n - place - 2)
    out = mp.matrix(m.rows, m.cols)
    for row in range(m.rows):
        a, rest = divmod(row, 4 * low)
        b, c = divmod(rest, low)
        for bb in range(4):
            coeff = r[b, bb]
            if coeff == 0:
                continue
            src = a * 4 * low + bb * low + c
            for col in range(m.cols):
                out[row, col] += coeff * m[src, col]
    return out


def braid(n: int, word: list[tuple[int, int]]) -> mp.matrix:
    out = mp.eye(2**n)
    for place, sign in word:
        out = apply_crossing(n, place, sign, out)
    return out


def tower(x):
    t, total = x / Q, mp.mpf(0)
    while t > mp.eps:
        total += mp.log1p(t)
        t /= Q * Q
    return H * total


def level(count, trace, norm):
    """Production's readout of a block: its dimension, trace and squared norm."""
    return tower(trace**2 / (count * norm)) - tower(mp.mpf(1))


def block(op: mp.matrix, basis: mp.matrix):
    inside = basis.T * op * basis
    trace = mp.fsum(inside[i, i] for i in range(inside.rows))
    norm = mp.fsum(inside[i, j] ** 2 for i in range(inside.rows) for j in range(inside.cols))
    return mp.mpf(basis.cols), trace, norm


def columns(m: mp.matrix, keep: list[int]) -> mp.matrix:
    out = mp.matrix(m.rows, len(keep))
    for j, k in enumerate(keep):
        for i in range(m.rows):
            out[i, j] = m[i, k]
    return out


def flavour(n: int, m: int) -> mp.matrix:
    """All basis states with up minus down equal to m."""
    keep = [i for i, s in enumerate(itertools.product((0, 1), repeat=n))
            if sum(1 - 2 * b for b in s) == m]
    return columns(mp.eye(2**n), keep)


def kron(a: mp.matrix, b: mp.matrix) -> mp.matrix:
    out = mp.matrix(a.rows * b.rows, a.cols * b.cols)
    for i in range(a.rows):
        for j in range(a.cols):
            if a[i, j] == 0:
                continue
            for k in range(b.rows):
                for l in range(b.cols):
                    out[i * b.rows + k, j * b.cols + l] = a[i, j] * b[k, l]
    return out


def main() -> int:
    g = apply_crossing(3, 0, 1, mp.eye(8)) + apply_crossing(3, 1, 1, mp.eye(8))
    values, vectors = mp.eigsy(g)
    doublets = columns(vectors, [i for i in range(8) if values[i] < 2 * Q - TINY])  # rest: isospin-3/2 quartet
    one = doublets * doublets.T
    one_one = kron(one, one)

    def nucleons(n: int, m: int) -> mp.matrix:
        everything = flavour(n, m)
        keep = one if n == 3 else one_one
        w, v = mp.eigsy(everything.T * keep * everything)
        return everything * columns(v, [i for i in range(v.cols) if w[i] > 1 - TINY])

    single, pair = braid(3, NUCLEON), braid(6, PAIR)
    out: dict = {"status": "diagnostic, nothing wired", "arithmetic": f"mpmath, {mp.dps} dps"}
    for label, states in (("all flavour states", flavour), ("two nucleons only", nucleons)):
        alone = 2 * level(*block(single, states(3, 1)))
        unlike, like = block(pair, states(6, 0)), block(pair, states(6, 2))
        zero = tuple(a - b for a, b in zip(unlike, like))  # every like state has a partner with m = 0
        out[label] = {
            "states_unlike": int(unlike[0]),
            "states_like": int(like[0]),
            "weight_unlike": fmt(alone - level(*unlike)),
            "weight_like": fmt(alone - level(*like)),
            "like_over_unlike": fmt((alone - level(*like)) / (alone - level(*unlike))),
            "weight_isospin_0": fmt(alone - level(*zero)),
        }
    source = nucleons(6, 0)
    moved = pair * source
    out["part_leaving_two_nucleons"] = fmt(mp.mnorm(moved - one_one * moved, "f") / mp.mnorm(moved, "f"))
    atomic_write_json(OUT, q0_stamped(out))
    print(json.dumps(out, indent=1))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
