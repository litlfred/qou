import QOU.Transcendental.MathlibExt.ReebFlow.TapeBlocks.PtTgt

/-!
# TapeBlocks, step 8 of 8: `exists_flows`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.TapeBlocks.HasSumGeom`.

Archimedean step: T3 exists_flows
-/

set_option autoImplicit false

open Set

noncomputable section

namespace MathlibExt.TapeBlocks

open MathlibExt.BoxIsotopy MathlibExt.ReversibleTape

section rules

variable {C A : Type*} (κ : C → ℕ) (d : A → ℕ) (m : ℕ)

variable {κ d m} (hκ : Function.Injective κ) (hdi : Function.Injective d) (hd : ∀ a, d a < m)

include hκ hdi hd in
/-- **One step of a separated machine is a composition of finitely many Hamiltonian flows.** There is a
radius that bounds all configurations and all paths, and an open set that contains the point of a
configuration exactly when no rule applies to it. -/
theorem exists_flows [Finite C] [Finite A] {r : C → A → A → Option (C × A × Move)} (hr : Separated r) :
    ∃ (M : ℝ) (L : List (ℝ × ℝ → ℝ)) (O : Set (ℝ × ℝ)), (∀ h ∈ L, Good h) ∧ IsOpen O ∧
      (∀ x, ‖pt κ d m x‖ ≤ M) ∧ (∀ x, pt κ d m x ∈ O ↔ stepOf r x = none) ∧
      ∀ x x', stepOf r x = some x' → Path M L (pt κ d m x) (pt κ d m x') := by
  rcases isEmpty_or_nonempty A with hA | ⟨⟨a₀⟩⟩
  · exact ⟨0, [], ∅, by simp, isOpen_empty, fun x => hA.elim (x.2 0), fun x => hA.elim (x.2 0),
      fun x => hA.elim (x.2 0)⟩
  have hm := one_le hd a₀
  let ι := {k : (C × A × A) × (C × A × Move) // r k.1.1 k.1.2.1 k.1.2.2 = some k.2}
  haveI : Finite Move := inferInstance
  haveI : Finite ι := inferInstance
  have hs : ∀ (c : C) (l s : A) (c' : C) (l' s' : A) (p : ℝ × ℝ), p ∈ (src κ d m c l s).set →
      p ∈ (src κ d m c' l' s').set → (c, l, s) = (c', l', s') := by
    intro c l s c' l' s' p hp hp'
    obtain ⟨rfl, h1, -, h2, -⟩ := box_meet hκ hdi hd (by simp) (by simp) (by simp) (by simp) hp hp'
    simp only [clash_some, not_not] at h1 h2
    rw [h1, h2]
  obtain ⟨M, L, hL, H⟩ := connected_of_area_eq (ι := ι) (b := fun k => src κ d m k.1.1.1 k.1.1.2.1 k.1.1.2.2)
    (b' := fun k => tgt κ d m k.1.1.2.1 k.1.2) (fun k => box_pos hm _ _)
    (fun k => box_pos hm _ _)
    (fun k k' hk => Set.disjoint_left.2 fun p hp hp' => hk (by
      have h := hs _ _ _ _ _ _ p hp hp'
      have h1 : k.1.1 = k'.1.1 := h
      refine Subtype.ext (Prod.ext h1 ?_)
      have := k.2
      rw [h1, k'.2] at this
      exact (Option.some.inj this).symm))
    (fun k k' hk => Set.disjoint_left.2 fun p hp hp' => by
      have hne : k.1.1 ≠ k'.1.1 := fun h1 => hk (Subtype.ext (Prod.ext h1 (by
        have := k.2
        rw [h1, k'.2] at this
        exact (Option.some.inj this).symm)))
      obtain ⟨h0, h1, h2, h3, h4⟩ := box_meet hκ hdi hd (after_none _ _).1 (after_none _ _).2
        (after_none _ _).1 (after_none _ _).2 hp hp'
      rcases hr k.2 k'.2 hne with h | h | h | h | h
      · exact h h0
      · exact h1 h
      · exact h2 h
      · exact h3 h
      · exact h4 h)
    (fun k => area_eq _ _ _ _)
  obtain ⟨R, hR⟩ := (Set.finite_range fun c => (κ c : ℝ)).bddAbove
  have mem : ∀ c T, pt κ d m (c, T) ∈ (src κ d m c (T (-1)) (T 0)).set := fun c T => by
    rw [pt_src hd]
    exact Box.pt_mem (box_pos hm _ _).1.le (box_pos hm _ _).2.le (code_mem hd _) (code_mem hd _)
  refine ⟨max M (3 * R + 1), L, (⋃ k : ι, (src κ d m k.1.1.1 k.1.1.2.1 k.1.1.2.2).set)ᶜ, hL,
    (isClosed_iUnion_of_finite fun k => isClosed_Icc.prod isClosed_Icc).isOpen_compl, fun x => ?_,
    fun x => ?_, fun x x' h => ?_⟩
  · refine le_trans ?_ (le_max_right _ _)
    have h1 := code_mem hd fun i : ℕ => x.2 i
    have h2 := code_mem hd fun i : ℕ => x.2 (-1 - i)
    have h3 : (κ x.1 : ℝ) ≤ R := hR ⟨x.1, rfl⟩
    have h4 : (0 : ℝ) ≤ κ x.1 := Nat.cast_nonneg _
    rw [Prod.norm_def, max_le_iff, Real.norm_eq_abs, Real.norm_eq_abs, abs_le, abs_le]
    simp only [pt]
    exact ⟨⟨by linarith [h1.1], by linarith [h1.2]⟩, by linarith [h2.1], by linarith [h2.2]⟩
  · obtain ⟨c, T⟩ := x
    rw [mem_compl_iff, mem_iUnion]
    constructor
    · intro h
      by_contra hn
      obtain ⟨y, hy⟩ := Option.ne_none_iff_exists'.1 (show r c (T (-1)) (T 0) ≠ none from fun h0 =>
        hn (by simp [stepOf, h0]))
      exact h ⟨⟨((c, T (-1), T 0), y), hy⟩, mem c T⟩
    · rintro h ⟨⟨⟨⟨c', l', s'⟩, y⟩, hk⟩, hp⟩
      have := hs _ _ _ _ _ _ _ (mem c T) hp
      simp only [Prod.mk.injEq] at this
      obtain ⟨rfl, rfl, rfl⟩ := this
      simp only at hk
      simp [stepOf, hk] at h
  · obtain ⟨c, T⟩ := x
    obtain ⟨y, hy⟩ := Option.ne_none_iff_exists'.1 (show r c (T (-1)) (T 0) ≠ none from fun h0 => by
      simp [stepOf, h0] at h)
    obtain ⟨x'', h1, h2⟩ := pt_tgt (κ := κ) hd hy
    rw [h] at h1
    obtain rfl := Option.some.inj h1
    rw [h2, pt_src hd]
    exact (H ⟨((c, T (-1), T 0), y), hy⟩ _ (code_mem hd _) _ (code_mem hd _)).mono (le_max_left _ _)

end rules

end MathlibExt.TapeBlocks

end
