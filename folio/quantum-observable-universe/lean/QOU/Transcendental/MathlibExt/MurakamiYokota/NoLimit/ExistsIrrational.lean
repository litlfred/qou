import QOU.Transcendental.MathlibExt.MurakamiYokota.NoLimit.ExistsLarge

/-!
# A parameter for which the limit does not exist: `exists_irrational`

A step of `NoLimit`.

Archimedean step: T3 exists_irrational
-/

set_option autoImplicit false

open Filter Topology
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41)

namespace MathlibExt.MurakamiYokota

/-- **Baire.** Arbitrarily close to `0` there is an irrational `t` which is close to fractions and
has a large sum, each for infinitely many `N`. -/
theorem exists_irrational {η : ℝ} (hη : 0 < η) (hη1 : η ≤ 1 / 1000) :
    ∃ t ∈ Set.Ioo 0 η, Irrational t ∧ (∃ᶠ N in atTop, Close t N) ∧ ∃ᶠ N in atTop, Large t N := by
  let P : Bool → ℝ → ℕ → Prop := fun b => bif b then Close else Large
  let V : Bool × ℕ → Set ℝ := fun b => (Set.Icc 0 η)ᶜ ∪
    (Set.Ioo 0 η ∩ {t | ∃ N ≥ b.2, P b.1 t N})
  have hP : ∀ b N, IsOpen {t | P b t N} := by
    intro b N; cases b
    · exact isOpen_large N
    · exact isOpen_close N
  have hD : ∀ (b : Bool) (n : ℕ) (x y : ℝ), 0 ≤ x → x < y → y ≤ η →
      ∃ t ∈ Set.Ioo x y, ∃ N ≥ n, P b t N := by
    intro b n x y h1 h2 h3; cases b
    · exact exists_large h1 h2 (h3.trans hη1) n
    · exact exists_close h1 h2 (h3.trans (hη1.trans (by norm_num))) n
  have hVo : ∀ b, IsOpen (V b) := by
    intro b
    refine isClosed_Icc.isOpen_compl.union (isOpen_Ioo.inter ?_)
    have : {t | ∃ N ≥ b.2, P b.1 t N} = ⋃ N : ℕ, ⋃ _ : N ≥ b.2, {t | P b.1 t N} := by
      ext t; simp
    rw [this]
    exact isOpen_iUnion fun N => isOpen_iUnion fun _ => hP _ _
  have hVd : ∀ b, Dense (V b) := by
    intro b
    have h1 : Set.Ioo 0 η ⊆ closure (V b) := by
      intro x hx
      rw [mem_closure_iff_nhds_basis (nhds_basis_Ioo x)]
      rintro ⟨l, u⟩ ⟨hl, hu⟩
      obtain ⟨t, ht, h2⟩ := hD b.1 b.2 (max l 0) (min u η) (le_max_right _ _)
        (max_lt (lt_min (hl.trans hu) (hl.trans hx.2)) (lt_min (hx.1.trans hu) hη))
        (min_le_right _ _)
      exact ⟨t, Or.inr ⟨⟨(le_max_right _ _).trans_lt ht.1, ht.2.trans_le (min_le_right _ _)⟩, h2⟩,
        (le_max_left _ _).trans_lt ht.1, ht.2.trans_le (min_le_left _ _)⟩
    intro x
    by_cases hx : x ∈ Set.Icc 0 η
    · rw [← closure_Ioo hη.ne] at hx
      exact closure_minimal h1 isClosed_closure hx
    · exact subset_closure (Or.inl hx)
  have h1 : Dense (⋂ b, V b) := dense_iInter_of_isOpen hVo hVd
  have h2 : IsGδ (⋂ b, V b) := IsGδ.iInter_of_isOpen hVo
  have h3 : Dense ((⋂ b, V b) ∩ {t | Irrational t}) :=
    h1.inter_of_Gδ h2 IsGδ.setOf_irrational dense_irrational
  obtain ⟨t, ht, htV, hti⟩ := (dense_iff_inter_open.1 h3) (Set.Ioo 0 η) isOpen_Ioo
    ⟨η / 2, by constructor <;> linarith⟩
  have h4 : ∀ b n, ∃ N ≥ n, P b t N := by
    intro b n
    rcases Set.mem_iInter.1 htV (b, n) with h | h
    · exact (h ⟨ht.1.le, ht.2.le⟩).elim
    · exact h.2
  exact ⟨t, ht, hti, frequently_atTop.2 (h4 true), frequently_atTop.2 (h4 false)⟩

end MathlibExt.MurakamiYokota
