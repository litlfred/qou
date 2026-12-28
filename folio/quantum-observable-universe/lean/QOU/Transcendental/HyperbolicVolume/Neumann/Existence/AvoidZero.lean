import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Topology.MetricSpace.HausdorffDimension

/-!
# A section of a bundle of large rank can be moved off zero

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`.

Archimedean step: T3 exists_avoid_zero
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set Metric Topology Module

/-- **A small vector that moves a map off zero.** Let `f` be a `C¹` map from an open subset of `E` to a real vector space `F` of larger
dimension, and let `b` be a `C¹` function. Then there are arbitrarily small vectors `v` such that `f + b • v` has no zero where `b ≠ 0`. -/
theorem exists_avoid_zero {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [NormedAddCommGroup F]
    [NormedSpace ℝ F] [FiniteDimensional ℝ F] (hdim : finrank ℝ E < finrank ℝ F) {U : Set E} (hU : IsOpen U) {f : E → F} {b : E → ℝ}
    (hf : ContDiffOn ℝ 1 f U) (hb : ContDiffOn ℝ 1 b U) {ε : ℝ} (hε : 0 < ε) :
    ∃ v : F, ‖v‖ < ε ∧ ∀ x ∈ U, b x ≠ 0 → f x + b x • v ≠ 0 := by
  let s : Set E := {x ∈ U | b x ≠ 0}
  let g : E → F := fun x => -((b x)⁻¹ • f x)
  have hg : ∀ x ∈ s, ContDiffAt ℝ 1 g x := fun x hx =>
    (((hb.contDiffAt (hU.mem_nhds hx.1)).inv hx.2).smul (hf.contDiffAt (hU.mem_nhds hx.1))).neg
  have hd : dimH (g '' s) < finrank ℝ F := by
    refine lt_of_le_of_lt (dimH_image_le_of_locally_lipschitzOn fun x hx => ?_) ((dimH_mono (subset_univ s)).trans_lt ?_)
    · obtain ⟨K, t, ht, hK⟩ := (hg x hx).exists_lipschitzOnWith
      exact ⟨K, t, mem_nhdsWithin_of_mem_nhds ht, hK⟩
    · rw [Real.dimH_univ_eq_finrank]; exact_mod_cast hdim
  obtain ⟨v, hv, hvs⟩ := (dense_compl_of_dimH_lt_finrank hd).exists_mem_open isOpen_ball ⟨0, mem_ball_self hε⟩
  refine ⟨v, by simpa using hvs, fun x hx h0 e => hv ⟨x, ⟨hx, h0⟩, ?_⟩⟩
  show -((b x)⁻¹ • f x) = v
  rw [eq_neg_of_add_eq_zero_left e, smul_neg, neg_neg, inv_smul_smul₀ h0]

end QOU.HyperbolicVolume.Neumann
