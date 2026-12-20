#!/usr/bin/env python3
"""Arm MK (addendum 12): k-mass at the Fermi surface of the nearest-neighbour FCC band, filling 1/4 per species. Exact.

eps(k) = -4t sum_{i<j} cos k_i cos k_j (k in units sqrt2/d); band-bottom mass m_b = hbar^2/(4 t d^2).
Pointwise radial k-mass: m_k(k)/m_b = 8 t |k|^2 / (k . grad eps), k the minimal image about Gamma (|k_i| <= pi).

Exact bound (replaces the earlier sampled grid average): grad_x eps = 4t sin k_x (cos k_y + cos k_z), and for
|x| <= pi, 0 <= x sin x <= x^2, while cos k_y + cos k_z <= 2. Hence k . grad eps <= 8t |k|^2 at every k, so wherever
the k-mass is positive it is at least m_b: m_k/m_b is in [1, oo) pointwise, and so is any average over the Fermi
surface. No grid, no float. (x^2 - x sin x is even, 0 at 0, with derivative x(1 - cos x) + (x - sin x) >= 0 on [0, pi].)
N2 fixes t = b_pair (a reading): m_b/m = hbar^2/(4 b_pair d^2 m), a closed form. No AME.
Usage: k_mass.py
"""
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE.parent / "coulomb_fcc_site_radii"), str(HERE.parents[1])]
import _path_bridge  # noqa: F401, E402
import mpmath as mp  # noqa: E402
import sitesum as S  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from codata_constants import M_N_MEV_VALIDATION, M_P_MEV_VALIDATION  # noqa: E402

set_compute_dps(80)
C = S.constants()
d = mp.mpf(3) / 2 * C["lam"]
m_N = (+M_P_MEV_VALIDATION + +M_N_MEV_VALIDATION) / 2  # only sets N1's hopping; comparison-free unit as in arm K
b_pair = mp.mpf("2.278280187")  # production b_pair (af-layer.json)

mb_over_m_N2 = C["hbar_c"] ** 2 / (4 * b_pair * d ** 2 * m_N)
out = {"bound": "k . grad eps <= 8 t |k|^2 for |k_i| <= pi, so m_k(k) >= m_b wherever m_k(k) > 0",
       "m_k_over_m_b_lower_bound": 1, "N1_m_k_over_m_lower_bound": 1,
       "N2_m_b_over_m": mb_over_m_N2, "N2_m_k_over_m_lower_bound": mb_over_m_N2,
       "corpus_dos_mass_same_filling": "2.437 (docs/audits/2026-12-06-asymmetry-volume-deficit-is-dos-mass.md)",
       "needed_m_star_over_m": "0.90"}
(HERE / "k-mass.json").write_text(json.dumps(out, indent=1, default=lambda v: mp.nstr(v, 10)) + "\n")
print(json.dumps(out, indent=1, default=lambda v: mp.nstr(v, 6)))
