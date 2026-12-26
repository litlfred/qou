#!/usr/bin/env python3
"""Nucleons on more sites than nucleons at fixed density (beans qou-o16c, qou-r6r0).

Diagnostic only; see PREREGISTRATION.md. Double precision.

Usage: python3 probe.py
"""
from __future__ import annotations

import json
import sys
from fractions import Fraction
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
sys.path[:0] = [str(REPO / "computations"), str(HERE.parent / "model_pairing_force")]

import _path_bridge  # noqa: E402, F401
import numpy as np  # noqa: E402
from exclusion import HOP, SMALL, gap, lattice  # noqa: E402
from qou_substrate.witness import atomic_write_json, q0_stamped  # noqa: E402
from qou_substrate.precision import f64_repr_strings  # noqa: E402  float64 by construction: shortest round-trip strings

OUT = HERE / "finer-spacing.witness.json"
WEIGHTS = REPO / "computations/probes/isospin_symmetric_symmetry_term/isospin-symmetric-symmetry-term.witness.json"
FORCE = HERE.parent / "model_pairing_force/model-pairing-force.witness.json"
MODE = float(Fraction(3, 2))
SPACINGS = {"1": 1.0, "sqrt 2": float(np.sqrt(2)), "3/2 (mode)": MODE, "2": 2.0, "3": 3.0}
COST = {"T=0": 319.0, "T=1": 410.0}  # MeV, 2026-12-23-hop-size-and-on-site-cost.md
X = 0.2


def main() -> int:
    n = 96
    band, _ = lattice(n)
    band = np.sort(band + 12 * HOP)  # a nucleon at rest has energy 0
    running = np.cumsum(band) / len(band)
    watson = 12 * HOP * float(np.mean(1 / band))

    def motion(per_site: float) -> float:
        """Energy per site of one kind of nucleon with `per_site` of them on each site."""
        return float(np.interp(per_site * len(band), np.arange(1, len(band) + 1), running))

    src = json.loads(WEIGHTS.read_text())
    w, q = {k: float(v) for k, v in src["weights_MeV"].items()}, float(src["q0"])
    two = q + 1 / q
    rho2, b = w["w_tet"], w["b_pair"]
    w_oct = rho2**2 / b
    eta = two**2 / ((q**2 + 1 + q**-2) ** 2 * (q**3 + q + 1 / q + q**-3))
    volume = (2 * w["b_like"] + 4 * b) / two + (8 * w["w_face"] + 2 * w["w_tet"] + 6 * eta * w["w_tet"] + w_oct) / 4
    average = ((b - w["b_like"]) / (2 * two) + w["w_face"] / 4) * 6 + 3 * w["w_tet"] / 8  # MeV, coefficient at one per site

    rows = {}
    for name, lam in SPACINGS.items():
        nu, scale = lam**3, lam**2

        def kinetic(x: float) -> float:
            return nu * scale * sum(2 * motion((1 + s * x) / (4 * nu)) for s in (1, -1))

        def sharing(x: float) -> float:
            """First order in the full two-body scattering: like pairs, then unlike pairs by isospin."""
            t = {k: u / (1 + u * watson / (24 * HOP * scale)) for k, u in COST.items()}
            up, down = (1 + x) / (4 * nu), (1 - x) / (4 * nu)
            return nu * (t["T=1"] * (up**2 + down**2 + up * down) + 3 * t["T=0"] * up * down)

        rows[name] = {
            "sites_per_nucleon": nu,
            "motion_MeV": kinetic(0),
            "motion_minus_all_bonds_MeV": kinetic(0) - volume,
            "sharing_MeV": sharing(0),
            "coefficient_motion_MeV": (kinetic(X) - kinetic(0)) / X**2,
            "coefficient_sharing_MeV": (sharing(X) - sharing(0)) / X**2,
            "coefficient_bonds_MeV": average / nu,
        }
        rows[name]["coefficient_total_MeV"] = sum(v for k, v in rows[name].items() if k.startswith("coefficient"))

    nu = MODE**3
    near = w["b_like"] / two + w["w_face"] / (2 * nu) + w["w_tet"] / (8 * nu**2) + w_oct / (2 * nu**4)
    far = w_oct / (4 * nu**4)
    raw, funcs = lattice(64)
    gaps = {}
    for sym in ("A1g", "Eg", "T2g"):
        fs = funcs[sym]
        gaps[sym] = gap(raw * MODE**2, fs, [near, far][: len(fs)], exclude=sym == "A1g", filling=1 / (4 * nu))[0]
    out = {
        "status": "diagnostic, nothing wired",
        "hop_at_d_MeV": HOP,
        "watson": watson,
        "all_bonds_MeV": volume,
        "spacings": rows,
        "attraction_at_mode_MeV": [near, far],
        "gaps_at_mode_MeV": gaps,
        "packed_radius_fm_if_bonds_join_nearest_sites": float(json.loads(FORCE.read_text())["inputs"]["r0_fm"]) / MODE,
        "predictions": {
            "F1": all(r["motion_minus_all_bonds_MeV"] > 0 for r in rows.values()),
            "F2": rows["3/2 (mode)"]["coefficient_total_MeV"] < 23.1,
            "F3": max(gaps.values()) < SMALL,
        },
    }
    atomic_write_json(OUT, q0_stamped(f64_repr_strings(json.loads(json.dumps(out, default=float)))))
    print(json.dumps(out, indent=1))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
