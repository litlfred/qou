#!/usr/bin/env python3
"""Proton-side quasi-spin test on the N=126 and N=128 isotone rows. See PREREGISTRATION-proton-side.md.
Half-lives are comparison data only (sources: rn_ra_probe.py, th_probe.py; 210Po/212Po NUBASE2020)."""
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
mp = P.mp

HL = {"210Po": (84, 210, mp.mpf("138.3763") * 86400, 1), "212Po": (84, 212, mp.mpf("294.4e-9"), 1),
      "212Rn": (86, 212, mp.mpf("23.9") * 60, 1), "214Rn": (86, 214, mp.mpf("259e-9"), 1),
      "214Ra": (88, 214, mp.mpf("2.46"), mp.mpf("0.99941")), "216Ra": (88, 216, mp.mpf("172e-9"), 1),
      "216Th": (90, 216, mp.mpf("26.3e-3"), 1), "218Th": (90, 218, mp.mpf("122e-9"), 1)}
PAIRS = (("212Po", "210Po"), ("214Rn", "212Rn"), ("216Ra", "214Ra"), ("218Th", "216Th"))


def main() -> int:
    one, two, three, four = (mp.mpf(k) for k in (1, 2, 3, 4))
    cf = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * three / 2
    hbar_c = (P.codata("Planck constant").value / (2 * mp.pi) * P.codata("speed of light in vacuum").value
              / (P.codata("elementary charge").value * mp.mpf("1e6"))) * mp.mpf("1e15")
    c_fm_s = P.codata("speed of light in vacuum").value * mp.mpf("1e15")
    m_e = P.codata("electron mass energy equivalent in mev").value
    u = P.codata("atomic mass constant energy equivalent in mev").value
    lam = hbar_c / P.ALPHA.M_PI_CHARGED_MEV
    q0 = P.q_at(dps=P.WORK_DPS)
    aq = one / P.ALPHA.solve_form_c_alpha_inv(q0)
    ame = P.ALPHA.load_ame2020_by_za(P.ALPHA.AME_JSON_PATH)
    ea = ame[(2, 4)]
    m_alpha = four * u + mp.mpf(ea["mass_excess_keV"]) / 1000 - two * m_e
    sreq = {}
    for name, (zp, ap, t, br) in HL.items():
        zd, ad = zp - 2, ap - 4
        ep, ed = ame[(zp, ap)], ame[(zd, ad)]
        Q = (mp.mpf(ep["mass_excess_keV"]) - mp.mpf(ed["mass_excess_keV"]) - mp.mpf(ea["mass_excess_keV"])) / 1000
        m_d = ad * u + mp.mpf(ed["mass_excess_keV"]) / 1000 - zd * m_e
        mu = m_d * m_alpha / (m_d + m_alpha)
        w = P.ALPHA.gamow_wkb_half_life_s(zd, ad, Q, mu, cf * lam, aq, hbar_c, c_fm_s)
        sreq[name] = w["T_half_s"] / (t / br)
    wp = {"Po": 5, "Rn": 8, "Ra": 9, "Th": 8}
    rows = {"N128": ["212Po", "214Rn", "216Ra", "218Th"], "N126": ["210Po", "212Rn", "214Ra", "216Th"]}
    out = {}
    for row, names in rows.items():
        d = {n: mp.log10(mp.mpf(wp[n[3:]]) / 5 / (sreq[n] / sreq[names[0]])) for n in names[1:]}
        out[row] = {k: mp.nstr(v, 6) for k, v in d.items()}
        print(row, out[row])
    checks = {"P1_N128_within_0p21": all(abs(mp.mpf(v)) <= mp.mpf("0.21") for v in out["N128"].values()),
              "P2_N126_within_0p21": all(abs(mp.mpf(v)) <= mp.mpf("0.21") for v in out["N126"].values())}
    print(json.dumps(checks))
    (_HERE / "proton-side.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped({"id": "alpha-qs-proton-side",
        "prereg": "PREREGISTRATION-proton-side.md", "S_req": {k: mp.nstr(v, 10) for k, v in sreq.items()},
        "data": out, "checks": checks}, "proton"), script_path=__file__, engine=None, q0_anchor="proton"), indent=1) + "\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
