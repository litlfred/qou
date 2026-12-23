/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.CuspSmearing.LocallyFinite

/-!
# A set that meets every orbit

Let `A` be a compact set that meets each orbit outside the horoballs. Every point can be moved into `A`,
or into the part of one of finitely many horoballs that lies above `A`: the points `y` with a point
`y' ∈ A` of the horosphere at distance at most the depth of `y`.

Archimedean step: T3 Horo.exists_finite_cover
-/

set_option autoImplicit false

namespace MathlibExt.CuspChains

open Metric Set

/-- The points of the horoball of `c` above the points of `A` on its horosphere. -/
def above {S Y : Type} [MetricSpace Y] (β : S → Y → ℝ) (A : Set Y) (c : S) : Set Y :=
  {y | ∃ y' ∈ A, β c y' = 0 ∧ β c y < 0 ∧ dist y y' ≤ -β c y}

/-- **Every orbit meets `A` or the part of one of finitely many horoballs above `A`.** -/
theorem Horo.exists_finite_cover {Γ S Y : Type} [Group Γ] [MulAction Γ S] [MetricSpace Y]
    [ProperSpace Y] [MulAction Γ Y] [IsIsometricSMul Γ Y] {β : S → Y → ℝ} (H : Horo Γ β) {A : Set Y}
    (hA : IsCompact A) (h : ∀ y, (∀ c, 0 ≤ β c y) → ∃ γ : Γ, γ • y ∈ A) :
    ∃ T : Set S, T.Finite ∧ ∀ y, ∃ γ : Γ, γ • y ∈ A ∪ ⋃ c ∈ T, above β A c := by
  refine ⟨{c | ∃ y ∈ A, β c y = 0}, (H.finite_of_isCompact (hA.cthickening (r := 1))).subset ?_,
    fun y => ?_⟩
  · rintro c ⟨y, hy, hc⟩
    obtain ⟨y', hd, hy'⟩ := H.ray c y (-1)
    exact ⟨y', mem_cthickening_of_dist_le _ y _ _ hy (by rw [dist_comm]; simpa using hd), by
      rw [hy', hc]; norm_num⟩
  by_cases hc : ∃ c, β c y < 0
  · obtain ⟨c, hc⟩ := hc
    obtain ⟨y', hd, hy'⟩ := H.ray c y (-β c y)
    rw [add_neg_cancel] at hy'
    obtain ⟨γ, hγ⟩ := h y' (H.nonneg_of_eq_zero hy')
    have h0 : β (γ • c) (γ • y') = 0 := by rw [H.inv, hy']
    refine ⟨γ, Or.inr (mem_iUnion₂.2 ⟨γ • c, ⟨_, hγ, h0⟩, _, hγ, h0, by rwa [H.inv], ?_⟩)⟩
    rw [dist_smul, H.inv]
    rwa [abs_of_pos (neg_pos.2 hc)] at hd
  · obtain ⟨γ, hγ⟩ := h y fun c => not_lt.1 fun h' => hc ⟨c, h'⟩
    exact ⟨γ, Or.inl hγ⟩

end MathlibExt.CuspChains
