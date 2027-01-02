#!/usr/bin/env python3
"""Out-of-sample Rn/Ra test of the touching-radius radial ratio. See PREREGISTRATION-rn-ra.md.
Half-lives (comparison only), NNDC ENSDF/NuDat:
  212Rn 23.9 min, %α 100 (M. J. Martin, NDS 108, 1583 (2007))
  214Rn 259 ns,  %α 100 (adopted levels, NDS 175, 1 (2021))
  214Ra 2.46 s,  %α 99.941 (M. S. Basunia, NDS 121, 561 (2014))
  216Ra 172 ns,  %α 100 (K. Auranen, E. A. McCutchan, NDS 168, 117 (2020))"""
from __future__ import annotations
import json
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # noqa: E402  (q0-anchor refill ratchet)
import sys
from pathlib import Path

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[2]
for _p in (_ROOT / "tools" / "qou-substrate" / "python", _ROOT / "computations", _ROOT / "computations" / "substrate",
           _ROOT / "computations" / "probes" / "coulomb_alpha_one_radius", _HERE):
    sys.path.insert(0, str(_p))
import coulomb_alpha_one_radius_probe as P  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(P.WORK_DPS)  # explicit: do not rely on the imported module having raised dps
from alpha_radial_overlap_probe import R_ho  # noqa: E402
mp = P.mp

HL = {"212Rn": (86, 212, mp.mpf("23.9") * 60, mp.mpf(1)), "214Rn": (86, 214, mp.mpf("259e-9"), mp.mpf(1)),
      "214Ra": (88, 214, mp.mpf("2.46"), mp.mpf("0.99941")), "216Ra": (88, 216, mp.mpf("172e-9"), mp.mpf(1))}


def main() -> int:
    one, two, three, four = (mp.mpf(k) for k in (1, 2, 3, 4))
    cf = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * three / 2
    hbar_c = (P.codata("Planck constant").value / (2 * mp.pi) * P.codata("speed of light in vacuum").value
              / (P.codata("elementary charge").value * mp.mpf("1e6"))) * mp.mpf("1e15")
    c_fm_s = P.codata("speed of light in vacuum").value * mp.mpf("1e15")
    m_e = P.codata("electron mass energy equivalent in mev").value
    u = P.codata("atomic mass constant energy equivalent in mev").value
    m_n = P.codata("proton mass energy equivalent in mev").value
    lam = hbar_c / P.ALPHA.M_PI_CHARGED_MEV
    r0 = cf * lam
    aq = one / P.ALPHA.solve_form_c_alpha_inv(P.q_at(dps=P.WORK_DPS))
    ame = P.ALPHA.load_ame2020_by_za(P.ALPHA.AME_JSON_PATH)
    ea = ame[(2, 4)]
    m_alpha = four * u + mp.mpf(ea["mass_excess_keV"]) / 1000 - two * m_e
    sreq, rho = {}, {}
    for name, (zp, ap, t, br) in HL.items():
        zd, ad = zp - 2, ap - 4
        ep, ed = ame[(zp, ap)], ame[(zd, ad)]
        Q = (mp.mpf(ep["mass_excess_keV"]) - mp.mpf(ed["mass_excess_keV"]) - mp.mpf(ea["mass_excess_keV"])) / 1000
        m_d = ad * u + mp.mpf(ed["mass_excess_keV"]) / 1000 - zd * m_e
        mu = m_d * m_alpha / (m_d + m_alpha)
        w = P.ALPHA.gamow_wkb_half_life_s(zd, ad, Q, mu, r0, aq, hbar_c, c_fm_s)
        sreq[name] = w["T_half_s"] / (t / br)   # partial α half-life
        hw = mp.mpf(5) / 4 * mp.cbrt(mp.mpf(3) / 2) * hbar_c ** 2 / (m_n * r0 ** 2) / mp.cbrt(ad)
        b = hbar_c / mp.sqrt(m_n * hw)
        rs = r0 * (mp.cbrt(ad) + mp.cbrt(4))
        rho[name] = (R_ho(1, 4, rs, b) / R_ho(2, 1, rs, b)) ** 4
        print(f"{name}: Q={mp.nstr(Q,6)} MeV  S_req={mp.nstr(sreq[name],4)}  ρ(A_d={ad})={mp.nstr(rho[name],5)}")
    rows = {}
    for hi, lo in (("214Rn", "212Rn"), ("216Ra", "214Ra")):
        emp = sreq[hi] / sreq[lo]
        pred = 5 * rho[hi]
        rows[hi + "/" + lo] = {"emp": mp.nstr(emp, 8), "pred_5rho": mp.nstr(pred, 8),
                                "dex_pred": mp.nstr(mp.log10(pred / emp), 6), "dex_qs5": mp.nstr(mp.log10(5 / emp), 6)}
        print(f"{hi}/{lo}: empirical {mp.nstr(emp,5)}  5ρ={mp.nstr(pred,5)} ({mp.nstr(mp.log10(pred/emp),3)} dex)  "
              f"QS 5 ({mp.nstr(mp.log10(5/emp),3)} dex)")
    checks = {"N1_within_0p25dex": all(abs(mp.mpf(r["dex_pred"])) <= mp.mpf("0.25") for r in rows.values()),
              "N2_closer_than_qs": all(abs(mp.mpf(r["dex_pred"])) < abs(mp.mpf(r["dex_qs5"])) for r in rows.values())}
    print(json.dumps(checks, indent=1))
    (_HERE / "rn-ra.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped({"id": "alpha-radial-rn-ra", "prereg": "PREREGISTRATION-rn-ra.md",
        "data": {"S_req": {k: mp.nstr(v, 10) for k, v in sreq.items()}, "rho": {k: mp.nstr(v, 10) for k, v in rho.items()},
                 "rows": rows, "checks": checks}}, "proton"), script_path=__file__, engine=None, q0_anchor="proton"), indent=1) + "\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
