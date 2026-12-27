#!/usr/bin/env python3
"""D20 (preregistered addendum 2026-12-07 01:30Z): do the S2n shell gaps select C = -(q0-1) or C/2?

Exactly the D19 setup (surface_gap_probe.py, k = 2, gamma = 1.2) with the l.s coefficient as the only change:
H1 C = -(q0-1), H2 C = -(q0-1)/2, H0 C = 0. Level positions are float64 inside the existing D11-D19 machinery
(diagnostic); statistics are mpmath. AME2020 is the comparison boundary only. No fitted constant. Nothing is wired.
"""
from __future__ import annotations

from collections import defaultdict
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
import shell_coulomb_attribution_probe as P  # noqa: E402
import folded_yukawa_probe as F  # noqa: E402
import kruppa_radius_probe as K  # noqa: E402
import shell_energy_scale_probe as S  # noqa: E402
import surface_gap_probe as G  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

set_compute_dps()


def shell_dB_C(rows, gamma_rel, rng, C):
    """S.shell_dB with the l.s coefficient C passed in (S.shell_dB fixes C = -(q0-1))."""
    cache = {}

    def dE(A, n):
        if A not in cache:
            cache[A] = (K.box_levels(A, F.LAM, C, False, rng), K.box_levels(A, F.LAM, 0, True))
        return K.kruppa_dE(cache[A][0], cache[A][1], n, gamma_rel * float(P.hbar_omega(A)))[0]

    return [mp.mpf(repr(-(dE(r["A"], r["Z"]) + dE(r["A"], r["N"])))) for r in rows]



_FREE_MP = {}


def shell_dB_C_mp(rows, gamma_rel, rng, C):
    """`shell_dB_C` on the mpmath twins (owner ruling 2026-12-27); the free box is shared across C arms."""
    cache, dcache = {}, {}

    def dE(A, n):
        if (A, n) not in dcache:
            if A not in cache:
                if A not in _FREE_MP:
                    _FREE_MP[A] = K.box_levels_mp(A, P.ce.LAMBDA_BAR_PI_FM, 0, True)
                cache[A] = K.box_levels_mp(A, P.ce.LAMBDA_BAR_PI_FM, C, False, rng)
            dcache[(A, n)] = K.kruppa_dE_mp(cache[A], _FREE_MP[A], n, mp.mpf(gamma_rel) * P.hbar_omega(A))[0]
        return dcache[(A, n)]

    out = []
    for i, r in enumerate(rows):
        if i % 50 == 0:
            print(f"    shell_dB_C_mp row {i}/{len(rows)}", flush=True)
        out.append(-(dE(r["A"], r["Z"]) + dE(r["A"], r["N"])))
    return out

def main():
    f1 = S.rows_at(S.F1_SHA)
    acc = defaultdict(list)
    for r in f1:
        acc[r["A"]].append(float(r["Bp"]) / r["A"])
    K.SBAR.update({A: sum(v) / len(v) for A, v in acc.items()})
    out = {"AME": G.drops(f1, [r["Ba"] for r in f1]), "PROD": G.drops(f1, [r["Bp"] for r in f1])}
    full = -(P.Q0 - 1)
    arms = {"H1_C_full": float(full), "H2_C_half": float(full / 2), "H0_C_zero": 0.0}
    for name, C in arms.items():
        print(name, C, flush=True)
        dB = shell_dB_C(f1, 1.2, F.LAM / 2, C)
        out[name] = G.drops(f1, [r["Bp"] + d for r, d in zip(f1, dB)])
    flat = {a: {str(n): (P._fmt(g) if g is not None else None) for n, (g, c) in t.items()} for a, t in out.items()}
    for a, t in flat.items():
        print(a, t, flush=True)
    g = {a: {n: t[n][0] for n in G.MAGIC_N} for a, t in out.items()}
    ame, h1, h2, h0 = g["AME"], g["H1_C_full"], g["H2_C_half"], g["H0_C_zero"]
    dev = lambda h: mp.fsum(abs(h[n] - ame[n]) for n in (50, 82, 126))
    preds = {
        "P37": abs(h2[126] - ame[126]) < abs(h1[126] - ame[126]),
        "P38": h2[50] >= mp.mpf("2.5") and h2[82] >= mp.mpf("2.5"),
        "P39": dev(h2) < dev(h1),
        "P40": h0[50] < mp.mpf("1.5") and h0[82] < mp.mpf("1.5"),
    }
    print("predictions", preds, flush=True)
    w = WitnessBuilder("shell-coulomb-attribution-half-c-gap", engine="mpmath")
    w.set_description("D20: S2n drop G(N) at N = 20, 28, 50, 82, 126 with the D19 k = 2 shell term at l.s coefficient "
                      "C = -(q0-1), -(q0-1)/2 and 0; AME2020 comparison only; nothing wired.")
    w.add_data("G_MeV", flat)
    w.add_data("C_arms", {k: P._fmt(mp.mpf(repr(v))) for k, v in arms.items()})
    for k, v in preds.items():
        w.add_assertion(f"prediction_{k}", 1 if v else 0, 1, tolerance=0, source="PREREGISTRATION.md addendum D20")
    w.save()


if __name__ == "__main__":
    main()
