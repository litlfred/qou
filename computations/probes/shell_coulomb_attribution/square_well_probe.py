#!/usr/bin/env python3
"""D7/D8 (preregistered addendum): Strutinsky shell correction for a sharp-surface nucleus.

Infinite spherical square well of radius R = lambda_bar_pi * A^(1/3) (the production radius),
levels hbar^2 x_{nl}^2 / (2 m R^2) with x_{nl} the zeros of j_l. D7: no l.s. D8: plus the
corpus spin-orbit strength C = -(q0 - 1) on l.s in units of hbar*omega(A) (the C premise of
QOU.MassTheory.RadialSpinOrbitReductionHypothesis; Conditional). No fitted constant.
AME2020 enters only as the comparison boundary. mpmath only.
"""
from __future__ import annotations

from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
import shell_coulomb_attribution_probe as P  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

mp.dps = 30
LMAX, NMAX, KEEP = 16, 9, 420


def bessel_zeros():
    """x_{nl}^2 for spherical j_l, l <= LMAX, n <= NMAX (A-independent)."""
    out = []
    for l in range(LMAX + 1):
        nu = mp.mpf(l) + mp.mpf(1) / 2
        for n in range(1, NMAX + 1):
            out.append((l, mp.besseljzero(nu, n) ** 2))
    return out


ZEROS = None


def strutinsky_fast(lv, npart, gamma, M=2):
    """Same quantity as P.strutinsky_dE; Fermi level by Newton instead of bisection."""
    if npart == 0:
        return mp.mpf(0)
    left, Ssum = npart, mp.mpf(0)
    for e, d in lv:
        take = min(d, left)
        Ssum += take * e
        left -= take
        if left == 0:
            break
    c = P.LAG[M]

    def dens(u):
        u2 = u * u
        return mp.exp(-u2) * mp.fsum(c[j] * u2 ** j for j in range(len(c))) / mp.sqrt(mp.pi)

    cum, lam = 0, lv[0][0]
    for e, d in lv:
        cum += d
        if cum >= npart:
            lam = e
            break
    for _ in range(60):
        N = mp.fsum(d * P._cum((lam - e) / gamma, M)[0] for e, d in lv)
        g = mp.fsum(d * dens((lam - e) / gamma) for e, d in lv) / gamma
        step = (N - npart) / g if g > 0 else -gamma
        step = max(min(step, gamma), -gamma)
        lam -= step
        if abs(step) < mp.mpf(10) ** (-20) * gamma:
            break
    Et = mp.mpf(0)
    for e, d in lv:
        n0, n1 = P._cum((lam - e) / gamma, M)
        Et += d * (e * n0 + gamma * n1)
    return Ssum - Et


def well_levels(A, C):
    """Levels in MeV for mass number A; C multiplies hbar*omega(A) * (l.s)."""
    R = P.ce.LAMBDA_BAR_PI_FM * mp.cbrt(A)
    e0 = P.ce.HBAR_C_MEV_FM ** 2 / (2 * P.M_NUCLEON_MEV * R ** 2)
    hw = P.hbar_omega(A)
    lv = []
    for l, x2 in ZEROS:
        if C == 0:
            lv.append((e0 * x2, 2 * (2 * l + 1)))
            continue
        for tj2 in ([1] if l == 0 else [2 * l + 1, 2 * l - 1]):
            ls = mp.mpf(l) / 2 if tj2 == 2 * l + 1 else -mp.mpf(l + 1) / 2
            lv.append((e0 * x2 + C * hw * ls, tj2 + 1))
    lv.sort(key=lambda t: t[0])
    cut, tot = [], 0
    for e, d in lv:
        cut.append((e, d))
        tot += d
        if tot >= KEEP:
            break
    return cut


def closures(lv, top=12):
    """Fillings at the largest gaps, gap measured relative to the local mean spacing."""
    cum, gaps = 0, []
    for i in range(len(lv) - 1):
        cum += lv[i][1]
        if cum > 260:
            break
        gaps.append((lv[i + 1][0] - lv[i][0], cum))
    gaps.sort(key=lambda t: -t[0])
    return sorted(c for _, c in gaps[:top])


def run(rows, rt, C):
    cache = {}

    def dE(A, n):
        key = (A, n)
        if key not in cache:
            cache[key] = strutinsky_fast(well_levels(A, C), n, mp.mpf("1.2") * P.hbar_omega(A))
        return cache[key]

    for i, r in enumerate(rows):
        if i % 250 == 0:
            print(f"  C={mp.nstr(C, 4)} row {i}/{len(rows)}", flush=True)
    dB = [-(dE(r["A"], r["Z"]) + dE(r["A"], r["N"])) for r in rows]
    new = [a + b for a, b in zip(rt, dB)]
    hv = [i for i, r in enumerate(rows) if r["A"] > 40]
    lt = [i for i, r in enumerate(rows) if r["A"] <= 40]
    lv208 = well_levels(208, C)
    hw208 = P.hbar_omega(208)
    pb = [i for i, r in enumerate(rows) if r["Z"] == 82 and r["N"] == 126]
    return dict(
        closures_A208=closures(lv208),
        dE_magic_A208_hw={n: strutinsky_fast(lv208, n, mp.mpf("1.2") * hw208) / hw208
                          for n in (8, 20, 28, 40, 50, 82, 126)},
        rms_heavy_before=P.rms([rt[i] for i in hv]), rms_heavy_after=P.rms([new[i] for i in hv]),
        rms_light_before=P.rms([rt[i] for i in lt]), rms_light_after=P.rms([new[i] for i in lt]),
        corr=mp.fsum(a * b for a, b in zip(rt, dB)) / mp.sqrt(
            mp.fsum(a * a for a in rt) * mp.fsum(b * b for b in dB)),
        dB_Pb208=dB[pb[0]] if pb else None,
    )


REGISTERED_INPUTS = "2c857ac5c129c43551ee61c9a21f0219ed653135"  # commit of the registered run (owner ruling 2026-12-27)


def main():
    P.pin_inputs(REGISTERED_INPUTS)
    global ZEROS
    ZEROS = bessel_zeros()
    rows = P.load_rows()
    heavy = [r for r in rows if r["A"] >= 16]
    res = [r["Bp"] - r["Ba"] for r in heavy]
    X = [P.smooth_basis(r) for r in heavy]
    coef = P.lstsq(X, res)
    rt = [a - mp.fsum(c * x for c, x in zip(coef, xr)) for a, xr in zip(res, X)]
    out = {"D7_square_well": run(heavy, rt, mp.mpf(0)),
           "D8_square_well_plus_corpus_C": run(heavy, rt, -(P.Q0 - 1))}
    for k, v in out.items():
        print(k)
        for kk, vv in v.items():
            print("  ", kk, P._fmt(vv))
    hv = out["D8_square_well_plus_corpus_C"]
    d7 = out["D7_square_well"]
    preds = {
        "P7": d7["rms_heavy_after"] >= d7["rms_heavy_before"],
        "P8": all(hv["dE_magic_A208_hw"][n] < 0 for n in (28, 50, 82, 126))
        and hv["rms_heavy_after"] < hv["rms_heavy_before"],
    }
    print("predictions", preds)
    w = WitnessBuilder("shell-coulomb-attribution-square-well", engine="mpmath")
    w.set_description("D7/D8: Strutinsky shell correction of a sharp-surface (square-well) nucleus "
                      "at the production radius, with and without the corpus C premise; nothing wired.")
    for k, v in P._fmt(out).items():
        w.add_data(k, v)
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    from preregistered_outcome import record_predictions  # noqa: E402
    record_predictions(w, preds, Path(__file__).resolve().parent / "PREREGISTRATION.md", source="PREREGISTRATION.md addendum D7/D8")
    w.save()

if __name__ == "__main__":
    main()
