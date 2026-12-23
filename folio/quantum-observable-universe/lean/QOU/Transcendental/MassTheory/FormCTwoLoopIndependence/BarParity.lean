/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.Window

/-!
# The two-loop coefficient is not smoothly bar-invariant at `q = 1`

The one-loop factor `[2](1 − h² α)` is a Laurent polynomial invariant under `q ↦ q⁻¹`. The two-loop
coefficient is not of this kind. Put `q = e^x`. An even function of `x` that is differentiable at
`0` has derivative `0` there, while `Δ_{B₃}(e^x)` grows at least linearly for `x > 0`. So neither
`Δ_{B₃}` nor the coefficient `H Δ_{B₃}/(8π)` agrees, on any interval `(0, ε)`, with a function that
is invariant under `x ↦ −x` and differentiable at `0`. A bar-invariant extension exists only with a
corner at `q = 1`.
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open Filter Topology
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm)
open QOU.Archimedean.AlphaEmFormCConditionalContent

/-- An even function has derivative `0` at `0`. -/
theorem deriv_zero_of_even {F : ℝ → ℝ} (he : ∀ x, F (-x) = F x) {F' : ℝ}
    (hF : HasDerivAt F F' 0) : F' = 0 := by
  have h1 : HasDerivAt (fun x => F (-x)) (F' * -1) 0 :=
    HasDerivAt.comp (0 : ℝ) (by simpa using hF) (hasDerivAt_neg 0)
  have h2 : (fun x => F (-x)) = F := funext he
  rw [h2] at h1
  have := h1.unique hF
  linarith

/-- A function squeezed between two positive linear functions to the right of `0` is not the
restriction of an even function differentiable at `0`. -/
theorem no_even_extension {f : ℝ → ℝ} {m M δ : ℝ} (hm : 0 < m) (hδ : 0 < δ)
    (hf : ∀ x, 0 < x → x < δ → m * x ≤ f x ∧ f x ≤ M * x) :
    ¬ ∃ F : ℝ → ℝ, (∀ x, F (-x) = F x) ∧ DifferentiableAt ℝ F 0 ∧
      ∃ ε > 0, ∀ x, 0 < x → x < ε → F x = f x := by
  rintro ⟨F, he, hd, ε, hε, hFf⟩
  have hder : HasDerivAt F 0 0 := by
    have h := hd.hasDerivAt
    rwa [deriv_zero_of_even he h] at h
  have hev : ∀ᶠ x in 𝓝[>] (0 : ℝ), 0 < x ∧ x < δ ∧ x < ε := by
    filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds (Iio_mem_nhds hδ),
      nhdsWithin_le_nhds (Iio_mem_nhds hε)] with x h1 h2 h3 using ⟨h1, h2, h3⟩
  have hF0 : F 0 = 0 := by
    have h1 : Tendsto F (𝓝[>] 0) (𝓝 (F 0)) :=
      hd.continuousAt.tendsto.mono_left nhdsWithin_le_nhds
    have hlin : ∀ c : ℝ, Tendsto (fun x : ℝ => c * x) (𝓝[>] 0) (𝓝 0) := fun c => by
      have : Tendsto (fun x : ℝ => c * x) (𝓝 0) (𝓝 (c * 0)) :=
        (continuous_const.mul continuous_id).tendsto 0
      rw [mul_zero] at this
      exact this.mono_left nhdsWithin_le_nhds
    refine tendsto_nhds_unique h1 (tendsto_of_tendsto_of_tendsto_of_le_of_le' (hlin m) (hlin M)
      ?_ ?_)
    · filter_upwards [hev] with x hx
      rw [hFf x hx.1 hx.2.2]; exact (hf x hx.1 hx.2.1).1
    · filter_upwards [hev] with x hx
      rw [hFf x hx.1 hx.2.2]; exact (hf x hx.1 hx.2.1).2
  have hs := (hasDerivAt_iff_tendsto_slope.mp hder).mono_left
    (nhdsWithin_mono 0 (fun x (hx : 0 < x) => hx.ne' : Set.Ioi (0 : ℝ) ⊆ {0}ᶜ))
  have hlt := hs.eventually (Iio_mem_nhds hm)
  obtain ⟨x, hx, hxm⟩ := (hev.and hlt).exists
  have hsl : slope F 0 x = F x / x := by
    rw [slope_def_field, hF0, sub_zero, sub_zero]
  rw [hsl, hFf x hx.1 hx.2.2, div_lt_iff₀ hx.1] at hxm
  linarith [(hf x hx.1 hx.2.1).1]

/-- Linear bounds of the defect in `x = log q`. -/
theorem deltaB3_exp_bounds {x : ℝ} (h0 : 0 < x) (h1 : x < 1 / 2) :
    1 * x ≤ deltaB3 (Real.exp x) ∧ deltaB3 (Real.exp x) ≤ Real.pi ^ 2 / 3 * x := by
  have hq : 1 ≤ Real.exp x := Real.one_le_exp h0.le
  have e : (Real.exp x ^ 2)⁻¹ = Real.exp (-(2 * x)) := by
    rw [← Real.exp_nat_mul, ← Real.exp_neg]; norm_num
  have hlo := one_sub_le_deltaB3 hq
  have hup := deltaB3_le hq
  rw [e] at hlo hup
  constructor
  · -- `e^{-2x} ≤ 1/(1+2x) ≤ 1 - x` for `0 < x ≤ 1/2`
    have h2 : Real.exp (-(2 * x)) * (1 + 2 * x) ≤ 1 := by
      have := Real.add_one_le_exp (2 * x)
      calc Real.exp (-(2 * x)) * (1 + 2 * x)
          ≤ Real.exp (-(2 * x)) * Real.exp (2 * x) :=
            mul_le_mul_of_nonneg_left (by linarith) (Real.exp_pos _).le
        _ = 1 := by rw [← Real.exp_add]; simp
    have h3 : Real.exp (-(2 * x)) ≤ 1 - x := by
      by_contra hc
      push_neg at hc
      nlinarith
    linarith
  · have h2 := Real.add_one_le_exp (-(2 * x))
    have hπ : 0 ≤ Real.pi ^ 2 / 6 := by positivity
    have := mul_le_mul_of_nonneg_left (show 1 - Real.exp (-(2 * x)) ≤ 2 * x by linarith) hπ
    linarith

/-- **The defect has no differentiable bar-invariant extension through `q = 1`.** -/
theorem deltaB3_no_even_extension :
    ¬ ∃ F : ℝ → ℝ, (∀ x, F (-x) = F x) ∧ DifferentiableAt ℝ F 0 ∧
      ∃ ε > 0, ∀ x, 0 < x → x < ε → F x = deltaB3 (Real.exp x) :=
  no_even_extension one_pos (by norm_num : (0 : ℝ) < 1 / 2) fun _ h0 h1 => deltaB3_exp_bounds h0 h1

/-- **Nor has the two-loop coefficient itself.** -/
theorem formCCoeff_no_even_extension :
    ¬ ∃ F : ℝ → ℝ, (∀ x, F (-x) = F x) ∧ DifferentiableAt ℝ F 0 ∧
      ∃ ε > 0, ∀ x, 0 < x → x < ε → F x = formCCoeff (Real.exp x) := by
  have hπ := Real.pi_pos
  have hc : (0 : ℝ) < 1 / (8 * Real.pi) / (Real.pi * firstBetti 4) :=
    div_pos (by positivity) (mul_pos hπ firstBetti_four_pos)
  refine no_even_extension (m := 1 / (8 * Real.pi) / (Real.pi * firstBetti 4))
    (M := 3 * (1 / (8 * Real.pi) / (Real.pi * firstBetti 4)) * (Real.pi ^ 2 / 3)) hc
    (by norm_num : (0 : ℝ) < 1 / 2) fun x h0 h1 => ?_
  obtain ⟨hlo, hup⟩ := deltaB3_exp_bounds h0 h1
  have hq1 : 1 ≤ Real.exp x := Real.one_le_exp h0.le
  have hq2 : Real.exp x ≤ 2 := by
    have h := Real.add_one_le_exp (-x)
    have h' : Real.exp x * Real.exp (-x) = 1 := by rw [← Real.exp_add]; simp
    nlinarith [Real.exp_pos x]
  have hi0 : 0 ≤ (Real.exp x)⁻¹ := by positivity
  have hi1 : (Real.exp x)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ hq1
  have e : formCCoeff (Real.exp x) = 1 / (8 * Real.pi) / (Real.pi * firstBetti 4) *
      ((Real.exp x + (Real.exp x)⁻¹) * deltaB3 (Real.exp x)) := by
    unfold formCCoeff habiroNorm; ring
  have hD : 0 ≤ deltaB3 (Real.exp x) := by linarith
  rw [e]
  constructor
  · apply mul_le_mul_of_nonneg_left _ hc.le
    nlinarith
  · rw [mul_comm (3 : ℝ), mul_assoc, mul_assoc]
    apply mul_le_mul_of_nonneg_left _ hc.le
    nlinarith

end QOU.Archimedean.FormCTwoLoopIndependence
