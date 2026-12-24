#!/usr/bin/env python3
"""α formation of 210Po and 212Po with the model's own pairing force (bean qou-o6v0).

Rule and predictions: PREREGISTRATION-model-force.md (committed first). Nothing is fitted.
"""
from __future__ import annotations

import json

import mpmath as mp
from arm_levels_probe import _HERE, DPS, arm_scale, q0_stamped, twice_nilsson_centroid
from high_orbits_probe import brackets, num


def orbit(name: str) -> tuple[int, int, bool]:
    """'1f7/2' (radial nodes from 0) -> (oscillator shell, l, j = l + 1/2)."""
    l = "spdfghij".index(name[1])
    return 2 * int(name[0]) + l, l, int(name[2:].split("/")[0]) == 2 * l + 1


def main() -> int:
    mp.mp.dps = DPS
    hw, c_so, d_ll, _ = arm_scale()
    data = json.loads((_HERE / "model-pairing-force-input.json").read_text(encoding="utf-8"), parse_float=str)

    def pair(shell: str, mass: int, holes: bool) -> tuple[dict[int, mp.mpf], dict[str, str], mp.mpf]:
        """F_s²/P_s by oscillator shell, the pair's composition, and its largest share."""
        names = data["orbits"][shell]
        orbits = [orbit(x) for x in names]
        m = mp.matrix([[mp.mpf(v) for v in row] for row in data["pair_matrix_MeV"][shell]])
        h = -(m + m.T) / 2
        for i, o in enumerate(orbits):
            h[i, i] += (-1 if holes else 1) * twice_nilsson_centroid(mp.mpf(1), c_so, d_ll, o) * hw / mp.cbrt(mass)
        _, vec = mp.eigsy(h)
        c = [vec[i, 0] for i in range(len(orbits))]
        amp = {5: mp.mpf(0), 6: mp.mpf(0)}
        for x, (n, l, up) in zip(c, orbits):
            if n in amp:
                amp[n] += abs(x) * mp.sqrt(mp.mpf(l + 1 if up else l) / (2 * l + 1) * num(brackets(n)[l]))
        share = {k: mp.nstr(x * x, 6) for k, x in zip(names, c)}
        return ({n: a * a / num(sum(brackets(n).values())) for n, a in amp.items()}, share, max(x * x for x in c))

    def formation(p: dict, n: dict) -> mp.mpf:
        return mp.fsum(mp.mpf(2 * a + 2 * b + 1) / ((2 * a + 1) * (2 * b + 1)) * p[a] * n[b] for a in p for b in n)

    cases = {"210Po": (pair("82-126", 210, False), pair("82-126", 210, True)),
             "212Po": (pair("82-126", 212, False), pair("126-184", 212, False))}
    s = {k: formation(p[0], n[0]) for k, (p, n) in cases.items()}
    ratio = s["212Po"] / s["210Po"]
    checks = {"L1_lowest_above_95_percent": min(x[2] for v in cases.values() for x in v) > mp.mpf("0.95"),
              "L2_212_below_0.0061": s["212Po"] < mp.mpf("0.0061"), "L3_ratio_above_1.6": ratio > mp.mpf("1.6"),
              "L4_5_below_needed": s["212Po"] < mp.mpf("0.0689339") / 5}
    out = {"id": "alpha-formation-model-force", "bean": "qou-o6v0", "prereg": "PREREGISTRATION-model-force.md",
           "S": {k: mp.nstr(v, 8) for k, v in s.items()}, "ratio_212_210": mp.nstr(ratio, 6),
           "composition": {k: {"protons": p[1], "neutrons": n[1]} for k, (p, n) in cases.items()},
           "checks": {k: bool(v) for k, v in checks.items()}}
    (_HERE / "model-force.witness.json").write_text(
        json.dumps(q0_stamped(out, "proton"), indent=1) + "\n", encoding="utf-8")
    print(json.dumps(out, indent=1))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
