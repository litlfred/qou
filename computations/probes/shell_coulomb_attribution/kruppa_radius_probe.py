#!/usr/bin/env python3
"""D11 (preregistered addendum 2026-12-04 16:05Z; owner card "Yes, as a labelled diagnostic").

D9b geometry (Yukawa fold of range lambda_bar_pi, corpus C = -(q0 - 1) on l.s) with the
continuum-safe Strutinsky smoothing of Kruppa (1998): the smoothed box levels of the free box
(V = 0, same box, same l) are subtracted from the smoothed box levels of V.
D11a: production radius lambda_bar_pi * A^(1/3).
D11b: literature radius 1.2 fm * A^(1/3) -- a FITTED constant, comparison only (a Reading).
D11c: corpus alpha-WKB FCC packing radius 1.172 fm (Table 3.5a), not the production law.
Level positions and smoothing are float64 (diagnostic); comparison statistics are mpmath.
AME2020 is the comparison boundary only. Nothing is wired.
"""
from __future__ import annotations

from collections import defaultdict
from pathlib import Path
import math
import sys

import numpy as np

sys.path.insert(0, str(Path(__file__).resolve().parent))
import shell_coulomb_attribution_probe as P  # noqa: E402
import folded_yukawa_probe as F  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

mp.dps = 30
LMAX = 16
R0_LIT_FM = 1.2  # literature radius constant (fitted; D11b comparison only)
# corpus alpha-WKB FCC packing radius (Table 3.5a): (3/(4 pi sqrt 2))^(1/3) * (3/2) lambda_bar_pi
R0_FCC_FM = float(mp.cbrt(3 / (4 * mp.pi * mp.sqrt(2))) * mp.mpf(3) / 2 * P.ce.LAMBDA_BAR_PI_FM)
LAG2 = (15 / 8, -5 / 2, 1 / 2)
SQPI = math.sqrt(math.pi)


def cum(t):
    """(int_{-inf}^t f, int_{-inf}^t u f), f = pi^{-1/2} e^{-u^2} L_2^{1/2}(u^2); float, vectorised."""
    t = np.asarray(t, dtype=float)
    e = np.exp(-t * t)
    erf = np.vectorize(math.erf)(t)
    I = [SQPI / 2 * (1 + erf), -e / 2]
    for k in range(2, 6):
        I.append((k - 1) / 2 * I[k - 2] - t ** (k - 1) * e / 2)
    n0 = sum(LAG2[j] * I[2 * j] for j in range(3)) / SQPI
    n1 = sum(LAG2[j] * I[2 * j + 1] for j in range(3)) / SQPI
    return n0, n1


def box_levels(A, r0, C, free, rng=None):
    """(energies, degeneracies) of all box levels with l <= LMAX, 40 radial states each."""
    R = r0 * A ** (1.0 / 3.0)
    Rb = R + 8 * F.LAM
    n = int(Rb * F.NGRID_PER_FM)
    h = Rb / (n + 1)
    r = h * np.arange(1, n + 1)
    if free:
        V = np.zeros(n)
    else:
        rho = 3.0 / (4.0 * math.pi * r0 ** 3)
        kF = (3.0 * math.pi ** 2 * rho / 2.0) ** (1.0 / 3.0)
        V0 = F.HB2M * kF ** 2 / 2.0 + SBAR[A]
        rng = F.LAM if rng is None else rng
        V = -V0 * F.fold_shape(r, R, rng) / F.fold_shape(np.array([0.0]), R, rng)[0]
    hw = float(P.hbar_omega(A))
    es, ds = [], []
    for l in range(LMAX + 1):
        ev = F.radial_levels(V, h, l)[:40]
        if C == 0 or free:
            es.extend(ev)
            ds.extend([2 * (2 * l + 1)] * len(ev))
            continue
        for tj2 in ([1] if l == 0 else [2 * l + 1, 2 * l - 1]):
            ls = l / 2 if tj2 == 2 * l + 1 else -(l + 1) / 2
            es.extend(ev + C * hw * ls)
            ds.extend([tj2 + 1] * len(ev))
    o = np.argsort(es)
    return np.asarray(es)[o], np.asarray(ds)[o]


def kruppa_dE(lv, lv0, npart, gamma):
    e, d = lv
    e0, d0 = lv0
    # common energy cut for both spectra, 5 gamma above threshold or the 420th state
    cut = max(float(e[np.searchsorted(np.cumsum(d), 420)]), 0.0) + 5 * gamma
    m, m0 = e <= cut, e0 <= cut
    e, d, e0, d0 = e[m], d[m], e0[m0], d0[m0]
    left, S = npart, 0.0
    for ei, di in zip(e, d):
        take = min(di, left)
        S += take * ei
        left -= take
        if left == 0:
            break

    def Nt(lam):
        return float(np.dot(d, cum((lam - e) / gamma)[0]) - np.dot(d0, cum((lam - e0) / gamma)[0]))

    lo, hi = e[0] - 6 * gamma, cut - 4 * gamma
    for _ in range(100):
        mid = (lo + hi) / 2
        if Nt(mid) < npart:
            lo = mid
        else:
            hi = mid
    lam = (lo + hi) / 2
    a0, a1 = cum((lam - e) / gamma)
    b0, b1 = cum((lam - e0) / gamma)
    Et = float(np.dot(d, e * a0 + gamma * a1) - np.dot(d0, e0 * b0 + gamma * b1))
    nbound = int(d[e < 0].sum())
    return float(S - Et), nbound



# ── mpmath twins (owner ruling 2026-12-27: port the shell solver to mpmath) ──
# Same continuum-safe Strutinsky as `cum` / `box_levels` / `kruppa_dE`, in mpf.
# The Fermi level is the exact root of N(lam) = npart, found by a bracketed
# Anderson-Bjorck solve instead of 100 float halvings.
_LAG2_MP = (mp.mpf(15) / 8, mp.mpf(-5) / 2, mp.mpf(1) / 2)


def cum_mp(t):
    """`cum` for one point, in mpf."""
    t = mp.mpf(t)
    e = mp.exp(-t * t)
    sq = mp.sqrt(mp.pi)
    I = [sq / 2 * (1 + mp.erf(t)), -e / 2]
    for k in range(2, 6):
        I.append(mp.mpf(k - 1) / 2 * I[k - 2] - t ** (k - 1) * e / 2)
    n0 = mp.fsum(_LAG2_MP[j] * I[2 * j] for j in range(3)) / sq
    n1 = mp.fsum(_LAG2_MP[j] * I[2 * j + 1] for j in range(3)) / sq
    return n0, n1


def box_levels_mp(A, r0, C, free, rng=None):
    """`box_levels` in mpf: (energies, degeneracies), sorted."""
    r0 = mp.mpf(r0)
    lam_pi = mp.mpf(P.ce.LAMBDA_BAR_PI_FM)
    R = r0 * mp.cbrt(A)
    Rb = R + 8 * lam_pi
    n = int(Rb * F.NGRID_PER_FM)
    h = Rb / (n + 1)
    if free:
        V = [mp.mpf(0)] * n
    else:
        rho = 3 / (4 * mp.pi * r0 ** 3)
        kF = mp.cbrt(3 * mp.pi ** 2 * rho / 2)
        hb2m = mp.mpf(P.ce.HBAR_C_MEV_FM) ** 2 / mp.mpf(P.M_NUCLEON_MEV)
        V0 = hb2m * kF ** 2 / 2 + mp.mpf(SBAR[A])
        rng = lam_pi if rng is None else mp.mpf(rng)
        f0 = F.fold_shape_mp(0, R, rng)
        V = [-V0 * F.fold_shape_mp(h * (i + 1), R, rng) / f0 for i in range(n)]
    hw = P.hbar_omega(A)
    C = mp.mpf(C)
    lv = []
    for l in range(LMAX + 1):
        ev = F.radial_levels_mp(V, h, l, 40)
        if C == 0 or free:
            lv.extend((e, 2 * (2 * l + 1)) for e in ev)
            continue
        for tj2 in ([1] if l == 0 else [2 * l + 1, 2 * l - 1]):
            ls = mp.mpf(l) / 2 if tj2 == 2 * l + 1 else -mp.mpf(l + 1) / 2
            lv.extend((e + C * hw * ls, tj2 + 1) for e in ev)
    lv.sort(key=lambda t: t[0])
    return [e for e, _ in lv], [d for _, d in lv]


def kruppa_dE_mp(lv, lv0, npart, gamma):
    """`kruppa_dE` in mpf: (shell correction, bound-level count)."""
    e, d = lv
    e0, d0 = lv0
    gamma = mp.mpf(gamma)
    acc, idx = 0, len(e) - 1
    for i, di in enumerate(d):
        acc += di
        if acc >= 420:
            idx = i
            break
    cut = max(e[idx], mp.mpf(0)) + 5 * gamma
    keep = [(a, b) for a, b in zip(e, d) if a <= cut]
    keep0 = [(a, b) for a, b in zip(e0, d0) if a <= cut]
    left, S = npart, mp.mpf(0)
    for ei, di in keep:
        take = min(di, left)
        S += take * ei
        left -= take
        if left == 0:
            break

    def Nt(lam):
        return (mp.fsum(di * cum_mp((lam - ei) / gamma)[0] for ei, di in keep)
                - mp.fsum(di * cum_mp((lam - ei) / gamma)[0] for ei, di in keep0) - npart)

    lo, hi = keep[0][0] - 6 * gamma, cut - 4 * gamma
    lam = mp.findroot(Nt, (lo, hi), solver="anderson")
    Et = mp.mpf(0)
    for ei, di in keep:
        a0, a1 = cum_mp((lam - ei) / gamma)
        Et += di * (ei * a0 + gamma * a1)
    for ei, di in keep0:
        b0, b1 = cum_mp((lam - ei) / gamma)
        Et -= di * (ei * b0 + gamma * b1)
    nbound = sum(di for ei, di in keep if ei < 0)
    return S - Et, nbound

SBAR = {}


def run(rows, rt, r0, C, rng=None):
    cache = {}

    def dE(A, n):
        if A not in cache:
            cache[A] = (box_levels(A, r0, C, False, rng), box_levels(A, r0, 0, True))
        g = 1.2 * float(P.hbar_omega(A))
        return kruppa_dE(cache[A][0], cache[A][1], n, g)

    dB, short = [], 0
    for i, r in enumerate(rows):
        if i % 500 == 0:
            print(f"  r0={r0:.4f} row {i}/{len(rows)}", flush=True)
        (a, nbz), (b, nbn) = dE(r["A"], r["Z"]), dE(r["A"], r["N"])
        short += (nbz < r["Z"]) + (nbn < r["N"])
        dB.append(mp.mpf(repr(float(-(a + b)))))
    new = [x + y for x, y in zip(rt, dB)]
    hv = [i for i, r in enumerate(rows) if r["A"] > 40]
    lt = [i for i, r in enumerate(rows) if r["A"] <= 40]
    hw208 = float(P.hbar_omega(208))
    lv208 = cache.get(208) or (box_levels(208, r0, C, False, rng), box_levels(208, r0, 0, True))
    pb = [i for i, r in enumerate(rows) if r["Z"] == 82 and r["N"] == 126]
    return dict(
        dE_magic_A208_hw={n: mp.mpf(repr(float(kruppa_dE(lv208[0], lv208[1], n, 1.2 * hw208)[0] / hw208)))
                          for n in (8, 20, 28, 40, 50, 82, 126)},
        bound_levels_A208=kruppa_dE(lv208[0], lv208[1], 126, 1.2 * hw208)[1],
        species_short_of_bound_levels=short,
        rms_heavy_before=P.rms([rt[i] for i in hv]), rms_heavy_after=P.rms([new[i] for i in hv]),
        rms_light_before=P.rms([rt[i] for i in lt]), rms_light_after=P.rms([new[i] for i in lt]),
        dB_Pb208=dB[pb[0]] if pb else None,
    )


def main():
    rows = P.load_rows()
    heavy = [r for r in rows if r["A"] >= 16]
    acc = defaultdict(list)
    for r in heavy:
        acc[r["A"]].append(float(r["Bp"]) / r["A"])
    SBAR.update({A: sum(v) / len(v) for A, v in acc.items()})
    res = [r["Bp"] - r["Ba"] for r in heavy]
    X = [P.smooth_basis(r) for r in heavy]
    coef = P.lstsq(X, res)
    rt = [a - mp.fsum(c * x for c, x in zip(coef, xr)) for a, xr in zip(res, X)]
    C = float(-(P.Q0 - 1))
    out = {"D11a_kruppa_production_radius": run(heavy, rt, F.LAM, C),
           "D11b_kruppa_literature_radius_FITTED": run(heavy, rt, R0_LIT_FM, C),
           "D11c_kruppa_corpus_fcc_packing_radius": run(heavy, rt, R0_FCC_FM, C)}
    for k, v in out.items():
        print(k)
        for kk, vv in v.items():
            print("  ", kk, P._fmt(vv))
    a, b = out["D11a_kruppa_production_radius"], out["D11b_kruppa_literature_radius_FITTED"]
    c = out["D11c_kruppa_corpus_fcc_packing_radius"]
    preds = {
        "P15": a["rms_light_after"] < 15 and a["rms_heavy_after"] >= a["rms_heavy_before"],
        "P16": b["rms_heavy_after"] < b["rms_heavy_before"]
        and all(b["dE_magic_A208_hw"][n] < 0 for n in (28, 50, 82, 126)),
        "P17": c["rms_heavy_after"] < c["rms_heavy_before"]
        and all(c["dE_magic_A208_hw"][n] < 0 for n in (28, 50, 82, 126)),
    }
    print("predictions", preds)
    w = WitnessBuilder("shell-coulomb-attribution-kruppa-radius", engine="mpmath")
    w.set_description("D11: continuum-safe (Kruppa) Strutinsky for the folded-Yukawa well with corpus C, "
                      "at the production radius and at the fitted literature radius (Reading); nothing wired.")
    # float64-intentional: level positions come from a float64 finite-difference radial solve
    # (grid h = 1/12 fm); the discretisation error dominates float64 rounding, so the witness
    # values are diagnostic level-structure numbers, never exact or scored quantities.
    for k, v in P._fmt(out).items():  # float64-intentional (see comment above)
        w.add_data(k, v)
    for k, v in preds.items():
        w.add_assertion(f"prediction_{k}", 1 if v else 0, 1, tolerance=0,
                        source="PREREGISTRATION.md addendum D11")
    w.save()


if __name__ == "__main__":
    main()
