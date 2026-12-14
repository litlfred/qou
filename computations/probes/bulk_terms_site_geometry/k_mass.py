#!/usr/bin/env python3
"""Arm MK (addendum 12): k-mass at the Fermi surface of the nearest-neighbour FCC band, filling 1/4 per species.

eps(k) = -4t sum_{i<j} cos k_i cos k_j (k in units sqrt2/d); band-bottom mass m_b = hbar^2/(4 t d^2).
m_k/m_b = < 8 t k^2 / (k . grad eps) > over the Fermi shell (k = minimal image about Gamma; the cube [-pi, pi)^3 holds
two Brillouin zones, k ~ k + (pi, pi, pi)). The grid average is a sampled estimate (numpy float64, reported to 4
figures; a grid-convergence pair is recorded). Constants in mpmath. No AME.
Usage: k_mass.py
"""
import json
import sys
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "coulomb_fcc_site_radii"))
import mpmath as mp  # noqa: E402
import sitesum as S  # noqa: E402

mp.mp.dps = 30
C = S.constants()
d = mp.mpf(3) / 2 * C["lam"]
m_N = (mp.mpf("938.272088") + mp.mpf("939.565420")) / 2  # only sets N1's hopping; comparison-free unit as in arm K
b_pair = mp.mpf("2.278280187")  # production b_pair (af-layer.json)


def ratio(n, shell=0.01):
    g = (np.arange(n) + 0.5) / n * 2 * np.pi - np.pi
    kx, ky, kz = np.meshgrid(g, g, g, indexing="ij")
    k = np.stack([kx, ky, kz]).reshape(3, -1)
    for G in [np.array(s) * np.pi for s in [(a, b, c) for a in (1, -1) for b in (1, -1) for c in (1, -1)]]:
        alt = k - G[:, None]
        better = (alt ** 2).sum(0) < (k ** 2).sum(0)
        k[:, better] = alt[:, better]
    c, s_ = np.cos(k), np.sin(k)
    eps = -4 * (c[0] * c[1] + c[0] * c[2] + c[1] * c[2])  # t = 1
    grad = np.stack([4 * s_[0] * (c[1] + c[2]), 4 * s_[1] * (c[0] + c[2]), 4 * s_[2] * (c[0] + c[1])])
    eF = np.quantile(eps, 0.25)
    band = np.abs(eps - eF) < shell * 16  # bandwidth 16 t
    k2 = (k[:, band] ** 2).sum(0)
    kg = (k[:, band] * grad[:, band]).sum(0)
    return float(np.mean(8 * k2 / kg)), float(eF), float(np.mean(np.sqrt(k2))), int(band.sum())


r1 = ratio(96)
r2 = ratio(160)
mb_over_m_N2 = C["hbar_c"] ** 2 / (4 * b_pair * d ** 2 * m_N)
out = {"m_k_over_m_b": r2[0], "m_k_over_m_b_grid96": r1[0], "eF_over_t": r2[1], "mean_kF_units_sqrt2_over_d": r2[2],
       "shell_states": r2[3], "N1_m_k_over_m": r2[0], "N2_m_b_over_m": mb_over_m_N2, "N2_m_k_over_m": mb_over_m_N2 * r2[0],
       "needed_m_star_over_m": 0.90}
(HERE / "k-mass.json").write_text(json.dumps(out, indent=1, default=lambda x: mp.nstr(x, 10)) + "\n")
print(json.dumps(out, indent=1, default=lambda x: mp.nstr(x, 6)))
