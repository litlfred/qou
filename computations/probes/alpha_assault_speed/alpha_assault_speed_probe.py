#!/usr/bin/env python3
"""Assault speed in alpha decay with the interior nodes the Pauli principle requires (bean qou-pw9z).

Rule and predictions: PREREGISTRATION.md (committed first). Half-lives are the comparison boundary
only; nothing is fitted. mpmath at 80 dps, proton pin, no float64.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

_ROOT = Path(__file__).resolve().parents[3]
for _p in (_ROOT / "tools" / "qou-substrate" / "python", _ROOT / "computations",
           _ROOT / "computations" / "probes" / "alpha_decay_n126_and_derived_qalpha"):
    sys.path.insert(0, str(_p))

import mpmath as mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import q0_stamped  # noqa: E402
from alpha_decay_n126_qalpha_probe import (  # noqa: E402
    AME_JSON_PATH, M_PI_CHARGED_MEV, NUBASE2020_ALPHA_EMITTERS, gamow_wkb_half_life_s,
    load_ame2020_by_za, solve_form_b_alpha_inv)
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

DPS = 80
set_compute_dps(DPS)


def filled(n: int) -> int:
    """Nucleons of one species in the oscillator shells 0..n-1."""
    return sum((k + 1) * (k + 2) for k in range(n))


def first_open_shell(count: int) -> int:
    """Number of oscillator shells that `count` nucleons fill completely."""
    n = 0
    while filled(n + 1) <= count:
        n += 1
    return n


def main() -> int:
    with mp.workdps(DPS):
        one, two = mp.mpf(1), mp.mpf(2)
        q0 = q_at(dps=DPS)
        alpha = one / solve_form_b_alpha_inv(q0)
        c = codata("speed of light in vacuum").value
        hbar = codata("Planck constant").value / (two * mp.pi)
        hc = hbar * c / (codata("elementary charge").value * mp.mpf("1e6")) * mp.mpf("1e15")
        c_fm = c * mp.mpf("1e15")
        me = codata("electron mass energy equivalent in mev").value
        u = codata("atomic mass constant energy equivalent in mev").value
        r0 = mp.cbrt(3 / (4 * mp.pi * mp.sqrt(2))) * mp.mpf(3) / 2 * hc / M_PI_CHARGED_MEV
        ame = load_ame2020_by_za(AME_JSON_PATH)

        def excess(z: int, a: int) -> mp.mpf:
            return mp.mpf(ame[(z, a)]["mass_excess_keV"]) / 1000

        rows = []
        for name, z, a, val, unit, _ in NUBASE2020_ALPHA_EMITTERS:
            if z < 80:
                continue
            zd, ad = z - 2, a - 4
            zq = mp.mpf(z)
            q = (excess(z, a) - excess(zd, ad) - excess(2, 4)
                 + (mp.mpf("65.3") * zq ** (mp.mpf(7) / 5) - 80 * zq ** (mp.mpf(2) / 5))
                 * mp.mpf("1e-6"))
            md = ad * u + excess(zd, ad) - zd * me
            ma = 4 * u + excess(2, 4) - 2 * me
            mu = md * ma / (md + ma)
            t_exp = mp.mpf(val) * mp.mpf(unit)
            base = gamow_wkb_half_life_s(zd, ad, q, mu, r0, alpha, hc, c_fm)
            r, b = base["R_touch_fm"], base["R_turn_fm"]
            k = mp.sqrt(2 * mu * q) / hc
            kout = k * mp.sqrt(b / r - 1)
            np_, nn = first_open_shell(zd), first_open_shell(ad - zd)
            quanta = 2 * np_ + 2 * nn
            m = quanta // 2
            # x = KR solves x = (m + 1) pi - atan(x / g), g = kout R. The map contracts with constant
            # at most 1/g on x > 0, so the error is at most step / (g - 1).
            g = kout * r
            assert g > 2
            x_, step = (m + 1) * mp.pi, one
            while step > mp.mpf(10) ** (-60):
                nxt = (m + 1) * mp.pi - mp.atan(x_ / g)
                x_, step = nxt, abs(nxt - x_)
            kin = x_ / r
            assert (m + mp.mpf("0.5")) * mp.pi < kin * r < (m + 1) * mp.pi
            t_f = base["T_half_s"] * k / kin
            homega = me / (q0 - 1) ** 2 / mp.cbrt(mp.mpf(a))
            t_o = base["T_half_s"] * base["nu_assault_Hz"] / (homega / hc * c_fm / mp.pi)
            depth = (hc * kin) ** 2 / (2 * mu) - q
            rows.append({
                "nuclide": name, "quanta": quanta, "nodes": m,
                "dex_before": mp.log10(base["T_half_s"] / t_exp),
                "dex_flat": mp.log10(t_f / t_exp), "dex_oscillator": mp.log10(t_o / t_exp),
                "S_required_flat": t_f / t_exp, "speed_ratio": kin / k,
                "well_depth_MeV": depth})
        po = next(x for x in rows if x["nuclide"] == "210Po")
        # The Mayer-Jensen joint rule's 210Po error, read from the alpha-decay probe that computed it.
        po_mj_dex_err = mp.mpf(json.loads((_ROOT / "computations" / "probes" / "alpha_decay_n126_and_derived_qalpha"
                                           / "alpha_decay_n126_qalpha_probe.witness.json").read_text(encoding="utf-8"))
                               ["data"]["part_b_n126_preformation_mechanisms"]["mayer_jensen_combinatorial"]
                               ["Po210_T_half_S_MJ_joint_dex_err"])
        checks = {
            "A1_shorter_by_half_dex": all(x["dex_before"] - x["dex_flat"] >= mp.mpf("0.5") for x in rows),
            "A2_all_S_below_one": all(x["S_required_flat"] < 1 for x in rows),
            "A3_arms_within_0.15_dex": all(
                abs(x["dex_flat"] - x["dex_oscillator"]) <= mp.mpf("0.15") for x in rows),
            "A4_po210_rule_worse_by_0.4_dex":
                abs(po["dex_flat"] + mp.log10(20)) - abs(po_mj_dex_err) > mp.mpf("0.4"),
        }
        out = {"bean": "qou-pw9z", "preregistration": "PREREGISTRATION.md", "dps": DPS,
               "po210_with_S_one_twentieth_dex": fmt(po["dex_flat"] + mp.log10(20), dps=12),
               "rows": [{k_: (fmt(v, dps=12) if isinstance(v, mp.mpf) else v) for k_, v in x.items()}
                        for x in rows],
               "checks": {k_: bool(v) for k_, v in checks.items()}}
    out = q0_stamped(out, "proton")
    out["q0AnchorReason"] = "reads q_0 through qou_substrate.constants.q_at(), the proton pin"
    Path(__file__).with_name("alpha-assault-speed.witness.json").write_text(
        json.dumps(out, indent=2, default=_mpf_strict_json_default) + "\n", encoding="utf-8")
    print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
