#!/usr/bin/env python3
"""Symmetry coefficient when only nucleons that can touch share a bond (bean qou-o16c).

Diagnostic only; see PREREGISTRATION-5-contact.md. Lengths are in units of the spacing d.

Usage: python3 contact.py
"""
from __future__ import annotations

import itertools
import json
import math
from collections.abc import Callable

from cells import FERMI, KF, SPECIES, WEIGHTS, HERE, X
import numpy as np
from qou_substrate.witness import atomic_write_json, q0_stamped
from scipy.special import spherical_jn

OUT = HERE / "bond-motion-contact.witness.json"


def alike(f: list[float]) -> float:
    """Part of a product state of different kinds that is alike in space: a permanent over n!."""
    n = len(f)
    total = 0.0
    for perm in itertools.permutations(range(n)):
        total += math.prod(f[i] for i in range(n) if perm[i] != i)
    return total / math.factorial(n)


def cell(size: int, weight: Callable[[tuple], float], x: float, contact: bool) -> float:
    share = {0: (1 + x) / 4, 1: (1 - x) / 4}
    f = {}
    for iso in share:
        y = KF * float(np.cbrt(4 * share[iso]))
        f[iso] = 1.0 if contact else 3 * float(spherical_jn(1, y)) / y
    return sum(
        weight(kinds) * math.prod(share[iso] for _, iso in kinds) * alike([f[iso] for _, iso in kinds])
        for kinds in itertools.combinations(SPECIES, size)
    )


def main() -> int:
    src = json.loads(WEIGHTS.read_text())
    w, q = src["weights_MeV"], float(src["q0"])
    two = q + 1 / q
    like, unlike = w["b_like"], w["b_pair"]
    zero = (4 * unlike - like) / 3  # isospin 0, spin 1

    def strength(kinds: tuple) -> float:
        (s, t), (u, v) = kinds
        if t == v:
            return like
        return zero if s == u else (like + zero) / 2

    a_kin, average_motion = FERMI / 3, 3 * FERMI / 5
    sums = {
        "pairs": (2, strength, (2 * like + 4 * unlike) / two),
        "motion held in the pairs": (2, lambda kinds: 1.0, average_motion),
        "triangles": (3, lambda kinds: 1.0, 8 * w["w_face"] / 4),
        "tetrahedra": (4, lambda kinds: 1.0, 2 * w["w_tet"] / 4),
    }
    out = {"status": "diagnostic, nothing wired", "a_kin_MeV": a_kin}
    for label, contact in (("at d", False), ("at contact", True)):
        rows = {
            name: size0 * (1 - cell(n, rule, X, contact) / cell(n, rule, 0, contact)) / X**2
            for name, (n, rule, size0) in sums.items()
        }
        pairs_only = a_kin + rows["pairs"] + rows["motion held in the pairs"]
        out[label] = {**rows, "coefficient_pairs_only_MeV": pairs_only, "coefficient_MeV": a_kin + sum(rows.values())}
    here, touch = out["at d"], out["at contact"]
    out["sizes_MeV"] = {k: v[2] for k, v in sums.items()}
    out["predictions"] = {
        "L1": 26 < here["coefficient_MeV"] < 34,
        "L2": 19 < here["coefficient_pairs_only_MeV"] < 24,
        "L3": abs(here["coefficient_MeV"] - touch["coefficient_MeV"]) < 3,
    }
    atomic_write_json(OUT, q0_stamped(out))
    print(json.dumps(out, indent=1))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
