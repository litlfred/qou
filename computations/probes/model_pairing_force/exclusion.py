#!/usr/bin/env python3
"""Zero-temperature gap of the model's cell attraction on FCC sites (bean qou-r6r0).

Diagnostic only; see PREREGISTRATION-3-exclusion.md. Double precision.

Usage: python3 exclusion.py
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
from qou_substrate.witness import atomic_write_json, q0_stamped  # noqa: E402
from qou_substrate.precision import f64_repr_strings  # noqa: E402  float64 by construction: shortest round-trip strings

OUT = HERE / "pairing-exclusion.witness.json"
FORCE = HERE / "model-pairing-force.witness.json"
HOP = float(M_PI_PM_MEV_VALIDATION) ** 2 / (9 * float(M_P_MEV_VALIDATION))
FILLING = 0.25
SMALL = 0.01


def lattice(n: int) -> tuple[np.ndarray, dict[str, list[np.ndarray]]]:
    """Band energy and the pair functions of each symmetry over the whole zone."""
    g = 2 * np.pi * (np.arange(n) + 0.5) / n
    p, q, r = (v.ravel() for v in np.broadcast_arrays(g[:, None, None], g[None, :, None], g[None, None, :]))
    # p, q, r are the phases along (0,1,1), (1,0,1), (1,1,0); half phases along the axes follow
    yz, xz, xy = (np.cos(p), np.cos(q - r)), (np.cos(q), np.cos(p - r)), (np.cos(r), np.cos(p - q))
    ax, ay, az = np.cos(q + r - p), np.cos(p + r - q), np.cos(p + q - r)
    syz, sxz, sxy = sum(yz), sum(xz), sum(xy)
    band = -2 * HOP * (syz + sxz + sxy)
    near = {
        "A1g": (syz + sxz + sxy) / np.sqrt(6),
        "Eg": (syz + sxz - 2 * sxy) / np.sqrt(12),
        "T2g": (xy[0] - xy[1]) / np.sqrt(2),
    }
    far = {"A1g": (ax + ay + az) / np.sqrt(3), "Eg": (ax + ay - 2 * az) / np.sqrt(6), "T2g": None}
    return band, {k: [near[k]] + ([far[k]] if far[k] is not None else []) for k in near}


def gap(
    band: np.ndarray, funcs: list[np.ndarray], v: list[float], exclude: bool, filling: float = FILLING
) -> tuple[float, list[float]]:
    """Solve d_i = 2 v_i <f_i D / 2E> with D = c + sum d_i f_i; c makes <D / 2E> vanish when `exclude`."""
    order = np.sort(band)
    mu = order[int(filling * len(band))]
    F = np.array(funcs)
    c, d = 0.0, np.array([5.0 if i == 0 else 0.0 for i in range(len(funcs))])
    width = (order[-1] - order[0]) / len(band) ** (1 / 3) / 8
    for _ in range(3000):
        D = c + d @ F
        E = np.sqrt((band - mu) ** 2 + D**2) + 1e-12
        filled = float(np.mean((1 - (band - mu) / E) / 2))
        w = 1 / (2 * E)
        new = 2 * np.array(v) * np.array([np.mean(f * D * w) for f in F])
        c_new = -float(np.mean((new @ F) * w) / np.mean(w)) if exclude else 0.0
        step = max(abs(new - d).max(), abs(c_new - c))
        d, c = new, c_new
        mu += (filling - filled) * 4 * HOP
        if step < 1e-7 and abs(filling - filled) < 1e-7:
            break
    near_fermi = np.abs(band - mu) < width
    return float(np.abs(c + d @ F)[near_fermi].max()), [c, *map(float, d)]


def main() -> int:
    x = {k: float(v) for k, v in json.loads(FORCE.read_text())["inputs"].items()}
    v = [x["neighbour_all_cells_MeV"], x["second_neighbour_MeV"]]
    grids: dict[str, dict] = {}
    for n in (48, 64):
        band, funcs = lattice(n)
        rows = {}
        for name in ("A1g0", "A1g", "Eg", "T2g"):
            fs = funcs[name[:3]] if name.startswith("A1g") else funcs[name]
            g, coef = gap(band, fs, v[: len(fs)], exclude=name == "A1g")
            rows[name] = {"largest_gap_MeV": g, "coefficients_MeV": coef, "zero": g < SMALL}
        grids[str(n)] = rows
    g = {k: r["largest_gap_MeV"] for k, r in grids["64"].items()}
    out = {
        "status": "diagnostic, nothing wired",
        "hop_MeV": HOP,
        "attraction_MeV": v,
        "grids": grids,
        "predictions": {
            "P6": g["A1g"] < g["A1g0"] / 2,
            "P7": max(g["A1g"], g["Eg"], g["T2g"]) < x["production_MeV"],
        },
    }
    atomic_write_json(OUT, q0_stamped(f64_repr_strings(json.loads(json.dumps(out, default=float)))))
    print(json.dumps(out, indent=1))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
