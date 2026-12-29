#!/usr/bin/env python3
"""D21 (preregistered addendum 2026-12-07 01:55Z): spin-orbit as the surface derivative of the corpus well.

V_so(r) = C * hw(A) * (l.s) * (1/r) V'(r) / (m w^2), C = -(q0-1), m w^2 = hw^2 / (hbar^2/m); equal to the D19 constant-C arm in the
oscillator limit. First-order shift <u_nl|V_so|u_nl> on the radial eigenvectors of the same finite-difference Hamiltonian.
Level machinery float64 as in D11-D20 (diagnostic); statistics mpmath. AME2020 comparison only. Nothing fitted or wired.
"""
from __future__ import annotations

from collections import defaultdict
from pathlib import Path
import math
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
import numpy as np  # noqa: E402
import shell_coulomb_attribution_probe as P  # noqa: E402
import folded_yukawa_probe as F  # noqa: E402
import kruppa_radius_probe as K  # noqa: E402
import shell_energy_scale_probe as S  # noqa: E402
import surface_gap_probe as G  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

set_compute_dps()
C_CORPUS = float(-(P.Q0 - 1))


def well(A, rng):
    """Grid, step and the D12a folded well exactly as kruppa_radius_probe.box_levels builds it."""
    r0 = F.LAM
    R = r0 * A ** (1.0 / 3.0)
    Rb = R + 8 * F.LAM
    n = int(Rb * F.NGRID_PER_FM)
    h = Rb / (n + 1)
    r = h * np.arange(1, n + 1)
    rho = 3.0 / (4.0 * math.pi * r0 ** 3)
    kF = (3.0 * math.pi ** 2 * rho / 2.0) ** (1.0 / 3.0)
    V0 = F.HB2M * kF ** 2 / 2.0 + K.SBAR[A]
    V = -V0 * F.fold_shape(r, R, rng) / F.fold_shape(np.array([0.0]), R, rng)[0]
    return r, h, V


def radial_states(V, h, l):
    n = len(V)
    r = h * np.arange(1, n + 1)
    diag = F.HB2M / h ** 2 + V + F.HB2M * l * (l + 1) / (2.0 * r ** 2)
    off = np.full(n - 1, -F.HB2M / (2.0 * h ** 2))
    return np.linalg.eigh(np.diag(diag) + np.diag(off, 1) + np.diag(off, -1))


def profile(A, rng):
    """(1/r) V'(r) / (m w^2) on the grid."""
    r, h, V = well(A, rng)
    hw = float(P.hbar_omega(A))
    return r, h, V, np.gradient(V, h) / r / (hw ** 2 / F.HB2M)


def thomas_levels(A, C, rng):
    r, h, V, prof = profile(A, rng)
    hw = float(P.hbar_omega(A))
    es, ds = [], []
    for l in range(K.LMAX + 1):
        ev, U = radial_states(V, h, l)
        ev, U = ev[:40], U[:, :40]
        rho = np.einsum("ij,ij,i->j", U, U, prof)
        for tj2 in ([1] if l == 0 else [2 * l + 1, 2 * l - 1]):
            ls = l / 2 if tj2 == 2 * l + 1 else -(l + 1) / 2
            es.extend(ev + C * hw * ls * rho)
            ds.extend([tj2 + 1] * len(ev))
    o = np.argsort(es)
    return np.asarray(es)[o], np.asarray(ds)[o]


def rho_orbit(A, l, rng):
    r, h, V, prof = profile(A, rng)
    _, U = radial_states(V, h, l)
    return float(np.sum(U[:, 0] ** 2 * prof))


def main():
    f1 = S.rows_at(S.F1_SHA)
    acc = defaultdict(list)
    for r in f1:
        acc[r["A"]].append(float(r["Bp"]) / r["A"])
    K.SBAR.update({A: sum(v) / len(v) for A, v in acc.items()})
    rng = F.LAM / 2
    cache = {}

    def dE(A, n):
        if A not in cache:
            cache[A] = (thomas_levels(A, C_CORPUS, rng), K.box_levels(A, F.LAM, 0, True))
        return K.kruppa_dE(cache[A][0], cache[A][1], n, 1.2 * float(P.hbar_omega(A)))[0]

    dB = [mp.mpf(repr(-(dE(r["A"], r["Z"]) + dE(r["A"], r["N"])))) for r in f1]
    out = {"AME": G.drops(f1, [r["Ba"] for r in f1]),
           "THOMAS": G.drops(f1, [r["Bp"] + d for r, d in zip(f1, dB)])}
    flat = {a: {str(n): (P._fmt(g) if g is not None else None) for n, (g, c) in t.items()} for a, t in out.items()}
    rho = {"0p_A16": rho_orbit(16, 1, rng), "0g_A90": rho_orbit(90, 4, rng),
           "0h_A132": rho_orbit(132, 5, rng), "0i_A208": rho_orbit(208, 6, rng)}
    rho_mp = {k: mp.mpf(repr(v)) for k, v in rho.items()}
    print(flat, {k: P._fmt(v) for k, v in rho_mp.items()}, flush=True)
    g = {a: {n: t[n][0] for n in G.MAGIC_N} for a, t in out.items()}
    ame, th = g["AME"], g["THOMAS"]
    preds = {
        "P41": th[50] >= mp.mpf("2.5") and th[82] >= mp.mpf("2.5"),
        "P42": abs(th[126] - ame[126]) < mp.mpf("4.86"),
        "P43": mp.fsum(abs(th[n] - ame[n]) for n in (50, 82, 126)) < mp.mpf("6.68"),
        "P44": mp.mpf("0.35") <= rho_mp["0p_A16"] <= mp.mpf("0.65"),
        "P45": rho_mp["0i_A208"] < rho_mp["0g_A90"],
    }
    print("predictions", preds, flush=True)
    w = WitnessBuilder("shell-coulomb-attribution-thomas-profile", engine="mpmath")
    w.set_description("D21: S2n drop G(N) with the spin-orbit in Thomas form (1/r)V' of the D12a k = 2 well, normalised to the "
                      "corpus C in the oscillator limit; profile ratios per orbit; AME2020 comparison only; nothing wired.")
    w.add_data("G_MeV", flat)
    w.add_data("rho_orbit", {k: P._fmt(v) for k, v in rho_mp.items()})
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    from preregistered_outcome import record_predictions  # noqa: E402
    record_predictions(w, preds, Path(__file__).resolve().parent / "PREREGISTRATION.md", source="PREREGISTRATION.md addendum D21")
    w.save()


if __name__ == "__main__":
    main()
