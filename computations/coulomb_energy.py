#!/usr/bin/env python3
"""Canonical electrostatic (Coulomb) energy of a nucleus — the EM-sector binding term.

The strong-sector binding forms in this repo (`B_sym`, `B_qCLT`, `B_vol`, the Borromean
tower) are purely strong: they carry NO electromagnetic contribution. Standard nuclear
physics splits the nuclear binding into a strong part and the electrostatic repulsion of
the Z protons, which REDUCES the net binding of proton-rich nuclei. This module provides
that EM term as a first-class, reusable quantity (bean 754x).

Why it matters here (bean 754x). The production inter-nucleon bond assigns the like-nucleon
crossings as `p-p ↦ σ`, `n-n ↦ σ⁻¹` — a flavor-only projection that over-breaks strong charge
symmetry by ~78% and fabricates a 3–4.5× too-large mirror-nucleus binding split. Building the
bond through flavor-blind gg production makes the strong core EXACTLY charge-symmetric (the 78%
collapses to 0; `probes/gg_production_bond_probe.py`), at which point the genuine mirror split
must come from THIS Coulomb term. The kill-switch (`probes/coulomb_mirror_killswitch_probe.py`)
confirms a charge-symmetric strong core + this Coulomb energy reproduces the ³H/³He, ⁷Li/⁷Be,
¹³C/¹³N mirror splits to ~20–40% (within the known uniform-sphere / Nolen–Schiffer over-estimate
for light nuclei), vs the production σ/σ⁻¹ form's ~200–350% error.

Model + inputs (standard nuclear physics, NOT fit to binding data):
    E_C(Z, A) = (3/5) · Z(Z−1) · α_EM · ℏc / R,    R = r₀ · A^{1/3},
with
    α_EM      = DERIVED from q₀ (Bring zero-mode / q[9]_q[10]_q), giving
                1/α_EM = 137.035935094 and α_EM·ℏc = 1.4399652199 MeV·fm.
                It was CODATA until 2026-08-09; see the α_EM block below.
    ℏc        = 197.3269804152 MeV·fm  (unit conversion, legitimately external),
    r₀        = 1.2 fm           (EMPIRICAL saturation constant — the module's
                                  largest remaining import; wrong for A ≤ 4).
The `Z(Z−1)` (rather than `Z²`) is the self-energy of Z discrete protons (no proton self-
interaction). The uniform-sphere model over-estimates the Coulomb displacement energy of light nuclei;
treat E_C as the leading EM term, not a high-precision value.

    CORRECTION 2026-08-09 — that over-estimate is NOT the Nolen–Schiffer anomaly, and the
    two have OPPOSITE SIGNS. Measured at A = 3:

      r₀ = 1.2 fm geometry     E_C = 0.998413 MeV   +30.7 %  vs experiment  (OVER)
      measured charge radius   E_C = 0.680772 MeV   −10.9 %  vs experiment  (UNDER)
      experiment (³He−³H)            0.7638   MeV

    (a) The +30.7 % is a pure GEOMETRY error. r₀ = 1.2 fm is a heavy-nucleus constant; at
        A = 3 it gives R = 1.7307 fm, while ³He's rms charge radius is 1.9661 fm, i.e. an
        equivalent uniform R = √(5/3)·r_rms = 2.5382 fm and an implied r₀ = 1.760 fm.
        Fixable by using the measured radius — at the cost of importing an experimental
        input the framework otherwise avoids.
    (b) The Nolen–Schiffer anomaly (Nolen & Schiffer, Ann. Rev. Nucl. Sci. 19 (1969) 471)
        is the OPPOSITE: once the Coulomb energy is computed properly, theory falls SHORT
        of experiment by ~7 % across medium-mass mirror pairs. That ~7 % is the standard
        literature figure; its uniformity across a wide mass range is what makes it an
        anomaly rather than a modelling defect. The −10.9 % / +0.0830 MeV quoted above is
        NOT a literature value — it is this file's own equivalent-uniform-sphere estimate
        from the measured charge radius, which is far cruder than the Faddeev calculations
        the published A = 3 residual comes from. It lands in the right range (published
        A = 3 shortfalls are roughly 0.06–0.08 MeV) but should not be cited as the
        standard number. It is not a modelling slip; it is
        the standard evidence for charge-symmetry breaking in the strong NN force,
        sourced in the SM by m_d − m_u and ρ–ω mixing — i.e. FLAVOUR effects.

    Consequence for this framework, and it is a real gap: QOU's strong mirror split comes
    from the σ / σ⁻¹ crossing-sign assignment, which carries NO flavour content, while its
    flavour-breaking parameter δ = flavor_split_leading enters ONLY the p–n bond — and
    `QOU.QBeta.InterfaceScalar.mirror_split_eq_L_diff` proves the mirror split is
    α(L_nn − L_pp), in which the p–n bond CANCELS EXACTLY. So δ contributes identically
    zero to the mirror split. QOU has its charge-symmetry breaking in the topological
    channel where the eightfold way says it belongs in the flavour channel. Bean qou-4waf.

This is a (a) scope-limited EM-sector quantity. It does NOT rewire the strong core (the canonical
charge-symmetric gg bond is gated on `conj:s5-so3-fiber-action`, the s5-so3 keystone) and does NOT
change any strong-binding witness; it is an additive term reported alongside the strong forms.
"""
from __future__ import annotations

import functools
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

import _path_bridge  # noqa: F401, E402
import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from canonical_mass import _as_formattable_mpf  # noqa: E402

set_compute_dps()

# ── α_EM: DERIVED, not CODATA (fixed 2026-08-09, bean qou-usft) ──────────
# This module used to hard-code `ALPHA_HBAR_C_MEV_FM = 1.43996`, the CODATA
# value, as a Python float. Two defects in one line:
#
#   * PROVENANCE. The framework DERIVES α_EM from q₀ (the Bring zero-mode /
#     q[9]_q[10]_q form) and already uses the derived value in the meson EM
#     sector (`meson_em_sinh_closed_form._alpha_em_inv_derived`). Consuming
#     CODATA here made every Coulomb energy in the binding dashboard — a
#     PREDICTED observable — quietly depend on an experimental input. That is
#     not a small thing when the framework's headline is that it is
#     parameter-free. Found by `audits/derived_alpha_em_usage_audit.py`.
#   * FLOAT64, against the standing owner directive. Now mpmath throughout.
#
# The numerical effect is tiny and that is the point: derived 1/α_EM =
# 137.035935094 vs CODATA 137.035999177, i.e. 468 ppb apart, shifting E_C by
# 3.6 ppm. The number barely moves; the CLAIM does.
#
# ℏc is a unit conversion (CODATA, exact-by-definition inputs), not a physical
# input being predicted, so it legitimately stays.
HBAR_C_MEV_FM = mp.mpf("197.3269804152")

# ── the nuclear length: CAL-3, not an empirical r₀ (2026-08-09, bean qou-usft) ──
# `r₀ = 1.2 fm` is an EMPIRICAL saturation constant. The corpus's own rule is
# that "all corpus lengths arise as Compton inversions ℏc/mass"
# (`deltalambda/pion_radius_and_cusp_volume_gap_probe.py:56`), and CAL-3 is m_π,
# so the framework's available nuclear length is the reduced pion Compton
# wavelength λ̄_π = ℏc/m_π = 1.4138169 fm. Measured at A = 3:
#
#     radius model                     R (fm)      err      E_C      E_C err
#     r₀·A^{1/3}, r₀ = 1.2 EMPIRICAL   1.730699  −31.81 %  0.998416  +30.72 %
#     λ̄_π·A^{1/3}          CAL-3      2.039077  −19.67 %  0.847422  +10.95 %
#     measured charge radius           2.538224    0.00 %  0.680774  −10.87 %
#
# So the CAL-3 length is both a PROVENANCE improvement (an empirical constant
# replaced by a calibration-derived one) and a NUMERICAL one (E_C error +30.7 %
# → +11.0 %). It is now the default; the empirical constant is retained below
# as `R0_FM_EMPIRICAL` for comparison only.
#
# NOT NEW WORK, and A^{1/3} IS NOT DERIVED. `deltalambda/mirror_split_continuum_em_probe.py`
# already uses exactly this radius law (`R(A) = λ̄_π·A^{1/3}`, its line 15) and
# already classifies both of its steps, more carefully than this module did:
#   * `A^{1/3}` — "radius law from VOLUME EXTENSIVITY … **WEAK STEP (named)**:
#     the hyperbolic volume of the link complement is a topological invariant,
#     NOT a Euclidean spatial volume … an archimedean identification the corpus
#     does not derive". Tier: CONDITIONAL/PARTIAL. (:39-49)
#   * `R(A) = 1·λ̄_π·A^{1/3}` — "**THE UNDERIVED STEP**. The packing radius equal
#     to the pion Compton wavelength at coefficient EXACTLY 1 is a SELECTION
#     among the framework's four mass scales". (:50-53)
# So A^{1/3} is a saturation/liquid-drop assumption, not a derivation, and
# measurement agrees: solving R = λ̄_π·A^x for x gives 0.9679 (²H), 0.4314 (³H),
# 0.5326 (³He), 0.3067 (⁴He) — it would need 0.3333 throughout. Size tracks
# BINDING, not nucleon count. Bean qou-usft.
#
# HONEST LIMIT. The COEFFICIENT is not derived. The corpus probe's GAP 1 asks
# why the packing length is λ̄_π "at coefficient EXACTLY 1" and reports it
# MEASURED at 0.985 ± 0.069 — consistent with 1, not proved to be 1. And GAP 2,
# the hyperbolic-volume → Euclidean-radius step behind A^{1/3}, is also open. So
# this is a better-sourced length, not a derived one.
#
# DO NOT read the near-symmetry of +10.95 % (λ̄_π) against −10.87 % (measured
# radius) as meaningful. They have different causes: the first is a 19.7 %-small
# radius, the second is the Nolen–Schiffer strong-CSB residual (bean qou-4waf).
LAMBDA_BAR_PI_FM = HBAR_C_MEV_FM / mp.mpf("139.57039")   # CAL-3 Compton length
R0_FM_EMPIRICAL = mp.mpf("1.2")      # retained for comparison; NOT the default
R0_FM = LAMBDA_BAR_PI_FM

# The uniform-BALL shape factor. Also an import: with the radius divided out,
# the shape-only factor spans 0.4547 (exponential) → 0.4886 (Gaussian), a 7.3 %
# spread that is the same size as the whole Nolen–Schiffer anomaly. Deriving the
# density profile rather than assuming a uniform ball is tracked on qou-usft.
#
# Do not reach for the q-CLT here: it factorises the Markov trace over BONDS
# (B_qCLT = α·bonds·ℓ̄), so it lives in trace space and is not a distribution
# over ℝ³. The corpus has assumed metrics (Fubini–Study on Bring's surface, the
# round metric on P(V) ≅ S²) but no transport from its algebraic invariants to a
# Euclidean length, and says so itself —
# `deltalambda/pion_radius_and_cusp_volume_gap_probe.py:56`: "there is NO
# categorical volume→length transport in the corpus. All corpus lengths arise as
# Compton inversions ℏc/mass." Beans qou-mumr, qou-adwi.
UNIFORM_SPHERE_FACTOR = mp.mpf(3) / 5

# ── the shape factor: DERIVED for the s-shell (2026-11-27, bean qou-usft) ─────
# f in E_C = f·Q²/r_rms. For a uniform ball f = (3/5)·√(3/5) = 0.464758.
# The q-Hankel (Hahn–Exton, E_q(2)) l = 0 state J_{1/2}(p^k; p²), p = 1/q₀, on the
# full Jackson lattice gives f = 0.520011 with no box and no length
# (computations/probes/coulomb_shape_factor_qbessel_probe.py, pre-registered;
# Lean QOU/Nuclear/CoulombShellShapeFactor.lean proves f is dilation-invariant, so
# it fixes no radius). Owner, 2026-11-27: "wire in what is derived. keep probes and
# options documented."
#
# SCOPE — where the derivation applies, and nowhere else:
#   A ≤ 4  every nucleon sits in the l = 0 (0s) shell, 2 spin × 2 isospin, so the
#          charge density IS an l = 0 density. f = 0.520011 is used.
#   A ≥ 5  p-shell and higher occupy. For 5 ≤ A ≤ 16 the derived p-shell f(Z) is now
#          used (P-SHELL block below); above that no derived shape exists. The uniform ball
#          3/5 stays, and it is still a classical import.
# The cut is the derivation's own hypothesis (Pauli filling of 0s), not a choice
# made against any residual.
#
# The radius is unchanged: R stays the equivalent-uniform-sphere radius
# λ̄_π·A^{1/3}, so r_rms = √(3/5)·R and E_C = f·Z(Z−1)·αħc/(√(3/5)·R). At A ≤ 4 this
# multiplies E_C by f/0.464758 = 1.11888 against the ball.
#
# OPTIONS kept, never selected (values from the probe witness):
#   uniform_ball          0.464758  (shipped 3/5; also the q-Neumann ground state's
#                                    classical limit; q-uniform ball at q₀ 0.465383)
#   qhankel nu=0          0.528300  (2-D weight-0 E_q(2) channel read as 3-D)
#   qhankel step 1/q0²    0.516543  (the other reading of "base q₀")
#   Gaussian / exponential 0.488603 / 0.541266 (classical, comparison only)
# Use coulomb_energy_mev(Z, A, shape="uniform_ball") to reproduce the old value.
S_SHELL_MAX_A = 4
_QHANKEL_WITNESS = (Path(__file__).resolve().parent / "probes"
                    / "coulomb-shape-factor-qbessel-probe.witness.json")

# P-SHELL (wired 2026-12-03, owner card "Wire derived p-shell Coulomb"; pre-registration
# computations/probes/coulomb_pshell_wiring/preregistration.md). For 5 ≤ A ≤ 16 the
# charge fills 0s² 0p^(Z−2); the same construction as the s-shell (ν = l + ½, step 1/q₀,
# n = 0) gives f(Z), Z = 3..8, in coulomb_pshell_shape_probe.py (audit 2026-11-28).
# Z ≤ 2 keeps the s-shell f. Z > 8, or A > 16, keeps the uniform ball, still an import.
# It is derived, and it makes every p-shell mirror split WORSE at the open radius cell
# c = 1 (7Li/7Be 16.6 → 27.8 %): reported as is, never tuned. shape="s_shell_then_ball"
# reproduces the pre-2026-12-03 "derived" value at every A.
P_SHELL_MAX_A = 16
P_SHELL_MAX_Z = 8
_PSHELL_WITNESS = (Path(__file__).resolve().parent / "probes"
                   / "coulomb-pshell-shape.witness.json")


@functools.lru_cache(maxsize=None)
def _qhankel_shape_factor_str() -> str:
    """Raw string f = '0.520011…' read once from the pre-registered probe's witness."""
    d = json.loads(_QHANKEL_WITNESS.read_text(encoding="utf-8"))
    return str(d["data"]["rows"]["primary_nu_half_p_1_over_q0"]["f"])


def qhankel_shape_factor() -> "mp.mpf":
    """f = 0.520011…, the 0s q-Hankel shape factor (ν = ½, lattice step 1/q₀), at the
    active mp.mp.dps.

    EXACT (2026-12-04, milestone qou-sdx0): a certified cut over the whole lattice
    (computations/qhankel_shape_exact.py), no longer the probe witness's 60-digit
    string, which was right to 49 digits only (its lattice tail was cut at a
    heuristic 1e-30).  The pre-registered definition is unchanged; the witness
    stays the record of the pre-registration (`_qhankel_shape_factor_str`)."""
    from q_parameter import q_at
    from qhankel_shape_exact import qhankel_shape_factor_cached
    from qou_substrate.exact import to_fraction
    from fractions import Fraction
    dps = mp.mp.dps
    q0 = to_fraction(q_at(dps + 20))
    return qhankel_shape_factor_cached(Fraction(1, 2), q0, dps)


@functools.lru_cache(maxsize=None)
def _pshell_shape_factor_strs() -> dict:
    """Raw strings f(Z) for Z = 3..8 (pre-registered primary n_p = 0) from the witness."""
    d = json.loads(_PSHELL_WITNESS.read_text(encoding="utf-8"))
    return dict(d["data"]["rows"][d["data"]["selected"]])


def pshell_shape_factor(Z: int) -> "mp.mpf":
    """Derived 0s²0p^(Z−2) shape factor f(Z), 3 ≤ Z ≤ 8, at the active mp.mp.dps."""
    if not 3 <= Z <= P_SHELL_MAX_Z:
        raise ValueError(f"p-shell filling covers 3 <= Z <= {P_SHELL_MAX_Z}, got Z={Z}")
    # EXACT (2026-12-04, milestone qou-sdx0): the pre-registered density, 2 electrons
    # in 0s (ν = ½) and Z − 2 in 0p (ν = 3/2), n = 0, step 1/q₀, as a certified cut
    # over the whole lattice (computations/qhankel_shape_exact.py).  The witness
    # strings (`_pshell_shape_factor_strs`, lattice tail cut at 1e-25) agree to
    # ≥ 40 digits and remain the record of the pre-registration.
    from q_parameter import q_at
    from qhankel_shape_exact import mixed_shape_factor_cached
    from qou_substrate.exact import to_fraction
    from fractions import Fraction
    dps = mp.mp.dps
    comps = ((Fraction(2, Z), Fraction(1, 2)), (Fraction(Z - 2, Z), Fraction(3, 2)))
    return mixed_shape_factor_cached(comps, to_fraction(q_at(dps + 20)), dps)


def uniform_ball_shape_factor() -> "mp.mpf":
    """Classical uniform-ball shape factor f = (3/5)^{3/2} evaluated at active mp.mp.dps."""
    three_fifths = mp.mpf(3) / mp.mpf(5)
    return three_fifths * mp.sqrt(three_fifths)


def shape_factor(A: int, shape: str = "derived", Z: "int | None" = None) -> "mp.mpf":
    """Canonical Coulomb shape factor f (E_C = f·Q²/r_rms) across the corpus.

    shape:
      - "derived": q-Hankel 0s density for A ≤ 4; for 5 ≤ A ≤ 16 and a given Z, the derived
        p-shell f(Z) (3 ≤ Z ≤ 8) or the s-shell f (Z ≤ 2); otherwise the uniform ball.
        Without Z above A = 4 there is no shell filling to read, so the ball is returned.
      - "s_shell_then_ball": the pre-2026-12-03 "derived" (0s for A ≤ 4, ball above)
      - "uniform_ball": classical uniform ball (3/5)^{3/2} at all A
      - "qhankel": 0s q-Hankel density forced at any A (stated extrapolation outside A ≤ 4)
    """
    if shape == "uniform_ball":
        return uniform_ball_shape_factor()
    if shape == "qhankel":
        return qhankel_shape_factor()
    if shape == "s_shell_then_ball":
        return qhankel_shape_factor() if A <= S_SHELL_MAX_A else uniform_ball_shape_factor()
    if shape == "derived":
        if A <= S_SHELL_MAX_A:
            return qhankel_shape_factor()
        if Z is not None and A <= P_SHELL_MAX_A and Z <= P_SHELL_MAX_Z:
            return qhankel_shape_factor() if Z <= 2 else pshell_shape_factor(Z)
        return uniform_ball_shape_factor()
    raise ValueError(f"unknown shape {shape!r}")


def alpha_em_hbar_c_mev_fm() -> "mp.mpf":
    """α_EM·ℏc in MeV·fm, with α_EM DERIVED from q₀ (not CODATA)."""
    from q_parameter import Q_50_DIGIT_STR, Q_MP
    from meson_em_sinh_closed_form import _alpha_em_inv_derived
    return HBAR_C_MEV_FM / _alpha_em_inv_derived(Q_MP)


# ── the cell coefficient c (owner ruling 2026-12-04) ─────────────────────────
# R = c·λ̄_π·A^{1/3}. Production c = q₀²: the unknot cell as two meridian steps of
# unsigned holonomy q (owner-confirmed 2026-12-04 15:10:55Z; wired on the owner's
# card 16:06:34Z). Conditional on `CellFibreSteps` (Lean, no instance). c = 1 was a
# selected placeholder and is kept as cell="one" for comparison. Known cost: c(A)
# runs from q₀² at A = 3 toward the FCC packing 0.829 at heavy A (audit
# 2026-12-04-coulomb-alpha-one-radius-and-quasispin-preformation.md), so q₀² fixes
# A ≤ 7 and undershoots ΔE_C at A ≥ 11. The A-law is the open part (qou-usft).
CELL_CHOICES = ("q0sq", "one")


def cell_coefficient(cell: str = "q0sq") -> "mp.mpf":
    """Nuclear cell coefficient c in R = c·λ̄_π·A^{1/3}: q₀² (production) or 1."""
    if cell == "q0sq":
        from q_parameter import Q_MP
        return mp.mpf(Q_MP) ** 2
    if cell == "one":
        return mp.mpf(1)
    raise ValueError(f"unknown cell {cell!r}")


def nuclear_radius_fm(A: int, cell: str = "q0sq") -> "mp.mpf":
    """R = c·λ̄_π·A^{1/3} fm, c = q₀² by default (cell="one" gives the old c = 1).

    The length is CAL-3 (ℏc/m_π), not the empirical r₀ = 1.2 fm; see the block
    above. A^{1/3} is still saturation scaling and is the open part."""
    return cell_coefficient(cell) * R0_FM * mp.mpf(A) ** (mp.mpf(1) / 3)


# ── production for A ≥ 5: the FCC site sum (owner card 2026-12-07 13:37Z) ──────────────
# Owner tap "Coulomb only, show binding cost" on "How should production Coulomb move to the
# site-sum calculation?" (thread "Derive the mirror Coulomb shape factors", issue #12889).
# Charges sit on the first A sites of the site-centred FCC ball: closed radial shells filled, the
# open shell averaged over every choice of its filled sites (no tie-break), nearest-neighbour spacing d = (3/2)·λ̄_π, each a normalised Yukawa of range
# a = λ̄_π/2 (strand-pair range, `CrossingStrandBondRangeHypothesis`). Two such charges repel by
#     V(r) = (α ħc/r)·[1 − e^{−r/a}(1 + r/(2a))],
# and the isospin average puts a proton pair on a given site pair with probability
# Z(Z−1)/(A(A−1)) (Lean `pairProb_mul`), so E_C = Z(Z−1)·S(A)/(A(A−1)), S(A) = Σ_{i<j} V(r_ij).
# Conditional on `QOU.Nuclear.CoulombSiteSum.SitePackedCharge` (no instance). The site sum of
# PR #12624 (docs/audits/2026-12-07-coulomb-site-sum-all-mirror-pairs.md; 36 mirror pairs, median
# 1.8 % against the ball's 23.2 %) filled the open shell by coordinate order; production averages
# the open shell instead (preregistered, adopted whatever it scored): median 2.09 %, trend
# ρ = +0.54, closed-shell A (13, 19, 43, 55) unchanged, A = 5 / 7 lower by 8.4 / 5.5 %.
#   NOT DERIVED: the spacing d = (3/2)λ̄_π (bean qou-mbfv; no route derives it, 2026-12-07
#   reports in the project files); the residual A-trend (ρ = +0.57) and the light p-shell
#   odd-even staggering (A = 9 +10 %, A = 11 −10 %) are open.
#   A ≤ 4 keeps the derived 0s q-Hankel shape at cell q₀²: that derivation's own scope is the
#   filled 0s shell (S_SHELL_MAX_A); a rigid 3-site cluster is not an s-shell density.
#   KNOWN COST, stated on the owner's card: E_C rises about 40 % at heavy A (²⁰⁸Pb 556 → 781 MeV)
#   and the production strong part does not carry it, so the binding mean rises from about
#   6 % to about 16 % until the strong-part shortfall is derived
#   (docs/audits/2026-12-07-one-density-three-radii.md, V5).
# Explicit shape= or cell= arguments select the ball (the pre-2026-12-07 production value).
SITE_SUM_MIN_A = S_SHELL_MAX_A + 1
SITE_SPACING_OVER_LAMBDA_PI = mp.mpf(3) / 2
SITE_YUKAWA_RANGE_OVER_LAMBDA_PI = mp.mpf(1) / 2


@functools.lru_cache(maxsize=None)
def _fcc_shells(n: int) -> tuple:
    """Radial shells of the site-centred FCC ball {x+y+z even}, innermost first, enough to hold n
    sites: a tuple of (squared radius, tuple of sites)."""
    import itertools
    L = 2
    while True:
        pts = [p for p in itertools.product(range(-L, L + 1), repeat=3) if sum(p) % 2 == 0]
        shells: dict = {}
        for p in pts:
            r2 = p[0] ** 2 + p[1] ** 2 + p[2] ** 2
            if r2 <= L * L:  # every site of squared radius <= L^2 lies in the cube
                shells.setdefault(r2, []).append(p)
        out, tot = [], 0
        for r2 in sorted(shells):
            out.append((r2, tuple(sorted(shells[r2]))))
            tot += len(shells[r2])
            if tot >= n:
                return tuple(out)
        L += 2


@functools.lru_cache(maxsize=None)
def _site_pair_distances(A: int) -> tuple:
    """Pair-distance weights {squared distance (lattice units, NN = 2): weight} for A sites.

    Closed radial shells are filled; the m sites of the open shell (n sites) are AVERAGED over
    all C(n, m) choices (2026-12-07, braid audit row 3: the former coordinate-order tie-break was
    an arbitrary choice that moved ΔE_C by up to 12 % at A = 5). The average is the exchangeable
    (S_A, q = 1) one production already uses for isospin: an inner-shell pair has weight 1,
    an inner–open pair m/n, an open–open pair m(m−1)/(n(n−1)). Weights are exact Fractions.
    Preregistration: project files coulomb-shape-2026-12-07/shell-average/PREREGISTRATION.md."""
    from fractions import Fraction
    shells = _fcc_shells(A)
    inner: list = []
    for _r2, sites in shells[:-1]:
        inner.extend(sites)
    open_shell = shells[-1][1]
    m, n = A - len(inner), len(open_shell)
    w_io = Fraction(m, n)
    w_oo = Fraction(m * (m - 1), n * (n - 1)) if n > 1 else Fraction(0)

    def d2(a, b):
        return (a[0] - b[0]) ** 2 + (a[1] - b[1]) ** 2 + (a[2] - b[2]) ** 2

    cnt: dict = {}

    def add(key, w):
        if w:
            cnt[key] = cnt.get(key, Fraction(0)) + w

    for i in range(len(inner)):
        for j in range(i + 1, len(inner)):
            add(d2(inner[i], inner[j]), Fraction(1))
    for a in inner:
        for b in open_shell:
            add(d2(a, b), w_io)
    for i in range(n):
        for j in range(i + 1, n):
            add(d2(open_shell[i], open_shell[j]), w_oo)
    return tuple(sorted(cnt.items()))


@functools.lru_cache(maxsize=None)
def _site_pair_sum_mev(A: int, dps: int) -> "mp.mpf":
    """S(A) = Σ_{i<j} V(r_ij) in MeV at d = (3/2)λ̄_π, a = λ̄_π/2, derived α_EM."""
    with mp.workdps(dps + 10):
        lam = R0_FM
        d = SITE_SPACING_OVER_LAMBDA_PI * lam
        a = SITE_YUKAWA_RANGE_OVER_LAMBDA_PI * lam
        ahc = alpha_em_hbar_c_mev_fm()
        tot = mp.mpf(0)
        for s, w in _site_pair_distances(A):
            r = d * mp.sqrt(mp.mpf(s) / 2)
            tot += (mp.mpf(w.numerator) / w.denominator) * ahc / r * (1 - mp.exp(-r / a) * (1 + r / (2 * a)))
        return +tot


def site_sum_coulomb_energy_mev(Z: int, A: int) -> "mp.mpf":
    """FCC site-sum Coulomb E_C = Z(Z−1)·S(A)/(A(A−1)) in MeV (Conditional, SitePackedCharge)."""
    if Z < 2 or A < 2:
        return _as_formattable_mpf(mp.mpf(0))
    S = _site_pair_sum_mev(A, mp.mp.dps)
    return _as_formattable_mpf(mp.mpf(Z * (Z - 1)) * S / (A * (A - 1)))


def coulomb_energy_mev(Z: int, A: int, shape: "str | None" = None,
                       cell: "str | None" = None) -> "mp.mpf":
    """Production Coulomb energy E_C(Z, A) in MeV.

    Default (no shape, no cell): the FCC site sum for A ≥ 5 (owner card 2026-12-07,
    `site_sum_coulomb_energy_mev`), the derived 0s q-Hankel ball at cell q₀² for A ≤ 4.

    With shape= or cell= given: the ball E_C = f·Z(Z−1)·α_EM·ℏc/r_rms, r_rms = √(3/5)·c·λ̄_π·A^{1/3}
    (the pre-2026-12-07 production value; defaults shape="derived", cell="q0sq").
    f is the derived q-Hankel shape factor for A ≤ 4, the derived p-shell f(Z) for
    5 ≤ A ≤ 16 with Z ≤ 8, and the uniform ball (3/5)^{3/2} above; see the SCOPE and P-SHELL
    blocks. shape="uniform_ball" reproduces the pre-2026-11-27 value at every A;
    shape="s_shell_then_ball" the pre-2026-12-03 one; cell="one" the pre-2026-12-04 one.

    Z = proton number, A = mass number. Returns 0 for Z < 2 (no proton pair).
    This is the energy by which the EM repulsion REDUCES the net nuclear binding.
    Returns an `mpf`."""
    if Z < 2 or A < 1:
        return _as_formattable_mpf(mp.mpf(0))
    if shape is None and cell is None and A >= SITE_SUM_MIN_A:
        return site_sum_coulomb_energy_mev(Z, A)
    shape = "derived" if shape is None else shape
    cell = "q0sq" if cell is None else cell
    r_rms = mp.sqrt(UNIFORM_SPHERE_FACTOR) * nuclear_radius_fm(A, cell)
    return _as_formattable_mpf(
        shape_factor(A, shape, Z) * Z * (Z - 1) * alpha_em_hbar_c_mev_fm() / r_rms
    )


def mirror_displacement_mev(Z_hi: int, Z_lo: int, A: int, shape: "str | None" = None,
                            cell: "str | None" = None) -> "mp.mpf":
    """Coulomb displacement energy ΔE_C = E_C(Z_hi, A) − E_C(Z_lo, A) for a mirror
    pair at fixed A (Z_hi > Z_lo). Positive: the higher-Z member is less bound by ΔE_C.
    On a charge-symmetric strong core this equals the mirror binding split B(lo) − B(hi).
    Same model selection as `coulomb_energy_mev`."""
    return _as_formattable_mpf(coulomb_energy_mev(Z_hi, A, shape, cell)
                               - coulomb_energy_mev(Z_lo, A, shape, cell))


if __name__ == "__main__":
    # Quick self-check on the mirror pairs (matches the kill-switch probe).
    for (lo, Zlo, hi, Zhi, A) in [("3H", 1, "3He", 2, 3), ("7Li", 3, "7Be", 4, 7),
                                  ("13C", 6, "13N", 7, 13)]:
        print(f"{lo}/{hi} (A={A}): E_C({lo})={coulomb_energy_mev(Zlo, A):.3f}  "
              f"E_C({hi})={coulomb_energy_mev(Zhi, A):.3f}  "
              f"ΔE_C={mirror_displacement_mev(Zhi, Zlo, A):+.3f} MeV")
