/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RemovableArrangement.ExtAll

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `limExt_convergesTo`

Removal of the false poles of a function on a hyperplane arrangement.

Archimedean step: T3 `limExt_convergesTo`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E] {K : Type*}

variable {S : E → ℂ} {l : K → E →L[ℂ] ℂ} {c : K → ℂ} {TruePole : K → Prop} {Ω : Set E}

/-- the extension by limits -/
noncomputable def limExt (S : E → ℂ) (Bad : Set E) (x : E) : ℂ := limUnder (𝓝[Badᶜ] x) S

/-- **The extension by limits is a pair of located cuts**: a Lipschitz bound at `x` off `Bad` gives a rate along every sequence that approaches `x`. -/
theorem limExt_convergesTo {S : E → ℂ} {Bad : Set E} {x : E} {L : ℂ} {C D : ℝ} (hC : 0 ≤ C) (hS : ∀ y ∉ Bad, ‖S y - L‖ ≤ C * ‖y - x‖) {y : ℕ → E} (hy : ∀ n, y n ∉ Bad)
    (hr : ∀ n : ℕ, ‖y n - x‖ ≤ D / ((n : ℝ) + 1)) : QOU.Core.CutLimit.ConvergesTo (fun n => (S (y n)).re) (limExt S Bad x).re ∧
      QOU.Core.CutLimit.ConvergesTo (fun n => (S (y n)).im) (limExt S Bad x).im := by
  have h0 : Tendsto (fun n : ℕ => D / ((n : ℝ) + 1)) atTop (𝓝 0) := tendsto_const_nhds.div_atTop (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
  have h1 : Tendsto y atTop (𝓝[Badᶜ] x) := tendsto_nhdsWithin_iff.2 ⟨tendsto_iff_norm_sub_tendsto_zero.2 (squeeze_zero (fun _ => norm_nonneg _) hr h0), .of_forall hy⟩
  haveI : (𝓝[Badᶜ] x).NeBot := h1.neBot
  have h2 : Tendsto S (𝓝[Badᶜ] x) (𝓝 L) := by
    refine tendsto_iff_norm_sub_tendsto_zero.2 (squeeze_zero' (.of_forall fun _ => norm_nonneg _) (eventually_nhdsWithin_of_forall fun y hy => hS y hy) ?_)
    have h3 : ContinuousAt (fun y : E => C * ‖y - x‖) x := by fun_prop
    have h4 := h3.tendsto
    rw [sub_self, norm_zero, mul_zero] at h4
    exact h4.mono_left nhdsWithin_le_nhds
  have h5 : limExt S Bad x = L := h2.limUnder_eq
  have h6 : ∀ n : ℕ, ‖S (y n) - L‖ ≤ C * D / ((n : ℝ) + 1) := fun n =>
    (hS _ (hy n)).trans ((mul_le_mul_of_nonneg_left (hr n) hC).trans_eq (mul_div_assoc _ _ _).symm)
  rw [h5]
  exact ⟨QOU.Core.CutLimit.convergesTo_of_rate fun n => by rw [← sub_re]; exact (abs_re_le_norm _).trans (h6 n),
    QOU.Core.CutLimit.convergesTo_of_rate fun n => by rw [← sub_im]; exact (abs_im_le_norm _).trans (h6 n)⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
