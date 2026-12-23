/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.CuspSmearing.Horo

/-!
# The part outside smaller horoballs is cocompact

If the part of `Y` outside disjoint horoballs is compact modulo `Γ`, so is the part outside the
horoballs shrunk by any distance `L`: a point at depth at most `L` is within `L` of a point on the
boundary of its horoball.
-/

set_option autoImplicit false

namespace MathlibExt.CuspChains

open Metric

/-- **The part of depth at most `L` is cocompact.** -/
theorem Horo.exists_isCompact {Γ S Y : Type} [Group Γ] [MulAction Γ S] [MetricSpace Y] [ProperSpace Y]
    [MulAction Γ Y] [IsIsometricSMul Γ Y] {β : S → Y → ℝ} (H : Horo Γ β) (L : ℝ) :
    ∃ A : Set Y, IsCompact A ∧ ∀ y, (∀ c, -L ≤ β c y) → ∃ γ : Γ, γ • y ∈ A := by
  obtain ⟨A, hA, h⟩ := H.thick
  refine ⟨cthickening |L| A, hA.cthickening, fun y hy => ?_⟩
  by_cases hc : ∃ c, β c y < 0
  · obtain ⟨c, hc⟩ := hc
    obtain ⟨y', hd, hy'⟩ := H.ray c y (-β c y)
    rw [add_neg_cancel] at hy'
    obtain ⟨γ, hγ⟩ := h y' fun c' => by
      by_contra hn
      have hn := not_le.1 hn
      obtain ⟨z, hz, hzc⟩ := H.ray c y' (β c' y' / 2)
      have h1 : β c z < 0 := by rw [hzc, hy']; linarith
      have h2 : β c' z < 0 := by
        have := H.lip c' z y'
        rw [abs_of_neg (show β c' y' / 2 < 0 by linarith)] at hz
        rw [dist_comm] at this
        linarith
      rw [H.disj c' c z h2 h1, hy'] at hn
      exact lt_irrefl _ hn
    refine ⟨γ, mem_cthickening_of_dist_le _ (γ • y') _ _ hγ ?_⟩
    rw [dist_smul]
    refine hd.trans ?_
    rw [abs_neg, abs_of_neg hc]
    linarith [hy c, le_abs_self L]
  · obtain ⟨γ, hγ⟩ := h y fun c => not_lt.1 fun h' => hc ⟨c, h'⟩
    exact ⟨γ, self_subset_cthickening _ hγ⟩

end MathlibExt.CuspChains
