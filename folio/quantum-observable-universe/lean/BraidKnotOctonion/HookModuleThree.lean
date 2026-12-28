import BraidKnotOctonion.BlockLowerBound

/-!
# The two-dimensional cell module on three strands

On three strands (`H = H_3(Q)`), the cell module `S^{(2,1)}` is spanned by the generator `z` and
`y = σ_1 z`, with

    σ_0 z = Q z,   σ_1 z = y,   σ_0 y = −z − y,   σ_1 y = (Q − 1) y + Q z,

and Gram form `⟨z, z⟩ = 1 + Q`, `⟨z, y⟩ = −1`, `⟨y, y⟩ = 1 + Q²`
(`gram_vec`). The third relation is `x_{(3)} ∈ H^{>(2,1)}`: the sum of all `T_w` is divided out.

-- Ref: [mathas1999] Mathas (1999), §3.2
-/

namespace QOU.BraidKnot.HookModuleThree

open Equiv
open QOU.Hecke.TwBasis
open QOU.Hecke.IwahoriHecke
open QOU.BraidKnot.CompositionYoung
open QOU.BraidKnot.CompositionMurphy (xComp σ_mul_xComp)
open QOU.BraidKnot.HeckeCellularYoungBridge
open QOU.BraidKnot.HeckeStarRing
open QOU.BraidKnot.MurphySpanning (idealAbove idealAbove_mul_mem)
open QOU.BraidKnot.MurphyCellular
open QOU.BraidKnot.MurphyGram
open QOU.BraidKnot.MurphySandwich
open QOU.BraidKnot.CellModuleRowColumn
open QOU.BraidKnot.PartitionLexWellFounded (PartOf)
open QOU.Mathlib (partitionShape)

variable (K : Type*) [CommRing K] (q : K)

/-- The partition `(2, 1)`. -/
def hook : Nat.Partition (2 + 1) where
  parts := {2, 1}
  parts_pos := by decide
  parts_sum := by decide

/-- The partitions of three are `(3)`, `(2, 1)` and `(1, 1, 1)`. -/
theorem partition_three (p : Nat.Partition (2 + 1)) :
    p = rowPart 2 ∨ p = hook ∨ p = colPart 2 := by
  have hm := QOU.Mathlib.DominoPattern.mem_lists 3 3 3 (p.parts.sort (· ≥ ·))
    (Multiset.pairwise_sort _ _)
    (fun a ha => ⟨p.parts_pos ((Multiset.mem_sort _).1 ha),
      (Multiset.le_sum_of_mem ((Multiset.mem_sort _).1 ha)).trans p.parts_sum.le⟩)
    (by rw [← Multiset.sum_coe, Multiset.sort_eq, p.parts_sum])
    (by
      rw [Multiset.length_sort]
      have h := Multiset.card_nsmul_le_sum (s := p.parts) (a := 1) fun a ha => p.parts_pos ha
      rwa [p.parts_sum, smul_eq_mul, mul_one] at h)
  have hl : QOU.Mathlib.DominoPattern.lists 3 3 3 = [[1, 1, 1], [2, 1], [3]] := by decide
  have he : p.parts = ((p.parts.sort (· ≥ ·) : List ℕ) : Multiset ℕ) := (Multiset.sort_eq _ _).symm
  rw [hl] at hm
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hm
  rcases hm with h | h | h <;> rw [h] at he
  · exact Or.inr (Or.inr (Nat.Partition.ext he))
  · exact Or.inr (Or.inl (Nat.Partition.ext he))
  · exact Or.inl (Nat.Partition.ext he)

theorem shape_hook : shape hook = hookShape 1 := by
  have h : ∀ (l l' : List ℕ) (hl : l.SortedGE) (hl' : l'.SortedGE), l = l' →
      YoungDiagram.ofRowLens l hl = YoungDiagram.ofRowLens l' hl' := by
    rintro l _ hl hl' rfl; rfl
  exact Subtype.ext (h _ _ (List.sortedGE_iff_pairwise.2 (Multiset.pairwise_sort _ _))
    (List.sortedGE_iff_pairwise.2 (hookRows_sorted 1))
    (List.Perm.eq_of_pairwise' (Multiset.pairwise_sort _ _) (hookRows_sorted 1)
      (Multiset.coe_eq_coe.1 (Multiset.sort_eq _ _))))

/-- `x_{(2,1)} = 1 + σ_0`. -/
theorem xl_hook : xl K q hook = 1 + σ K q 2 0 := by
  have h : ∀ μ : PartOf (2 + 1), μ = hookShape 1 →
      xComp K q (rowComp μ.1 μ.2) = 1 + σ K q 2 0 := by
    rintro μ rfl
    rw [xComp_hookShape]
  exact h _ shape_hook

/-- The sum of all `T_w`, `w ∈ S_3`, lies in `H^{>(2,1)}`. -/
theorem sum_mem : (1 + σ K q 2 1 + σ K q 2 0 * σ K q 2 1) * (1 + σ K q 2 0)
    ∈ idealAbove K q (shape hook) := by
  have hmem : xl K q (rowPart 2) ∈ idealAbove K q (shape hook) := by
    refine Submodule.subset_span ⟨shape (rowPart 2), ⟨0, fun s hs => absurd hs (Nat.not_lt_zero s),
      ?_⟩, 1, 1, by rw [one_mul, mul_one]⟩
    rw [shape_hook]
    show (hookShape 1).1.rowLen 0 < (partitionShape (rowPart 2)).rowLen 0
    rw [rowLen_rowPart, if_pos rfl]
    by_contra h
    have h1 : (0, 2) ∈ (hookShape 1).1 := YoungDiagram.mem_iff_lt_rowLen.2 (not_lt.1 h)
    rw [hookShape, YoungDiagram.mem_ofRowLens] at h1
    obtain ⟨h2, h3⟩ := h1
    simp [hookRows] at h3
  have hb : ∀ w : Perm (Fin 3), w ∈ youngOfComp (rowComp (shape (rowPart 2)).1
      (shape (rowPart 2)).2) := by
    intro w
    rw [mem_youngOfComp]
    exact fun x => index_rowPart _ _
  have hs : ({w | w ∈ youngOfComp (rowComp (shape (rowPart 2)).1 (shape (rowPart 2)).2)}
      : Finset (Perm (Fin 3)))
        = {1, swap 0 1, swap 1 2, swap 0 1 * swap 1 2, swap 1 2 * swap 0 1,
            swap 0 1 * swap 1 2 * swap 0 1} := by
    rw [Finset.filter_true_of_mem fun w _ => hb w]
    decide
  have T0 : Tw K q 2 (swap 0 1) = σ K q 2 0 := by
    have h := σ_mul_Tw_of_lt K q 2 0 1 (by decide)
    rw [Tw_one, mul_one, one_mul] at h
    exact h.symm
  have T1 : Tw K q 2 (swap 1 2) = σ K q 2 1 := by
    have h := σ_mul_Tw_of_lt K q 2 1 1 (by decide)
    rw [Tw_one, mul_one, one_mul] at h
    exact h.symm
  have T10 : Tw K q 2 (swap 0 1 * swap 1 2) = σ K q 2 1 * σ K q 2 0 := by
    have h := σ_mul_Tw_of_lt K q 2 1 (swap 0 1) (by decide)
    rw [T0] at h
    exact h.symm
  have T01 : Tw K q 2 (swap 1 2 * swap 0 1) = σ K q 2 0 * σ K q 2 1 := by
    have h := σ_mul_Tw_of_lt K q 2 0 (swap 1 2) (by decide)
    rw [T1] at h
    exact h.symm
  have T010 : Tw K q 2 (swap 0 1 * swap 1 2 * swap 0 1) = σ K q 2 0 * (σ K q 2 1 * σ K q 2 0) := by
    have h := σ_mul_Tw_of_lt K q 2 0 (swap 0 1 * swap 1 2) (by decide)
    rw [T10] at h
    exact h.symm
  have e : xl K q (rowPart 2)
      = (1 + σ K q 2 1 + σ K q 2 0 * σ K q 2 1) * (1 + σ K q 2 0) := by
    rw [xl, xComp, QOU.BraidKnot.HeckeMurphy.murphySum, hs]
    rw [Finset.sum_insert (by decide), Finset.sum_insert (by decide), Finset.sum_insert (by decide),
      Finset.sum_insert (by decide), Finset.sum_insert (by decide), Finset.sum_singleton,
      Tw_one, T0, T1, T10, T01, T010]
    noncomm_ring
  rwa [e] at hmem

/-! ### The action -/

/-- The generator `z` of `S^{(2,1)}`. -/
noncomputable def z : cellModule K q hook :=
  ⟨Submodule.Quotient.mk (xl K q hook), Submodule.mem_span_singleton_self _⟩

/-- `a z + b σ_1 z`. -/
noncomputable def vec (a b : K) : cellModule K q hook := a • z K q + b • σ K q 2 1 • z K q

theorem smul_z (a : QOU.Hecke.IwahoriHecke K q 2)
    (h : a * xl K q hook ∈ idealAbove K q (shape hook)) :
    a • z K q = 0 := by
  apply Subtype.ext
  rw [Submodule.coe_smul]
  exact (Submodule.Quotient.mk_eq_zero _).2 h

theorem σ_zero_z : σ K q 2 0 • z K q = q • z K q := by
  rw [← sub_eq_zero, ← one_smul (QOU.Hecke.IwahoriHecke K q 2) (z K q), ← smul_assoc q,
    ← mul_smul, ← sub_smul]
  refine smul_z K q _ ?_
  have e : (σ K q 2 0 * 1 - q • (1 : QOU.Hecke.IwahoriHecke K q 2)) * xl K q hook = 0 := by
    rw [xl_hook, mul_one, sub_mul, mul_add, mul_one, σ_quadratic, smul_mul_assoc, one_mul, sub_smul,
      one_smul, smul_add]
    abel
  rw [e]
  exact zero_mem _

theorem σ_zero_σ_one_z :
    σ K q 2 0 • σ K q 2 1 • z K q = -z K q - σ K q 2 1 • z K q := by
  have h := smul_z K q (1 + σ K q 2 1 + σ K q 2 0 * σ K q 2 1)
    (by rw [xl_hook]; exact sum_mem K q)
  rw [add_smul, add_smul, one_smul, mul_smul] at h
  rw [eq_neg_of_add_eq_zero_right h]
  abel

theorem σ_one_σ_one_z :
    σ K q 2 1 • σ K q 2 1 • z K q = (q - 1) • σ K q 2 1 • z K q + q • z K q := by
  rw [← mul_smul, σ_quadratic, add_smul, smul_assoc, smul_assoc, one_smul]

theorem smul_comm' (a : K) (h : QOU.Hecke.IwahoriHecke K q 2) (v : cellModule K q hook) :
    h • a • v = a • h • v := smul_algebra_smul_comm a h v

theorem σ_zero_vec (a b : K) : σ K q 2 0 • vec K q a b = vec K q (q * a - b) (-b) := by
  rw [vec, vec, smul_add, smul_comm' K q a, smul_comm' K q b, σ_zero_z,
    σ_zero_σ_one_z, smul_smul, sub_smul (q * a) b (z K q), neg_smul b (σ K q 2 1 • z K q), mul_comm q a, smul_sub, smul_neg]
  abel

theorem σ_one_vec (a b : K) :
    σ K q 2 1 • vec K q a b = vec K q (q * b) (a + (q - 1) * b) := by
  rw [vec, vec, smul_add, smul_comm' K q a, smul_comm' K q b, σ_one_σ_one_z,
    smul_add, smul_smul, smul_smul, add_smul, mul_comm q b, mul_comm (q - 1) b]
  abel

theorem add_vec (a b c d : K) : vec K q a b + vec K q c d = vec K q (a + c) (b + d) := by
  rw [vec, vec, vec, add_smul, add_smul]; abel

theorem smul_vec (c a b : K) : c • vec K q a b = vec K q (c * a) (c * b) := by
  rw [vec, vec, smul_add, smul_smul, smul_smul]

/-! ### The form -/

variable [Invertible q]

theorem gram_z : gram K q hook (z K q) (z K q) = 1 + q := by
  have hsx : hstar K q 2 (xl K q hook) = xl K q hook :=
    QOU.BraidKnot.MurphySpanning.hstar_xComp K q _
  have hsq : xl K q hook * xl K q hook = (1 + q) • xl K q hook := by
    rw [xl_hook, mul_add, mul_one, add_mul, one_mul, σ_quadratic, add_smul, one_smul, smul_add,
      sub_smul, one_smul]
    abel
  rw [gram_apply K q hook (z K q) (z K q) rfl rfl, hsx, hsq, map_smul, MurphyGramRef.kappa_xComp,
    smul_eq_mul, mul_one]

/-- The Gram form on `S^{(2,1)}`; the entry `⟨z, y⟩ = −1` needs `1 + Q` to be no zero divisor. -/
theorem gram_vec (h : ∀ x : K, (1 + q) * x = 0 → x = 0) (a b c d : K) :
    gram K q hook (vec K q a b) (vec K q c d)
      = a * c * (1 + q) - (a * d + b * c) + b * d * (1 + q ^ 2) := by
  have hzz := gram_z K q
  set y := σ K q 2 1 • z K q with hy
  have inv : ∀ i u v, gram K q hook (σ K q 2 i • u) v = gram K q hook u (σ K q 2 i • v) := by
    intro i u v
    rw [gram_smul_left, hstar_σ]
  have hyz : gram K q hook y (z K q) = -1 := by
    have h1 := inv 0 y (z K q)
    rw [hy, σ_zero_σ_one_z, σ_zero_z, ← hy, map_smul, map_sub, map_neg, LinearMap.sub_apply,
      LinearMap.neg_apply, hzz, smul_eq_mul] at h1
    have h2 := h (gram K q hook y (z K q) + 1) (by linear_combination -h1)
    linear_combination h2
  have hyy : gram K q hook y y = 1 + q ^ 2 := by
    have h1 := inv 1 y (z K q)
    rw [← hy] at h1
    have h2 : σ K q 2 1 • y = (q - 1) • y + q • z K q := σ_one_σ_one_z K q
    clear_value y
    rw [← h1, h2, map_add, map_smul, map_smul, LinearMap.add_apply,
      LinearMap.smul_apply, LinearMap.smul_apply, hyz, hzz, smul_eq_mul, smul_eq_mul]
    ring
  have hzy : gram K q hook (z K q) y = -1 := by rw [gram_symm, hyz]
  rw [vec, vec, ← hy]
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, hyz, hyy,
    hzy, hzz]
  ring

end QOU.BraidKnot.HookModuleThree
