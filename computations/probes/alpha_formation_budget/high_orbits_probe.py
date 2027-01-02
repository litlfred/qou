#!/usr/bin/env python3
"""α formation of 212,214Po with pairing over higher oscillator shells (bean qou-o6v0).

Rule and predictions: PREREGISTRATION-high-orbits.md (committed first). Nothing is fitted.
"""
from __future__ import annotations

import json
from fractions import Fraction
from functools import cache
def comb(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    r = 1
    for i in range(1, k + 1):
        r = r * (n - k + i) // i
    return r

def factorial(n: int) -> int:
    r = 1
    for i in range(2, n + 1):
        r *= i
    return r

def prod(it, start: int = 1):
    r = start
    for x in it:
        r *= x
    return r

import mpmath as mp
from arm_levels_probe import _HERE, DPS, arm_scale, q0_stamped, solve_bcs_fermi_pair_amplitude, twice_nilsson_centroid
from qou_substrate.witness import _mpf_strict_json_default, atomic_write_json  # noqa: E402

NEEDED = {"212Po": (128, "0.118"), "214Po": (130, "0.172")}
CUTOFFS = (6, 7, 8, 10, 12)
# Squared brackets computed by direct integration in alpha_formation_budget_probe.brackets.
DIRECT = {(5, 5): Fraction(1, 252), (7, 1): Fraction(715, 6144), (7, 3): Fraction(455, 5632),
          (8, 0): Fraction(12155, 294912), (8, 4): Fraction(765, 18304), (9, 5): Fraction(323, 16640)}


def dfac(n: int) -> int:
    return prod(range(n, 0, -2)) if n > 0 else 1


def legendre_moment(k: int, l: int) -> Fraction:
    """∫_{-1}^{1} x^k P_l(x) dx."""
    if k < l or (k - l) % 2:
        return Fraction(0)
    return Fraction(2 * factorial(k), dfac(k - l) * dfac(k + l + 1))


@cache
def brackets(s: int) -> dict[int, Fraction]:
    """Squared overlap of the pair (n l)^2, L = 0, of shell s with relative 0s.

    The pair state is the (s, s) part of ((r1 + r2)^2)^s, expanded in Legendre polynomials; r^s Y_l has
    squared Fock norm (s-l)!!(s+l+1)!!. The total is C(2s, s)/4^s (QOU.Nuclear.AlphaNormOperator).
    """
    raw = {}
    for l in range(s % 2, s + 1, 2):
        c = sum(Fraction(factorial(s), factorial(i) ** 2 * factorial(s - 2 * i)) * 2 ** (s - 2 * i)
                * legendre_moment(s - 2 * i, l) for i in range(s // 2 + 1))
        raw[l] = c * c * (2 * l + 1) * (dfac(s - l) * dfac(s + l + 1)) ** 2
    scale = Fraction(comb(2 * s, s), 4**s) / sum(raw.values())
    return {l: v * scale for l, v in raw.items()}


def weight(total: int) -> Fraction:
    """AlphaPauliWeight.weight for two protons above 5 and two neutrons above 6 filled shells, over 4^N."""
    count = 0
    for i in range(5, total + 1):
        for j in range(5, total - i + 1):
            for k in range(6, total - i - j - 5):
                m = total - i - j - k
                count += factorial(total) // (factorial(i) * factorial(j) * factorial(k) * factorial(m))
    return Fraction(count, 4**total)


def num(x: Fraction) -> mp.mpf:
    return mp.mpf(x.numerator) / x.denominator


def main() -> int:
    with mp.workdps(DPS):
        for (s, l), v in DIRECT.items():
            assert brackets(s)[l] == v, (s, l)
        assert weight(22) == Fraction(factorial(22), factorial(5) ** 2 * factorial(6) ** 2 * 4**22)
        hw, c_so, d_ll, w_tet = arm_scale()

        def amplitudes(count: int, mass: int, cutoff: int, first: int) -> dict[int, mp.mpf]:
            """f_s = F_s/√P_s for the shells first..cutoff."""
            orbits = [(n, l, up) for n in range(cutoff + 1) for l in range(n % 2, n + 1, 2)
                      for up in (True, False) if up or l > 0]
            lev = [(twice_nilsson_centroid(mp.mpf(1), c_so, d_ll, o) / 2 * hw / mp.cbrt(mass),
                    o[1] + 1 if o[2] else o[1]) for o in orbits]
            gap = mp.mpf(3) / 2 * w_tet / mp.sqrt(mass)
            mu, _, _ = solve_bcs_fermi_pair_amplitude(lev, count, gap)
            amp = dict.fromkeys(range(first, cutoff + 1), mp.mpf(0))
            for (n, l, _), (e, om) in zip(orbits, lev):
                if n in amp:
                    uv = gap / (2 * mp.sqrt((e - mu) ** 2 + gap**2))
                    amp[n] += mp.sqrt(om * mp.mpf(om) / (2 * l + 1) * num(brackets(n)[l])) * uv
            return {s: v / mp.sqrt(num(Fraction(comb(2 * s, s), 4**s))) for s, v in amp.items()}

        def formation(neutrons: int, cutoff: int) -> tuple[mp.mpf, dict[int, mp.mpf]]:
            f, g = amplitudes(84, 84 + neutrons, cutoff, 5), amplitudes(neutrons, 84 + neutrons, cutoff, 6)
            t: dict[int, mp.mpf] = {}
            for a, x in f.items():
                for b, y in g.items():
                    n = 2 * (a + b)
                    m = Fraction(factorial(n), factorial(a) ** 2 * factorial(b) ** 2 * 4**n)
                    sh = Fraction(n + 1, (2 * a + 1) * (2 * b + 1))
                    t[n] = t.get(n, mp.mpf(0)) + mp.sqrt(num(m * sh)) * x * y
            part = {n: v * v / num(weight(n)) for n, v in t.items()}
            return mp.fsum(part.values()), part

        rows, val = {}, {}
        for k, (nn, need) in NEEDED.items():
            rows[k] = {"needed": need, "S_by_cutoff": {}}
            for cut in CUTOFFS:
                val[k, cut], part = formation(nn, cut)
                rows[k]["S_by_cutoff"][cut] = mp.nstr(val[k, cut], 8)
            rows[k]["by_quanta_at_last_cutoff"] = {n: mp.nstr(v, 5) for n, v in sorted(part.items())}
        old = json.loads((_HERE / "arm-levels.witness.json").read_text(encoding="utf-8"))
        first, last = val["212Po", CUTOFFS[0]], val["212Po", CUTOFFS[-1]]
        ref = mp.mpf(old["part_p5_n6_212Po"])
        checks = {"H1_agrees_within_10_percent": abs(first / ref - 1) < mp.mpf("0.1"),
                  "H2_rises_by_less_than_2": last / first < 2,
                  "H3_more_than_5_below_needed": last < mp.mpf("0.118") / 5}
        out = {"id": "alpha-formation-high-orbits", "bean": "qou-o6v0", "prereg": "PREREGISTRATION-high-orbits.md",
               "earlier_part_p5_n6_212Po": old["part_p5_n6_212Po"], "rows": rows, "rise_212Po": mp.nstr(last / first, 8),
               "checks": {k: bool(v) for k, v in checks.items()}}
        atomic_write_json(_HERE / "high-orbits.witness.json", q0_stamped(out, "proton"), indent=1, ensure_ascii=True)
        print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
        return 0

if __name__ == "__main__":
    raise SystemExit(main())
