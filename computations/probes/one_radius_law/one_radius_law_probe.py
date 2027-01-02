#!/usr/bin/env python3
"""Law H: one density, two moments. See PREREGISTRATION.md (committed first). Bean qou-fcct.

Core R0 = c_fcc·λ̄_π·A^{1/3} (α touching, half-density radius); Coulomb uses the
rms-equivalent radius Q² = R0² + 5σ², with 5σ²/λ̄_π² = 3^{2/3}(q0⁴ − c_fcc²) from c_eq(3) = q0².
AME2020 / NUBASE2020 are the comparison boundary only. mpmath throughout.
"""
from __future__ import annotations
import json
import sys
from pathlib import Path
from flint import arb, ctx, fmpq  # noqa: E402
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # noqa: E402

_HERE = Path(__file__).resolve().parent
_SIB = _HERE.parent / "coulomb_alpha_one_radius"
sys.path.insert(0, str(_SIB))
import coulomb_alpha_one_radius_probe as P  # noqa: E402
mp = P.mp


def coulomb_selfenergy_ball_gauss(R, s):
    """(1/π)∫|F(k)|² dk with F = 3 j1(kR)/(kR)·exp(−k²s²/2); equals E_C/(Z²e²).

    Closed form (replaces the former k-quadrature). By Parseval this is
    (1/2)∫∫ rho(r) rho(r') erf(|r−r'|/(2s))/|r−r'|, the erf kernel being the Coulomb kernel
    folded with exp(−k²s²). For a uniform ball of radius R the pair-distance density has
    p(d)/d = 3d/R³ − 9d²/(4R⁴) + 3d⁴/(16R⁶) on [0, 2R], so with alpha = 1/(2s)
        E = (1/2) Σ_m c_m ∫_0^{2R} d^m erf(alpha d) dd,
    and  ∫_0^L d^m erf(alpha d) = L^{m+1} erf(alpha L)/(m+1)
         − 2 alpha/(√π (m+1)) · γ((m+2)/2, alpha² L²)/(2 alpha^{m+2}),
    with γ the lower incomplete gamma function."""
    al, L = 1 / (2 * s), 2 * R
    tot = mp.mpf(0)
    for m, c in ((1, 3 / R ** 3), (2, -mp.mpf(9) / (4 * R ** 4)), (4, mp.mpf(3) / (16 * R ** 6))):
        tot += c * (L ** (m + 1) * mp.erf(al * L) / (m + 1)
                    - 2 * al / (mp.sqrt(mp.pi) * (m + 1)) * mp.gammainc(mp.mpf(m + 2) / 2, 0, (al * L) ** 2)
                    / (2 * al ** (m + 2)))
    return tot / 2


def _ball(x):
    """Exact arb ball of an mpf (dyadic rational, no rounding)."""
    man, ex = x.man_exp
    return arb(fmpq(int(man) * 2 ** ex)) if ex >= 0 else arb(fmpq(int(man), 2 ** (-ex)))


def _ball_of_selfenergy(R, s):
    """Same closed form as coulomb_selfenergy_ball_gauss, on arb balls (certified enclosure)."""
    al, L = 1 / (2 * s), 2 * R
    tot = arb(0)
    for m, c in ((1, 3 / R ** 3), (2, -arb(9) / (4 * R ** 4)), (4, arb(3) / (16 * R ** 6))):
        z = (al * L) ** 2
        tot += c * (L ** (m + 1) * (al * L).erf() / (m + 1)
                    - 2 * al / (arb.pi().sqrt() * (m + 1)) * z.gamma_lower(arb(m + 2) / 2) / (2 * al ** (m + 2)))
    return tot / 2


def certified_sigma_cut(R, target, lo, hi, dps):
    """sigma with E(R, sigma) = target, by a certified cut: the smoothed-ball self-energy is strictly
    decreasing in sigma (Gaussian smoothing of a positive-definite kernel), and every comparison is
    decided on arb balls, so each retained bracket provably contains the root. Cuts until the bracket
    is below 10^-dps; no floating-point root finder is involved. Returns the bracket midpoint (mpf)."""
    with ctx.workprec((dps * 333) // 100 + 64):
        Rb, tb = _ball(R), _ball(target)
        lo_b, hi_b = _ball(lo), _ball(hi)
        if not (bool(_ball_of_selfenergy(Rb, lo_b) > tb) and bool(_ball_of_selfenergy(Rb, hi_b) < tb)):
            raise ArithmeticError("bracket does not isolate the root")
        tol = arb(10) ** (-dps)
        while bool((hi_b - lo_b) > tol):
            mid = (lo_b + hi_b) / 2
            v = _ball_of_selfenergy(Rb, mid)
            if bool(v > tb):
                lo_b = mid
            elif bool(v < tb):
                hi_b = mid
            else:
                raise ArithmeticError("ball too wide to decide the cut; raise precision")
        mid = (lo_b + hi_b) / 2
        return mp.mpf(mid.mid().str(int(dps) + 5, radius=False))


def main() -> int:
    q0 = P.q_at(dps=P.WORK_DPS)
    two, three, four, five = (mp.mpf(k) for k in (2, 3, 4, 5))
    cfcc = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * three / two
    S5 = mp.cbrt(three) ** 2 * (q0 ** 4 - cfcc ** 2)           # 5σ²/λ̄²
    sig = mp.sqrt(S5 / five)                                    # σ/λ̄
    ceq = lambda A: mp.sqrt(cfcc ** 2 + S5 / mp.cbrt(A) ** 2)   # noqa: E731
    cL2 = lambda A: cfcc + (q0 ** 2 - cfcc) / mp.cbrt(A)       # noqa: E731
    hbar_c = (P.codata("Planck constant").value / (2 * mp.pi) * P.codata("speed of light in vacuum").value
              / (P.codata("elementary charge").value * mp.mpf("1e6"))) * mp.mpf("1e15")
    c_fm_s = P.codata("speed of light in vacuum").value * mp.mpf("1e15")
    m_e = P.codata("electron mass energy equivalent in mev").value
    u = P.codata("atomic mass constant energy equivalent in mev").value
    lam = hbar_c / P.ALPHA.M_PI_CHARGED_MEV
    aq = 1 / P.ALPHA.solve_form_c_alpha_inv(q0)

    rows, eH, eL2, eq0 = [], [], [], []
    print("pair      c_H     err H    err L2   err q0²   H4 rel(exact vs 3/5Q)")
    for nm, z1, z2, A in P.MIR.PAIRS:
        split = P.MIR.split_ame(z1, z2, A)
        d1 = mp.mpf(P.CE.mirror_displacement_mev(z2, z1, A, cell="one"))
        e_H, e_L2, e_q = d1 / ceq(A) / split - 1, d1 / cL2(A) / split - 1, d1 / q0 ** 2 / split - 1
        R0 = cfcc * mp.cbrt(A)
        exact = coulomb_selfenergy_ball_gauss(R0, sig)
        rel = exact / (mp.mpf(3) / 5 / (ceq(A) * mp.cbrt(A))) - 1
        eH.append(e_H); eL2.append(e_L2); eq0.append(e_q)
        rows.append({"pair": nm, "A": A, "c_H": mp.nstr(ceq(A), 8), "err_H": mp.nstr(e_H, 8),
                     "err_L2": mp.nstr(e_L2, 8), "err_q0sq": mp.nstr(e_q, 8), "H4_rel": mp.nstr(rel, 8)})
        print(f"{nm:<9} {mp.nstr(ceq(A),5):>7} {mp.nstr(100*e_H,3):>7}% {mp.nstr(100*e_L2,3):>7}% "
              f"{mp.nstr(100*e_q,3):>7}%   {mp.nstr(100*rel,3)}%")
    # Post-hoc variant (NOT preregistered, labelled as such): use the exact folded self-energy
    # for Coulomb and re-impose the A = 3 anchor on it (solve σ so E_exact(3) = 3/(5 q0² 3^{1/3})).
    target3 = mp.mpf(3) / 5 / (q0 ** 2 * mp.cbrt(3))
    sig_x = certified_sigma_cut(cfcc * mp.cbrt(3), target3, sig / 4, sig * 4, 45)
    ex_rows, eX = [], []
    for nm, z1, z2, A in P.MIR.PAIRS:
        split = P.MIR.split_ame(z1, z2, A)
        d1 = mp.mpf(P.CE.mirror_displacement_mev(z2, z1, A, cell="one"))
        ceff = mp.mpf(3) / 5 / (coulomb_selfenergy_ball_gauss(cfcc * mp.cbrt(A), sig_x) * mp.cbrt(A))
        eX.append(d1 / ceff / split - 1)
        ex_rows.append({"pair": nm, "c_eff": mp.nstr(ceff, 8), "err": mp.nstr(eX[-1], 8)})
        print(f"post-hoc exact-energy variant {nm:<9} c_eff {mp.nstr(ceff,5)}  err {mp.nstr(100*eX[-1],3)}%")
    med = lambda v: (lambda s: (s[len(s)//2-1] + s[len(s)//2]) / 2)(sorted(abs(x) for x in v))  # noqa: E731

    ame = P.ALPHA.load_ame2020_by_za(P.ALPHA.AME_JSON_PATH)
    ea = ame[(2, 4)]
    m_alpha = four * u + mp.mpf(ea["mass_excess_keV"]) / 1000 - two * m_e
    wkb = {}
    for name, zp, ap, hl, unit, _n in P.ALPHA.NUBASE2020_ALPHA_EMITTERS:
        if zp < 80:
            continue
        zd, ad = zp - 2, ap - 4
        ep, ed = ame[(zp, ap)], ame[(zd, ad)]
        Q = (mp.mpf(ep["mass_excess_keV"]) - mp.mpf(ed["mass_excess_keV"]) - mp.mpf(ea["mass_excess_keV"])) / 1000
        m_d = ad * u + mp.mpf(ed["mass_excess_keV"]) / 1000 - zd * m_e
        mu = m_d * m_alpha / (m_d + m_alpha)
        w = P.ALPHA.gamow_wkb_half_life_s(zd, ad, Q, mu, lam * cfcc, aq, hbar_c, c_fm_s)  # half-density = R0
        wkb[name] = mp.log10(w["T_half_s"] / (mp.mpf(hl) * mp.mpf(unit)))
    ref = json.loads((_SIB / "coulomb-alpha-one-radius.witness.json").read_text())
    print("\nα WKB dex (law H = half-density R0):", {k: mp.nstr(v, 4) for k, v in wkb.items()})

    big = {r["pair"]: r for r in rows}
    checks = {
        "H1_median_below_L2_7p8pct": med(eH) < mp.mpf("0.078"),
        "H2_A23_27_39_within_3pct": all(abs(e) <= mp.mpf("0.03") for (_, _, _, A), e in zip(P.MIR.PAIRS, eH) if A in (23, 27, 39)),
        "H4_firstorder_below_0p5pct_A_ge_11": all(abs(mp.mpf(r["H4_rel"])) < mp.mpf("0.005") for r in rows if r["A"] >= 11),
    }
    out = {"id": "one-radius-law-H", "prereg": "PREREGISTRATION.md", "q0": mp.nstr(q0, 30),
           "c_fcc": mp.nstr(cfcc, 20), "five_sigma_sq_over_lam_sq": mp.nstr(S5, 20),
           "sigma_over_lam": mp.nstr(sig, 20), "sigma_fm": mp.nstr(sig * lam, 8),
           "lambda_bar_pi_fm": mp.nstr(lam, 10),
           "mirror": rows, "median_abs": {"H": mp.nstr(med(eH), 8), "L2": mp.nstr(med(eL2), 8),
                                          "q0sq": mp.nstr(med(eq0), 8)},
           "alpha_wkb_dex_H": {k: mp.nstr(v, 8) for k, v in wkb.items()},
           "alpha_wkb_reference_witness": "coulomb_alpha_one_radius/coulomb-alpha-one-radius.witness.json",
           "fermi_gas_a_kin_ratio_q0sq_vs_core": mp.nstr((cfcc / q0 ** 2) ** 2, 8),
           "posthoc_exact_energy_variant_NOT_PREREGISTERED": {"sigma_over_lam": mp.nstr(sig_x, 12),
               "sigma_fm": mp.nstr(sig_x * lam, 8), "rows": ex_rows, "median_abs": mp.nstr(med(eX), 8)},
           "checks": checks}
    print("median |err|: H", mp.nstr(100*med(eH), 4), "% L2", mp.nstr(100*med(eL2), 4), "% q0²", mp.nstr(100*med(eq0), 4), "%")
    print("post-hoc variant median", mp.nstr(100*med(eX), 4), "%, σ =", mp.nstr(sig_x*lam, 5), "fm")
    print("σ =", mp.nstr(sig, 6), "λ̄_π =", mp.nstr(sig * lam, 5), "fm;  (c_fcc/q0²)² =", out["fermi_gas_a_kin_ratio_q0sq_vs_core"])
    print(json.dumps(checks, indent=1))
    (_HERE / "one-radius-law.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine=None, q0_anchor="proton"), indent=1, ensure_ascii=False) + "\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
