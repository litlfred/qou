#!/usr/bin/env python3
"""Mean-field energy of nucleons on FCC sites with isospin-symmetric bonds (bean qou-o16c).

Diagnostic only; see PREREGISTRATION.md. Double precision.

Usage: python3 probe.py [grid size, default 48]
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
from codata_constants import M_P_MEV_VALIDATION, M_PI_PM_MEV_VALIDATION  # noqa: E402
from coulomb_energy import HBAR_C_MEV_FM  # noqa: E402
from qou_substrate.witness import atomic_write_json, q0_stamped  # noqa: E402
from qou_substrate.precision import f64_repr_strings  # noqa: E402  float64 by construction: shortest round-trip strings

OUT = HERE / "kinetic-in-canted-state.witness.json"
WEIGHTS = REPO / "computations/probes/isospin_symmetric_symmetry_term/isospin-symmetric-symmetry-term.witness.json"
HOP = float(M_PI_PM_MEV_VALIDATION) ** 2 / (9 * float(M_P_MEV_VALIDATION))  # hbar^2/(4 m d^2), d = 3/2 pion lengths
X = 0.2


def bands(n: int) -> tuple[np.ndarray, np.ndarray]:
    """Band energy at k and at k + Q over the whole zone, with Q = (0, 0, 2 pi/a) alternating the layers."""
    g = 2 * np.pi * (np.arange(n) + 0.5) / n
    p, q, r = g[:, None, None], g[None, :, None], g[None, None, :]
    # phases along the neighbours (0,1,1), (1,0,1), (1,1,0); the other three are differences of these
    inside = np.cos(r) + np.cos(p - q)
    across = np.cos(p) + np.cos(q) + np.cos(p - r) + np.cos(q - r)
    inside, across = np.broadcast_arrays(inside, across)
    return -2 * HOP * (inside + across).ravel(), -2 * HOP * (inside - across).ravel()


def fill(e1: np.ndarray, e2: np.ndarray, hz: float, hs: float) -> tuple[float, float, float]:
    """Kinetic energy, uniform and alternating isospin per nucleon for one nucleon per site."""
    mean, half = (e1 + e2) / 2, (e1 - e2) / 2 - hz
    root = np.hypot(half, hs) + 1e-300
    cz, cs = half / root, hs / root
    levels = np.concatenate([mean - root, mean + root])
    kinetic = np.concatenate([mean - (e1 - e2) / 2 * cz, mean + (e1 - e2) / 2 * cz])
    # half as many levels as sites are filled, for each of the two spins
    m = len(e1) // 2
    idx = np.argpartition(levels, m)[:m]
    w = 2 / len(e1)
    return (
        w * float(kinetic[idx].sum()),
        w * float(np.concatenate([-cz, cz])[idx].sum()),
        w * float(np.concatenate([cs, -cs])[idx].sum()),
    )


def at_x(e1: np.ndarray, e2: np.ndarray, x: float, hs: float) -> tuple[float, float]:
    """Kinetic energy and alternating isospin at uniform isospin `x`."""
    if x == 0:
        k, _, s = fill(e1, e2, 0.0, hs)
        return k, s
    lo, hi = 0.0, 40 * HOP + 4 * hs
    for _ in range(40):
        mid = (lo + hi) / 2
        lo, hi = (mid, hi) if fill(e1, e2, mid, hs)[1] < x else (lo, mid)
    k, _, s = fill(e1, e2, hi, hs)
    return k, s


def saturated(n: int, x: float) -> float:
    """Kinetic energy when every site has one direction: hops across layers carry the factor `x`."""
    e1, e2 = bands(n)
    e = np.sort((e1 + e2) / 2 + x * (e1 - e2) / 2)
    return float(2 * e[: len(e) // 2].mean() / 2)


def main() -> int:
    n = int(sys.argv[1]) if len(sys.argv) > 1 else 48
    src = json.loads(WEIGHTS.read_text())
    w, q = {k: float(v) for k, v in src["weights_MeV"].items()}, float(src["q0"])
    c1 = (w["b_pair"] - w["b_like"]) / (2 * (q + 1 / q)) + w["w_face"] / 4
    c2 = w["w_tet"] / 4

    def bonds(x: float, s: float) -> float:
        """Isospin-dependent bond energy per nucleon (binding), two sites each way on a tetrahedron."""
        like, unlike = 1 - (x * x + s * s), 1 - (x * x - s * s)
        return 2 * (c1 * (2 * like + 4 * unlike) / 2 + 3 * c2 * (like**2 + 2 * unlike**2) / 24)

    def pull(x: float, s: float) -> float:
        """Derivative of `bonds` in `s`: the alternating field that the bonds themselves exert."""
        like, unlike = 1 - (x * x + s * s), 1 - (x * x - s * s)
        return 2 * (2 * c1 * s + c2 * s * (2 * unlike - like) / 2)

    e1, e2 = bands(n)

    def settle(x: float, s: float) -> tuple:
        """Follow the field exerted by the bonds until it reproduces itself, starting from `s`."""
        for _ in range(200):
            field = pull(x, s)
            k, new = at_x(e1, e2, x, field)
            if abs(new - s) < 1e-7:
                break
            s = new
        return field, new, k, bonds(x, new), k - bonds(x, new)

    curves = {}
    for x in (0.0, X):
        k, s = at_x(e1, e2, x, 0.0)
        full = float(np.sqrt(1 - x * x))
        curves[str(x)] = [(0.0, s, k, bonds(x, s), k - bonds(x, s))] + [settle(x, r * full) for r in (1.0, 0.5, 0.1)]
    res: dict[str, dict] = {}
    k0, kx = saturated(n, 0.0), saturated(n, X)
    s0, sx = 1.0, float(np.sqrt(1 - X * X))
    states = {
        "U": (curves["0.0"][0], curves[str(X)][0]),
        "S": ((None, s0, k0, bonds(0, s0), k0 - bonds(0, s0)), (None, sx, kx, bonds(X, sx), kx - bonds(X, sx))),
        "M": tuple(min(curves[c], key=lambda r: r[4]) for c in ("0.0", str(X))),
    }
    for name, (a, b) in states.items():
        res[name] = {
            "alternating_isospin": [a[1], b[1]],
            "kinetic_MeV": [a[2], b[2]],
            "bond_MeV": [a[3], b[3]],
            "energy_at_x0_MeV": a[4],
            "coefficient_kinetic_MeV": (b[2] - a[2]) / X**2,
            "coefficient_bond_MeV": (a[3] - b[3]) / X**2,
            "coefficient_total_MeV": (b[4] - a[4]) / X**2,
        }
    out = {
        "status": "diagnostic, nothing wired",
        "grid": n,
        "hop_MeV": HOP,
        "c1_MeV": c1,
        "c2_MeV": c2,
        "states": res,
        "solutions_field_alternating_kinetic_bond_total": curves,
        "predictions": {
            "K1": res["S"]["coefficient_kinetic_MeV"] < 0,
            "K2": res["M"]["alternating_isospin"][0] < 0.9,
            "K3": res["M"]["coefficient_total_MeV"] < 23.1,
        },
    }
    if n == 48:
        atomic_write_json(OUT, q0_stamped(f64_repr_strings(json.loads(json.dumps(out, default=float)))))
    print(json.dumps({k: v for k, v in out.items() if not k.startswith("solutions")}, indent=1))
    for x, rows in curves.items():
        print("x =", x, "(field, alternating, kinetic, bond, total), from none, full, half, a tenth")
        for r in rows:
            print([round(v, 4) for v in r])
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
