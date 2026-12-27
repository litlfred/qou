/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import Rado.ChartDisc
import Rado.CircleSegments

/-!
# The segments of a family of chart circles

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, step S8 (surface segments).

Take finitely many chart discs whose boundary circles meet pairwise in finitely many points. On
each circle mark the turns where it meets another circle, plus three more, and the midpoints of
the gaps between them. Cutting each circle at its marks gives a finite family of segments: each is
an arc, two segments meet only at ends, and no two segments join the same two points.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

/-- The point at turn `u` of circle `i`. -/
noncomputable def pt (i : ι) (u : ℝ) : X := (d i).φ.symm (turn (d i).c (d i).ρ u)

theorem turn_mem_target (i : ι) (u : ℝ) : turn (d i).c (d i).ρ u ∈ (d i).φ.target :=
  (d i).sphere_subset_target (turn_mem_sphere _ (d i).ρ_pos.le u)

theorem pt_mem_γ (i : ι) (u : ℝ) : pt d i u ∈ (d i).γ :=
  ⟨_, turn_mem_sphere _ (d i).ρ_pos.le u, rfl⟩

theorem continuous_pt (i : ι) : Continuous (pt d i) := by
  refine continuous_iff_continuousAt.2 fun u => ?_
  exact ((d i).φ.continuousAt_symm (turn_mem_target d i u)).comp
    (continuous_turn _ _).continuousAt

theorem pt_eq_iff (i : ι) {u v : ℝ} : pt d i u = pt d i v ↔ ∃ m : ℤ, u = v + m := by
  rw [← turn_eq_iff (d i).ρ_pos.ne']
  exact (d i).φ.symm.injOn.eq_iff (turn_mem_target d i u) (turn_mem_target d i v)

theorem exists_pt (i : ι) {x : X} (hx : x ∈ (d i).γ) : ∃ u ∈ Ico (0 : ℝ) 1, pt d i u = x := by
  obtain ⟨z, hz, rfl⟩ := hx
  obtain ⟨u, hu, rfl⟩ := exists_turn (d i).c (d i).ρ 0 hz
  exact ⟨u, by simpa using hu, rfl⟩

/-- A good family of chart discs: the circles meet pairwise in finitely many points, and each
closed disc meets only finitely many circles. A finite family with pairwise finite circle
intersections is good (`Good.of_finite`). -/
structure Good : Prop where
  fin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite
  loc : ∀ i, {j | ((d j).γ ∩ (d i).E).Nonempty}.Finite

theorem Good.of_finite [Finite ι] (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) : Good d :=
  ⟨hfin, fun _ => Set.toFinite _⟩

/-- The turns of circle `i` that lie on another circle. -/
def cross (i : ι) : Set ℝ := {u | u ∈ Ico (0 : ℝ) 1 ∧ ∃ j, j ≠ i ∧ pt d i u ∈ (d j).γ}

theorem cross_finite (hfin : Good d) (i : ι) :
    (cross d i).Finite := by
  have hF : ((d i).γ ∩ ⋃ j ∈ {j | j ≠ i ∧ ((d j).γ ∩ (d i).E).Nonempty}, (d j).γ).Finite := by
    rw [inter_iUnion₂]
    exact Set.Finite.biUnion ((hfin.loc i).subset fun j hj => hj.2) fun j hj =>
      hfin.fin i j (Ne.symm hj.1)
  refine Set.Finite.of_finite_image (f := pt d i) (hF.subset ?_) ?_
  · rintro _ ⟨u, ⟨-, j, hj, hu⟩, rfl⟩
    exact ⟨pt_mem_γ d i u, mem_biUnion ⟨hj, pt d i u, hu, (d i).γ_subset_E (pt_mem_γ d i u)⟩ hu⟩
  · intro u hu v hv h
    obtain ⟨m, hm⟩ := (pt_eq_iff d i).1 h
    have : (m : ℝ) < 1 := by linarith [hu.1.1, hu.1.2, hv.1.1, hv.1.2]
    have : (-1 : ℝ) < m := by linarith [hu.1.1, hu.1.2, hv.1.1, hv.1.2]
    have hm0 : m = 0 := by
      have a : -1 < m := by exact_mod_cast this
      have b : m < 1 := by exact_mod_cast ‹(m : ℝ) < 1›
      omega
    simpa [hm0] using hm

/-- The marked turns of circle `i`: its crossings and three more. -/
def marks (i : ι) : Set ℝ := cross d i ∪ {0, 1 / 3, 2 / 3}

theorem marks_finite (hfin : Good d) (i : ι) :
    (marks d i).Finite :=
  (cross_finite d hfin i).union (Set.toFinite _)

section Data

variable (hfin : Good d)
include hfin

theorem exists_T (i : ι) :
    ∃ (T : ℕ → ℝ) (n : ℕ), 6 ≤ n ∧ n % 2 = 0 ∧ (∀ k < n, T k < T (k + 1)) ∧
      T n = T 0 + 1 ∧ ∀ u ∈ marks d i, ∃ a ≤ n, a % 2 = 0 ∧ T a = u := by
  classical
  have hf := marks_finite d hfin i
  obtain ⟨T, n, h6, h2, hT, hn, hM⟩ := exists_marks hf.toFinset (by
    intro u hu
    rw [Set.Finite.mem_toFinset] at hu
    rcases hu with ⟨hu, -⟩ | hu
    · exact hu
    · simp only [mem_insert_iff, mem_singleton_iff] at hu
      rcases hu with rfl | rfl | rfl <;> norm_num) (by
    have : ({0, 1 / 3, 2 / 3} : Finset ℝ) ⊆ hf.toFinset := by
      intro u hu
      rw [Set.Finite.mem_toFinset]
      simp only [Finset.mem_insert, Finset.mem_singleton] at hu
      right
      rcases hu with rfl | rfl | rfl <;> simp
    have h3 : ({0, 1 / 3, 2 / 3} : Finset ℝ).card = 3 := by
      rw [Finset.card_insert_of_notMem (by norm_num), Finset.card_pair (by norm_num)]
    exact h3 ▸ Finset.card_le_card this)
  exact ⟨T, n, h6, h2, hT, hn, fun u hu => hM u (by simpa using hu)⟩

/-- The marks of circle `i`. -/
noncomputable def T (i : ι) : ℕ → ℝ := (exists_T d hfin i).choose

/-- The number of segments of circle `i`. -/
noncomputable def n (i : ι) : ℕ := (exists_T d hfin i).choose_spec.choose

theorem six_le (i : ι) : 6 ≤ n d hfin i := (exists_T d hfin i).choose_spec.choose_spec.1

theorem n_even (i : ι) : n d hfin i % 2 = 0 := (exists_T d hfin i).choose_spec.choose_spec.2.1

theorem T_lt (i : ι) : ∀ k < n d hfin i, T d hfin i k < T d hfin i (k + 1) :=
  (exists_T d hfin i).choose_spec.choose_spec.2.2.1

theorem T_n (i : ι) : T d hfin i (n d hfin i) = T d hfin i 0 + 1 :=
  (exists_T d hfin i).choose_spec.choose_spec.2.2.2.1

theorem T_marks (i : ι) : ∀ u ∈ marks d i, ∃ a ≤ n d hfin i, a % 2 = 0 ∧ T d hfin i a = u :=
  (exists_T d hfin i).choose_spec.choose_spec.2.2.2.2

/-- A turn of circle `i` lying on another circle is congruent to an even mark. -/
theorem congr_of_cross (i : ι) {v : ℝ} {j : ι} (hj : j ≠ i) (hv : pt d i v ∈ (d j).γ) :
    ∃ a ≤ n d hfin i, a % 2 = 0 ∧ ∃ m : ℤ, v = T d hfin i a + m := by
  obtain ⟨u, hu, he⟩ := exists_pt d i (pt_mem_γ d i v)
  obtain ⟨a, ha, ha2, hTa⟩ := T_marks d hfin i u (Or.inl ⟨hu, j, hj, he ▸ hv⟩)
  obtain ⟨m, hm⟩ := (pt_eq_iff d i).1 he.symm
  exact ⟨a, ha, ha2, m, hTa ▸ hm⟩

/-- A segment: a circle and an index. -/
abbrev S := Σ i : ι, Fin (n d hfin i)

/-- The parametrisation of a segment. -/
noncomputable def π (σ : S d hfin) (s : ℝ) : X := pt d σ.1 (ang (T d hfin σ.1) σ.2 s)

theorem π_zero (σ : S d hfin) : π d hfin σ 0 = pt d σ.1 (T d hfin σ.1 σ.2) := by
  simp [π, ang_zero]

theorem π_one (σ : S d hfin) : π d hfin σ 1 = pt d σ.1 (T d hfin σ.1 (σ.2 + 1)) := by
  simp [π, ang_one]

theorem cont (σ : S d hfin) : ContinuousOn (π d hfin σ) (Icc 0 1) :=
  ((continuous_pt d σ.1).comp (continuous_ang _)).continuousOn

theorem injOn (σ : S d hfin) : InjOn (π d hfin σ) (Icc 0 1) := by
  intro s hs s' hs' h
  have h' := (d σ.1).φ.symm.injOn (turn_mem_target d _ _) (turn_mem_target d _ _) h
  exact seg_injOn (T_lt d hfin σ.1) (T_n d hfin σ.1) (d σ.1).ρ_pos (by linarith [six_le d hfin σ.1])
    σ.2.isLt hs hs' h'

/-- A point of a segment of circle `i` that lies on another circle is an end. -/
theorem ends_of_cross (σ : S d hfin) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) {j : ι} (hj : j ≠ σ.1)
    (h : π d hfin σ s ∈ (d j).γ) : s = 0 ∨ s = 1 := by
  obtain ⟨a, ha, -, m, hm⟩ := congr_of_cross d hfin σ.1 hj h
  exact ends_of_congr (T_lt d hfin σ.1) (T_n d hfin σ.1) σ.2.isLt hs ha hm

theorem π_mem_γ (σ : S d hfin) (s : ℝ) : π d hfin σ s ∈ (d σ.1).γ := pt_mem_γ d _ _

theorem meet (σ σ' : S d hfin) (s s' : ℝ) (hs : s ∈ Icc (0 : ℝ) 1) (hs' : s' ∈ Icc (0 : ℝ) 1)
    (h : π d hfin σ s = π d hfin σ' s') :
    (σ = σ' ∧ s = s') ∨ ((s = 0 ∨ s = 1) ∧ (s' = 0 ∨ s' = 1)) := by
  obtain ⟨i, k⟩ := σ
  obtain ⟨j, k'⟩ := σ'
  by_cases hij : i = j
  · subst hij
    have h' := (d i).φ.symm.injOn (turn_mem_target d _ _) (turn_mem_target d _ _) h
    rcases seg_meet (T_lt d hfin i) (T_n d hfin i) (d i).ρ_pos k.isLt k'.isLt hs hs' h' with
      ⟨hk, rfl⟩ | h2
    · exact Or.inl ⟨by rw [Fin.ext hk], rfl⟩
    · exact Or.inr h2
  · have h1 : π d hfin ⟨i, k⟩ s ∈ (d j).γ := by rw [h]; exact π_mem_γ d hfin ⟨j, k'⟩ s'
    have h2 : π d hfin ⟨j, k'⟩ s' ∈ (d i).γ := by rw [← h]; exact π_mem_γ d hfin ⟨i, k⟩ s
    exact Or.inr ⟨ends_of_cross d hfin ⟨i, k⟩ hs (Ne.symm hij) h1,
      ends_of_cross d hfin ⟨j, k'⟩ hs' hij h2⟩

/-- Two marks of one circle give the same point only when they are equal or the two ends. -/
theorem idx_of_pt_eq (i : ι) {a b : ℕ} (ha : a ≤ n d hfin i) (hb : b ≤ n d hfin i)
    (h : pt d i (T d hfin i a) = pt d i (T d hfin i b)) :
    a = b ∨ (a = 0 ∧ b = n d hfin i) ∨ (a = n d hfin i ∧ b = 0) := by
  have hT := T_lt d hfin i
  have hn := T_n d hfin i
  obtain ⟨m, hm⟩ := (pt_eq_iff d i).1 h
  have r : ∀ c ≤ n d hfin i, T d hfin i 0 ≤ T d hfin i c ∧ T d hfin i c ≤ T d hfin i 0 + 1 :=
    fun c hc => ⟨le_of_mono hT (Nat.zero_le c) hc, hn ▸ le_of_mono hT hc le_rfl⟩
  obtain ⟨c, hc, hc', he⟩ := eq_T_of_congr hT hn (r a ha) hb hm
  have e1 := eq_of_T_eq hT ha hc he
  obtain ⟨c', hc2, hc2', he'⟩ := eq_T_of_congr hT hn (r b hb) ha (m := -m) (by push_cast; linarith)
  have e2 := eq_of_T_eq hT hb hc2 he'
  omega

/-- A mark with odd index lies on no other circle. -/
theorem odd_not_cross (i : ι) {a : ℕ} (ha : a ≤ n d hfin i) (ha2 : a % 2 = 1) {j : ι}
    (hj : j ≠ i) : pt d i (T d hfin i a) ∉ (d j).γ := by
  intro h
  obtain ⟨b, hb, hb2, m, hm⟩ := congr_of_cross d hfin i hj h
  exact odd_not_congr (T_lt d hfin i) (T_n d hfin i) (n_even d hfin i) ha hb ha2 hb2 m hm

theorem nomulti (σ σ' : S d hfin)
    (h : ({π d hfin σ 0, π d hfin σ 1} : Set X) = {π d hfin σ' 0, π d hfin σ' 1}) : σ = σ' := by
  obtain ⟨i, k⟩ := σ
  obtain ⟨j, k'⟩ := σ'
  have hk := k.isLt
  have hk' := k'.isLt
  simp only [π_zero, π_one] at h
  by_cases hij : i = j
  · subst hij
    have h6 := six_le d hfin i
    rcases Set.pair_eq_pair_iff.1 h with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · have e1 := idx_of_pt_eq d hfin i hk.le hk'.le h1
      have e2 := idx_of_pt_eq d hfin i (by omega) (by omega) h2
      have : (k : ℕ) = k' := by omega
      rw [Fin.ext this]
    · have e1 := idx_of_pt_eq d hfin i hk.le (by omega) h1
      have e2 := idx_of_pt_eq d hfin i (by omega) hk'.le h2
      omega
  · exfalso
    -- one end of the first segment has odd index, and it lies on the second circle
    have hmem : ∀ x ∈ ({pt d j (T d hfin j k'), pt d j (T d hfin j (k' + 1))} : Set X),
        x ∈ (d j).γ := by
      rintro x (rfl | rfl) <;> exact pt_mem_γ d _ _
    rcases Nat.mod_two_eq_zero_or_one k with h0 | h0
    · refine odd_not_cross d hfin i (a := k + 1) (by omega) (by omega) (Ne.symm hij) (hmem _ ?_)
      rw [← h]; simp
    · refine odd_not_cross d hfin i (a := k) hk.le h0 (Ne.symm hij) (hmem _ ?_)
      rw [← h]; simp

/-- The segments of circle `i` cover it. -/
theorem γ_eq (i : ι) : (d i).γ = ⋃ k : Fin (n d hfin i), π d hfin ⟨i, k⟩ '' Icc 0 1 := by
  apply Subset.antisymm
  · rintro _ ⟨z, hz, rfl⟩
    obtain ⟨k, hk, s, hs, hks⟩ := exists_seg (T_lt d hfin i) (T_n d hfin i) (d i).ρ_pos
      (by linarith [six_le d hfin i]) hz
    exact mem_iUnion.2 ⟨⟨k, hk⟩, s, hs, by simp [π, pt, hks]⟩
  · simp only [iUnion_subset_iff]
    rintro k _ ⟨s, -, rfl⟩
    exact π_mem_γ d hfin ⟨i, k⟩ s

end Data

end Segs

end MathlibExt.Rado
