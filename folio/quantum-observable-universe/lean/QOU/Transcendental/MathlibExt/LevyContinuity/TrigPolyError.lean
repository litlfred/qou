/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.MeasureTheory.Integral.BoundedContinuousFunction
import QOU.Transcendental.MathlibExt.LevyContinuity.TrigPolyApprox

/-!
# The integral error of a trigonometric approximation

If `P` is within `δ` of `f` on a set of mass at least `1 - δ`, and `|P| ≤ ‖f‖ + δ`, then the
integrals differ by at most `δ + (2 ‖f‖ + δ) δ`.

Archimedean step: T3 `norm_integral_sub_le`
-/

set_option autoImplicit false

open Filter Topology Set MeasureTheory

namespace TrigPoly

variable {ι : Type*} [Fintype ι]

/-- The error of replacing `f` by its trigonometric approximation. -/
theorem norm_integral_sub_le (ρ : Measure (ι → ℝ)) [IsProbabilityMeasure ρ]
    (f : BoundedContinuousFunction (ι → ℝ) ℝ) {K : Set (ι → ℝ)} (hKm : MeasurableSet K)
    {δ : ℝ} (hδ : 0 ≤ δ) (hρ : ρ Kᶜ ≤ ENNReal.ofReal δ) {r : ℝ} {c : (ι → ℤ) →₀ ℂ}
    (h1 : ∀ x ∈ K, ‖eval r c x - f x‖ ≤ δ) (h2 : ∀ x, ‖eval r c x‖ ≤ ‖f‖ + δ) :
    ‖∫ x, eval r c x ∂ρ - ((∫ x, f x ∂ρ : ℝ) : ℂ)‖ ≤ δ + (2 * ‖f‖ + δ) * δ := by
  have hcont : Continuous (eval r c) := by
    unfold eval Finsupp.sum
    fun_prop
  have hi1 : Integrable (eval r c) ρ :=
    (integrable_const (‖f‖ + δ)).mono' hcont.aestronglyMeasurable
      (Eventually.of_forall h2)
  have hi2 : Integrable (fun x => (f x : ℂ)) ρ := (f.integrable ρ).ofReal
  rw [← integral_complex_ofReal, ← integral_sub hi1 hi2]
  have hC : 0 ≤ 2 * ‖f‖ + δ := by positivity
  have hb : ∀ x, ‖eval r c x - f x‖ ≤ δ + Kᶜ.indicator (fun _ => 2 * ‖f‖ + δ) x := fun x => by
    by_cases hx : x ∈ K
    · rw [indicator_of_notMem (notMem_compl_iff.mpr hx), add_zero]
      exact h1 x hx
    · rw [indicator_of_mem (mem_compl hx)]
      have h3 : ‖(f x : ℂ)‖ ≤ ‖f‖ := by rw [Complex.norm_real]; exact f.norm_coe_le_norm x
      linarith [norm_sub_le (eval r c x) (f x : ℂ), h2 x]
  have hi3 : Integrable (Kᶜ.indicator fun _ : ι → ℝ => 2 * ‖f‖ + δ) ρ :=
    (integrable_const _).indicator hKm.compl
  refine (norm_integral_le_of_norm_le ((integrable_const δ).add hi3)
    (Eventually.of_forall hb)).trans ?_
  simp only [Pi.add_apply]
  rw [integral_add (integrable_const δ) hi3, integral_indicator_const _ hKm.compl, integral_const]
  simp only [measureReal_univ_eq_one, smul_eq_mul]
  have h4 : ρ.real Kᶜ ≤ δ := ENNReal.toReal_le_of_le_ofReal hδ hρ
  nlinarith

end TrigPoly
