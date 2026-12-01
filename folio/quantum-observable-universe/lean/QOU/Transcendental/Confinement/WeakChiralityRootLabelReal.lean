/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Confinement.WeakChiralityRootLabel
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Archimedean Long-Braid Projection onto the Dominant Line (`ℝ` Companion)

Archimedean limit section (§5) of `QOU.Confinement.WeakChiralityRootLabel`: for `|q| > 1`,
`q^{-N} s^N → P₊` as `N → ∞` (`epic qou-dk7p`).

-- Ref: [kazhdan-lusztig1979] https://doi.org/10.1007/BF01390031
-/

set_option autoImplicit false
set_option linter.dupNamespace false

namespace QOU.QuarkState.WeakChiralityRootLabel

open QOU.QuarkState.Helicity
open Filter Topology

variable {A : Type*} [Ring A] [Algebra ℝ A] [TopologicalSpace A] [IsTopologicalAddGroup A]
  [ContinuousSMul ℝ A]
variable {q : ℝ} {s : A}

theorem ratio_tendsto (h : 1 < |q|) :
    Tendsto (fun N : ℕ => (-(q ^ 2)⁻¹) ^ N) atTop (𝓝 0) := by
  apply tendsto_pow_atTop_nhds_zero_iff.mpr
  rw [abs_neg, abs_inv, abs_pow]
  have : 1 < |q| ^ 2 := one_lt_pow₀ h two_ne_zero
  exact inv_lt_one_of_one_lt₀ this

/-- **For `|q| > 1`, `q^{−N} s^N → P₊`**: the long positive braid projects onto the
`q`-line, which is the dominant (modulus `> 1`) line. -/
theorem tendsto_normalised_pow (h : 1 < |q|) (hq2 : q + q⁻¹ ≠ 0) (hs : IsLetter q s) :
    Tendsto (fun N : ℕ => (q ^ N)⁻¹ • s ^ N) atTop (𝓝 (Pp q s)) := by
  have hq : q ≠ 0 := by
    rintro rfl; rw [abs_zero] at h; exact absurd h (not_lt.mpr zero_le_one)
  have e : (fun N : ℕ => (q ^ N)⁻¹ • s ^ N)
      = fun N : ℕ => Pp q s + (-(q ^ 2)⁻¹) ^ N • Pm q s := by
    funext N; exact normalised_pow_eq hq hq2 hs N
  rw [e]
  have := ((ratio_tendsto h).smul_const (Pm q s)).const_add (Pp q s)
  simpa using this

end QOU.QuarkState.WeakChiralityRootLabel
