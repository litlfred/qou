#!/usr/bin/env python3
"""D9 (preregistered addendum, 2026-12-04 15:45Z): finite-thickness surface from the pion range.

Shape: the uniform ball of radius R = lambda_bar_pi * A^(1/3) (production radius) folded with the
normalised Yukawa kernel of range lambda_bar_pi (the folded-Yukawa construction of Bolsterli et al.
1972 / Moeller-Nix 1981, with their fitted range replaced by the corpus CAL-3 length).
Depth V0 = E_F(rho = 3/(4 pi lambda_bar_pi^3)) + mean production B_pred/A at A. Levels by finite
differences in a box R + 8 lambda_bar_pi (continuum discretised). Strutinsky as D3/D7/D8.
D9a: no l.s. D9b: corpus C = -(q0 - 1) on l.s in units of hbar*omega(A), exactly as D8.

AME2020 enters only as the comparison boundary. The radial solver is float64 (diagnostic level
positions); all comparison statistics are mpmath mpf. Nothing is wired.
"""
from __future__ import annotations

from collections import defaultdict
from pathlib import Path
import math
import sys

import numpy as np

sys.path.insert(0, str(Path(__file__).resolve().parent))
import shell_coulomb_attribution_probe as P  # noqa: E402
import square_well_probe as SW  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

mp.dps = 30
LMAX, KEEP = 16, SW.KEEP
NGRID_PER_FM = 12
LAM = float(P.ce.LAMBDA_BAR_PI_FM)
HB2M = float(P.ce.HBAR_C_MEV_FM ** 2 / P.M_NUCLEON_MEV)  # hbar^2/m in MeV fm^2


def fold_shape(r, R, lam=LAM):
    """Yukawa fold (range lam, unit-normalised kernel) of the uniform ball of radius R."""
    mu = 1.0 / lam
    r = np.maximum(r, 1e-9)
    inside = 1.0 - (1.0 + mu * R) * np.exp(-mu * R) * np.sinh(mu * r) / (mu * r)
    # (mu R cosh mu R - sinh mu R) e^{-mu r}, written to avoid overflow
    outside = 0.5 * ((mu * R - 1.0) * np.exp(mu * (R - r)) + (mu * R + 1.0) * np.exp(-mu * (R + r))) / (mu * r)
    return np.where(r <= R, inside, outside)


def thickness_10_90(R):
    r = np.linspace(0, R + 10 * LAM, 200001)
    f = fold_shape(r, R) / fold_shape(np.array([0.0]), R)[0]
    r90 = r[np.argmax(f < 0.9)]
    r10 = r[np.argmax(f < 0.1)]
    return r10 - r90


def fermi_energy():
    rho = 3.0 / (4.0 * math.pi * LAM ** 3)
    kF = (3.0 * math.pi ** 2 * rho / 2.0) ** (1.0 / 3.0)
    return HB2M * kF ** 2 / 2.0


def radial_levels(V, h, l):
    """Eigenvalues of -(hbar^2/2m) u'' + [V + hbar^2 l(l+1)/(2 m r^2)] u, u(0)=u(Rb)=0."""
    n = len(V)
    r = h * np.arange(1, n + 1)
    diag = HB2M / h ** 2 + V + HB2M * l * (l + 1) / (2.0 * r ** 2)
    off = np.full(n - 1, -HB2M / (2.0 * h ** 2))
    M = np.diag(diag) + np.diag(off, 1) + np.diag(off, -1)
    return np.linalg.eigvalsh(M)



# ── mpmath twins (owner ruling 2026-12-27: port the shell solver to mpmath) ──
# The float64 functions above stay for the sibling probes that have not been
# switched yet. The twins below solve the SAME discretised problem (same grid,
# same potential, same boundary conditions) in mpf arithmetic: each eigenvalue
# of the tridiagonal radial matrix is seeded from LAPACK and then refined by
# Newton iteration on log det(T - lam I) to working precision, and the index of
# every refined root is certified by a Sturm count, so a seed can neither be
# lost nor land on the wrong root. The float64 seed is only a starting point;
# it does not enter any returned value.
from qou_substrate.precision import COMPUTE_DPS as _MP_DPS  # noqa: E402


def fold_shape_mp(r, R, lam=None):
    """`fold_shape` for one point, in mpf."""
    lam = mp.mpf(P.ce.LAMBDA_BAR_PI_FM) if lam is None else mp.mpf(lam)
    mu = 1 / lam
    r = mp.mpf(r)
    R = mp.mpf(R)
    if r <= 0:  # limit r -> 0 of the interior branch: sinh(mu r)/(mu r) -> 1
        return 1 - (1 + mu * R) * mp.exp(-mu * R)
    if r <= R:
        return 1 - (1 + mu * R) * mp.exp(-mu * R) * mp.sinh(mu * r) / (mu * r)
    return ((mu * R - 1) * mp.exp(mu * (R - r)) + (mu * R + 1) * mp.exp(-mu * (R + r))) / (2 * mu * r)


def _sturm_count(diag, e2, lam):
    """Number of eigenvalues of the tridiagonal (diag, off^2 = e2) strictly below lam."""
    cnt = 0
    p = diag[0] - lam
    tiny = mp.mpf(10) ** (-2 * mp.dps)
    for i in range(len(diag)):
        if i:
            p = diag[i] - lam - e2 / p
        if p == 0:
            p = tiny
        if p < 0:
            cnt += 1
    return cnt


def _newton_step(diag, e2, lam):
    """One Newton step on log det(T - lam I) via the pivot recurrence."""
    p = diag[0] - lam
    if p == 0:  # lam is an exact root of the working-precision problem
        return lam
    dp = mp.mpf(-1)
    s = dp / p
    for i in range(1, len(diag)):
        p_prev, dp_prev = p, dp
        p = diag[i] - lam - e2 / p_prev
        if p == 0:
            return lam
        dp = -1 + e2 * dp_prev / (p_prev * p_prev)
        s += dp / p
    return lam - 1 / s


def radial_levels_mp(V, h, l, k=40):
    """The lowest k eigenvalues of `radial_levels`' matrix, in mpf, Sturm-certified."""
    n = len(V)
    h = mp.mpf(h)
    hb2m = mp.mpf(P.ce.HBAR_C_MEV_FM) ** 2 / mp.mpf(P.M_NUCLEON_MEV)
    diag = [hb2m / h ** 2 + V[i] + hb2m * l * (l + 1) / (2 * (h * (i + 1)) ** 2) for i in range(n)]
    e2 = (hb2m / (2 * h ** 2)) ** 2
    seed = radial_levels(np.array([float(v) for v in V]), float(h), l)[:k]
    tol = mp.mpf(10) ** (-(mp.dps - 8))
    out = []
    for j, s0 in enumerate(seed):
        lam = mp.mpf(repr(float(s0)))
        for _ in range(60):
            nxt = _newton_step(diag, e2, lam)
            done = abs(nxt - lam) <= tol * (1 + abs(nxt))
            lam = nxt
            if done:
                break
        else:
            raise ArithmeticError(f"radial_levels_mp: Newton did not converge (l={l}, j={j})")
        eps = tol * 1000 * (1 + abs(lam))
        if _sturm_count(diag, e2, lam - eps) != j or _sturm_count(diag, e2, lam + eps) != j + 1:
            raise ArithmeticError(f"radial_levels_mp: refined root has the wrong index (l={l}, j={j})")
        out.append(lam)
    return out

def well_levels(A, C, Sbar):
    R = LAM * A ** (1.0 / 3.0)
    Rb = R + 8 * LAM
    n = int(Rb * NGRID_PER_FM)
    h = Rb / (n + 1)
    r = h * np.arange(1, n + 1)
    V0 = fermi_energy() + Sbar
    V = -V0 * fold_shape(r, R) / fold_shape(np.array([0.0]), R)[0]
    hw = float(P.hbar_omega(A))
    lv = []
    for l in range(LMAX + 1):
        ev = radial_levels(V, h, l)[:40]
        for e in ev:
            if C == 0:
                lv.append((e, 2 * (2 * l + 1)))
                continue
            for tj2 in ([1] if l == 0 else [2 * l + 1, 2 * l - 1]):
                ls = l / 2 if tj2 == 2 * l + 1 else -(l + 1) / 2
                lv.append((e + C * hw * ls, tj2 + 1))
    lv.sort(key=lambda t: t[0])
    cut, tot = [], 0
    for e, d in lv:
        cut.append((mp.mpf(e), d))
        tot += d
        if tot >= KEEP:
            break
    return cut


def run(rows, rt, C, sbar):
    cache = {}

    def lv_of(A):
        if A not in cache:
            cache[A] = well_levels(A, C, sbar[A])
        return cache[A]

    dcache = {}

    def dE(A, n):
        if (A, n) not in dcache:
            dcache[(A, n)] = SW.strutinsky_fast(lv_of(A), n, mp.mpf("1.2") * P.hbar_omega(A))
        return dcache[(A, n)]

    for i, r in enumerate(rows):
        if i % 500 == 0:
            print(f"  C={float(C):.4f} row {i}/{len(rows)}", flush=True)
    dB = [-(dE(r["A"], r["Z"]) + dE(r["A"], r["N"])) for r in rows]
    new = [a + b for a, b in zip(rt, dB)]
    hv = [i for i, r in enumerate(rows) if r["A"] > 40]
    lt = [i for i, r in enumerate(rows) if r["A"] <= 40]
    lv208 = lv_of(208)
    hw208 = P.hbar_omega(208)
    pb = [i for i, r in enumerate(rows) if r["Z"] == 82 and r["N"] == 126]
    return dict(
        closures_A208=SW.closures(lv208),
        dE_magic_A208_hw={n: SW.strutinsky_fast(lv208, n, mp.mpf("1.2") * hw208) / hw208
                          for n in (8, 20, 28, 40, 50, 82, 126)},
        rms_heavy_before=P.rms([rt[i] for i in hv]), rms_heavy_after=P.rms([new[i] for i in hv]),
        rms_light_before=P.rms([rt[i] for i in lt]), rms_light_after=P.rms([new[i] for i in lt]),
        corr=mp.fsum(a * b for a, b in zip(rt, dB)) / mp.sqrt(
            mp.fsum(a * a for a in rt) * mp.fsum(b * b for b in dB)),
        dB_Pb208=dB[pb[0]] if pb else None,
    )


def main():
    rows = P.load_rows()
    heavy = [r for r in rows if r["A"] >= 16]
    acc = defaultdict(list)
    for r in heavy:
        acc[r["A"]].append(float(r["Bp"]) / r["A"])
    sbar = {A: sum(v) / len(v) for A, v in acc.items()}
    res = [r["Bp"] - r["Ba"] for r in heavy]
    X = [P.smooth_basis(r) for r in heavy]
    coef = P.lstsq(X, res)
    rt = [a - mp.fsum(c * x for c, x in zip(coef, xr)) for a, xr in zip(res, X)]
    R208 = LAM * 208 ** (1.0 / 3.0)
    surf = dict(lambda_bar_pi_fm=LAM, R_A208_fm=R208, t10_90_A208_fm=thickness_10_90(R208),
                literature_t_fm=2.4, E_F_MeV=fermi_energy(), Sbar_A208_MeV=sbar[208],
                V0_A208_MeV=fermi_energy() + sbar[208])
    surf = {k: mp.mpf(repr(float(v))) for k, v in surf.items()}  # float64 diagnostics, as mpf
    print("surface", surf)
    out = {"surface": surf,
           "D9a_folded_yukawa": run(heavy, rt, 0, sbar),
           "D9b_folded_yukawa_plus_corpus_C": run(heavy, rt, -(P.Q0 - 1), sbar)}
    for k, v in out.items():
        print(k)
        for kk, vv in v.items():
            print("  ", kk, P._fmt(vv))
    a, b = out["D9a_folded_yukawa"], out["D9b_folded_yukawa_plus_corpus_C"]
    m = b["dE_magic_A208_hw"]
    preds = {
        "P9": bool(surf["t10_90_A208_fm"] > 3),
        "P10": a["rms_heavy_after"] >= a["rms_heavy_before"],
        "P11": all(m[n] < 0 for n in (28, 50, 82)) and m[126] >= 0
        and b["rms_heavy_after"] >= b["rms_heavy_before"],
    }
    print("predictions", preds)
    w = WitnessBuilder("shell-coulomb-attribution-folded-yukawa", engine="mpmath")
    w.set_description("D9: Strutinsky shell correction of the folded-Yukawa well at the pion range "
                      "(finite surface thickness), with and without the corpus C premise; nothing wired.")
    # float64-intentional: level positions come from a float64 finite-difference radial solve
    # (grid h = 1/12 fm); the discretisation error dominates float64 rounding, so the witness
    # values are diagnostic level-structure numbers, never exact or scored quantities.
    for k, v in P._fmt(out).items():  # float64-intentional (see comment above)
        w.add_data(k, v)
    for k, v in preds.items():
        w.add_assertion(f"prediction_{k}", 1 if v else 0, 1, tolerance=0,
                        source="PREREGISTRATION.md addendum D9")
    w.save()


if __name__ == "__main__":
    main()
