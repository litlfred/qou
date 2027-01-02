#!/usr/bin/env python3
"""Data-free c(A) laws between the q₀² cell and FCC packing. See PREREGISTRATION-c-of-A.md."""
from __future__ import annotations
import itertools
import json
import sys
from pathlib import Path
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # noqa: E402

_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE))
import coulomb_alpha_one_radius_probe as P  # noqa: E402  (reuses its imports and loaders)
mp = P.mp


def fcc_ball(nmax: int):
    L = 12
    pts = [p for p in itertools.product(range(-L, L + 1), repeat=3) if sum(p) % 2 == 0]
    pts.sort(key=lambda p: (p[0] ** 2 + p[1] ** 2 + p[2] ** 2, p))
    return pts[:nmax]


NB = [v for v in itertools.product((-1, 0, 1), repeat=3) if sum(abs(x) for x in v) == 2]


def phi_table(amax: int):
    pts = fcc_ball(amax)
    out = {}
    for A in range(1, amax + 1):
        S = set(pts[:A])
        bulk = sum(1 for p in pts[:A] if all((p[0] + a, p[1] + b, p[2] + c) in S for a, b, c in NB))
        out[A] = mp.mpf(bulk) / A
    return out


def main() -> int:
    q0 = P.q_at(dps=P.WORK_DPS)
    one, two, three, four = (mp.mpf(k) for k in (1, 2, 3, 4))
    cfcc = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * three / two
    phi = phi_table(240)
    L1 = lambda A: q0 ** (2 * (1 - 2 * phi[A]))  # noqa: E731
    L2 = lambda A: cfcc + (q0 ** 2 - cfcc) / mp.cbrt(A)  # noqa: E731  (c_eff = R/(λ̄_π A^{1/3}))
    hbar_c = (P.codata("Planck constant").value / (2 * mp.pi) * P.codata("speed of light in vacuum").value
              / (P.codata("elementary charge").value * mp.mpf("1e6"))) * mp.mpf("1e15")
    c_fm_s = P.codata("speed of light in vacuum").value * mp.mpf("1e15")
    m_e = P.codata("electron mass energy equivalent in mev").value
    u = P.codata("atomic mass constant energy equivalent in mev").value
    lam = hbar_c / P.ALPHA.M_PI_CHARGED_MEV
    aq = one / P.ALPHA.solve_form_c_alpha_inv(q0)
    res = {"C0_cfcc_over_q0m2_minus1": mp.nstr(cfcc * q0 ** 2 - 1, 8),
           "phi": {A: mp.nstr(phi[A], 6) for A in (3, 13, 39, 55, 79, 135, 206, 208, 210, 222, 234, 238)}}
    mir = {"q0sq": [], "L1": [], "L2": []}
    print("pair      phi     c_L1    c_L2   err q0²   err L1   err L2")
    for nm, z1, z2, A in P.MIR.PAIRS:
        split = P.MIR.split_ame(z1, z2, A)
        d1 = mp.mpf(P.CE.mirror_displacement_mev(z2, z1, A, cell="one"))
        e = {k: d1 / c / split - 1 for k, c in (("q0sq", q0 ** 2), ("L1", L1(A)), ("L2", L2(A)))}
        for k in e: mir[k].append(e[k])
        print(f"{nm:<9} {mp.nstr(phi[A],3):>6} {mp.nstr(L1(A),4):>7} {mp.nstr(L2(A),4):>7} "
              f"{mp.nstr(100*e['q0sq'],3):>8}% {mp.nstr(100*e['L1'],3):>7}% {mp.nstr(100*e['L2'],3):>7}%")
    med = {k: sorted(abs(x) for x in v)[len(v) // 2 - 1:len(v) // 2 + 1] for k, v in mir.items()}
    med = {k: (v[0] + v[1]) / 2 for k, v in med.items()}
    ame = P.ALPHA.load_ame2020_by_za(P.ALPHA.AME_JSON_PATH)
    ea = ame[(2, 4)]
    m_alpha = four * u + mp.mpf(ea["mass_excess_keV"]) / 1000 - two * m_e
    wk = {"L1": {}, "L2": {}}
    print("\nemitter   WKB dex L1   L2")
    for name, zp, ap, hl, unit, _n in P.ALPHA.NUBASE2020_ALPHA_EMITTERS:
        if zp < 80:
            continue
        zd, ad = zp - 2, ap - 4
        ep, ed = ame[(zp, ap)], ame[(zd, ad)]
        Q = (mp.mpf(ep["mass_excess_keV"]) - mp.mpf(ed["mass_excess_keV"]) - mp.mpf(ea["mass_excess_keV"])) / 1000
        m_d = ad * u + mp.mpf(ed["mass_excess_keV"]) / 1000 - zd * m_e
        mu = m_d * m_alpha / (m_d + m_alpha)
        t_exp = mp.mpf(hl) * mp.mpf(unit)
        for lab, cf in (("L1", L1), ("L2", L2)):
            r_touch = lam * (cf(ad) * mp.cbrt(ad) + cf(4) * mp.cbrt(4))
            r0eq = r_touch / (mp.cbrt(ad) + mp.cbrt(four))  # same touching radius in the probe's form
            w = P.ALPHA.gamow_wkb_half_life_s(zd, ad, Q, mu, r0eq, aq, hbar_c, c_fm_s)
            wk[lab][name] = mp.log10(w["T_half_s"] / t_exp)
        print(f"{name:<8} {mp.nstr(wk['L1'][name],4):>8} {mp.nstr(wk['L2'][name],4):>8}")
    checks = {
        "C1_L1_phi_below_half_and_WKB_worse_than_-1p5": max(phi.values()) < mp.mpf("0.5")
        and all(v < mp.mpf("-1.5") for v in wk["L1"].values()),
        "C2_L2_mirror_median_below_q0sq": med["L2"] < med["q0sq"],
        "C3_L2_WKB_within_1dex": all(abs(v) <= 1 for v in wk["L2"].values()),
    }
    res.update({"mirror_median_abs_err": {k: mp.nstr(v, 8) for k, v in med.items()},
                "mirror_err": {k: [mp.nstr(x, 8) for x in v] for k, v in mir.items()},
                "wkb_dex": {k: {n: mp.nstr(x, 8) for n, x in v.items()} for k, v in wk.items()},
                "max_phi_A_le_240": mp.nstr(max(phi.values()), 6), "checks": checks})
    print("\nmedian |err|:", {k: mp.nstr(100 * v, 4) for k, v in med.items()}, " max phi:", mp.nstr(max(phi.values()), 4))
    print("C0 cfcc/q0^-2 - 1 =", res["C0_cfcc_over_q0m2_minus1"])
    print(json.dumps(checks, indent=1))
    (_HERE / "c-of-A.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped({"id": "coulomb-c-of-A", "prereg": "PREREGISTRATION-c-of-A.md",
                                                           "data": res}, "proton"), script_path=__file__, engine=None, q0_anchor="proton"), indent=1, ensure_ascii=False) + "\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
