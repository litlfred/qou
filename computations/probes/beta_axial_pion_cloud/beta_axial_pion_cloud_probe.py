#!/usr/bin/env python3
"""Pion-cloud part of the photon correction to g_A (pre-registered; nothing is scored).

Pre-registration: PREREGISTRATION.md beside this file.
Formulas: Cirigliano et al., PRL 129 (2022) 121801, equations 7, 8, 13 and 27.
Numbers are mpmath at 60 digits.  Run from the repository root:
    python3 computations/probes/beta_axial_pion_cloud/beta_axial_pion_cloud_probe.py
"""
from __future__ import annotations

import json
from pathlib import Path

import mpmath as mp

ROOT = Path(__file__).resolve().parents[3]
BOX = ROOT / "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json"

with mp.workdps(60):
    M = mp.mpf

    def find(node, key):
        """First value stored under `key` in a nested witness."""
        if isinstance(node, dict):
            if key in node:
                return node[key]
            node = list(node.values())
        if isinstance(node, list):
            for v in node:
                hit = find(v, key)
                if hit is not None:
                    return hit
        return None

    def lo_term(z_pi, g_a, m_pi, mu):
        """Equation 7 with the unknown counterterm set to zero."""
        return z_pi * ((1 + 3 * g_a**2) / 2 * (mp.log(mu**2 / m_pi**2) - 1) - g_a**2)

    def bracket(g_a, m_n, gap):
        """Bracket of equation 8 with Delta-resonance c4 - c3 = 3 g_A^2 / (4 gap)."""
        return 3 * g_a**2 / (4 * gap) + 3 / (8 * m_n) + 9 * g_a**2 / (16 * m_n)

    box = json.loads(BOX.read_text())
    a2pi = M(find(box, "alpha_over_2pi"))
    alpha = 2 * mp.pi * a2pi
    arms = {"5/3 axial coupling": M(find(box, "g_A_sym3_zero")),
            "shared-G axial coupling": M(find(box, "g_A_shared_g_qcg"))}

    m_p, m_pi = M("938.27208943"), M("139.57039")   # calibration masses, MeV
    m_delta = M("1230.893")                         # ACCURACY.md, decuplet row (prediction)
    gap = m_delta - m_p
    dm2 = {"measured (comparison only)": m_pi**2 - M("134.9768")**2,
           "typed crossing": M("0.0106929") * m_pi**2,
           # Added after the first run (see the audit): Das et al. 1967 with F_rho^2 = 2 F^2, so
           # m_a^2 = 2 m_rho^2, and the corpus vector scale m_rho^2 = (2/3) m_p^2.
           "sum rule, added later": alpha / mp.pi * mp.log(2) * m_p**2}
    sum_rule = 3 * alpha / (4 * mp.pi) * (2 * m_p**2 / 3) * 2 * mp.log(2)
    assert abs(sum_rule - dm2["sum rule, added later"]) < M(10) ** -45

    # G1: published inputs reproduce the published range of equation 7.  The paper does not
    # state its m_pi; the isospin average reproduces both ends, the charged mass gives 2.36 and 5.64.
    m_pi_avg = (2 * m_pi + M("134.9768")) / 3
    g1 = [lo_term(M("0.81"), M("1.27"), m_pi_avg, M(mu)) for mu in ("500", "1000")]
    assert [mp.nstr(x, 2) for x in g1] == ["2.4", "5.7"], g1

    out = {"G1_published_range": [mp.nstr(x, 6) for x in g1], "m_Delta_minus_m_p_MeV": mp.nstr(gap, 10),
           "pion_mass_squared_difference_MeV2": {k: mp.nstr(v, 10) for k, v in dm2.items()}, "arms": {}}
    for arm, g_a in arms.items():
        f_pi = m_p * g_a / (4 * mp.pi)
        row = {"g_A": mp.nstr(g_a, 12), "F_pi_MeV": mp.nstr(f_pi, 8),
               "c4_minus_c3_per_GeV": mp.nstr(3000 * g_a**2 / (4 * gap), 6)}
        for name, d in dm2.items():
            z_pi = d / (8 * mp.pi * alpha * f_pi**2)
            nlo = a2pi * z_pi * 4 * mp.pi * m_pi * bracket(g_a, m_p, gap)
            # G2: the same number with no fine-structure constant and no F_pi
            free = 4 * mp.pi * m_pi * d / m_p**2 * (3 / (4 * gap) + 9 / (16 * m_p) + 3 / (8 * m_p * g_a**2))
            assert abs(nlo - free) < M(10) ** -50
            lam2 = (g_a * (1 + nlo)) ** 2
            row[name] = {
                "Z_pi": mp.nstr(z_pi, 8), "next_to_leading_pct": mp.nstr(100 * nlo, 8),
                "leading_log_range_pct": [mp.nstr(100 * a2pi * lo_term(z_pi, g_a, m_pi, M(mu)), 6) for mu in ("500", "1000")],
                "lifetime_change_pct": mp.nstr(100 * ((1 + 3 * g_a**2) / (1 + 3 * lam2) - 1), 6)}
        out["arms"][arm] = row

    if __name__ == "__main__":
        s = json.dumps(out, indent=1, ensure_ascii=False)
        print(s)
        Path(__file__).with_suffix(".out.json").write_text(s + "\n")
