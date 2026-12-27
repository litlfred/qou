#!/usr/bin/env python3
"""Needed α formation factor with the well edge given by the bond between neighbours (bean qou-o6v0).

Rule and predictions: PREREGISTRATION-bond-edge.md (committed first). Half-lives are the comparison only.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[2]
for _p in ("tools/qou-substrate/python", "computations", "computations/probes/alpha_decay_n126_and_derived_qalpha"):
    sys.path.insert(0, str(_ROOT / _p))

import mpmath as mp  # noqa: E402
from alpha_decay_n126_qalpha_probe import (  # noqa: E402
    AME_JSON_PATH, M_PI_CHARGED_MEV, NUBASE2020_ALPHA_EMITTERS, gamow_wkb_half_life_s,
    load_ame2020_by_za, solve_form_c_alpha_inv)
from soft_edge_probe import DPS, PHASE, SHARP, root, sqrt_quad  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import q0_stamped  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)



def shape(x: mp.mpf, ball: mp.mpf, d: mp.mpf) -> mp.mpf:
    """Average over a site at distance c = √(3/8) d from the α centre, and a partner at distance d from
    that site, of the partner lying in the ball."""
    c = mp.sqrt(mp.mpf(3) / 8) * d
    if x >= ball + c + d:
        return mp.mpf(0)
    if x <= ball - c - d:
        return mp.mpf(1)

    def inside(y):
        """Share of the sphere of radius d about a point at distance y that lies in the ball."""
        return min(max((ball**2 - (y - d) ** 2) / (4 * y * d), mp.mpf(0)), mp.mpf(1))

    def tail(y):
        """∫ inside(z) z dz from the lower support to y, piecewise in closed form."""
        lo, hi = ball - d, ball + d
        if y <= lo:
            return y * y / 2
        z = min(y, hi)
        return lo * lo / 2 + (ball**2 * (z - lo) - ((z - d) ** 3 - (lo - d) ** 3) / 3) / (4 * d)

    return (tail(x + c) - tail(abs(x - c))) / (2 * x * c)


def main() -> int:
    with mp.workdps(DPS):
        alpha = 1 / solve_form_c_alpha_inv(q_at(dps=DPS))
        c = codata("speed of light in vacuum").value
        hc = codata("Planck constant").value / (2 * mp.pi) * c / codata("elementary charge").value * mp.mpf(10) ** 9
        c_fm = c * mp.mpf(10) ** 15
        me = codata("electron mass energy equivalent in mev").value
        u = codata("atomic mass constant energy equivalent in mev").value
        r0 = mp.cbrt(3 / (4 * mp.pi * mp.sqrt(2))) * mp.mpf(3) / 2 * hc / M_PI_CHARGED_MEV
        d = mp.mpf(3) / 2 * hc / M_PI_CHARGED_MEV
        ame = load_ame2020_by_za(AME_JSON_PATH)

        def excess(z: int, a: int) -> mp.mpf:
            return mp.mpf(ame[(z, a)]["mass_excess_keV"]) / 1000

        def needed(zd: int, q: mp.mpf, mu: mp.mpf, r: mp.mpf, b: mp.mpf, t_exp: mp.mpf, phase: mp.mpf = PHASE):
            coul = 2 * zd * alpha * hc

            def outer(x):
                return coul / x if x > r else coul * (3 - (x / r) ** 2) / (2 * r)

            def wave(depth, x):
                return 2 * mu * (q - outer(x) + depth * shape(x, r, d)) / hc**2

            def turning(depth):
                """First and last zero of the wave number squared, on either side of the barrier top."""
                top = min((r + i * b / 400 for i in range(-40, 400)), key=lambda x: wave(depth, x))
                return root(lambda x: wave(depth, x), r / 4, top), root(lambda x: wave(depth, x), top, 2 * b)

            def k_in(depth, x):
                return mp.sqrt(max(wave(depth, x), mp.mpf(0)))

            def excess_phase(depth):
                return sqrt_quad(lambda x: k_in(depth, x), mp.mpf(0), turning(depth)[0], False, 60) - phase * mp.pi

            lo, hi = mp.mpf(60), mp.mpf(900)
            for _ in range(34):
                mid = (lo + hi) / 2
                lo, hi = (mid, hi) if excess_phase(mid) < 0 else (lo, mid)
            depth = (lo + hi) / 2
            r1, r2 = turning(depth)
            cross = sqrt_quad(lambda x: 1 / k_in(depth, x), mp.mpf(0), r1, False)
            gam = sqrt_quad(lambda x: mp.sqrt(max(-wave(depth, x), mp.mpf(0))), r1, r2, True)
            # period 2 μ/(ħ) ∫ dx/k; the half-life is ln 2 times it over the transmission exp(-2 gam)
            half = mp.log(2) * 2 * mu / (hc * c_fm) * cross * mp.exp(2 * gam)
            return half / t_exp, depth, r1

        rows, shift, need = {}, {}, {}
        for name, z, a, t, unit, _ in NUBASE2020_ALPHA_EMITTERS:
            if name not in SHARP:
                continue
            zd, ad, zq = z - 2, a - 4, mp.mpf(z)
            q = excess(z, a) - excess(zd, ad) - excess(2, 4) + (
                mp.mpf("65.3") * zq ** (mp.mpf(7) / 5) - 80 * zq ** (mp.mpf(2) / 5)) * mp.mpf("1e-6")
            md, ma = ad * u + excess(zd, ad) - zd * me, 4 * u + excess(2, 4) - 2 * me
            mu = md * ma / (md + ma)
            base = gamow_wkb_half_life_s(zd, ad, q, mu, r0, alpha, hc, c_fm)
            ball = r0 * mp.cbrt(ad)
            need[name], depth, r1 = needed(zd, q, mu, ball, base["R_turn_fm"], mp.mpf(t) * mp.mpf(unit))
            if name == "210Po":
                # Exploratory: its two neutrons leave shell 5, so 20 quanta and 10 interior nodes.
                po210_ten = needed(zd, q, mu, ball, base["R_turn_fm"], mp.mpf(t) * mp.mpf(unit), PHASE - 1)
            shift[name] = mp.log10(need[name] / mp.mpf(SHARP[name]))
            rows[name] = {"sharp": SHARP[name], "needed_S": mp.nstr(need[name], 6), "dex_shift": mp.nstr(shift[name], 5),
                          "depth_MeV": mp.nstr(depth, 6), "R_touch_fm": mp.nstr(base["R_touch_fm"], 6),
                          "R_ball_fm": mp.nstr(ball, 6), "inner_turning_fm": mp.nstr(r1, 6)}
        ratio = need["212Po"] / need["210Po"]
        checks = {"K1_within_1.5": all(abs(v) < mp.mpf("1.5") for v in shift.values()),
                  "K2_spread_below_0.4": max(shift.values()) - min(shift.values()) < mp.mpf("0.4"),
                  "K3_ratio_11_to_18": 11 < ratio < 18, "K4_no_S_above_1": all(v <= 1 for v in need.values())}
        out = {"id": "alpha-needed-S-bond-edge", "bean": "qou-o6v0", "prereg": "PREREGISTRATION-bond-edge.md",
               "site_spacing_fm": mp.nstr(d, 8), "ratio_212_210": mp.nstr(ratio, 6),
               "rows": rows,
               "exploratory_210Po_10_nodes": {"needed_S": mp.nstr(po210_ten[0], 6), "depth_MeV": mp.nstr(po210_ten[1], 6),
                                              "ratio_212_210": mp.nstr(need["212Po"] / po210_ten[0], 6)},
               "checks": {k: bool(v) for k, v in checks.items()}}
        (_HERE / "bond-edge.witness.json").write_text(
            json.dumps(q0_stamped(out, "proton"), indent=1, default=_mpf_strict_json_default) + "\n", encoding="utf-8")
        print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
        return 0

if __name__ == "__main__":
    raise SystemExit(main())
