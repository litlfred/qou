#!/usr/bin/env python3
"""Skin from the step count: T1, T3 vs L2. See PREREGISTRATION-skin.md."""
from __future__ import annotations
import json
import sys
from pathlib import Path
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # noqa: E402

_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE))
import coulomb_alpha_one_radius_probe as P  # noqa: E402
mp = P.mp


def main() -> int:
    q0 = P.q_at(dps=P.WORK_DPS)
    one, two, three, four = (mp.mpf(k) for k in (1, 2, 3, 4))
    cf = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * three / two
    laws = {
        "L2": lambda A: cf * mp.cbrt(A) + q0 ** 2 - cf,
        "T1": lambda A: cf * mp.cbrt(A) + q0 ** 2 - 1,
        "T3": lambda A: mp.sqrt(cf ** 2 * (mp.cbrt(A) ** 2 - 1) + q0 ** 4),
    }
    hbar_c = (P.codata("Planck constant").value / (2 * mp.pi) * P.codata("speed of light in vacuum").value
              / (P.codata("elementary charge").value * mp.mpf("1e6"))) * mp.mpf("1e15")
    c_fm_s = P.codata("speed of light in vacuum").value * mp.mpf("1e15")
    m_e = P.codata("electron mass energy equivalent in mev").value
    u = P.codata("atomic mass constant energy equivalent in mev").value
    lam = hbar_c / P.ALPHA.M_PI_CHARGED_MEV
    aq = one / P.ALPHA.solve_form_c_alpha_inv(q0)
    err = {k: [] for k in laws}
    print("pair       " + "".join(f"{k:>16}" for k in laws))
    for nm, z1, z2, A in P.MIR.PAIRS:
        split = P.MIR.split_ame(z1, z2, A)
        d1 = mp.mpf(P.CE.mirror_displacement_mev(z2, z1, A, cell="one"))  # c = 1 on this branch
        line = f"{nm:<10}"
        for k, f in laws.items():
            c = f(A) / mp.cbrt(A)
            e = d1 / c / split - 1
            err[k].append(e)
            line += f"  c={mp.nstr(c,4):>6} {mp.nstr(100*e,3):>6}%"
        print(line)
    med = {}
    for k, v in err.items():
        s = sorted(abs(x) for x in v)
        med[k] = (s[3] + s[4]) / 2
    ame = P.ALPHA.load_ame2020_by_za(P.ALPHA.AME_JSON_PATH)
    ea = ame[(2, 4)]
    m_alpha = four * u + mp.mpf(ea["mass_excess_keV"]) / 1000 - two * m_e
    wk = {k: {} for k in laws}
    for name, zp, ap, hl, unit, _n in P.ALPHA.NUBASE2020_ALPHA_EMITTERS:
        if zp < 80:
            continue
        zd, ad = zp - 2, ap - 4
        ep, ed = ame[(zp, ap)], ame[(zd, ad)]
        Q = (mp.mpf(ep["mass_excess_keV"]) - mp.mpf(ed["mass_excess_keV"]) - mp.mpf(ea["mass_excess_keV"])) / 1000
        m_d = ad * u + mp.mpf(ed["mass_excess_keV"]) / 1000 - zd * m_e
        mu = m_d * m_alpha / (m_d + m_alpha)
        t_exp = mp.mpf(hl) * mp.mpf(unit)
        for k, f in laws.items():
            r0eq = lam * (f(ad) + f(4)) / (mp.cbrt(ad) + mp.cbrt(four))
            w = P.ALPHA.gamow_wkb_half_life_s(zd, ad, Q, mu, r0eq, aq, hbar_c, c_fm_s)
            wk[k][name] = mp.log10(w["T_half_s"] / t_exp)
    print("\nWKB dex   " + "".join(f"{k:>9}" for k in laws))
    for name in wk["T3"]:
        print(f"{name:<9}" + "".join(f"{mp.nstr(wk[k][name],3):>9}" for k in laws))
    print("median |err| %:", {k: mp.nstr(100 * v, 4) for k, v in med.items()})
    t3_3h = err["T3"][0]
    checks = {"K1_T3_median_below_L2": med["T3"] < med["L2"],
              "K2_T3_3H_within_5pct": abs(t3_3h) < mp.mpf("0.05"),
              "K3_T3_WKB_within_1dex": all(abs(v) <= 1 for v in wk["T3"].values()),
              "K4_T1_median_above_L2": med["T1"] > med["L2"]}
    print(json.dumps(checks, indent=1))
    (_HERE / "skin.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped({
        "id": "coulomb-skin-step-count", "prereg": "PREREGISTRATION-skin.md",
        "data": {"mirror_err": {k: [mp.nstr(x, 8) for x in v] for k, v in err.items()},
                 "median_abs": {k: mp.nstr(v, 8) for k, v in med.items()},
                 "wkb_dex": {k: {n: mp.nstr(x, 8) for n, x in v.items()} for k, v in wk.items()},
                 "c_eff": {k: {A: mp.nstr(f(A) / mp.cbrt(A), 8) for A in (1, 3, 4, 39, 206, 234)} for k, f in laws.items()},
                 "checks": checks}}, "proton"), script_path=__file__, engine=None, q0_anchor="proton"), indent=1, ensure_ascii=False) + "\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
