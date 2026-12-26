/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.VanishingLine.StateLineVanish
import QOU.Transcendental.MathlibExt.LineResidue.IntegralStrip

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `line_up`

Simple poles and their residues.

Archimedean step: T3 `line_up`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

theorem line_up {P : Type*} [TopologicalSpace P] {x d : P → ℂ} {u₀ : P} (hx : ContinuousAt x u₀) (hd : ContinuousAt d u₀)
    (h : 0 < (d u₀).im) (Y : ℝ) : ∃ S : ℝ, ∀ᶠ u in 𝓝 u₀, ∀ s : ℝ, S ≤ s → Y ≤ (x u + s * d u).im := by
  have e1 : ∀ᶠ u in 𝓝 u₀, (x u₀).im - 1 < (x u).im := (continuous_im.continuousAt.comp hx).eventually (lt_mem_nhds (by simp))
  have e2 : ∀ᶠ u in 𝓝 u₀, (d u₀).im / 2 < (d u).im := (continuous_im.continuousAt.comp hd).eventually (lt_mem_nhds (half_lt_self h))
  refine ⟨max 0 ((Y - ((x u₀).im - 1)) / ((d u₀).im / 2)), ?_⟩
  filter_upwards [e1, e2] with u h1 h2 s hs
  have h3 := (max_le_iff.1 hs)
  rw [add_im, im_ofReal_mul]
  have h4 := (div_le_iff₀ (half_pos h)).1 h3.2
  have := mul_le_mul_of_nonneg_left h2.le h3.1
  linarith

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
