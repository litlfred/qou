import QOU.Transcendental.BraidKnotOctonion.PLConical.IsPLExistsRayAffine
import BraidKnotOctonion.PLMaps
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.Analysis.Normed.Operator.Basic
import Mathlib.Topology.Order.Basic

/-!
# `PLConical`, step 3 of 3: `IsPL.exists_conical`

Split from `QOU.Transcendental.BraidKnotOctonion.PLConical` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 IsPL.exists_conical
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Filter Topology
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F]


/-- **PL maps are locally conical.** Near any point `p`, a PL map is its value at `p` plus a
positively homogeneous map. -/
theorem IsPL.exists_conical [FiniteDimensional ℝ E] {f : E → F} (hf : IsPL ℝ f) (p : E) :
    ∃ δ > 0, ∃ C : E → F, (∀ c : ℝ, 0 ≤ c → ∀ v, C (c • v) = c • C v) ∧
      ∀ v : E, ‖v‖ ≤ δ → f (p + v) = f p + C v := by
  obtain ⟨δ, hδ, hray⟩ := hf.exists_ray_affine p
  -- along the ray through `u`, `f (p + s • u) - f p` is linear in `s ∈ [0, δ]`
  have hlin : ∀ u : E, ‖u‖ ≤ 1 → ∀ s ∈ Icc (0 : ℝ) δ,
      f (p + s • u) - f p = (s / δ) • (f (p + δ • u) - f p) := by
    intro u hu s hs
    obtain ⟨ℓ, hℓ⟩ := hray u hu
    rw [hℓ s hs, hℓ δ ⟨hδ.le, le_rfl⟩, add_sub_cancel_left, add_sub_cancel_left, smul_smul,
      div_mul_cancel₀ s hδ.ne']
  refine ⟨δ, hδ, fun v => (‖v‖ / δ) • (f (p + (δ / ‖v‖) • v) - f p), ?_, ?_⟩
  · intro c hc v
    dsimp only
    rcases hc.lt_or_eq with hc | rfl
    · rw [norm_smul, Real.norm_of_nonneg hc.le, smul_smul, smul_smul]
      congr 1
      · ring
      · rw [mul_comm c ‖v‖, ← div_div, div_mul_cancel₀ _ hc.ne']
    · simp
  · intro v hv
    rcases eq_or_ne v 0 with rfl | hv0
    · simp
    have hn : 0 < ‖v‖ := norm_pos_iff.mpr hv0
    set u : E := ‖v‖⁻¹ • v with hu_def
    have hu : ‖u‖ ≤ 1 := by
      rw [hu_def, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hn.ne']
    have hvu : v = ‖v‖ • u := by rw [hu_def, smul_smul, mul_inv_cancel₀ hn.ne', one_smul]
    have hδu : (δ / ‖v‖) • v = δ • u := by
      rw [hu_def, smul_smul, div_eq_mul_inv]
    have key := hlin u hu ‖v‖ ⟨hn.le, hv⟩
    rw [← hvu] at key
    dsimp only
    rw [hδu, ← key]
    abel


end QOU.MathlibExt.PL
