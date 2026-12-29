/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.GromovChains
import Mathlib.Analysis.Convex.Cone.Extension

/-!
# The norm of a class of chains is attained by a bounded functional

Let `W` be a subspace of the space of finitely supported real chains, with the `ℓ¹` norm. If `b` is at
most the norm of each representative `x + w`, `w ∈ W`, there is a linear functional that vanishes on `W`,
is bounded by the `ℓ¹` norm, and is at least `b` at `x`. This is the Hahn–Banach theorem.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.AmenableCollapse

open GromovNorm

/-- **A functional that detects the norm of a class.** -/
theorem exists_functional {T : Type} (W : Submodule ℝ (T →₀ ℝ)) (x : T →₀ ℝ) {b : ℝ} (hb0 : 0 ≤ b)
    (hb : ∀ w ∈ W, b ≤ l1 (x + w)) :
    ∃ φ : (T →₀ ℝ) →ₗ[ℝ] ℝ, (∀ w ∈ W, φ w = 0) ∧ (∀ u, |φ u| ≤ l1 u) ∧ b ≤ φ x := by
  rcases eq_or_ne x 0 with rfl | hx
  · have := hb 0 W.zero_mem
    exact ⟨0, fun _ _ => rfl, fun u => by simpa using l1_nonneg u, by simpa [l1] using this⟩
  let N : (T →₀ ℝ) → ℝ := fun u => ⨅ w : W, l1 (u + (w : T →₀ ℝ))
  have hbdd : ∀ u, BddBelow (Set.range fun w : W => l1 (u + (w : T →₀ ℝ))) := fun u =>
    ⟨0, by rintro _ ⟨w, rfl⟩; exact l1_nonneg _⟩
  have hle : ∀ u, ∀ w ∈ W, N u ≤ l1 (u + w) := fun u w hw => ciInf_le (hbdd u) ⟨w, hw⟩
  have hsm : ∀ c : ℝ, 0 < c → ∀ u, N (c • u) ≤ c * N u := fun c hc u => by
    rw [← div_le_iff₀' hc]
    refine le_ciInf fun w => ?_
    rw [div_le_iff₀' hc]
    refine (hle _ _ (W.smul_mem c w.2)).trans_eq ?_
    rw [← smul_add, l1_smul, abs_of_pos hc]
  have le_ciInf_add_ciInf' : ∀ {a : ℝ} {f g : W → ℝ}, (∀ i j, a ≤ f i + g j) →
      a ≤ (⨅ i, f i) + ⨅ j, g j := fun h => by
    rw [← sub_le_iff_le_add]
    refine le_ciInf fun i => ?_
    rw [sub_le_comm]
    exact le_ciInf fun j => by linarith [h i j]
  have hadd : ∀ u v, N (u + v) ≤ N u + N v := fun u v => by
    refine le_ciInf_add_ciInf' fun w w' => ?_
    refine (hle _ _ (W.add_mem w.2 w'.2)).trans ?_
    rw [add_add_add_comm]
    exact l1_add_le _ _
  obtain ⟨φ, hφ, hφN⟩ := exists_extension_of_le_sublinear (LinearPMap.mkSpanSingleton x b hx) N
    (fun c hc u => le_antisymm (hsm c hc u) (by
      have := hsm c⁻¹ (inv_pos.2 hc) (c • u)
      rwa [inv_smul_smul₀ hc.ne', ← div_eq_inv_mul, le_div_iff₀' hc] at this)) hadd (by
      rintro ⟨_, hu⟩
      obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.1 hu
      rw [show LinearPMap.mkSpanSingleton x b hx ⟨c • x, hu⟩ = c • b from
        LinearPMap.mkSpanSingleton'_apply x b _ c hu, smul_eq_mul]
      rcases lt_trichotomy c 0 with hc | rfl | hc
      · exact (mul_nonpos_of_nonpos_of_nonneg hc.le hb0).trans (le_ciInf fun w => l1_nonneg _)
      · rw [zero_mul]; exact le_ciInf fun w => l1_nonneg _
      · refine le_ciInf fun w => ?_
        have h1 := hb _ (W.smul_mem c⁻¹ w.2)
        have h2 : c • x + (w : T →₀ ℝ) = c • (x + c⁻¹ • w) := by rw [smul_add, smul_inv_smul₀ hc.ne']
        rw [h2, l1_smul, abs_of_pos hc]
        exact mul_le_mul_of_nonneg_left h1 hc.le)
  have h0 : ∀ w ∈ W, φ w ≤ 0 := fun w hw => (hφN w).trans ((hle w _ (W.neg_mem hw)).trans_eq
    (by simp [l1]))
  have h1 : ∀ u, φ u ≤ l1 u := fun u => (hφN u).trans ((hle u 0 W.zero_mem).trans_eq (by rw [add_zero]))
  refine ⟨φ, fun w hw => le_antisymm (h0 w hw) ?_, fun u => abs_le.2 ⟨?_, h1 u⟩, ?_⟩
  · have := h0 _ (W.neg_mem hw)
    rw [map_neg] at this; linarith
  · have := h1 (-u)
    rw [map_neg, l1_neg] at this; linarith
  · have := hφ ⟨x, Submodule.mem_span_singleton_self x⟩
    exact ((LinearPMap.mkSpanSingleton_apply ℝ ℝ hx b).symm.trans this.symm).le

end MathlibExt.AmenableCollapse
