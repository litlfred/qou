#!/usr/bin/env python3
"""D18 (preregistered addendum 2026-12-05): quadrupole-deformed folded-Yukawa shell well.

The corpus sharp surface R is deformed to R'(1 + beta Y20), R' = R (1 + 3 beta^2/(4 pi))^(-1/3).
The same Yukawa fold (range lambda_bar_pi / 2) of the deformed ball has the spherical part
V_sph(r; R') and the exact first-order quadrupole part
    dV(r) Y20,  dV(r) = -(V0/f(0)) mu^3 R'^3 beta i2(mu r<) k2(mu r>),
(i0 = sinh x/x, k0 = e^-x/x). The Hamiltonian is diagonalised per Omega in the spherical box
basis of D12a (spin-orbit kept spherical, corpus C). Kruppa-Strutinsky shell energy as D12a.
Selection: beta* = argmin over the grid of dE_Z + dE_N (zero-stiffness arm of
QOU.Nuclear.DeformedShellQuadrupole.DeformedShellSelectionHypothesis). No fitted constant.
Level positions are float64 (diagnostic, as D11-D17); statistics are mpmath.
AME2020 is the comparison boundary only. Nothing is wired.
"""
from __future__ import annotations

from collections import defaultdict
from functools import lru_cache
import math
from pathlib import Path
import sys
import time

import numpy as np

sys.path.insert(0, str(Path(__file__).resolve().parent))
import shell_coulomb_attribution_probe as P  # noqa: E402
import folded_yukawa_probe as F  # noqa: E402
import kruppa_radius_probe as K  # noqa: E402
import shell_energy_scale_probe as S  # noqa: E402
import frdm_refit_probe as R  # noqa: E402
import oes_level_spacing_probe as O  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from sympy import Rational  # noqa: E402
from sympy.physics.wigner import clebsch_gordan, gaunt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

set_compute_dps(30)
BETAS = (-0.30, -0.20, -0.10, 0.0, 0.05, 0.10, 0.15, 0.20, 0.25, 0.30, 0.35, 0.40, 0.45)
MARGIN_MEV = 40.0
GAMMA_REL = 1.2
MAGIC_DOUBLE = ((8, 8), (20, 20), (20, 28), (50, 82), (82, 126))


def i2s(x):
    """e^-x i2(x), i2(x) = (3/x^2 + 1) sinh x / x - 3 cosh x / x^2."""
    x = np.asarray(x, dtype=float)
    small = x < 0.5
    xs = np.where(small, 0.5, x)
    e2 = np.exp(-2 * xs)
    big = (3 / xs ** 2 + 1) * (1 - e2) / (2 * xs) - 3 * (1 + e2) / (2 * xs ** 2)
    ser = np.exp(-x) * x ** 2 / 15 * (1 + x ** 2 / 14 + x ** 4 / 504)
    return np.where(small, ser, big)


def k2s(y):
    """e^y k2(y), k2(y) = e^-y / y (1 + 3/y + 3/y^2)."""
    y = np.asarray(y, dtype=float)
    return (1 + 3 / y + 3 / y ** 2) / y


def quad_profile(r, Rp, rng):
    """mu^3 Rp^3 i2(mu r<) k2(mu r>) (fold of the unit Y20 surface layer, per unit beta)."""
    mu = 1.0 / rng
    lo, hi = np.minimum(r, Rp), np.maximum(r, Rp)
    return mu ** 3 * Rp ** 3 * i2s(mu * lo) * k2s(mu * hi) * np.exp(mu * (lo - hi))


@lru_cache(maxsize=None)
def ang(l1, j21, l2, j22, om2):
    """<l1 j1 Omega | Y20 | l2 j2 Omega>, j and Omega given doubled."""
    if (l1 + l2) % 2 or abs(l1 - l2) > 2:
        return 0.0
    tot = 0
    for s2 in (1, -1):
        m2 = om2 - s2
        if m2 % 2:
            continue
        m = m2 // 2
        if abs(m) > l1 or abs(m) > l2:
            continue
        c1 = clebsch_gordan(l1, Rational(1, 2), Rational(j21, 2), m, Rational(s2, 2), Rational(om2, 2))
        c2 = clebsch_gordan(l2, Rational(1, 2), Rational(j22, 2), m, Rational(s2, 2), Rational(om2, 2))
        if c1 == 0 or c2 == 0:
            continue
        tot += c1 * c2 * (-1) ** m * gaunt(l1, 2, l2, -m, 0, m)
    return float(tot)


class Well:
    """Spherical D12a box basis at mass A plus the radial pieces of the deformed well."""

    def __init__(self, A, C, rng):
        self.A, self.rng = A, rng
        R0 = F.LAM * A ** (1.0 / 3.0)
        self.R0 = R0
        Rb = R0 + 8 * F.LAM
        n = int(Rb * F.NGRID_PER_FM)
        h = Rb / (n + 1)
        self.r = r = h * np.arange(1, n + 1)
        self.h = h
        rho = 3.0 / (4.0 * math.pi * F.LAM ** 3)
        kF = (3.0 * math.pi ** 2 * rho / 2.0) ** (1.0 / 3.0)
        self.V0 = F.HB2M * kF ** 2 / 2.0 + K.SBAR[A]
        self.f0 = F.fold_shape(np.array([0.0]), R0, rng)[0]
        V = -self.V0 * F.fold_shape(r, R0, rng) / self.f0
        self.Vsph = V
        hw = float(P.hbar_omega(A))
        sph = []  # (e, l, j2, u)
        for l in range(K.LMAX + 1):
            diag = F.HB2M / h ** 2 + V + F.HB2M * l * (l + 1) / (2.0 * r ** 2)
            off = np.full(n - 1, -F.HB2M / (2.0 * h ** 2))
            M = np.diag(diag) + np.diag(off, 1) + np.diag(off, -1)
            ev, U = np.linalg.eigh(M)
            ev, U = ev[:40], U[:, :40]
            for tj2 in ([1] if l == 0 else [2 * l + 1, 2 * l - 1]):
                ls = l / 2 if tj2 == 2 * l + 1 else -(l + 1) / 2
                for k in range(len(ev)):
                    sph.append((ev[k] + C * hw * ls, l, tj2, U[:, k]))
        sph.sort(key=lambda t: t[0])
        e = np.array([t[0] for t in sph])
        d = np.array([t[2] + 1 for t in sph])
        g = GAMMA_REL * hw
        cut = max(float(e[np.searchsorted(np.cumsum(d), 420)]), 0.0) + 5 * g
        self.basis = [t for t in sph if t[0] <= cut + MARGIN_MEV]
        self.Umat = np.array([t[3] for t in self.basis]).T  # grid x nb
        self.free = K.box_levels(A, F.LAM, 0, True)
        self.gamma = g

    def levels(self, beta):
        """(energies, degeneracies 2) of the deformed well at beta."""
        Rp = self.R0 * (1 + 3 * beta ** 2 / (4 * math.pi)) ** (-1.0 / 3.0)
        dV0 = -self.V0 * F.fold_shape(self.r, Rp, self.rng) / self.f0 - self.Vsph
        dq = -self.V0 / self.f0 * beta * quad_profile(self.r, Rp, self.rng)
        U = self.Umat
        M0 = U.T @ (dV0[:, None] * U)
        M2 = U.T @ (dq[:, None] * U)
        es = []
        b = self.basis
        jmax = max(t[2] for t in b)
        for om2 in range(1, jmax + 1, 2):
            idx = [i for i, t in enumerate(b) if t[2] >= om2]
            H = np.zeros((len(idx), len(idx)))
            for a, ia in enumerate(idx):
                la, ja = b[ia][1], b[ia][2]
                H[a, a] += b[ia][0]
                for c, ic in enumerate(idx):
                    lc, jc = b[ic][1], b[ic][2]
                    if la == lc and ja == jc:
                        H[a, c] += M0[ia, ic]
                    if beta != 0.0:
                        an = ang(la, ja, lc, jc, om2)
                        if an:
                            H[a, c] += M2[ia, ic] * an
            es.extend(np.linalg.eigvalsh(H))
        es = np.sort(np.array(es))
        return es, np.full(len(es), 2)


def check_monopole():
    """Kernel check: mu^3 R^2 i0 k0 equals d f / d R (same convention as quad_profile)."""
    rng, R0 = F.LAM / 2, 6.0
    mu = 1 / rng
    r = np.array([1.0, 4.0, 6.5, 9.0])
    lo, hi = np.minimum(r, R0), np.maximum(r, R0)
    i0k0 = (np.sinh(mu * lo) / (mu * lo)) * (np.exp(-mu * hi) / (mu * hi))
    lhs = mu ** 3 * R0 ** 2 * i0k0
    dR = 1e-5
    rhs = (F.fold_shape(r, R0 + dR, rng) - F.fold_shape(r, R0 - dR, rng)) / (2 * dR)
    return float(np.max(np.abs(lhs - rhs)))


def main():
    t0 = time.time()
    rng, C = F.LAM / 2, float(-(P.Q0 - 1))
    mono = check_monopole()
    print("monopole kernel check max |diff|", mono, flush=True)
    f1 = S.rows_at(S.F1_SHA)
    acc = defaultdict(list)
    for r in f1:
        acc[r["A"]].append(float(r["Bp"]) / r["A"])
    K.SBAR.update({A: sum(v) / len(v) for A, v in acc.items()})
    As = sorted(K.SBAR)
    dE = {}  # (A, beta) -> function n -> dE
    lv = {}
    for k, A in enumerate(As):
        W = Well(A, C, rng)
        for b in BETAS:
            lv[(A, b)] = W.levels(b)
        dE[A] = W
        if k % 20 == 0:
            el = time.time() - t0
            print(f"  A={A} ({k + 1}/{len(As)}) basis {len(W.basis)} elapsed {el:.0f}s "
                  f"eta {el / (k + 1) * (len(As) - k - 1):.0f}s", flush=True)

    @lru_cache(maxsize=None)
    def dEn(A, b, n):
        return K.kruppa_dE(lv[(A, b)], dE[A].free, n, dE[A].gamma)[0]

    # self-check at beta = 0 against D12a (box_levels)
    selfcheck = {}
    for (Z, N) in ((8, 8), (20, 20), (82, 126)):
        A = Z + N
        ref = (K.kruppa_dE(K.box_levels(A, F.LAM, C, False, rng), dE[A].free, Z, dE[A].gamma)[0]
               + K.kruppa_dE(K.box_levels(A, F.LAM, C, False, rng), dE[A].free, N, dE[A].gamma)[0])
        selfcheck[f"Z{Z}N{N}"] = abs(ref - (dEn(A, 0.0, Z) + dEn(A, 0.0, N)))
    print("self-check |dE(beta=0) - D12a|", selfcheck, flush=True)

    def bstar(Z, N):
        A = Z + N
        tot = {b: dEn(A, b, Z) + dEn(A, b, N) for b in BETAS}
        b = min(tot, key=tot.get)
        return b, tot[b], tot[0.0]

    # M1: half gap at beta*, against the D17 AME signature
    Bame = O.ame_table()
    M1 = {}
    for lo, hi in O.BANDS:
        model, zero, edge, nb = [], 0, 0, 0
        for (Z, N) in Bame:
            A = Z + N
            if not lo <= A <= hi or A not in K.SBAR:
                continue
            b, _, _ = bstar(Z, N)
            nb += 1
            edge += int(b in (BETAS[0], BETAS[-1]))
            e = lv[(A, b)][0]
            for x in (N, Z):
                if x % 2 == 0 and x >= 2:
                    g = (e[x // 2] - e[x // 2 - 1]) / 2
                    model.append(mp.mpf(repr(float(g))))
                    zero += int(g < 1e-6)
        M1[f"A{lo}-{hi}"] = dict(model_half_gap_mean_MeV=P.mean(model), model_n=len(model),
                                 model_frac_zero_gap=mp.mpf(zero) / len(model),
                                 frac_beta_star_at_grid_edge=mp.mpf(edge) / nb)
        print(lo, hi, P._fmt(M1[f"A{lo}-{hi}"]), flush=True)
    import json as _json
    # D18's witness as committed beside the registered run (e8060d8c32; the light-band probes
    # have since moved to computations/probes/light_band_oes/). Owner ruling 2026-12-27.
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    import pinned_inputs  # noqa: E402
    _oes = _json.loads(pinned_inputs.text_at(
        "e8060d8c325b47c33fc0e39198f8dd047aba255c",
        "computations/probes/light_band_oes/light-band-oes-smooth-curvature.witness.json"))["data"]
    d17 = {k: mp.mpf(_oes[k]["ame_mean"]) for k in ("A17-56", "A57-150", "A151-300")}

    # M2: beta* for doubly magic nuclei and the rare-earth band
    M2 = {}
    for Z, N in MAGIC_DOUBLE:
        if Z + N in K.SBAR:
            b, emin, e0 = bstar(Z, N)
            M2[f"Z{Z}N{N}"] = dict(beta_star=mp.mpf(repr(b)), gain_MeV=mp.mpf(repr(float(e0 - emin))))
    re = sorted(bstar(r["Z"], r["N"])[0] for r in f1
                if 152 <= r["A"] <= 180 and r["Z"] % 2 == 0 and r["N"] % 2 == 0)
    M2["rare_earth_even_even_n"] = len(re)
    M2["rare_earth_median_beta_star"] = mp.mpf(repr(re[len(re) // 2]))
    print("M2", P._fmt(M2), flush=True)

    # M3: D15a refit on the radial baseline with dB(beta*) in place of the spherical dB
    key = {(r["Z"], r["N"]) for r in f1}
    rad = [r for r in S.rows_at(S.RADIAL_SHA) if (r["Z"], r["N"]) in key]
    dB_def = [mp.mpf(repr(-float(bstar(r["Z"], r["N"])[1]))) for r in rad]
    dB_sph = [mp.mpf(repr(-float(bstar(r["Z"], r["N"])[2]))) for r in rad]
    M3 = {"spherical_beta0": R.arm(rad, dB_sph), "deformed_beta_star": R.arm(rad, dB_def)}
    print("M3", P._fmt(M3), flush=True)  # float64-intentional: dB inputs are float64 level positions from numpy eigh (diagnostic, see module docstring); statistics are mpmath

    a = M1["A17-56"]
    magic_ok = all(abs(v["beta_star"]) <= mp.mpf("0.05") for k, v in M2.items() if k.startswith("Z"))
    preds = {
        "P29": abs(a["model_half_gap_mean_MeV"] / d17["A17-56"] - 1) <= mp.mpf("0.4"),
        "P30": all(v["model_frac_zero_gap"] < mp.mpf("0.15") for v in M1.values()),
        "P31": magic_ok and mp.mpf("0.15") <= M2["rare_earth_median_beta_star"] <= mp.mpf("0.40"),
        "P32": mp.mpf("9.73") - M3["deformed_beta_star"]["rms_heavy_D15a"] >= mp.mpf("0.3"),
    }
    print("predictions", preds, flush=True)
    w = WitnessBuilder("shell-coulomb-attribution-deformed-well", engine="mpmath")
    w.set_description("D18: Kruppa-Strutinsky shell energy of the quadrupole-deformed D12a "
                      "folded-Yukawa well; beta* by shell energy alone (zero stiffness); half gap, "
                      "magic and rare-earth beta*, and the D15a refit; nothing wired.")
    w.add_data("betas", [mp.mpf(repr(b)) for b in BETAS])
    w.add_data("monopole_kernel_check_max_abs", mp.mpf(repr(mono)))
    w.add_data("selfcheck_beta0_vs_D12a_MeV", P._fmt({k: mp.mpf(repr(v)) for k, v in selfcheck.items()}))
    w.add_data("M1_half_gap", P._fmt(M1))
    w.add_data("M1_D17_ame_diff_mean", P._fmt(d17))
    w.add_data("M2_beta_star", P._fmt(M2))
    w.add_data("M3_D15a_refit", P._fmt(M3))  # float64-intentional: dB inputs are float64 level positions from numpy eigh (diagnostic, see module docstring); statistics are mpmath
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    from preregistered_outcome import record_predictions  # noqa: E402
    record_predictions(w, preds, Path(__file__).resolve().parent / "PREREGISTRATION.md", source="PREREGISTRATION.md addendum D18")
    w.save()
    print(f"done in {time.time() - t0:.0f}s")


if __name__ == "__main__":
    main()
