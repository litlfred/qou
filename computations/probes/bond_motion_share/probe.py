#!/usr/bin/env python3
"""How the motion energy of a pair bond grows with its strength (bean qou-o16c).

Diagnostic only; see PREREGISTRATION.md.

Usage: python3 probe.py
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
sys.path[:0] = [str(REPO / "computations"), str(HERE.parent / "model_pairing_force")]

import _path_bridge  # noqa: E402, F401
from exclusion import HOP  # noqa: E402
from mpmath import mp, mpf  # noqa: E402
from qou_substrate.witness import atomic_write_json, q0_stamped  # noqa: E402

OUT = HERE / "bond-motion-share.witness.json"
WEIGHTS = REPO / "computations/probes/isospin_symmetric_symmetry_term/isospin-symmetric-symmetry-term.witness.json"
SPACING = HERE.parent / "finer_spacing/finer-spacing.witness.json"
TREND = ("0.05", "0.1", "0.2", "0.3", "0.5", "1", "2", "5", "10", "20")


def motion(nu: mpf) -> mpf:
    """Motion energy of the bound pair in units hbar^2/(m lam^2); its net energy is nu^2 there."""
    zero = mp.besseljzero(nu, 1)
    slope = 2 * zero * mp.quad(lambda t: mp.besselk(0, 2 * zero * mp.sinh(t)) * mp.exp(-2 * nu * t), [0, 1, 4])
    return nu * zero / slope - nu**2


def growth(nu: mpf) -> mpf:
    """s = d ln(motion) / d ln(net energy)."""
    return nu * mp.diff(motion, nu) / (2 * motion(nu))


def main() -> int:
    src = json.loads(WEIGHTS.read_text())
    w, q = src["weights_MeV"], mpf(src["q0"])
    bulk = json.loads(SPACING.read_text())
    net = mpf(bulk["all_bonds_MeV"])
    bonds = mpf(bulk["spacings"]["1"]["coefficient_bonds_MeV"])
    unit = 9 * mpf(HOP)  # hbar^2/(m lam^2) with lam = 2d/3 and HOP = hbar^2/(4 m d^2)
    fermi = unit * 4 / 9 * (3 * mp.pi**2 / mp.sqrt(2)) ** mpf("2/3") / 2  # k_F d = (3 pi^2/sqrt 2)^(1/3)
    a_kin, average_motion = fermi / 3, 3 * fermi / 5

    def coefficient(s: mpf) -> mpf:
        return a_kin + bonds + s * bonds / net * average_motion

    like, unlike = mpf(w["b_like"]), mpf(w["b_pair"])
    pairs = {"like": like, "unlike": unlike, "isospin 0": (4 * unlike - like) / 3}
    rows = {}
    for scale_name, scale in (("weight", mpf(1)), ("weight/[2]", q + 1 / q)):
        for name, energy in pairs.items():
            nu = mp.sqrt(energy / scale / unit)
            s = growth(nu)
            rows[f"{name}, {scale_name}"] = {
                "net_MeV": float(energy / scale),
                "nu": float(nu),
                "motion_MeV": float(motion(nu) * unit),
                "s": float(s),
                "coefficient_MeV": float(coefficient(s)),
            }
    six = min(6 * r["motion_MeV"] for r in rows.values())
    production = 2 * a_kin
    out = {
        "status": "diagnostic, nothing wired",
        "fermi_MeV": float(fermi),
        "coefficient_equal_share_MeV": float(coefficient(0)),
        "coefficient_proportional_MeV": float(coefficient(1)),
        "production_MeV": float(production),
        "s_of_production": float((production - coefficient(0)) / (coefficient(1) - coefficient(0))),
        "pairs": rows,
        "trend": {v: float(growth(mpf(v))) for v in TREND},
        "least_motion_of_six_pairs_MeV": six,
        "average_motion_MeV": float(average_motion),
        "predictions": {
            "G1": all(1 / 2 < r["s"] < 2 / 3 for r in rows.values()),
            "G2": all(r["coefficient_MeV"] < production for r in rows.values()),
            "G3": six > average_motion,
        },
    }
    atomic_write_json(OUT, q0_stamped(out))
    print(json.dumps(out, indent=1))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
