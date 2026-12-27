#!/usr/bin/env python3
"""Symmetry coefficient of uniform matter with the model's bond law (bean qou-o16c).

Diagnostic only; see PREREGISTRATION-2-medium.md. Lengths are in units of the spacing d.

Usage: python3 medium.py
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
sys.path[:0] = [str(REPO / "computations")]

import _path_bridge  # noqa: E402, F401
import numpy as np  # noqa: E402
from flint import acb, arb  # noqa: E402
from qou_substrate.witness import atomic_write_json, q0_stamped  # noqa: E402

OUT = HERE / "bond-motion-medium.witness.json"
BULK = json.loads((HERE.parent / "finer_spacing/finer-spacing.witness.json").read_text())
FERMI = json.loads((HERE / "bond-motion-share.witness.json").read_text())["fermi_MeV"]
DENSITY = np.sqrt(2)  # nucleons per d^3
KF = float(np.cbrt(3 * np.pi**2 / np.sqrt(2)))
DECAY = 3  # 2 d / lam, with lam = 2d/3
X = 0.05
SPECIES = [(spin, iso) for spin in (0, 1) for iso in (0, 1)]


def overlap(ki: float, kj: float) -> float:
    """Exchange over direct part of the bond law for two fillings, as a certified enclosure."""

    def slope(y: acb) -> acb:
        return 3 * (y.sin() - y * y.cos()) / y**3

    def law(r: acb, _analytic: bool) -> acb:
        return r * r * (-DECAY * r).exp() * slope(ki * r) * slope(kj * r)

    start, end = arb(2) ** -30, arb(30)
    value = acb.integral(law, start, end).real
    value += arb(0, start**3)  # |integrand| <= r^2 on [0, start]
    value += arb(0, 1000 * (-DECAY * end).exp())  # and on the tail r^2 e^(-DECAY r)
    return float(value * DECAY**3 / 2)


def channel_sums(x: float, arm: str, free: bool = True) -> np.ndarray:
    """Weight of the isospin 1 and isospin 0 strengths in the attraction per nucleon."""
    share = {0: (1 + x) / 4, 1: (1 - x) / 4}
    k = {iso: KF * np.cbrt(4 * share[iso]) if free else KF for iso in share}
    ratio = {(i, j): overlap(k[i], k[j]) for i, j in ((0, 0), (0, 1), (1, 1))}
    odd = 1.0 if arm == "M2" else 0.0
    out = np.zeros(2)
    for si, ti in SPECIES:
        for sj, tj in SPECIES:
            r = ratio[tuple(sorted((ti, tj)))]
            even, uneven = (1 + r) / 2, odd * (1 - r) / 2
            if ti == tj:  # isospin 1; same spin has no even part
                part = (2 * uneven, 0.0) if si == sj else (even + uneven, 0.0)
            elif si == sj:  # spin 1: even is isospin 0, odd is isospin 1
                part = (uneven, even)
            else:
                part = ((even + uneven) / 2, (even + uneven) / 2)
            out += share[ti] * share[tj] * np.array(part) / 2
    return DENSITY * out


def main() -> int:
    net = BULK["all_bonds_MeV"]
    bonds = BULK["spacings"]["1"]["coefficient_bonds_MeV"]
    a_kin = FERMI / 3
    attraction = net + 3 * FERMI / 5
    arms = {}
    for arm in ("M1", "M2"):
        start = channel_sums(0, arm)
        held = (channel_sums(X, arm, free=False) - start) / X**2
        moved = (channel_sums(X, arm) - start) / X**2
        strength = np.linalg.solve(np.array([start, -held]), np.array([attraction, bonds]))
        arms[arm] = {
            "strength_isospin1_over_isospin0": float(strength[0] / strength[1]),
            "bond_part_fillings_held_MeV": float(-held @ strength),
            "bond_part_fillings_free_MeV": float(-moved @ strength),
            "coefficient_MeV": float(a_kin - moved @ strength),
        }
    base = a_kin + bonds
    c1, c2 = (arms[a]["coefficient_MeV"] for a in ("M1", "M2"))
    out = {
        "status": "diagnostic, nothing wired",
        "exchange_over_direct": overlap(KF, KF),
        "fillings_held_MeV": base,
        "production_MeV": 2 * a_kin,
        "arms": arms,
        "predictions": {
            "H1": min(c1, c2) > base,
            "H2": abs(c1 - base) < abs(c2 - base),
            "H3": max(c1, c2) >= 2 * a_kin,
        },
    }
    atomic_write_json(OUT, q0_stamped(out))
    print(json.dumps(out, indent=1))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
