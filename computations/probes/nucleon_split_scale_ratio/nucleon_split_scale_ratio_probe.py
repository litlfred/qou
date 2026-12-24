#!/usr/bin/env python3
"""Ratio of the flavour term to the EM term of m_n - m_p under one energy map.

Lean: QOU/Nuclear/NucleonSplitScaleRatio.lean (flavour_over_em): the ratio is
-2L/(a*Q), independent of the energy map E. Here L = log q0, a = alpha_em(q0)
(Form-B cubic with hab_norm = [2]_q / (8*pi), fixing an earlier (8*pi)^2 typo;
conditional on the unproved CS Gram-ratio identification, bean qou-wkgp), Q = 1/3.
Literature values are comparison points only (papers in library/), printed last.
mpmath at 85 dps, proton pin.
"""
from __future__ import annotations

import sys
from pathlib import Path
from mpmath import mp, mpf, log, pi

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "tools" / "qou-substrate" / "python"))
sys.path.insert(0, str(ROOT / "computations" / "substrate"))
sys.path.insert(0, str(ROOT / "computations"))

from qou_substrate.constants import q_at  # noqa: E402
from tetrahedral_3d_simplicial_binding import solve_form_b_alpha  # noqa: E402

WORK_DPS = 85
with mp.workdps(max(WORK_DPS, mp.dps)):

    q = q_at(WORK_DPS)
    L = log(q)
    h = q - mpf(1) / q
    t0_em = (
        q * ((q**9 - q ** (-9)) / h) * ((q**10 - q ** (-10)) / h)
        + mpf(2) / (mpf(3) * pi)
    )
    hab_norm = ((q**2 - q ** (-2)) / h) / (mpf(8) * pi)
    # The Form-B cubic a^3 - T a^2 - H a + h^2 H = 0 for a = alpha^-1, as a certified cut:
    # the root is algebraic over Q(q, 1/pi), isolated by interval Newton on Arb balls
    # (solve_form_b_alpha; was mp.findroot from T, bean qou-sdx5).
    alpha = solve_form_b_alpha(q)
    alpha_inv = mpf(1) / alpha
    assert abs(alpha_inv - (t0_em + hab_norm * alpha * (mpf(1) - h**2 * alpha))) < mpf(10) ** (-80)
    assert abs(alpha_inv - mpf("137.03599912695091242")) < mpf("1e-16")
    Q = mpf(1) / mpf(3)
    ratio = mpf(2) * L / (alpha * Q)  # |flavour / EM|, any energy map
    from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
    E0 = +_CODATA_M_E / (q * (q - mpf(1)))

    print("log q0               ", mp.nstr(L, 20))
    print("Form-B alpha_em^-1   ", mp.nstr(alpha_inv, 20))
    print("|flavour/EM| (model) ", mp.nstr(ratio, 15))
    print("E0 map: flavour      ", mp.nstr(mpf(2) * E0 * L, 12), "MeV")
    print("E0 map: EM           ", mp.nstr(-E0 * alpha * Q, 12), "MeV")
    print()
    print("comparison only (n - p convention, MeV):")
    for name, qcd, qed in [
        ("BMW 2015 (1406.4088)", "2.52", "-1.00"),
        ("Gasser-Leutwyler-Rusetsky 2020 (2008.05806)", "1.87", "-0.58"),
        ("Walker-Loud-Carlson-Miller 2012 (1210.7777)", "2.53", "-1.30"),
    ]:
        qcd_v, qed_v = mpf(qcd), mpf(qed)
        lit = -qcd_v / qed_v
        E_em = -qed_v / (alpha * Q)  # map that gives EM its literature size
        print(
            f"  {name}: |QCD/QED| = {mp.nstr(lit, 4)}; model/lit = {mp.nstr(ratio / lit, 4)};"
            f" E for EM = {mp.nstr(E_em, 6)} MeV -> flavour = {mp.nstr(-qed_v * ratio, 6)} MeV;"
            f" E for QCD = {mp.nstr(qcd_v / (mpf(2) * L), 6)} MeV -> EM = {mp.nstr(-qcd_v / ratio, 6)} MeV"
        )
