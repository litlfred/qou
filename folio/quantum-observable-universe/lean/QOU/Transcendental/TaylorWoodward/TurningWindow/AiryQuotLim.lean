/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningEnd

set_option autoImplicit false

/-!
# Passage from the far range to the Airy window

The two comparisons meet at a fixed Airy coordinate `Z`, with an error that vanishes as `Z` grows.
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T K : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ} {S S' : ℝ → ℂ} {ω : ℂ}

/-- the difference quotient of the Airy solution -/
theorem Airy.quot_lim (A : Airy S S' ω) {x δ : ι → ℝ} {Z : ℝ} (hx : Tendsto x l (𝓝 Z)) (hδ : Tendsto δ l (𝓝 0)) (δ0 : ∀ᶠ i in l, 0 < δ i) :
    Tendsto (fun i => (S (x i + δ i) - S (x i)) / δ i) l (𝓝 (S' Z)) := by
  obtain ⟨M, M1, bd⟩ := A.bounded (|Z| + 2)
  have s : Tendsto (fun i => (S (x i + δ i) - S (x i)) / δ i - S' (x i)) l (𝓝 0) := by
    refine squeeze_zero_norm' (a := fun i => 2 * (M * (|Z| + 2)) * δ i) ?_ (by simpa using hδ.const_mul (2 * (M * (|Z| + 2))))
    filter_upwards [δ0, hδ.eventually (gt_mem_nhds one_pos), hx.abs.eventually (gt_mem_nhds (by linarith : |Z| < |Z| + 1))] with i h1 h2 h3
    have := A.first (by linarith) (by linarith [abs_nonneg Z]) bd h1 (x := x i) (by linarith)
    have d0 : (δ i : ℂ) ≠ 0 := ofReal_ne_zero.2 h1.ne'
    rw [div_sub' d0, norm_div, norm_real, Real.norm_eq_abs, abs_of_pos h1, div_le_iff₀ h1]
    refine this.trans (le_of_eq (by ring))
  have := s.add ((A.d1 Z).continuousAt.tendsto.comp hx)
  simpa using this

end

end QOU.TaylorWoodward.TurningPoint
