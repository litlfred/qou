"""Gamma(8Be) vs channel radius: which radii land within 1 sigma. Diagnostic, mpmath end to end.
Preregistration: PREREGISTRATION.md (same directory), written before this ran."""
from __future__ import annotations
import sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
PROBES = HERE.parent
sys.path.insert(0, str(PROBES))
import alpha_cluster_dumbbell_be8_and_halo_probe as P  # noqa: E402  (sets sys.path for corpus modules)
mp = P.mp


def main() -> int:
    P.set_compute_dps(P.WORK_DPS)
    one, two, three, four, thousand = (mp.mpf(x) for x in (1, 2, 3, 4, 1000))
    q0 = +P.q_at(P.WORK_DPS)
    m_pi = +mp.mpf(str(P.M_PI_PM_MEV_VALIDATION))
    cd = P.codata
    hbar_j = cd("Planck constant").value / (two * mp.pi)
    c_m = cd("speed of light in vacuum").value
    e_c = cd("elementary charge").value
    hbar_ev_s = hbar_j / e_c
    hbar_c = (hbar_ev_s / mp.mpf(10) ** 6) * (c_m * mp.mpf(10) ** 15)
    c_fm_s = c_m * mp.mpf(10) ** 15
    u_mev = cd("atomic mass constant energy equivalent in mev").value
    m_e = +mp.mpf(str(P.M_E_MEV))
    alpha_q = P.solve_form_b_alpha(q0)
    lam = hbar_c / m_pi
    l_bond = three / two * lam
    r0 = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * l_bond
    ame = P.load_ame2020(P.AME_JSON_PATH)
    me = lambda z, a: mp.mpf(ame[(z, a)]["mass_excess_keV"]) / thousand
    Q = me(4, 8) - two * me(2, 4)
    mu = (four * u_mev + me(2, 4) - two * m_e) / two
    gexp = mp.mpf(P.EMPIRICAL_BENCHMARKS["be8_gamma_exp_eV"])
    gunc = mp.mpf(P.EMPIRICAL_BENCHMARKS["be8_gamma_unc_eV"])

    def g(R):
        ch = P.evaluate_be8_resonance_channel(R, Q, mu, alpha_q, hbar_c, hbar_ev_s, c_fm_s, gexp, gunc)
        return ch["Gamma_Rmatrix_3D_obs_eV"], ch["Gamma_Rmatrix_1D_obs_eV"]

    def solve(idx, target):
        f = lambda R: g(R)[idx] - target
        # interval halving at working precision on [2, 6] fm (Gamma is monotone in R there, preregistered P1)
        lo, hi = mp.mpf(2), mp.mpf(6)
        flo = f(lo)
        for _ in range(40):
            mid = (lo + hi) / 2
            fm = f(mid)
            if (fm > 0) == (flo > 0):
                lo, flo = mid, fm
            else:
                hi = mid
        return (lo + hi) / 2

    cands = {
        "collapsed R8 = 2 r0": two * r0,
        "WS alpha-alpha 2^(5/3) r0": two * mp.cbrt(four) * r0,
        "K4 bond diameter 2 l_bond (= 2d)": two * l_bond,
        "K4 bounding spheres": two * (mp.sqrt(three / 8) + one / 2) * l_bond,
    }
    print(f"Gamma_exp = {mp.nstr(gexp,6)} +- {mp.nstr(gunc,4)} eV")
    print("radius_fm  Gamma_3D_eV  rel3D%   sig3D   Gamma_1D_eV  rel1D%  sig1D   (candidate)")
    within = []
    for name, R in cands.items():
        a, b = g(R)
        s3, s1 = (a - gexp) / gunc, (b - gexp) / gunc
        print(f"{mp.nstr(R,6):>9} {mp.nstr(a,6):>11} {mp.nstr((a-gexp)/gexp*100,5):>8} {mp.nstr(s3,4):>7}  {mp.nstr(b,6):>10} {mp.nstr((b-gexp)/gexp*100,5):>7} {mp.nstr(s1,4):>7}  {name}")
        within += [(name, "3D")] * (abs(s3) <= 1) + [(name, "1D")] * (abs(s1) <= 1)
    print("cells within 1 sigma:", within)
    for idx, lab in ((0, "3D"), (1, "1D")):
        lo, mid, hi = (solve(idx, gexp + k * gunc) for k in (-1, 0, 1))
        print(f"{lab}: R(-1s)={mp.nstr(lo,6)}  R(0)={mp.nstr(mid,6)}  R(+1s)={mp.nstr(hi,6)} fm")
    # monotonicity sample
    prev = None; mono = True
    for k in range(20, 61):
        v = g(mp.mpf(k) / 10)[0]
        if prev is not None and v <= prev: mono = False
        prev = v
    print("3D monotone increasing on 2..6 fm:", mono)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
