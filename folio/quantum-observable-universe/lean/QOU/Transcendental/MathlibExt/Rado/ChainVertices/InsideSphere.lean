/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainOrder

/-!
# Paths from vertex sequences, and the inside of a round circle: `inside_sphere`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainVertices`.

Archimedean step: T3 `inside_sphere`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval Bornology

/-- **The inside of a round circle is the open disc.** -/
theorem inside_sphere (c : Plane) {ρ : ℝ} (hρ : 0 < ρ) : inside (sphere c ρ) = ball c ρ := by
  have hopen1 : IsOpen (ball c ρ) := isOpen_ball
  have hopen2 : IsOpen (closedBall c ρ)ᶜ := isClosed_closedBall.isOpen_compl
  have hdisj : Disjoint (ball c ρ) (closedBall c ρ)ᶜ :=
    disjoint_compl_right.mono_left ball_subset_closedBall
  have hcov : (sphere c ρ)ᶜ ⊆ ball c ρ ∪ (closedBall c ρ)ᶜ := by
    intro z hz
    simp only [mem_compl_iff, mem_sphere, mem_union, mem_ball, mem_closedBall, not_le] at hz ⊢
    rcases lt_or_gt_of_ne hz with h | h
    · exact Or.inl h
    · exact Or.inr h
  ext x
  constructor
  · rintro ⟨hx, hb⟩
    rcases hcov hx with h | h
    · exact h
    · exfalso
      -- the ray from `c` through `x` beyond `x` is connected, avoids the circle, and is unbounded
      have hxc : ρ < dist x c := by simpa using h
      have hpos : 0 < dist x c := hρ.trans hxc
      set R := (fun t : ℝ => c + t • (x - c)) '' Ici 1
      have hRc : IsPreconnected R :=
        (isPreconnected_Ici).image _ (by fun_prop : Continuous fun t : ℝ => c + t • (x - c)).continuousOn
      have hdist : ∀ t : ℝ, 0 ≤ t → dist (c + t • (x - c)) c = t * dist x c := by
        intro t ht
        rw [dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_of_nonneg ht, ← dist_eq_norm]
      have hRsub : R ⊆ (sphere c ρ)ᶜ := by
        rintro _ ⟨t, ht, rfl⟩
        simp only [mem_compl_iff, mem_sphere, hdist t (zero_le_one.trans ht)]
        intro he
        have : dist x c ≤ t * dist x c := le_mul_of_one_le_left hpos.le ht
        linarith
      have hxR : x ∈ R := ⟨1, self_mem_Ici, by simp⟩
      have hRK := hRc.subset_connectedComponentIn hxR hRsub
      obtain ⟨C, hC⟩ := (isBounded_iff_subset_closedBall c).1 (hb.subset hRK)
      set t := max 1 ((|C| + 1) / dist x c)
      have ht1 : 1 ≤ t := le_max_left _ _
      have hmem := hC ⟨t, ht1, rfl⟩
      rw [mem_closedBall, hdist t (zero_le_one.trans ht1)] at hmem
      have : (|C| + 1) / dist x c * dist x c ≤ t * dist x c :=
        mul_le_mul_of_nonneg_right (le_max_right _ _) hpos.le
      rw [div_mul_cancel₀ _ hpos.ne'] at this
      linarith [le_abs_self C]
  · intro hx
    have hxs : x ∉ sphere c ρ := fun h => by
      simp only [mem_sphere, mem_ball] at h hx; linarith
    refine ⟨hxs, (isBounded_ball (x := c) (r := ρ)).subset ?_⟩
    exact (isPreconnected_connectedComponentIn).subset_left_of_subset_union hopen1 hopen2 hdisj
      ((connectedComponentIn_subset _ _).trans hcov)
      ⟨x, mem_connectedComponentIn hxs, hx⟩

end MathlibExt.Rado
