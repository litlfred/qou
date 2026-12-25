/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.RibbonTwistSpinOrbitShapeAndWindow

/-!
# The Nilsson ratio `μ = D / C` on the 7/7 magic chamber

In the chamber convention of `InZeroFPSevenMagicGapChamber` the single-particle energy is
`N ω - C (2 l·s) - D (ℓ(ℓ + 1) - N(N + 3)/2)`, so `C` is the Nilsson `κ` and `D = κ μ`.

* `InZeroFPSevenMagicGapChamber.mu_window`: every chamber point has `C < 4 D` and `41 D < 17 C`,
  i.e. `1/4 < μ < 17/41`. The two bounds come from the facet pairs (1, 6) and (3, 4).
* `not_chamber_of_thomas_ratio`: the Thomas ratio `μ = 1/2` (`C = 2 D`, clause (d) of the named
  choice N43) meets the chamber nowhere, for every `ω`. Since the statement is homogeneous in
  `(C, D)`, no common radial normalisation of `C` and `D` (raw, kinetic or dressed) changes this.

Ring-first: an ordered commutative ring, no division, no measured value.
-/

namespace QOU.Nuclear.NilssonMuChamberWindow

open QOU.Nuclear.RibbonTwistSpinOrbitShapeAndWindow

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- On the 7/7 chamber, `1/4 < D/C < 17/41`, written without division as `C < 4 D` and
`41 D < 17 C`. -/
theorem InZeroFPSevenMagicGapChamber.mu_window {ω C D : R}
    (h : InZeroFPSevenMagicGapChamber ω C D) : C < 4 * D ∧ 41 * D < 17 * C := by
  have h1 := h.facet_1
  have h3 := h.facet_3
  have h4 := h.facet_4
  have h6 := h.facet_6
  exact ⟨by linarith, by linarith⟩

/-- The Thomas ratio `μ = 1/2`, i.e. `C = 2 D`, lies outside the 7/7 chamber for every `ω`. -/
theorem not_chamber_of_thomas_ratio (ω D : R) :
    ¬ InZeroFPSevenMagicGapChamber ω (2 * D) D := by
  intro h
  have hpos := h.pos
  have hw := (InZeroFPSevenMagicGapChamber.mu_window h).2
  linarith [hpos.2.2]

/-- Homogeneous form: for any common normalisation `n` applied to the Thomas pair
`(C, D) = (2 d, d)`, the point `(ω, n C, n D)` is outside the chamber. -/
theorem not_chamber_of_thomas_ratio_scaled (ω n d : R) :
    ¬ InZeroFPSevenMagicGapChamber ω (n * (2 * d)) (n * d) := by
  have : n * (2 * d) = 2 * (n * d) := by ring
  rw [this]
  exact not_chamber_of_thomas_ratio ω (n * d)

end QOU.Nuclear.NilssonMuChamberWindow
