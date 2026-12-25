import BraidKnotOctonion.SchurWeylTrace
import BraidKnotOctonion.TwoRowSYTBallot
import HeckeTemperleyLieb.SpechtClassification
import HeckeTemperleyLieb.SpechtFinrankWired
import HeckeTemperleyLieb.SytMathlibBridge
import QOU.Core.HopfTraceFormula
import QOU.MassTheory.NeutralWordOddCycles
import QOU.MassTheory.ClassicalReading3MergeBound

/-!
# Young's rule for two-row characters of the symmetric group

For `σ ∈ S_n` let `a_k` be the number of `k`-subsets of `{1, …, n}` that `σ` maps to themselves.
The character of the Specht module of the partition `(m, k)`, `1 ≤ k ≤ m`, `m + k = n`, is
`χ_{(m,k)}(σ) = a_k − a_{k−1}`.

A tabloid of shape `(m, k)` is a `k`-subset, its second row (`row1`). The face map sends a
`k`-subset to the sum of its `(k−1)`-subsets.

1. Polytabloids have no faces (`face_polytabloid`): exchanging the two labels of a column that a
   given `(k−1)`-subset misses pairs off the terms with opposite signs.
2. The face map is onto (`face_surjective`): a function on `(k−1)`-subsets whose sum over the faces
   of every `k`-subset is `0` vanishes (`eq_zero_of_faces`), by induction on the size of the
   intersection with a fixed subset.
3. The dimensions `C(n,k) − C(n,k−1)` agree, so the Specht module is the kernel of the face map
   (`specht_eq_ker`), and the trace on the kernel is the difference of two traces of permutations.

An invariant subset is a union of cycles, so `a_k` counts the sets of cycles whose lengths add to
`k` (`fixedSubsets_eq`, `spechtRep_trace_eq_subsetSums`, `spechtRep_trace_eq_ak`).

Consequences: if all two-row characters are non-negative at a permutation with `c` cycles then
`n + 1 ≤ 2^c` (`succ_le_two_pow_of_character_nonneg`), and on six strands a self-neutral word with
that property is a pure braid (`perm_eq_one_of_character_nonneg`).

Refs: [sagan2001] Thm 2.11.2; [james1984representation].
-/

set_option autoImplicit false

namespace QOU.BraidKnot.TwoRowYoungRule

open Finset Equiv Module
open QOU.BraidKnot.Specht QOU.BraidKnot.SpechtClassification
open QOU.SchurWeyl (twoRow mem_twoRow card_twoRow)

/-! ### Subsets and their faces -/

section Subsets

variable {N : ℕ}

/-- Double counting of pairs `t ∪ {x} = X`. -/
theorem sum_erase_eq (j : ℕ) (w : Finset (Fin N) → ℚ) (P : Finset (Fin N) → Prop)
    [DecidablePred P] :
    ∑ X ∈ powersetCard (j + 1) univ with P X, ∑ x ∈ X, w (X.erase x) =
      ∑ t ∈ powersetCard j univ, (#{x ∈ tᶜ | P (insert x t)} : ℚ) * w t := by
  have e : ∀ t : Finset (Fin N), (#{x ∈ tᶜ | P (insert x t)} : ℚ) * w t =
      ∑ x ∈ tᶜ with P (insert x t), w t := fun t => by rw [sum_const, nsmul_eq_mul]
  rw [sum_congr rfl fun t _ => e t, sum_sigma', sum_sigma']
  refine sum_nbij' (fun p => ⟨p.1.erase p.2, p.2⟩) (fun p => ⟨insert p.2 p.1, p.2⟩) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨X, x⟩ h
    simp only [mem_sigma, mem_filter, mem_powersetCard, subset_univ, true_and, mem_compl] at h ⊢
    exact ⟨by rw [card_erase_of_mem h.2, h.1.1]; rfl, notMem_erase _ _, by
      rw [insert_erase h.2]; exact h.1.2⟩
  · rintro ⟨t, x⟩ h
    simp only [mem_sigma, mem_filter, mem_powersetCard, subset_univ, true_and, mem_compl] at h ⊢
    exact ⟨⟨by rw [card_insert_of_notMem h.2.1, h.1], h.2.2⟩, mem_insert_self _ _⟩
  · rintro ⟨X, x⟩ h
    simp only [mem_sigma] at h
    simp only [insert_erase h.2]
  · rintro ⟨t, x⟩ h
    simp only [mem_sigma, mem_filter, mem_compl] at h
    simp only [erase_insert h.2.1]
  · rintro ⟨X, x⟩ _
    rfl

/-- **The faces of the `(j+1)`-subsets see every function on `j`-subsets**, when `2j < N`: if a sum
of `w` over the `j`-subsets of every `(j+1)`-subset is `0`, then `w = 0` on `j`-subsets. -/
theorem eq_zero_of_faces {j : ℕ} (hj : 2 * j < N) (w : Finset (Fin N) → ℚ)
    (hw : ∀ X : Finset (Fin N), #X = j + 1 → ∑ x ∈ X, w (X.erase x) = 0) (s : Finset (Fin N))
    (hs : #s = j) : w s = 0 := by
  have hA : ∀ i, i ≤ j → ∑ t ∈ powersetCard j univ with #(t ∩ s) = i, w t = 0 := by
    have key : ∀ i, ∑ t ∈ powersetCard j univ,
        (#{x ∈ tᶜ | #(insert x t ∩ s) = i} : ℚ) * w t = 0 := fun i => by
      rw [← sum_erase_eq j w fun X => #(X ∩ s) = i]
      exact sum_eq_zero fun X hX => hw X (mem_powersetCard.1 (mem_filter.1 hX).1).2
    have hcount : ∀ i, ∀ t ∈ powersetCard j (univ : Finset (Fin N)),
        #{x ∈ tᶜ | #(insert x t ∩ s) = i} =
          (if #(t ∩ s) = i then N - 2 * j + i else 0) +
            (if #(t ∩ s) + 1 = i then j - #(t ∩ s) else 0) := by
      intro i t ht
      have ht := (mem_powersetCard.1 ht).2
      have hu : #(t ∪ s) = 2 * j - #(t ∩ s) := by
        have := card_union_add_card_inter t s; omega
      have hle : #(t ∩ s) ≤ j := ht ▸ card_le_card inter_subset_left
      have h1 : ∀ x ∈ tᶜ, #(insert x t ∩ s) = if x ∈ s then #(t ∩ s) + 1 else #(t ∩ s) := by
        intro x hx
        by_cases hxs : x ∈ s
        · rw [insert_inter_of_mem hxs, if_pos hxs, card_insert_of_notMem]
          exact fun h => mem_compl.1 hx (mem_inter.1 h).1
        · rw [insert_inter_of_notMem hxs, if_neg hxs]
      rw [filter_congr fun x hx => by rw [h1 x hx]]
      rw [← card_filter_add_card_filter_not
        (s := {x ∈ tᶜ | (if x ∈ s then #(t ∩ s) + 1 else #(t ∩ s)) = i})
        (p := fun x => x ∉ s), filter_filter, filter_filter]
      congr 1
      · split_ifs with h
        · rw [show ({x ∈ tᶜ | (if x ∈ s then #(t ∩ s) + 1 else #(t ∩ s)) = i ∧ x ∉ s}) = (t ∪ s)ᶜ by
            ext x; simp only [mem_filter, mem_compl, mem_union]
            by_cases hx : x ∈ s <;> simp [hx, h], card_compl, Fintype.card_fin, hu]
          omega
        · rw [card_eq_zero, filter_eq_empty_iff]
          rintro x _ ⟨h1, h2⟩
          rw [if_neg h2] at h1; exact h h1
      · split_ifs with h
        · rw [show ({x ∈ tᶜ | (if x ∈ s then #(t ∩ s) + 1 else #(t ∩ s)) = i ∧ ¬ x ∉ s}) = s \ t by
            ext x; simp only [mem_filter, mem_compl, mem_sdiff]
            by_cases hx : x ∈ s <;> simp [hx, h]]
          have := card_sdiff_add_card_inter s t
          rw [inter_comm] at this; omega
        · rw [card_eq_zero, filter_eq_empty_iff]
          rintro x _ ⟨h1, h2⟩
          rw [if_pos (not_not.1 h2)] at h1; exact h h1
    have step : ∀ i, ((N - 2 * j + i : ℕ) : ℚ) * ∑ t ∈ powersetCard j univ with #(t ∩ s) = i, w t +
        ((j + 1 - i : ℕ) : ℚ) * ∑ t ∈ powersetCard j univ with #(t ∩ s) + 1 = i, w t = 0 := by
      intro i
      rw [← key i, mul_sum, mul_sum, sum_filter, sum_filter, ← sum_add_distrib]
      refine sum_congr rfl fun t ht => ?_
      rw [hcount i t ht]
      split_ifs with h1 h2 h2
      · omega
      · simp
      · rw [show j - #(t ∩ s) = j + 1 - i by omega]; simp
      · simp
    intro i
    induction i with
    | zero =>
      intro _
      have h := step 0
      rw [show ({t ∈ powersetCard j (univ : Finset (Fin N)) | #(t ∩ s) + 1 = 0}) = ∅ by
        simp, sum_empty, mul_zero, add_zero] at h
      exact (mul_eq_zero.1 h).resolve_left (by norm_cast; omega)
    | succ i ih =>
      intro hi
      have h := step (i + 1)
      simp only [add_left_inj] at h
      rw [ih (by omega), mul_zero, add_zero] at h
      exact (mul_eq_zero.1 h).resolve_left (by norm_cast <;> omega)
  have h := hA j le_rfl
  rwa [show ({t ∈ powersetCard j (univ : Finset (Fin N)) | #(t ∩ s) = j}) = {s} by
    ext t
    simp only [mem_filter, mem_powersetCard, subset_univ, true_and, mem_singleton]
    refine ⟨fun ⟨h1, h2⟩ => ?_, fun h => by rw [h, inter_self]; exact ⟨hs, hs⟩⟩
    have a := eq_of_subset_of_card_le (inter_subset_left (s₁ := t) (s₂ := s)) (by omega)
    have b := eq_of_subset_of_card_le (inter_subset_right (s₁ := t) (s₂ := s)) (by omega)
    exact a.symm.trans b, sum_singleton] at h

end Subsets
/-! ### Tabloids of a two-row shape are subsets -/

section Tabloids

variable {m j : ℕ} {h : j + 1 ≤ m}

local notation "μ" => twoRow m (j + 1) h

theorem cell_cases (t : Tableau μ) (l) :
    (rowPattern t l = 0 ∧ colPattern t l < m) ∨ (rowPattern t l = 1 ∧ colPattern t l < j + 1) :=
  (mem_twoRow h _ _).1 ((YoungDiagram.mem_cells _).1 (t l).2)

theorem row_lt_two (t : Tableau μ) (l) :
    rowPattern t l = 0 ∨ rowPattern t l = 1 := by
  have := cell_cases t l
  omega

/-- The labels in the second row. -/
def row1 : Tabloid μ → Finset (Fin (nOf μ)) :=
  Quotient.lift (fun t => univ.filter fun l => rowPattern t l = 1)
    fun s t (e : rowPattern s = _) => by
    simp only [e]

theorem mem_row1 (t : Tableau μ) (l) : l ∈ row1 (Tabloid.mk t) ↔ rowPattern t l = 1 := by
  show l ∈ univ.filter (fun l => rowPattern t l = 1) ↔ _
  simp

theorem mem_row1_smul (σ : Perm (Fin (nOf μ))) (d : Tabloid μ) (l) :
    l ∈ row1 (σ • d) ↔ σ.symm l ∈ row1 d := by
  induction d using Quotient.ind with
  | _ t => exact (mem_row1 (σ • t) l).trans (by rw [rowPattern_smul]; exact (mem_row1 t _).symm)

theorem row1_injective : Function.Injective (row1 (m := m) (j := j) (h := h)) := by
  intro d e hde
  induction d using Quotient.ind with
  | _ s =>
  induction e using Quotient.ind with
  | _ t =>
    refine Quotient.sound (funext fun l => ?_)
    have h1 : rowPattern s l = 1 ↔ rowPattern t l = 1 :=
      (mem_row1 s l).symm.trans ((by rw [show row1 (Tabloid.mk s) = row1 (Tabloid.mk t) from hde] :
        l ∈ row1 (Tabloid.mk s) ↔ l ∈ row1 (Tabloid.mk t)).trans (mem_row1 t l))
    have := row_lt_two s l
    have := row_lt_two t l
    change rowPattern s l = rowPattern t l
    omega

theorem card_row1 (d : Tabloid μ) : #(row1 d) = j + 1 := by
  induction d using Quotient.ind with
  | _ t =>
    refine Eq.trans ?_ (card_range (j + 1))
    refine card_nbij' (fun l => colPattern t l)
      (fun c => if hc : c < j + 1 then t.symm ⟨(1, c), (YoungDiagram.mem_cells _).2
        ((mem_twoRow h 1 c).2 (Or.inr ⟨rfl, hc⟩))⟩ else t.symm ⟨(1, 0), (YoungDiagram.mem_cells _).2
        ((mem_twoRow h 1 0).2 (Or.inr ⟨rfl, by omega⟩))⟩) ?_ ?_ ?_ ?_
    · intro l hl
      have hl := (mem_row1 t l).1 hl
      have := cell_cases t l
      simp only [coe_range, Set.mem_Iio]
      omega
    · intro c hc
      have hc : c < j + 1 := by simpa using hc
      simp only [dif_pos hc]
      exact (mem_row1 t _).2 (by simp [rowPattern])
    · intro l hl
      have hl := (mem_row1 t l).1 hl
      have hc : colPattern t l < j + 1 := by have := cell_cases t l; omega
      simp only [dif_pos hc]
      rw [Equiv.symm_apply_eq]
      exact Subtype.ext (Prod.ext hl.symm rfl)
    · intro c hc
      have hc : c < j + 1 := by simpa using hc
      simp only [dif_pos hc, colPattern, Equiv.apply_symm_apply]

theorem exists_row1 (X : Finset (Fin (nOf μ))) (hX : #X = j + 1) :
    ∃ d : Tabloid μ, row1 d = X := by
  have t0 : Tableau μ := (Fintype.equivFinOfCardEq (by simp)).symm
  let e := Finset.equivOfCardEq ((card_row1 (Tabloid.mk t0)).trans hX.symm)
  refine ⟨(e.extendSubtype) • Tabloid.mk t0, ?_⟩
  ext l
  rw [mem_row1_smul]
  constructor
  · intro hl
    have := Equiv.extendSubtype_mem e _ hl
    rwa [Equiv.apply_symm_apply] at this
  · intro hl
    by_contra hn
    have := Equiv.extendSubtype_not_mem e _ hn
    rw [Equiv.apply_symm_apply] at this
    exact this hl

/-! ### The Specht module is the kernel of the face map -/

/-- The `j`-subsets of the labels. -/
abbrev Sub (N j : ℕ) : Type := {s : Finset (Fin N) // #s = j}

variable (m j h) in
/-- The face map: a tabloid goes to the sum of the `j`-subsets of its second row. -/
noncomputable def face : Mtab (k := ℚ) μ →ₗ[ℚ]
    (Sub (nOf μ) j → ℚ) :=
  LinearMap.pi fun s => Finsupp.linearCombination ℚ fun d => if s.1 ⊆ row1 d then (1 : ℚ) else 0

theorem face_single (d : Tabloid μ) (c : ℚ) (s) :
    face m j h (Finsupp.single d c) s = if s.1 ⊆ row1 d then c else 0 := by
  simp [face]

/-- Polytabloids have no faces: a `j`-subset misses one of the `j + 1` full columns, and exchanging
the two labels of that column pairs off the terms with opposite signs. -/
theorem face_polytabloid (t : Tableau μ) : face m j h (polytabloid t) = 0 := by
  funext s
  obtain ⟨c, hc, hs⟩ : ∃ c ∈ range (j + 1), c ∉ s.1.image (colPattern t) := by
    by_contra hn
    push_neg at hn
    have := card_le_card (show range (j + 1) ⊆ s.1.image (colPattern t) from fun c hc => hn c hc)
    have := card_image_le (s := s.1) (f := colPattern t)
    have := s.2
    simp only [card_range] at *
    omega
  have hc : c < j + 1 := by simpa using hc
  set a := t.symm ⟨(0, c),
    (YoungDiagram.mem_cells _).2 ((mem_twoRow h 0 c).2 (Or.inl ⟨rfl, by omega⟩))⟩
    with ha
  set b := t.symm ⟨(1, c), (YoungDiagram.mem_cells _).2 ((mem_twoRow h 1 c).2 (Or.inr ⟨rfl, hc⟩))⟩
    with hb
  have ca : colPattern t a = c := by simp [colPattern, ha]
  have cb : colPattern t b = c := by simp [colPattern, hb]
  have hab : a ≠ b := by
    intro e
    have := congrArg (rowPattern t) e
    simp [rowPattern, ha, hb] at this
  have has : ∀ l ∈ s.1, swap a b l = l := fun l hl => by
    refine swap_apply_of_ne_of_ne ?_ ?_ <;> rintro rfl
    · exact hs (mem_image.2 ⟨_, hl, ca⟩)
    · exact hs (mem_image.2 ⟨_, hl, cb⟩)
  have hτ : swap a b ∈ colStab t := by
    rw [mem_colStab]
    funext l
    rw [arrow_smul_apply, symm_swap]
    by_cases h1 : l = a
    · rw [h1, swap_apply_left, ca, cb]
    by_cases h2 : l = b
    · rw [h2, swap_apply_right, ca, cb]
    rw [swap_apply_of_ne_of_ne h1 h2]
  have e : face m j h (polytabloid t) s = ∑ π : colStab t,
      (Perm.sign (π : Perm (Fin (nOf μ))) : ℚ) *
        if s.1 ⊆ row1 ((π : Perm (Fin (nOf μ))) • Tabloid.mk t) then 1 else 0 := by
    rw [polytabloid, map_sum, Finset.sum_apply]
    refine sum_congr rfl fun π _ => ?_
    rw [map_zsmul, Pi.smul_apply, zsmul_eq_mul, Mtab.of, face_single, Tabloid.smul_mk]
  have e2 : face m j h (polytabloid t) s = -face m j h (polytabloid t) s := by
    rw [e, ← sum_neg_distrib, ← Equiv.sum_comp (Equiv.mulLeft (⟨_, hτ⟩ : colStab t))]
    refine sum_congr rfl fun π _ => ?_
    have hsub : s.1 ⊆ row1 ((swap a b * (π : Perm _)) • Tabloid.mk t) ↔
        s.1 ⊆ row1 ((π : Perm (Fin (nOf μ))) • Tabloid.mk t) := by
      rw [mul_smul]
      refine forall₂_congr fun l hl => ?_
      rw [mem_row1_smul, symm_swap, has l hl]
    simp only [Equiv.coe_mulLeft, Subgroup.coe_mul, hsub, Perm.sign_mul, Perm.sign_swap hab]
    push_cast
    ring
  show face m j h (polytabloid t) s = 0
  linarith

theorem face_rep (σ : Perm (Fin (nOf μ))) (v) (s s')
    (hs : ∀ l, l ∈ s.1 ↔ σ l ∈ s'.1) :
    face m j h (Mtab.rep _ σ v) s' = face m j h v s := by
  induction v using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, Pi.add_apply, hx, hy]
  | single d c =>
    rw [Mtab.rep_single, face_single, face_single]
    congr 1
    refine propext ⟨fun H l hl => ?_, fun H l hl => ?_⟩
    · have := (mem_row1_smul _ _ _).1 (H ((hs l).1 hl))
      rwa [symm_apply_apply] at this
    · exact (mem_row1_smul _ _ _).2 (H ((hs _).2 (by rwa [apply_symm_apply])))

/-- The action on `j`-subsets. -/
def subPerm {N j : ℕ} (σ : Perm (Fin N)) : Perm (Sub N j) where
  toFun s := ⟨s.1.map σ.toEmbedding, by rw [card_map, s.2]⟩
  invFun s := ⟨s.1.map σ.symm.toEmbedding, by rw [card_map, s.2]⟩
  left_inv s := Subtype.ext (by ext; simp)
  right_inv s := Subtype.ext (by ext; simp)

theorem nOf_twoRow : nOf μ = m + (j + 1) := card_twoRow h

theorem face_surjective : Function.Surjective (face m j h) := by
  rw [← LinearMap.dualMap_injective_iff, injective_iff_map_eq_zero]
  intro φ hφ
  let w : Finset (Fin (nOf μ)) → ℚ := fun s =>
    if hs : #s = j then φ (Pi.single ⟨s, hs⟩ 1) else 0
  have hw : ∀ s, #s = j → w s = 0 := by
    refine eq_zero_of_faces (by rw [nOf_twoRow]; omega) w fun X hX => ?_
    obtain ⟨d, rfl⟩ := exists_row1 X hX
    have h0 : φ (face m j h (Finsupp.single d 1)) = 0 := LinearMap.congr_fun hφ (Finsupp.single d 1)
    rw [LinearMap.pi_apply_eq_sum_univ φ] at h0
    rw [← h0]
    simp only [face_single, smul_eq_mul, ite_mul, one_mul, zero_mul]
    rw [← sum_filter]
    refine sum_bij (fun x hx => ⟨(row1 d).erase x, by rw [card_erase_of_mem hx, hX]; rfl⟩)
      ?_ ?_ ?_ ?_
    · intro x hx
      simpa using erase_subset _ _
    · intro x hx y hy hxy
      by_contra hne
      have e : (row1 d).erase x = (row1 d).erase y := congrArg Subtype.val hxy
      exact notMem_erase x (row1 d) (e ▸ mem_erase.2 ⟨hne, hx⟩)
    · rintro ⟨s, hs⟩ hsd
      have hsd : s ⊆ row1 d := by simpa using hsd
      obtain ⟨x, hx⟩ : ∃ x, row1 d \ s = {x} := card_eq_one.1 (by
        rw [card_sdiff_of_subset hsd, hX, hs]; omega)
      have hxm : x ∈ row1 d \ s := hx ▸ mem_singleton_self x
      refine ⟨x, (mem_sdiff.1 hxm).1, Subtype.ext ?_⟩
      show (row1 d).erase x = s
      rw [← sdiff_singleton_eq_erase, ← hx, sdiff_sdiff_right_self]
      exact inf_eq_right.2 hsd
    · intro x hx
      have hc : #((row1 d).erase x) = j := by rw [card_erase_of_mem hx, hX]; rfl
      simp only [w, dif_pos hc]
      congr 2
      funext y
      simp [Pi.single_apply, eq_comm]
  refine LinearMap.pi_ext' fun s => LinearMap.ext_ring ?_
  have := hw s.1 s.2
  simpa [w, s.2] using this

theorem card_tabloid : Fintype.card (Tabloid μ) =
    (nOf μ).choose (j + 1) := by
  rw [← Fintype.card_fin (nOf _), ← card_univ (α := Fin _), ← card_powersetCard, ← card_univ]
  refine card_bij (fun d _ => row1 d) (fun d _ => mem_powersetCard.2 ⟨subset_univ _, card_row1 d⟩)
    (fun _ _ _ _ e => row1_injective e) fun X hX => ?_
  obtain ⟨d, hd⟩ := exists_row1 X (mem_powersetCard.1 hX).2
  exact ⟨d, mem_univ _, hd⟩

/-- **The Specht module of `(m, j+1)` is the kernel of the face map** (James's kernel
intersection theorem for two rows). -/
theorem specht_eq_ker : SpechtSubmodule (k := ℚ) μ = LinearMap.ker (face m j h) := by
  refine Submodule.eq_of_le_of_finrank_eq ?_ ?_
  · rw [SpechtSubmodule, Submodule.span_le]
    rintro _ ⟨t, rfl⟩
    exact face_polytabloid t
  · have h1 := LinearMap.finrank_range_add_finrank_ker (face m j h)
    rw [LinearMap.range_eq_top.2 face_surjective, finrank_top, finrank_finsupp_self,
      finrank_fintype_fun_eq_card, card_tabloid] at h1
    have h2 : Fintype.card (Sub (nOf μ) j) = (nOf μ).choose j := by
      rw [Fintype.card_finset_len, Fintype.card_fin]
    have h3 := QOU.SchurWeyl.TwoRowSYTBallot.numSYT_twoRow_eq_ballot m (j + 1) h
    rw [← QOU.BraidKnot.numSYT_eq_numStandardYoungTableaux, ← nOf_twoRow (h := h)] at h3
    rw [SpechtFinrankWired.specht_finrank_eq_numSYT_wired]
    rw [h2] at h1
    have h4 : (numSYT μ : ℤ) = (nOf μ).choose (j + 1)
      - (nOf μ).choose j := h3
    omega

/-! ### The character -/

/-- The number of `k`-subsets of the labels that `σ` maps to themselves. -/
def fixedSubsets {N : ℕ} (σ : Perm (Fin N)) (k : ℕ) : ℕ :=
  #{X ∈ powersetCard k univ | X.map σ.toEmbedding = X}

theorem card_fixed_sub {N : ℕ} (σ : Perm (Fin N)) (k : ℕ) :
    #{s : Sub N k | subPerm σ s = s} = fixedSubsets σ k := by
  refine card_bij (fun s _ => s.1) (fun s hs => ?_) (fun _ _ _ _ e => Subtype.ext e) fun X hX => ?_
  · simp only [mem_filter, mem_univ, true_and] at hs
    exact mem_filter.2 ⟨mem_powersetCard.2 ⟨subset_univ _, s.2⟩, congrArg Subtype.val hs⟩
  · obtain ⟨h1, h2⟩ := mem_filter.1 hX
    exact ⟨⟨X, (mem_powersetCard.1 h1).2⟩, mem_filter.2 ⟨mem_univ _, Subtype.ext h2⟩, rfl⟩

theorem row1_smul (σ : Perm (Fin (nOf μ))) (d : Tabloid μ) :
    row1 (σ • d) = (row1 d).map σ.toEmbedding := by
  ext l
  rw [mem_row1_smul, mem_map_equiv]

/-- The trace on the permutation module counts the invariant `(j+1)`-subsets. -/
theorem trace_rep (σ : Perm (Fin (nOf μ))) :
    LinearMap.trace ℚ _ (Mtab.rep (k := ℚ) μ σ) = fixedSubsets σ (j + 1) := by
  rw [QOU.Core.TraceQuotient.trace_eq_of_intertwine (Finsupp.linearEquivFunOnFinite ℚ ℚ _) _
    (LinearMap.funLeft ℚ ℚ (MulAction.toPerm σ : Perm (Tabloid μ)).symm),
    QOU.Core.TraceQuotient.trace_funLeft_perm]
  · congr 1
    refine card_bij (fun d _ => row1 d) (fun d hd => ?_) (fun _ _ _ _ e => row1_injective e)
      fun X hX => ?_
    · have hd : σ • d = d := (mem_filter.1 hd).2
      exact mem_filter.2 ⟨mem_powersetCard.2 ⟨subset_univ _, card_row1 d⟩, by rw [← row1_smul, hd]⟩
    · obtain ⟨h1, h2⟩ := mem_filter.1 hX
      obtain ⟨d, rfl⟩ := exists_row1 X (mem_powersetCard.1 h1).2
      exact ⟨d, mem_filter.2 ⟨mem_univ _, row1_injective ((row1_smul σ d).trans h2)⟩, rfl⟩
  · intro v
    induction v using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy]
    | single d c =>
      rw [Mtab.rep_single]
      funext e
      simp only [LinearMap.funLeft_apply, Finsupp.linearEquivFunOnFinite_apply,
        Finsupp.single_apply, MulAction.toPerm_symm_apply]
      congr 1
      exact propext ⟨fun h => by rw [h, smul_inv_smul], fun h => by rw [← h, inv_smul_smul]⟩

theorem trace_restrict_congr {V : Type*} [AddCommGroup V] [Module ℚ V] (X : V →ₗ[ℚ] V)
    {S T : Submodule ℚ V} (e : S = T) (hS : ∀ v ∈ S, X v ∈ S) (hT : ∀ v ∈ T, X v ∈ T) :
    LinearMap.trace ℚ S (X.restrict hS) = LinearMap.trace ℚ T (X.restrict hT) := by
  subst e; rfl

/-- **Young's rule for two rows, as characters**: the character of the Specht module of
`(m, j+1)` at `σ` is the number of `(j+1)`-subsets invariant under `σ`, minus the number of
invariant `j`-subsets. -/
theorem spechtRep_trace (σ : Perm (Fin (nOf μ))) :
    LinearMap.trace ℚ _ (spechtRep (k := ℚ) μ σ) =
      fixedSubsets σ (j + 1) - fixedSubsets σ j := by
  have hc : face m j h ∘ₗ Mtab.rep (k := ℚ) μ σ =
      LinearMap.funLeft ℚ ℚ (subPerm σ).symm ∘ₗ face m j h := by
    refine LinearMap.ext fun v => funext fun s => ?_
    exact face_rep σ v ((subPerm σ).symm s) s fun l => by simp [subPerm]
  have hK : ∀ v ∈ LinearMap.ker (face m j h),
      Mtab.rep (k := ℚ) μ σ v ∈ LinearMap.ker (face m j h) := fun v hv => by
    have e : face m j h (Mtab.rep (k := ℚ) μ σ v) =
        LinearMap.funLeft ℚ ℚ (subPerm σ).symm (face m j h v) := LinearMap.congr_fun hc v
    rw [LinearMap.mem_ker] at hv ⊢
    rw [e, hv, map_zero]
  have h1 := QOU.Archimedean.SchurWeylTrace.trace_eq_trace_ker_add _ _ _ face_surjective hc hK
  rw [trace_rep, QOU.Core.TraceQuotient.trace_funLeft_perm, card_fixed_sub] at h1
  have h2 := trace_restrict_congr (Mtab.rep (k := ℚ) μ σ) specht_eq_ker
    (fun v hv => specht_smul_mem _ σ v hv) hK
  rw [h1, ← h2, add_sub_cancel_right]
  rfl

end Tabloids

/-! ### Invariant subsets are unions of cycles -/

section Cycles

open QOU.MassTheory.ClassicalReading3MergeBound (subsetSums succ_le_two_pow_of_mono)
open QOU.MassTheory.NeutralWordOddCycles (ak)

variable {N c : ℕ}

/-- `f` labels the cycles of `σ` by `0, …, c − 1`: every label is used, and two points have the
same label exactly when they lie on one cycle. -/
structure IsCycleLabel (σ : Perm (Fin N)) (f : Fin N → Fin c) : Prop where
  surj : Function.Surjective f
  same : ∀ x y, f x = f y ↔ σ.SameCycle x y

/-- Every permutation has a cycle labelling. -/
theorem exists_cycleLabel (σ : Perm (Fin N)) : ∃ (c : ℕ) (f : Fin N → Fin c), IsCycleLabel σ f := by
  let S := Equiv.Perm.SameCycle.setoid σ
  letI : DecidableRel S.r := fun x y => inferInstanceAs (Decidable (σ.SameCycle x y))
  letI : Fintype (Quotient S) := Quotient.fintype S
  refine ⟨Fintype.card (Quotient S), fun x => (Fintype.equivFin (Quotient S)) (Quotient.mk S x),
    (Fintype.equivFin _).surjective.comp Quotient.mk_surjective, fun x y => ?_⟩
  rw [(Fintype.equivFin _).injective.eq_iff]
  exact Quotient.eq

/-- The length of the cycle with label `i`. -/
def cycleLen (f : Fin N → Fin c) (i : Fin c) : ℕ := #{x | f x = i}

/-- The invariant `k`-subsets are the unions of cycles whose lengths add to `k`. -/
theorem fixedSubsets_eq {σ : Perm (Fin N)} {f : Fin N → Fin c} (hf : IsCycleLabel σ f) (k : ℕ) :
    fixedSubsets σ k = subsetSums (cycleLen f) k := by
  have hσ : ∀ x, f (σ x) = f x := fun x => (hf.same _ _).2 (Perm.sameCycle_apply_left.2 (.refl _ _))
  have hcard : ∀ s : Finset (Fin c), #{x | f x ∈ s} = ∑ i ∈ s, cycleLen f i := fun s => by
    rw [card_eq_sum_card_fiberwise (f := f) (t := s) fun x hx => by simpa using hx]
    refine sum_congr rfl fun i hi => ?_
    rw [cycleLen, filter_filter]
    congr 1
    ext x
    simp only [mem_filter, mem_univ, true_and]
    exact ⟨fun h => h.2, fun h => ⟨h ▸ hi, h⟩⟩
  symm
  refine card_bij (fun s _ => ({x | f x ∈ s} : Finset (Fin N))) ?_ ?_ ?_
  · intro s hs
    refine mem_filter.2 ⟨mem_powersetCard.2 ⟨subset_univ _, ?_⟩, ?_⟩
    · rw [hcard]; exact (mem_filter.1 hs).2
    · ext x
      rw [mem_map_equiv]
      simp only [mem_filter, mem_univ, true_and]
      rw [← hσ (σ.symm x), apply_symm_apply]
  · intro s _ t _ e
    ext i
    obtain ⟨x, rfl⟩ := hf.surj i
    simpa using congrArg (x ∈ ·) e
  · intro X hX
    obtain ⟨h1, h2⟩ := mem_filter.1 hX
    have hinv : ∀ x, σ x ∈ X ↔ x ∈ X := fun x => by
      conv_lhs => rw [← h2, mem_map_equiv, symm_apply_apply]
    have hX : ({x | f x ∈ X.image f} : Finset (Fin N)) = X := by
      ext x
      simp only [mem_filter, mem_univ, true_and, mem_image]
      refine ⟨fun ⟨y, hy, e⟩ => ?_, fun hx => ⟨x, hx, rfl⟩⟩
      obtain ⟨n, rfl⟩ := (hf.same _ _).1 e
      clear e
      induction n with
      | zero => simpa using hy
      | succ n ih =>
        rw [add_comm, zpow_add, zpow_one, Perm.mul_apply, hinv]
        exact ih ⟨y, hy, (hf.same _ _).2 ⟨n, rfl⟩⟩
      | pred n ih =>
        rw [← hinv, ← Perm.mul_apply, ← zpow_one_add, add_sub_cancel]
        exact ih ⟨y, hy, (hf.same _ _).2 ⟨_, rfl⟩⟩
    refine ⟨X.image f, mem_filter.2 ⟨mem_univ _, ?_⟩, hX⟩
    rw [← hcard, hX]
    exact (mem_powersetCard.1 h1).2

/-- **Young's rule for two rows in terms of cycle lengths**: `χ_{(m, j+1)}(σ) = a_{j+1} − a_j`,
where `a_k` counts the sets of cycles of `σ` whose lengths add to `k`. -/
theorem spechtRep_trace_eq_subsetSums {m j : ℕ} {h : j + 1 ≤ m}
    {σ : Perm (Fin (nOf (twoRow m (j + 1) h)))} {f : Fin _ → Fin c} (hf : IsCycleLabel σ f) :
    LinearMap.trace ℚ _ (spechtRep (k := ℚ) (twoRow m (j + 1) h) σ) =
      subsetSums (cycleLen f) (j + 1) - subsetSums (cycleLen f) j := by
  rw [spechtRep_trace, fixedSubsets_eq hf, fixedSubsets_eq hf]

/-- The cycle lengths add up to the number of points. -/
theorem sum_cycleLen (f : Fin N → Fin c) : ∑ i, cycleLen f i = N := by
  have := card_eq_sum_card_fiberwise (f := f) (s := univ) (t := univ) fun x _ => by simp
  rw [card_univ, Fintype.card_fin] at this
  exact this.symm

/-- **The merge bound on characters.** If the characters of all two-row Specht modules of `S_n`
are non-negative at `σ`, and `σ` has `c` cycles, then `n + 1 ≤ 2^c`. -/
theorem succ_le_two_pow_of_character_nonneg {σ : Perm (Fin N)} {f : Fin N → Fin c}
    (hf : IsCycleLabel σ f)
    (hχ : ∀ (m j : ℕ) (h : j + 1 ≤ m) (e : nOf (twoRow m (j + 1) h) = N),
      0 ≤ LinearMap.trace ℚ _ (spechtRepAt (k := ℚ) e σ)) : N + 1 ≤ 2 ^ c := by
  refine succ_le_two_pow_of_mono (cycleLen f) (sum_cycleLen f) fun j hj => ?_
  have h : j + 1 ≤ N - (j + 1) := by omega
  have e : nOf (twoRow (N - (j + 1)) (j + 1) h) = N := by rw [nOf_twoRow]; omega
  have h1 := hχ _ j h e
  have key : ∀ {M : ℕ} (e : nOf (twoRow (N - (j + 1)) (j + 1) h) = M) (τ : Perm (Fin M))
      (g : Fin M → Fin c), IsCycleLabel τ g →
      LinearMap.trace ℚ _ (spechtRepAt (k := ℚ) e τ) =
        subsetSums (cycleLen g) (j + 1) - subsetSums (cycleLen g) j := by
    intro M e τ g hg
    subst e
    exact spechtRep_trace_eq_subsetSums hg
  rw [key e σ f hf, sub_nonneg] at h1
  exact_mod_cast h1

/-! ### The multiset of cycle lengths -/

theorem powerset_map {α β : Type*} (g : α → β) (s : Multiset α) :
    (s.map g).powerset = s.powerset.map (Multiset.map g) := by
  induction s using Multiset.induction with
  | empty => simp
  | cons a s ih => simp [Multiset.powerset_cons, ih, Multiset.map_map]

/-- `a_k` counted on index sets and on sub-multisets agree. -/
theorem ak_map (l : Fin c → ℕ) (k : ℕ) : ak (univ.val.map l) k = subsetSums l k := by
  have e : (univ : Finset (Fin c)).val.powerset =
      (univ : Finset (Finset (Fin c))).val.map Finset.val := by
    rw [← powerset_univ, Finset.powerset, Multiset.map_pmap, Multiset.pmap_eq_map, Multiset.map_id']
  rw [ak, powerset_map, e, Multiset.map_map, Multiset.filter_map, Multiset.card_map]
  rfl

theorem cycleLen_eq_one_iff {σ : Perm (Fin N)} {f : Fin N → Fin c} (hf : IsCycleLabel σ f) (x) :
    cycleLen f (f x) = 1 ↔ x ∉ σ.support := by
  rw [Perm.notMem_support]
  constructor
  · intro h
    obtain ⟨a, ha⟩ := card_eq_one.1 h
    have h1 : x = a := mem_singleton.1 (ha ▸ mem_filter.2 ⟨mem_univ _, rfl⟩)
    have h2 : σ x = a := mem_singleton.1 (ha ▸ mem_filter.2 ⟨mem_univ _,
      (hf.same _ _).2 (Perm.sameCycle_apply_left.2 (.refl _ _))⟩)
    rw [h2, h1]
  · intro h
    refine card_eq_one.2 ⟨x, ?_⟩
    ext y
    simp only [mem_filter, mem_univ, true_and, mem_singleton]
    exact ⟨fun e => (((hf.same _ _).1 e.symm).eq_of_left h).symm, fun e => e ▸ rfl⟩

theorem cycleLen_of_mem_support {σ : Perm (Fin N)} {f : Fin N → Fin c} (hf : IsCycleLabel σ f) {x}
    (hx : x ∈ σ.support) : #(σ.cycleOf x).support = cycleLen f (f x) := by
  rw [cycleLen]
  congr 1
  ext y
  rw [Perm.mem_support_cycleOf_iff, mem_filter]
  exact ⟨fun h => ⟨mem_univ _, ((hf.same _ _).2 h.1).symm⟩, fun h => ⟨(hf.same _ _).1 h.2.symm, hx⟩⟩

/-- Two multisets of positive numbers with the same sum agree when they agree away from `1`. -/
theorem eq_of_filter_ne_one {s t : Multiset ℕ}
    (h : s.filter (· ≠ 1) = t.filter (· ≠ 1)) (hsum : s.sum = t.sum) : s = t := by
  have d : ∀ u : Multiset ℕ, u = Multiset.replicate (u.count 1) 1 + u.filter (· ≠ 1) := fun u => by
    conv_lhs => rw [← Multiset.filter_add_not (· = 1) u]
    rw [Multiset.filter_eq']
  rw [d s, d t, h] at hsum ⊢
  simp only [Multiset.sum_add, Multiset.sum_replicate, smul_eq_mul, mul_one,
    add_left_inj] at hsum
  rw [hsum]

/-- The cycle lengths of the labelling are the parts of the partition of `σ`. -/
theorem map_cycleLen {σ : Perm (Fin N)} {f : Fin N → Fin c} (hf : IsCycleLabel σ f) :
    univ.val.map (cycleLen f) = σ.partition.parts := by
  refine eq_of_filter_ne_one ?_ ?_
  · have h1 : σ.partition.parts.filter (· ≠ 1) = σ.cycleType := by
      rw [Perm.parts_partition, Multiset.filter_add, Multiset.filter_eq_self.2 fun x hx =>
        (Nat.lt_of_lt_of_le Nat.one_lt_two (Perm.two_le_of_mem_cycleType hx)).ne',
        Multiset.filter_eq_nil.2 fun x hx => not_not.2 (Multiset.eq_of_mem_replicate hx), add_zero]
    let g : Fin c → Fin N := Function.surjInv hf.surj
    have hg : ∀ i, f (g i) = i := Function.surjInv_eq hf.surj
    let I : Finset (Fin c) := {i | cycleLen f i ≠ 1}
    have hI : ∀ i ∈ I, g i ∈ σ.support := fun i hi => by
      have := (mem_filter.1 hi).2
      rw [← hg i] at this
      by_contra hn
      exact this ((cycleLen_eq_one_iff hf _).2 hn)
    have h2 : σ.cycleFactorsFinset = I.image fun i => σ.cycleOf (g i) := by
      ext π
      rw [mem_image]
      constructor
      · intro hπ
        obtain ⟨x, hx⟩ := (Perm.mem_cycleFactorsFinset_iff.1 hπ).1.nonempty_support
        have hxs := Perm.mem_cycleFactorsFinset_support_le hπ hx
        refine ⟨f x, mem_filter.2 ⟨mem_univ _, fun h => (cycleLen_eq_one_iff hf x).1 h hxs⟩, ?_⟩
        rw [Perm.cycle_is_cycleOf hx hπ]
        exact ((hf.same _ _).1 (hg (f x))).cycleOf_eq
      · rintro ⟨i, hi, rfl⟩
        exact Perm.cycleOf_mem_cycleFactorsFinset_iff.2 (hI i hi)
    have h3 : Set.InjOn (fun i => σ.cycleOf (g i)) I := fun i hi k hk e => by
      have e : σ.cycleOf (g i) = σ.cycleOf (g k) := e
      have : g k ∈ (σ.cycleOf (g i)).support := by
        rw [e, Perm.mem_support_cycleOf_iff]; exact ⟨.refl _ _, hI k hk⟩
      rw [Perm.mem_support_cycleOf_iff] at this
      rw [← hg i, ← hg k]
      exact (hf.same _ _).2 this.1
    rw [h1, Perm.cycleType_def, h2, image_val_of_injOn h3, Multiset.map_map, Multiset.filter_map]
    refine Multiset.map_congr rfl fun i hi => ?_
    have := cycleLen_of_mem_support hf (hI i hi)
    rw [hg] at this
    exact this.symm
  · rw [σ.partition.parts_sum, Fintype.card_fin]
    exact sum_cycleLen f

/-- **Young's rule for two rows**: `χ_{(m, j+1)}(σ) = a_{j+1} − a_j`, with `a_k` counted on the
multiset of cycle lengths of `σ`. -/
theorem spechtRep_trace_eq_ak {m j : ℕ} {h : j + 1 ≤ m}
    (σ : Perm (Fin (nOf (twoRow m (j + 1) h)))) :
    LinearMap.trace ℚ _ (spechtRep (k := ℚ) (twoRow m (j + 1) h) σ) =
      ak σ.partition.parts (j + 1) - ak σ.partition.parts j := by
  obtain ⟨c, f, hf⟩ := exists_cycleLabel σ
  rw [spechtRep_trace_eq_subsetSums hf, ← map_cycleLen hf, ak_map, ak_map]

theorem spechtRepAt_trace_eq_ak {m j n : ℕ} {h : j + 1 ≤ m} (e : nOf (twoRow m (j + 1) h) = n)
    (σ : Perm (Fin n)) :
    LinearMap.trace ℚ _ (spechtRepAt (k := ℚ) e σ) =
      ak σ.partition.parts (j + 1) - ak σ.partition.parts j := by
  subst e
  exact spechtRep_trace_eq_ak σ

open QOU.MassTheory.NeutralWordOddCycles in
/-- **Six strands.** A self-neutral word on six strands is a pure braid if the characters of the
Specht modules of `(5,1)`, `(4,2)` and `(3,3)` are non-negative at its permutation. -/
theorem perm_eq_one_of_character_nonneg (w : List (Letter 5)) (hw : SelfNeutral w)
    (hχ : ∀ (m j : ℕ) (h : j + 1 ≤ m) (e : nOf (twoRow m (j + 1) h) = 6),
      0 ≤ LinearMap.trace ℚ _ (spechtRepAt (k := ℚ) e (perm w))) : perm w = 1 := by
  have key : ∀ m j, j + 1 ≤ m → m + (j + 1) = 6 →
      ak (perm w).partition.parts j ≤ ak (perm w).partition.parts (j + 1) := by
    intro m j h hn
    have h1 := hχ m j h (nOf_twoRow.trans hn)
    rw [spechtRepAt_trace_eq_ak, sub_nonneg] at h1
    exact_mod_cast h1
  exact perm_eq_one_of_selfNeutral_reading3 w hw
    ⟨key 5 0 (by omega) rfl, key 4 1 (by omega) rfl, key 3 2 (by omega) rfl⟩

end Cycles
end QOU.BraidKnot.TwoRowYoungRule
