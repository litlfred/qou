#!/usr/bin/env python3
"""Radial ratio of α formation, particle 2g9/2 vs hole 3p1/2. See PREREGISTRATION.md."""
from __future__ import annotations
import json
from qou_substrate.witness import q0_stamped  # noqa: E402  (q0-anchor refill ratchet)
import sys
from pathlib import Path

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[2]
for _p in (_ROOT / "tools" / "qou-substrate" / "python", _ROOT / "computations", _ROOT / "computations" / "substrate",
           _ROOT / "computations" / "probes" / "coulomb_alpha_one_radius"):
    sys.path.insert(0, str(_p))
import coulomb_alpha_one_radius_probe as P  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(P.WORK_DPS)  # explicit: do not rely on the imported module having raised dps
mp = P.mp


def R_ho(nr, l, r, b):
    x = r / b
    norm = mp.sqrt(2 * mp.factorial(nr) / (b ** 3 * mp.gamma(nr + l + mp.mpf(3) / 2)))
    return norm * x ** l * mp.exp(-x ** 2 / 2) * mp.laguerre(nr, l + mp.mpf(1) / 2, x ** 2)


def main() -> int:
    three, four, two = mp.mpf(3), mp.mpf(4), mp.mpf(2)
    cf = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * three / 2
    hbar_c = (P.codata("Planck constant").value / (2 * mp.pi) * P.codata("speed of light in vacuum").value
              / (P.codata("elementary charge").value * mp.mpf("1e6"))) * mp.mpf("1e15")
    m_n = P.codata("proton mass energy equivalent in mev").value  # nucleon mass unit (CAL-2 side)
    lam = hbar_c / P.ALPHA.M_PI_CHARGED_MEV
    r0 = cf * lam
    A = mp.mpf(208)
    hw = mp.mpf(5) / 4 * mp.cbrt(mp.mpf(3) / 2) * hbar_c ** 2 / (m_n * r0 ** 2) / mp.cbrt(A)
    b = hbar_c / mp.sqrt(m_n * hw)
    rs = {"R0_half_density": r0 * mp.cbrt(A), "touching": r0 * (mp.cbrt(A) + mp.cbrt(4))}
    # empirical ratios from PR #11341 (comparison only)
    emp = {"212Po": mp.mpf("8.086"), "214Po": mp.mpf("13.14")}
    qs = {"212Po": mp.mpf(5), "214Po": mp.mpf(8)}
    out = {"hbar_omega_MeV": mp.nstr(hw, 10), "b_fm": mp.nstr(b, 10), "rows": {}}
    print(f"ħω = {mp.nstr(hw,6)} MeV, b = {mp.nstr(b,6)} fm")
    for k, r in rs.items():
        rho = (R_ho(1, 4, r, b) / R_ho(2, 1, r, b)) ** 4
        dex = {x: mp.log10(qs[x] * rho / emp[x]) for x in qs}
        out["rows"][k] = {"r_s_fm": mp.nstr(r, 10), "rho": mp.nstr(rho, 10), "dex": {x: mp.nstr(v, 8) for x, v in dex.items()}}
        print(f"{k:<16} r_s={mp.nstr(r,5)} fm  ρ={mp.nstr(rho,5)}  dex 212Po {mp.nstr(dex['212Po'],3)}  214Po {mp.nstr(dex['214Po'],3)}")
    rho0 = mp.mpf(out["rows"]["R0_half_density"]["rho"]); rhot = mp.mpf(out["rows"]["touching"]["rho"])
    checks = {"K1_rho_in_1p2_3": mp.mpf("1.2") <= rho0 <= 3,
              "K2_both_within_0p15dex": all(abs(mp.mpf(v)) < mp.mpf("0.15") for v in out["rows"]["R0_half_density"]["dex"].values()),
              "K3_touching_rho_larger": rhot > rho0}
    out["checks"] = checks
    print(json.dumps(checks, indent=1))
    from qou_substrate.witness import WitnessBuilder as _WB
    _payload = q0_stamped({"id": "alpha-radial-overlap", "prereg": "PREREGISTRATION.md", "data": out}, "proton")
    _WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
    (_HERE / "alpha-radial-overlap.witness.json").write_text(json.dumps(_payload, indent=1) + "\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
