#!/usr/bin/env python3
"""Magnetic-moment definition test (pre-registered in PREREGISTRATION.md).

Constituent one-body moment M = sum_i e_i sigma_z^(i), e_i = 1/6 + tau_3^(i)/2,
on the spin-up nucleon. With S = <sum sigma_z> = 1 and G = <sum sigma_z tau_3>:
    mu_p = 1/6 + G/2,  mu_n = 1/6 - G/2,  r(G) = mu_p/mu_n = (1 + 3G)/(1 - 3G).
The axial row uses the same G: g_A = G * [3]_q / [2]_q^2.

All arithmetic in mpmath (50 dps). Measured values enter only at the comparison.
"""
from mpmath import mp, mpf
import sys as _sys
from pathlib import Path as _Path
_sys.path.insert(0, str(_Path(__file__).resolve().parents[2]))  # computations/
import _path_bridge  # noqa: E402, F401
from q_parameter import Q_MP  # noqa: E402
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table (qou-rlqb)

with mp.workdps(max(50, mp.dps)):

    Q0 = +Q_MP  # proton pin (package constant, rounded to mp.dps)


    def qint(n, q):
        """Symmetric q-integer [n]_q = (q^n - q^-n)/(q - q^-1)."""
        return (q**n - q**-n) / (q - 1 / q)


    def ratio(G):
        return (1 + 3 * G) / (1 - 3 * G)


    def G_from_ratio(r):
        # (1 + 3G) = r (1 - 3G)  =>  G = (r - 1) / (3 (r + 1))
        return (r - 1) / (3 * (r + 1))


    # --- comparison values (measured; comparison boundary only) ---
    MU_P = mpf(_codata_value("proton mag. mom. to nuclear magneton ratio"))   # CODATA 2022, nuclear magnetons
    MU_N = mpf(_codata_value("neutron mag. mom. to nuclear magneton ratio"))     # CODATA 2022
    R_EXP = MU_P / MU_N
    GA_EXP = mpf("1.2754")        # PDG 2024

    dep = qint(3, Q0) / qint(2, Q0) ** 2           # depletion [3]/[2]^2
    G_classical = mpf(5) / 3
    G_qcg = 3 - 4 / qint(3, Q0)                     # #10904 / #10937 spin-up value

    G_mu = G_from_ratio(R_EXP)
    G_A = GA_EXP / dep


    def pct(x, ref):
        return 100 * (x - ref) / abs(ref)


    rows = []
    print(f"q0 = {mp.nstr(Q0, 17)},  [3]/[2]^2 = {mp.nstr(dep, 12)}")
    print(f"measured mu_p/mu_n = {mp.nstr(R_EXP, 12)},  g_A = {GA_EXP}")
    print()
    print("G required by each row (prediction 1, 2):")
    print(f"  G_mu (from mu_p/mu_n) = {mp.nstr(G_mu, 12)}")
    print(f"  G_A  (from g_A)       = {mp.nstr(G_A, 12)}")
    gap = 100 * (G_mu - G_A) / G_A
    print(f"  relative gap          = {mp.nstr(gap, 6)} %   (prediction 3: about 5 %)")
    print()
    print("Ratio and g_A for each G on record (prediction 3):")
    for name, G in [("classical 5/3", G_classical), ("q-CG spin-up", G_qcg),
                    ("G_A (closes g_A)", G_A), ("G_mu (closes ratio)", G_mu)]:
        r = ratio(G)
        gA = G * dep
        print(f"  {name:20s} G={mp.nstr(G, 10):>12s}  mu_p/mu_n={mp.nstr(r, 10):>12s}"
              f" ({mp.nstr(pct(r, R_EXP), 4):>7s} %)  g_A={mp.nstr(gA, 8):>10s}"
              f" ({mp.nstr(pct(gA, GA_EXP), 4):>7s} %)")
    print()
    # prediction 4: absolute mu_p with classical constituent mass m_q = m_p/3
    mu_p_classical = 3 * (mpf(1) / 6 + G_classical / 2)   # in units e/(2 m_p) with m_q = m_p/3
    print(f"absolute mu_p, m_q = m_p/3, G = 5/3: {mp.nstr(mu_p_classical, 8)} mu_N "
          f"({mp.nstr(pct(mu_p_classical, MU_P), 4)} %)  [scale m_p/m_q open in QOU]")
    print()
    # prediction 5: a_e sensitivity to the alpha rows (dependent, not scored)
    for name, ppb_inv in [("Form B", mpf("-0.365")), ("Form C", mpf("-0.024"))]:
        d_alpha = -ppb_inv  # alpha error = -(alpha^-1 error), first order
        print(f"a_e leading-order shift from {name} alpha: {mp.nstr(d_alpha, 4)} ppb "
              f"(a_e exp sigma 0.11 ppb; dependent on alpha, not an independent test)")

    # --- witness for the ACCURACY.md mu_p/mu_n row (scripts/generate-accuracy-scorecard.py) ---
    import sys
    from pathlib import Path

    HERE = Path(__file__).resolve().parent
    sys.path.insert(0, str(HERE.parent.parent))
    import _path_bridge  # noqa: E402, F401
    from witness_base import WitnessBuilder  # noqa: E402

    # CODATA 2022 standard uncertainties (comparison boundary only)
    MU_P_UNC = mpf("0.00000000082")
    MU_N_UNC = mpf("0.00000045")
    R_UNC = abs(R_EXP) * mp.sqrt((MU_P_UNC / MU_P) ** 2 + (MU_N_UNC / MU_N) ** 2)
    r_pred = ratio(G_qcg)
    s = lambda x: mp.nstr(x, 30)
    wb = WitnessBuilder("magnetic-moment-definition", engine="mpmath 50 dps", output_dir=HERE)
    wb.set_description(
        "Constituent magnetic-moment ratio mu_p/mu_n = (1+3G)/(1-3G) on the spin-up q-CG proton, "
        "G = 3 - 4/[3]_{q0}; the shared-G closure gap with g_A (both_close_iff). "
        "Pre-registered in PREREGISTRATION.md. Consumed by scripts/generate-accuracy-scorecard.py.")
    wb.add_data("mu_ratio", {
        "G_qcg": s(G_qcg), "G_classical": s(G_classical),
        "mu_ratio_pred": s(r_pred), "mu_ratio_classical": s(ratio(G_classical)),
        "mu_ratio_codata2022": s(R_EXP), "mu_ratio_codata2022_unc": s(R_UNC),
        "mu_ratio_rel_err": s((r_pred - R_EXP) / abs(R_EXP)),
        "mu_ratio_classical_rel_err": s((ratio(G_classical) - R_EXP) / abs(R_EXP)),
        "mu_ratio_z_pull": s((r_pred - R_EXP) / R_UNC),
        "G_required_mu": s(G_mu), "G_required_gA": s(G_A),
        "shared_G_gap_rel": s((G_mu - G_A) / G_A),
    })
    wb.save({"q0Anchor": "proton", "q0AnchorReason": "evaluates [3]_q at the proton pin"})
