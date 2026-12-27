#!/usr/bin/env python3
"""Which flavour states the pair weights average over (bean qou-o16c).

Diagnostic only, double precision. Rebuilds production's like and unlike pair weights from the braid word on six flavour
doublets, then keeps only the states in which both nucleons are isospin doublets.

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
import numpy as np  # noqa: E402
from qou_substrate.witness import atomic_write_json, q0_stamped  # noqa: E402

OUT = HERE / "pair-word-two-nucleon-states.witness.json"
WEIGHTS = HERE.parent / "isospin_symmetric_symmetry_term/isospin-symmetric-symmetry-term.witness.json"
Q = float(json.loads(WEIGHTS.read_text())["q0"])
H = Q - 1 / Q
NUCLEON = [(0, 1), (1, -1)] * 3
PAIR = NUCLEON + [(2, 1), (3, -1)] * 3 + [(3, 1), (4, -1)] * 3  # production's w_p2_chain


def crossing(n: int, place: int, sign: int) -> np.ndarray:
    r = np.array([[Q, 0, 0, 0], [0, H, 1, 0], [0, 1, 0, 0], [0, 0, 0, Q]])
    return np.kron(np.kron(np.eye(2**place), r if sign > 0 else np.linalg.inv(r)), np.eye(2 ** (n - place - 2)))


def braid(n: int, word: list[tuple[int, int]]) -> np.ndarray:
    out = np.eye(2**n)
    for place, sign in word:
        out = crossing(n, place, sign) @ out
    return out


def tower(x: float) -> float:
    t, total = x / Q, 0.0
    while t > 1e-18:
        total += np.log1p(t)
        t /= Q * Q
    return H * total


def level(count: float, trace: float, norm: float) -> float:
    """Production's readout of a block: its dimension, trace and squared norm."""
    return tower(trace**2 / (count * norm)) - tower(1.0)


def block(op: np.ndarray, basis: np.ndarray) -> tuple[float, float, float]:
    inside = basis.T @ op @ basis
    return float(basis.shape[1]), float(np.trace(inside)), float((inside**2).sum())


def flavour(n: int, m: int) -> np.ndarray:
    """All basis states with up minus down equal to m."""
    keep = [sum(1 - 2 * b for b in s) == m for s in itertools.product((0, 1), repeat=n)]
    return np.eye(2**n)[:, keep]


def main() -> int:
    g = crossing(3, 0, 1) + crossing(3, 1, 1)
    values, vectors = np.linalg.eigh(g)
    doublets = vectors[:, values < 2 * Q - 1e-9]  # the rest is the isospin 3/2 quartet
    one = doublets @ doublets.T

    def nucleons(n: int, m: int) -> np.ndarray:
        everything = flavour(n, m)
        keep = one if n == 3 else np.kron(one, one)
        w, v = np.linalg.eigh(everything.T @ keep @ everything)
        return everything @ v[:, w > 1 - 1e-9]

    single, pair = braid(3, NUCLEON), braid(6, PAIR)
    out: dict = {"status": "diagnostic, nothing wired"}
    for label, states in (("all flavour states", flavour), ("two nucleons only", nucleons)):
        alone = 2 * level(*block(single, states(3, 1)))
        unlike, like = block(pair, states(6, 0)), block(pair, states(6, 2))
        zero = tuple(a - b for a, b in zip(unlike, like))  # every like state has a partner with m = 0
        out[label] = {
            "states_unlike": unlike[0],
            "states_like": like[0],
            "weight_unlike": alone - level(*unlike),
            "weight_like": alone - level(*like),
            "like_over_unlike": (alone - level(*like)) / (alone - level(*unlike)),
            "weight_isospin_0": alone - level(*zero),
        }
    source = nucleons(6, 0)
    moved = pair @ source
    out["part_leaving_two_nucleons"] = float(np.linalg.norm(moved - np.kron(one, one) @ moved) / np.linalg.norm(moved))
    atomic_write_json(OUT, q0_stamped(out))
    print(json.dumps(out, indent=1))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
