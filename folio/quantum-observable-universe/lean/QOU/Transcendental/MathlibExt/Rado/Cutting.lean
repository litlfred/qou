/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Crosscut

/-!
# Cutting a Jordan domain along finitely many arcs

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, step S2c.

Start from the inside of a Jordan curve `J` and cut it along arcs one at a time. Each new arc
runs, apart from its two ends, through the part not yet cut away, and its ends lie on `J` or on
earlier arcs. Then at every stage the uncut part is the disjoint union of the insides of finitely
many Jordan curves, each made of pieces of `J` and of the arcs.

`cut_step` is one cut: the open part of the new arc is connected, so it lies in the inside of
one curve `C₀` of the family; its ends lie on `C₀`; and `crosscut_theorem_general` splits that
inside in two.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set Schoenflies

/-- A connected set inside a union of pairwise disjoint open sets lies in one of them. -/
theorem subset_of_pairwiseDisjoint_open {α ι : Type*} [TopologicalSpace α]
    {S : Set α} (hS : IsPreconnected S) {𝒰 : Set ι} {U : ι → Set α} (hU : ∀ i ∈ 𝒰, IsOpen (U i))
    (hdisj : 𝒰.PairwiseDisjoint U) (hsub : S ⊆ ⋃ i ∈ 𝒰, U i) {x : α} (hx : x ∈ S) :
    ∃ i ∈ 𝒰, S ⊆ U i := by
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hsub hx)
  refine ⟨i, hi, ?_⟩
  have hopen : IsOpen (⋃ j ∈ 𝒰 \ {i}, U j) :=
    isOpen_biUnion fun j hj => hU j hj.1
  rcases (isPreconnected_iff_subset_of_disjoint.1 hS) (U i) _ (hU i hi) hopen
      (fun y hy => by
        obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.1 (hsub hy)
        by_cases hji : j = i
        · exact Or.inl (hji ▸ hyj)
        · exact Or.inr (mem_biUnion ⟨hj, hji⟩ hyj))
      (by
        refine eq_empty_of_forall_notMem fun y ⟨_, hyi, hy⟩ => ?_
        obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.1 hy
        exact disjoint_left.1 (hdisj hi hj.1 (Ne.symm hj.2)) hyi hyj) with h | h
  · exact h
  · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (h hx)
    exact absurd hxj (disjoint_left.1 (hdisj hi hj.1 (Ne.symm hj.2)) hxi)

/-- **One cut.** A finite family of Jordan curves whose insides partition `inside J \ U`, cut
along an arc whose open part avoids `U` and lies inside `J` and whose ends lie on `J ∪ U`, gives
a finite family whose insides partition `inside J \ (U ∪ P)`. -/
theorem cut_step {J U P : Set Plane} {p q : Plane} {𝒞 : Set (Set Plane)} (h𝒞 : 𝒞.Finite)
    (hjc : ∀ C ∈ 𝒞, IsJordanCurve C ∧ C ⊆ J ∪ U) (hdisj : 𝒞.PairwiseDisjoint inside)
    (hcov : ⋃ C ∈ 𝒞, inside C = inside J \ U) (hP : IsArcBetween P p q)
    (hPin : P \ {p, q} ⊆ inside J \ U) (hp : p ∈ J ∪ U) (hq : q ∈ J ∪ U) :
    ∃ 𝒞' : Set (Set Plane), 𝒞'.Finite ∧ (∀ C ∈ 𝒞', IsJordanCurve C ∧ C ⊆ J ∪ (U ∪ P)) ∧
      𝒞'.PairwiseDisjoint inside ∧ ⋃ C ∈ 𝒞', inside C = inside J \ (U ∪ P) := by
  -- the open arc lies in one inside
  have hopen : ∀ C ∈ 𝒞, IsOpen (inside C) := fun C hC =>
    (jordan_curve_theorem (hjc C hC).1).isOpen_inside
  obtain ⟨C₀, hC₀, hIC₀⟩ := subset_of_pairwiseDisjoint_open hP.isPreconnected_diff hopen hdisj
    (hcov ▸ hPin) hP.nonempty_diff.some_mem
  have hsep₀ := jordan_curve_theorem (hjc C₀ hC₀).1
  have hcl : closure (inside C₀) = inside C₀ ∪ C₀ := (IsRegionOf.inside C₀).closure_eq hsep₀
  have hin₀ : inside C₀ ⊆ inside J \ U := fun z hz => hcov.subset (mem_biUnion hC₀ hz)
  have hJU : ∀ z ∈ J ∪ U, z ∉ inside C₀ := by
    rintro z (hz | hz) hzin
    · exact inside_subset_compl (hin₀ hzin).1 hz
    · exact (hin₀ hzin).2 hz
  have hend : ∀ z ∈ J ∪ U, z ∈ closure (P \ {p, q}) → z ∈ C₀ := by
    intro z hz hzc
    rcases (hcl ▸ closure_mono hIC₀ hzc : z ∈ inside C₀ ∪ C₀) with h | h
    · exact absurd h (hJU z hz)
    · exact h
  have hpC := hend p hp hP.left_mem_closure_diff
  have hqC := hend q hq hP.right_mem_closure_diff
  obtain ⟨A₁, A₂, hcut⟩ := exists_isCutPair (hjc C₀ hC₀).1 hpC hqC hP.ne
  obtain ⟨hpart, hdis12, -, -⟩ := crosscut_theorem_general hP hIC₀ hcut
  have hmeet : ∀ A, A ⊆ C₀ → ∀ z ∈ A, z ∈ P → z = p ∨ z = q := by
    intro A hA z hzA hzP
    by_contra h
    push_neg at h
    exact inside_subset_compl (hIC₀ ⟨hzP, by simp [h.1, h.2]⟩) (hA hzA)
  have hJ₁ : IsJordanCurve (A₁ ∪ P) := isJordanCurve_union hcut.fst hP (hmeet _ hcut.fst_subset)
  have hJ₂ : IsJordanCurve (A₂ ∪ P) := isJordanCurve_union hcut.snd hP (hmeet _ hcut.snd_subset)
  have hsub₁ : inside (A₁ ∪ P) ⊆ inside C₀ := fun z hz =>
    (hpart.symm.subset (Or.inl hz)).1
  have hsub₂ : inside (A₂ ∪ P) ⊆ inside C₀ := fun z hz =>
    (hpart.symm.subset (Or.inr hz)).1
  set 𝒞' : Set (Set Plane) := insert (A₁ ∪ P) (insert (A₂ ∪ P) (𝒞 \ {C₀}))
  -- old insides other than `C₀` miss `P`
  have hold : ∀ C ∈ 𝒞 \ {C₀}, Disjoint (inside C) (inside C₀) := fun C hC =>
    hdisj hC.1 hC₀ hC.2
  refine ⟨𝒞', ((h𝒞.diff).insert _).insert _, ?_, ?_, ?_⟩
  · have hC₀JU := (hjc C₀ hC₀).2
    have hPsub : P ⊆ J ∪ (U ∪ P) := fun z hz => Or.inr (Or.inr hz)
    have hA : ∀ A, A ⊆ C₀ → A ∪ P ⊆ J ∪ (U ∪ P) := fun A hA => union_subset
      (fun z hz => (hC₀JU (hA hz)).elim Or.inl fun h => Or.inr (Or.inl h)) hPsub
    rintro C (rfl | rfl | ⟨hC, -⟩)
    · exact ⟨hJ₁, hA _ hcut.fst_subset⟩
    · exact ⟨hJ₂, hA _ hcut.snd_subset⟩
    · exact ⟨(hjc C hC).1, fun z hz =>
        ((hjc C hC).2 hz).elim Or.inl fun h => Or.inr (Or.inl h)⟩
  · have key : ∀ C ∈ 𝒞 \ {C₀}, ∀ D, inside D ⊆ inside C₀ → Disjoint (inside C) (inside D) :=
      fun C hC D hD => (hold C hC).mono_right hD
    rintro X hX Y hY hXY
    rcases hX with rfl | rfl | hX <;> rcases hY with rfl | rfl | hY
    · exact absurd rfl hXY
    · exact hdis12
    · exact (key Y hY _ hsub₁).symm
    · exact hdis12.symm
    · exact absurd rfl hXY
    · exact (key Y hY _ hsub₂).symm
    · exact key X hX _ hsub₁
    · exact key X hX _ hsub₂
    · exact hdisj hX.1 hY.1 hXY
  · ext z
    simp only [𝒞', mem_iUnion, mem_insert_iff, exists_prop, mem_diff, mem_singleton_iff,
      mem_union, not_or]
    constructor
    · rintro ⟨C, hC, hzC⟩
      rcases hC with rfl | rfl | ⟨hC, hCne⟩
      · have := hpart.symm.subset (Or.inl hzC)
        exact ⟨(hin₀ this.1).1, (hin₀ this.1).2, this.2⟩
      · have := hpart.symm.subset (Or.inr hzC)
        exact ⟨(hin₀ this.1).1, (hin₀ this.1).2, this.2⟩
      · have hz : z ∈ inside J \ U := hcov.subset (mem_biUnion hC hzC)
        refine ⟨hz.1, hz.2, fun hzP => ?_⟩
        by_cases hzpq : z ∈ ({p, q} : Set Plane)
        · rcases hzpq with rfl | rfl
          · exact (hp.elim (fun h => inside_subset_compl hz.1 h) hz.2)
          · exact (hq.elim (fun h => inside_subset_compl hz.1 h) hz.2)
        · exact disjoint_left.1 (hold C ⟨hC, hCne⟩) hzC (hIC₀ ⟨hzP, hzpq⟩)
    · rintro ⟨hzJ, hzU, hzP⟩
      obtain ⟨C, hC, hzC⟩ := mem_iUnion₂.1 (hcov.symm.subset (⟨hzJ, hzU⟩ : z ∈ inside J \ U))
      by_cases hCC : C = C₀
      · subst hCC
        rcases hpart.subset (⟨hzC, hzP⟩ : z ∈ inside C \ P) with h | h
        · exact ⟨_, Or.inl rfl, h⟩
        · exact ⟨_, Or.inr (Or.inl rfl), h⟩
      · exact ⟨C, Or.inr (Or.inr ⟨hC, hCC⟩), hzC⟩

/-- The union of the arcs of a list. -/
def arcsUnion (L : List (Set Plane × Plane × Plane)) : Set Plane := {z | ∃ a ∈ L, z ∈ a.1}

@[simp] theorem arcsUnion_nil : arcsUnion [] = ∅ := by simp [arcsUnion]

theorem arcsUnion_cons (a : Set Plane × Plane × Plane) (L : List (Set Plane × Plane × Plane)) :
    arcsUnion (a :: L) = arcsUnion L ∪ a.1 := by
  ext z; simp [arcsUnion, or_comm]

/-- A list of cuts of the inside of `J`, the head being the last cut: each arc runs, apart from its
ends, through the part not cut by the arcs after it in the list, and its ends lie on `J` or on
those arcs. -/
def ValidCuts (J : Set Plane) : List (Set Plane × Plane × Plane) → Prop
  | [] => True
  | a :: L => ValidCuts J L ∧ IsArcBetween a.1 a.2.1 a.2.2 ∧
      a.1 \ {a.2.1, a.2.2} ⊆ inside J \ arcsUnion L ∧
      a.2.1 ∈ J ∪ arcsUnion L ∧ a.2.2 ∈ J ∪ arcsUnion L

/-- **Cutting along finitely many arcs.** After valid cuts, the uncut part of the inside of a
Jordan curve `J` is the disjoint union of the insides of finitely many Jordan curves, each made of
pieces of `J` and of the arcs. -/
theorem cut_arcs {J : Set Plane} (hJ : IsJordanCurve J) :
    ∀ L : List (Set Plane × Plane × Plane), ValidCuts J L →
      ∃ 𝒞 : Set (Set Plane), 𝒞.Finite ∧ (∀ C ∈ 𝒞, IsJordanCurve C ∧ C ⊆ J ∪ arcsUnion L) ∧
        𝒞.PairwiseDisjoint inside ∧ ⋃ C ∈ 𝒞, inside C = inside J \ arcsUnion L
  | [], _ => ⟨{J}, finite_singleton J, by simp [hJ], pairwiseDisjoint_singleton _ _, by simp⟩
  | a :: L, ⟨hL, hP, hPin, hp, hq⟩ => by
    obtain ⟨𝒞, h𝒞, hjc, hdisj, hcov⟩ := cut_arcs hJ L hL
    rw [arcsUnion_cons]
    exact cut_step h𝒞 hjc hdisj hcov hP hPin hp hq

end MathlibExt.Rado
