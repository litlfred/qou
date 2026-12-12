"""Held-out l=1 test of the Gamma(8Be) radius rule on 5He and 5Li. Preregistration: PREREGISTRATION_5he_5li.md. mpmath end to end."""
from __future__ import annotations
import sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
import alpha_cluster_dumbbell_be8_and_halo_probe as P  # noqa: E402
mp = P.mp


def width(l, z1z2, R, E, mu, alpha_q, hbar_c, theta2_dim):
    """Lane-Thomas formal width (MeV): gamma^2 = hbar^2/(mu R^2) (1D) or 3 hbar^2/(2 mu R^2) (3D); returns (Gamma, P, gamma2, dS/dE)."""
    two = mp.mpf(2)
    def ps(e):
        k = mp.sqrt(two * mu * e) / hbar_c
        eta = z1z2 * alpha_q * mu / (hbar_c * k)
        rho = k * R
        F, G = mp.coulombf(l, eta, rho), mp.coulombg(l, eta, rho)
        d = mp.mpf(10) ** -22
        Fp = (mp.coulombf(l, eta, rho + d) - mp.coulombf(l, eta, rho - d)) / (two * d)
        Gp = (mp.coulombg(l, eta, rho + d) - mp.coulombg(l, eta, rho - d)) / (two * d)
        return rho / (F * F + G * G), rho * (F * Fp + G * Gp) / (F * F + G * G)
    P_, _ = ps(E)
    h = mp.mpf(10) ** -16
    dS = (ps(E + h)[1] - ps(E - h)[1]) / (two * h)
    g2 = (hbar_c ** 2 / (mu * R * R)) if theta2_dim == "1D" else (3 * hbar_c ** 2 / (two * mu * R * R))
    return two * P_ * g2 / (1 + g2 * dS), P_, g2, dS


def main():
    P.set_compute_dps(P.WORK_DPS)
    one, two, three, four, th = (mp.mpf(x) for x in (1, 2, 3, 4, 1000))
    q0 = +P.q_at(P.WORK_DPS)
    cd = P.codata
    hbar_ev_s = cd("Planck constant").value / (two * mp.pi) / cd("elementary charge").value
    hbar_c = (hbar_ev_s / mp.mpf(10) ** 6) * (cd("speed of light in vacuum").value * mp.mpf(10) ** 15)
    u = cd("atomic mass constant energy equivalent in mev").value
    m_e = +mp.mpf(str(P.M_E_MEV))
    alpha_q = P.solve_form_b_alpha(q0)
    lam = hbar_c / +mp.mpf(str(P.M_PI_PM_MEV_VALIDATION))
    lb = three / two * lam
    r0 = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * lb
    ame = P.load_ame2020(P.AME_JSON_PATH)
    me = lambda z, a: mp.mpf(ame[(z, a)]["mass_excess_keV"]) / th
    mA = four * u + me(2, 4) - two * m_e
    # validation V0: 8Be l=0 1D
    Q8 = me(4, 8) - two * me(2, 4); mu8 = mA / 2
    g0 = width(0, four, two * lb, Q8, mu8, alpha_q, hbar_c, "1D")[0] * mp.mpf(10) ** 6
    c_fm = cd("speed of light in vacuum").value * mp.mpf(10) ** 15
    ch = P.evaluate_be8_resonance_channel(two * lb, Q8, mu8, alpha_q, hbar_c, hbar_ev_s, c_fm,
                                          mp.mpf(P.EMPIRICAL_BENCHMARKS["be8_gamma_exp_eV"]), mp.mpf(P.EMPIRICAL_BENCHMARKS["be8_gamma_unc_eV"]))
    ref = ch["Gamma_Rmatrix_1D_obs_eV"]
    print(f"V0 8Be l=0 1D at 2 l_bond: {mp.nstr(g0, 15)} eV vs corpus evaluator {mp.nstr(ref, 15)}  rel diff {mp.nstr(abs(g0/ref-1), 3)}")
    cases = [
        ("5He (a+n)", 0, me(2, 5) - me(2, 4) - me(0, 1), u + me(0, 1), mp.mpf("0.648"), mp.mpf("0.798")),
        ("5Li (a+p)", 2, me(3, 5) - me(2, 4) - me(1, 1), u + me(1, 1) - m_e, mp.mpf("1.23"), mp.mpf("1.97")),
    ]
    for name, z12, Q, mN, gref, qref in cases:
        mu = mA * mN / (mA + mN)
        A1, A2 = four, one
        arms = {
            "PRIMARY R=l_b(A1^1/3+A2^1/3)/4^1/3, 1D": (lb * (mp.cbrt(A1) + mp.cbrt(A2)) / mp.cbrt(four), "1D"),
            "secondary bounding 1.612 l_b, 1D": ((one + mp.sqrt(three / 8)) * lb, "1D"),
            "secondary WS (A1^1/3+A2^1/3) r0, 3D": (r0 * (mp.cbrt(A1) + mp.cbrt(A2)) , "3D"),
        }
        print(f"\n{name}: Q_AME = {mp.nstr(Q*th,7)} keV, ref Gamma = {mp.nstr(gref*th,5)} keV (Q_ref {mp.nstr(qref*th,5)} keV), mu = {mp.nstr(mu,8)} MeV")
        for an, (R, dim) in arms.items():
            for qn, E in (("Q_AME", Q), ("Q_ref", qref)):
                G, Pn, g2, dS = width(1, mp.mpf(z12), R, E, mu, alpha_q, hbar_c, dim)
                print(f"  {an:42s} R={mp.nstr(R,5)} fm  E={qn:5s} Gamma={mp.nstr(G*th,6)} keV  rel={mp.nstr((G/gref-1)*100,4)}%  (P={mp.nstr(Pn,4)}, g2={mp.nstr(g2,4)} MeV, dS/dE={mp.nstr(dS,4)})")

main()
