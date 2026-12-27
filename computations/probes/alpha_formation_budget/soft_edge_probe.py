#!/usr/bin/env python3
"""Needed α formation factor when the well has a soft edge (bean qou-o6v0).

Rule and predictions: PREREGISTRATION-soft-edge.md (committed first). Half-lives are the comparison only.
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
    load_ame2020_by_za, solve_form_b_alpha_inv)
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import q0_stamped  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

DPS = 30
SHARP = {"210Po": "0.0091", "212Po": "0.118", "214Po": "0.172", "222Rn": "0.235", "226Ra": "0.217",
         "238U": "0.280"}
PHASE = mp.mpf(47) / 4  # (11 + 3/4), in units of π


def root(f, lo: mp.mpf, hi: mp.mpf) -> mp.mpf:
    """Bisection to 2^-60 of the interval; f changes sign once on it."""
    s = f(lo) > 0
    assert s != (f(hi) > 0)
    for _ in range(60):
        mid = (lo + hi) / 2
        lo, hi = (mid, hi) if (f(mid) > 0) == s else (lo, mid)
    return (lo + hi) / 2


def sqrt_quad(g, lo: mp.mpf, hi: mp.mpf, low_end: bool, n: int = 160) -> mp.mpf:
    """∫ g over [lo, hi] with square-root behaviour at hi (and at lo if low_end), by the midpoint rule
    in the angle, which is smooth there."""
    w = hi - lo
    if low_end:
        return mp.fsum(g(lo + w * mp.sin(t) ** 2) * mp.sin(2 * t)
                       for t in ((i + mp.mpf(1) / 2) * mp.pi / (2 * n) for i in range(n))) * w * mp.pi / (2 * n)
    return mp.fsum(g(lo + w * mp.sin(t)) * mp.cos(t)
                   for t in ((i + mp.mpf(1) / 2) * mp.pi / (2 * n) for i in range(n))) * w * mp.pi / (2 * n)


def main() -> int:
    with mp.workdps(DPS):
        alpha = 1 / solve_form_b_alpha_inv(q_at(dps=DPS))
        c = codata("speed of light in vacuum").value
        hc = codata("Planck constant").value / (2 * mp.pi) * c / codata("elementary charge").value * mp.mpf(10) ** 9
        c_fm = c * mp.mpf(10) ** 15
        me = codata("electron mass energy equivalent in mev").value
        u = codata("atomic mass constant energy equivalent in mev").value
        r0 = mp.cbrt(3 / (4 * mp.pi * mp.sqrt(2))) * mp.mpf(3) / 2 * hc / M_PI_CHARGED_MEV
        half_pion = hc / (2 * M_PI_CHARGED_MEV)
        ame = load_ame2020_by_za(AME_JSON_PATH)

        def excess(z: int, a: int) -> mp.mpf:
            return mp.mpf(ame[(z, a)]["mass_excess_keV"]) / 1000

        def needed(zd: int, q: mp.mpf, mu: mp.mpf, r: mp.mpf, b: mp.mpf, edge: mp.mpf, t_exp: mp.mpf):
            coul = 2 * zd * alpha * hc

            def outer(x):
                return coul / x if x > r else coul * (3 - (x / r) ** 2) / (2 * r)

            def wave(depth, x):
                return 2 * mu * (q - outer(x) + depth / (1 + mp.exp((x - r) / edge))) / hc**2

            def turning(depth):
                """First and last zero of the wave number squared, on either side of the barrier top."""
                top = min((r + i * b / 400 for i in range(-40, 400)), key=lambda x: wave(depth, x))
                return root(lambda x: wave(depth, x), r / 4, top), root(lambda x: wave(depth, x), top, 2 * b)

            def k_in(depth, x):
                return mp.sqrt(max(wave(depth, x), mp.mpf(0)))

            def excess_phase(depth):
                return sqrt_quad(lambda x: k_in(depth, x), mp.mpf(0), turning(depth)[0], False, 60) - PHASE * mp.pi

            lo, hi = mp.mpf(60), mp.mpf(400)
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

        edges = [mp.mpf(i) / 10 for i in range(1, 9)] + [half_pion]
        rows, val = {}, {}
        for name, z, a, t, unit, _ in NUBASE2020_ALPHA_EMITTERS:
            if name not in SHARP:
                continue
            zd, ad, zq = z - 2, a - 4, mp.mpf(z)
            q = excess(z, a) - excess(zd, ad) - excess(2, 4) + (
                mp.mpf("65.3") * zq ** (mp.mpf(7) / 5) - 80 * zq ** (mp.mpf(2) / 5)) * mp.mpf("1e-6")
            md, ma = ad * u + excess(zd, ad) - zd * me, 4 * u + excess(2, 4) - 2 * me
            mu = md * ma / (md + ma)
            base = gamow_wkb_half_life_s(zd, ad, q, mu, r0, alpha, hc, c_fm)
            rows[name] = {"sharp": SHARP[name], "needed_S": {}}
            for e in edges:
                s, depth, r1 = needed(zd, q, mu, base["R_touch_fm"], base["R_turn_fm"], e, mp.mpf(t) * mp.mpf(unit))
                val[name, e] = mp.log10(s / mp.mpf(SHARP[name]))
                rows[name]["needed_S"][mp.nstr(e, 4)] = mp.nstr(s, 5)
            rows[name].update(depth_MeV_at_half_pion=mp.nstr(depth, 6), inner_turning_minus_R_fm=mp.nstr(
                r1 - base["R_touch_fm"], 5), dex_change_at_half_pion=mp.nstr(val[name, half_pion], 5))
        at = [val[k, half_pion] for k in SHARP]
        checks = {"F1_sharp_limit_within_0.3": all(abs(val[k, edges[0]]) < mp.mpf("0.3") for k in SHARP),
                  "F2_falls_with_edge": all(val[k, y] < val[k, x] for k in SHARP for x, y in zip(edges[:7], edges[1:8])),
                  "F3_down_by_1_to_3": all(-3 < v < -1 for v in at),
                  "F4_spread_below_0.4": max(at) - min(at) < mp.mpf("0.4")}
        out = {"id": "alpha-needed-S-soft-edge", "bean": "qou-o6v0", "prereg": "PREREGISTRATION-soft-edge.md",
               "half_pion_fm": mp.nstr(half_pion, 8), "rows": rows, "checks": {k: bool(v) for k, v in checks.items()}}
        (_HERE / "soft-edge.witness.json").write_text(
            json.dumps(q0_stamped(out, "proton"), indent=1, default=_mpf_strict_json_default) + "\n", encoding="utf-8")
        print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
        return 0

if __name__ == "__main__":
    raise SystemExit(main())
