#!/usr/bin/env python3
"""The EM (Coulomb) channel of binding on the nucleus block: ranks 0, 1, 2 — gap G3.

Bean qou-tcl3. Ledger: docs/audits/2026-11-27-term-completeness-ledger.md (PR #9658), gap G3.
Lean: folio/quantum-observable-universe/lean/QOU/Nuclear/CoulombIsospinChannel.lean.
Audit: docs/audits/2026-11-27-coulomb-isospin-channel.md.

The ledger's cap table puts the EM channel at the two-body charge operator Σ_{i<j} Q_i Q_j,
ranks r ≤ 2, so a multiplet's T_z dependence is a + b·T_z + c·T_z². This module supplies
that term with its OWN scale:

    E_EM(Z, A) = ε · Z(Z − 1)/2 = ε·a(A) + ε·b(A)·T_z + ε·c·T_z²,   T_z = (Z − N)/2,
    a(A) = A(A − 2)/8,  b(A) = (A − 1)/2,  c = 1/2                (exact, Lean `chargePairs_imme`)
    ε    = 2 f · αħc / r_rms                                       (one proton-pair weight)

What each factor is, and its status:

* a, b, c — DERIVED, exact rationals (Lean, generic field). No measured input.
* f       — delegated to the single canonical `coulomb_energy.shape_factor(A, shape="derived")`
            (bean qou-mm2j): the derived 0s q-Hankel (Hahn–Exton) shape factor 0.520011 for
            A ≤ 4 (PR #9665, bean qou-usft), the derived p-shell f(Z) for 5 ≤ A ≤ 16 and
            Z ≤ 8 (2026-12-03), and the classical uniform ball (3/5)^{3/2} above. Pass `shape="qhankel"` or
            `f=F_QHANKEL` only in diagnostic probes testing the A ≥ 5 0s extrapolation.
* αħc     — α DERIVED from q₀ (conditional on the unproved CS Gram-ratio identification, bean qou-wkgp; the old Witten-κ Gram `sorry` was refuted and removed 2026-11-20); ħc is a unit.
* r_rms   — OPEN. The corpus has no derived energy-to-length map (beans qou-mbfv, qou-usft).
            The only length available is the CAL-3 one used by `coulomb_energy.py`,
            R = λ̄_π·A^{1/3} with coefficient 1 SELECTED and A^{1/3} ASSUMED. It is passed in
            explicitly and every number that uses it is tagged CONDITIONAL. Nothing here
            chooses a length to match a target.

The ratios b/c = A − 1 and a/c = A(A − 2)/4 hold for ANY length: they are the part of the EM
channel that the length cannot move. That is what this module adds that `coulomb_energy.py`
did not state: the charge structure of all three entries, separated from the one open scale.

Hartree reading (named, not hidden): one pair weight for every proton pair. Exchange and
correlation give the three ranks separate weights; that is a named residual (the Nolen–Schiffer
direction), not a parameter here.
"""
from __future__ import annotations

import sys
from fractions import Fraction
from pathlib import Path

HERE = Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

import _path_bridge  # noqa: F401, E402
import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from coulomb_energy import (  # noqa: E402
    S_SHELL_MAX_A,
    alpha_em_hbar_c_mev_fm,
    nuclear_radius_fm,
    qhankel_shape_factor,
    shape_factor,
    uniform_ball_shape_factor,
)

set_compute_dps()

# ── canonical shape factor source of truth (`coulomb_energy.shape_factor`) ─────
# `coulomb_energy` owns the single canonical shape-factor table (bean qou-mm2j):
#   - A <= 4 (0s shell): derived q-Hankel f = 0.520011... (PR #9665 witness)
#   - 5 <= A <= 16 with Z given: derived p-shell f(Z) (coulomb_energy P-SHELL block)
#   - otherwise A >= 5: classical uniform ball f = (3/5)^{3/2} = 0.464758...
F_QHANKEL = qhankel_shape_factor()
F_QHANKEL_PROVENANCE = (
    "q-Hankel J_{1/2}(p^k; p^2), p = 1/q0, full Jackson lattice; "
    "PR #9665 witness, primary row (pre-registered; canonical for A <= 4 via coulomb_energy.shape_factor)"
)
F_UNIFORM_BALL = uniform_ball_shape_factor()


# ── exact charge structure (Lean: chargePairs_imme, emA/emB/emC) ──────────────
def em_coefficients(A: int) -> tuple[Fraction, Fraction, Fraction]:
    """(a, b, c) with Z(Z − 1)/2 = a + b·T_z + c·T_z², T_z = (Z − N)/2. Exact."""
    A = Fraction(A)
    return A * (A - 2) / 8, (A - 1) / 2, Fraction(1, 2)


def charge_pairs(Z: int) -> Fraction:
    """Number of unordered proton pairs, Z(Z − 1)/2."""
    return Fraction(Z * (Z - 1), 2)


def t_z(Z: int, A: int) -> Fraction:
    """Isospin projection, proton +1/2."""
    return Fraction(Z - (A - Z), 2)


def em_rank_split(A: int, T: Fraction, Tz: Fraction) -> dict[str, Fraction]:
    """Rank-0/1/2 pieces of the charge structure inside a multiplet of isospin T
    (Lean: imme_rank_split, em_rank_zero). Sum equals Z(Z − 1)/2."""
    a, b, c = em_coefficients(A)
    tt = T * (T + 1)
    return {"rank0": a + c * tt / 3, "rank1": b * Tz, "rank2": c * (Tz * Tz - tt / 3)}


# ── the one EM scale ───────────────────────────────────────────────────────────
_ALPHA_HBAR_C_CACHE: dict[int, "mp.mpf"] = {}
_R_RMS_CAL3_CACHE: dict[tuple[int, int], "mp.mpf"] = {}


def alpha_hbar_c() -> "mp.mpf":
    prec = mp.mp.prec
    val = _ALPHA_HBAR_C_CACHE.get(prec)
    if val is None:
        val = alpha_em_hbar_c_mev_fm()
        _ALPHA_HBAR_C_CACHE[prec] = val
    return val


def pair_weight_mev(
    r_rms_fm,
    f=None,
    *,
    A: int | None = None,
    shape: str = "derived",
    Z: int | None = None,
) -> "mp.mpf":
    """ε = 2 f αħc / r_rms (MeV): the proton-pair weight. r_rms is the OPEN length.

    When `f` is omitted, delegates to `coulomb_energy.shape_factor(A, shape)` when `A`
    is provided (`q-Hankel` for A ≤ 4; under `shape="derived"` the p-shell f(Z) for
    5 ≤ A ≤ 16 when `Z` is given, else the uniform ball).
    If neither `f` nor `A` is supplied, `shape="uniform_ball"` / `"qhankel"` is honoured
    directly and `shape="derived"` raises `ValueError` unless `A` is given.
    """
    if f is None:
        if A is not None:
            f = shape_factor(A, shape, Z)
        elif shape in ("uniform_ball", "qhankel"):
            f = shape_factor(S_SHELL_MAX_A + 1, shape)
        else:
            raise ValueError(
                "pair_weight_mev requires either explicit shape factor `f` or mass number `A` "
                "when shape='derived' (bean qou-mm2j: 0s q-Hankel applies only to A <= 4)."
            )
    return mp.mpf(2) * f * alpha_hbar_c() / mp.mpf(r_rms_fm)


def r_rms_cal3_conditional(A: int) -> "mp.mpf":
    """CONDITIONAL length: r_rms = sqrt(3/5)·c·λ̄_π·A^{1/3}, the rms radius of the uniform
    ball that `coulomb_energy.nuclear_radius_fm` uses, at its default cell coefficient
    c = q₀² (owner card 2026-12-04; c = 1 was the earlier selected value; A^{1/3} assumed).
    Not derived; carried only so a number can be printed."""
    key = (mp.mp.prec, A)
    val = _R_RMS_CAL3_CACHE.get(key)
    if val is None:
        val = mp.sqrt(mp.mpf(3) / mp.mpf(5)) * nuclear_radius_fm(A)
        _R_RMS_CAL3_CACHE[key] = val
    return val


def em_energy_mev(
    Z: int,
    A: int,
    r_rms_fm,
    f=None,
    shape: str = "derived",
) -> "mp.mpf":
    """E_EM = ε · Z(Z − 1)/2 (MeV). Subtract from a strong-only binding.

    Uses `coulomb_energy.shape_factor(A, shape)` when `f is None`, so `shape="derived"`
    matches `coulomb_energy.coulomb_energy_mev(Z, A, "derived")` identically across all A.
    """
    if Z < 2 or A < 1:
        return mp.mpf(0)
    cp = charge_pairs(Z)
    return pair_weight_mev(r_rms_fm, f, A=A, shape=shape, Z=Z) * mp.mpf(cp.numerator) / cp.denominator


def em_energy_times_length(
    Z: int,
    f=None,
    *,
    A: int | None = None,
    shape: str = "derived",
) -> "mp.mpf":
    """E_EM · r_rms (MeV·fm): the length-free content of the EM entry."""
    if f is None:
        if A is not None:
            f = shape_factor(A, shape, Z)
        elif shape in ("uniform_ball", "qhankel"):
            f = shape_factor(S_SHELL_MAX_A + 1, shape)
        else:
            f = qhankel_shape_factor()
    cp = charge_pairs(Z)
    return mp.mpf(2) * f * alpha_hbar_c() * mp.mpf(cp.numerator) / cp.denominator


if __name__ == "__main__":
    for A in (3, 4, 6, 7, 12, 40, 208):
        print(A, *em_coefficients(A))
