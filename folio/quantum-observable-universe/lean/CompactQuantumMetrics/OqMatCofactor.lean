import CompactQuantumMetrics.OqMatMinors
import Mathlib.Order.Interval.Finset.Fin

/-!
# Transposition of quantum minors, cofactors, and the centre

* `minor_transpose`: the minor of the transposed array is the minor with rows and columns
  exchanged. The proof is an induction that expands along the first row and the first column.
* `mul_cofactor`, `cofactor_mul`: the array of signed minors of size `n - 1` is a two-sided inverse
  up to the quantum determinant.
* `qdet_mul_comm`: so the quantum determinant is central in `O_q(M_n)`, for every `n`, over every
  commutative ring and for every unit `q`.
-/

namespace QOU.AlgebraicSubstrate.OqMat

open scoped TensorProduct
open QExterior

variable {R : Type*} [CommRing R] {q : Rˣ} {n : ℕ} {B : Type*} [Ring B] [Algebra R B]

/-- The transposed array has the FRT relations. -/
theorem IsFRT.transpose {y : Fin n → Fin n → B} (hy : IsFRT (R := R) (q := q) y) :
    IsFRT (R := R) (q := q) fun i j => y j i where
  row h := hy.col h
  col h := hy.row h
  anti h1 h2 := (hy.anti h2 h1).symm
  diag h1 h2 := by rw [hy.diag h2 h1, hy.anti h2 h1]

/-- Expansion along one row, multiplied from the left. -/
theorem laplace_row {y : Fin n → Fin n → B} (hy : IsFRT (R := R) (q := q) y) (i : Fin n)
    (I J : Finset (Fin n)) : coeff (-(q : R)) {i} I • minor q y (insert i I) J =
      ∑ j ∈ J, coeff (-(q : R)) {j} (J.erase j) • (y i j * minor q y I (J.erase j)) := by
  rw [Finset.insert_eq, laplace hy]
  have h1 : ∀ K, (∑ K', if K ∪ K' = J then
      coeff (-(q : R)) K K' • (minor q y {i} K * minor q y I K') else 0) =
      ∑ j, if {j} = K then (∑ K', if {j} ∪ K' = J then
        coeff (-(q : R)) {j} K' • (y i j * minor q y I K') else 0) else 0 := fun K => by
    rw [minor_singleton]
    simp only [Finset.sum_mul, Finset.smul_sum]
    by_cases hK : ∃ j, {j} = K
    · obtain ⟨j, rfl⟩ := hK
      simp only [Finset.singleton_inj]
      rw [Finset.sum_ite_eq' Finset.univ j, if_pos (Finset.mem_univ _)]
      refine Finset.sum_congr rfl fun K' _ => ?_
      split_ifs with h
      · simp
      · rfl
    · have h : ∀ j, ¬{j} = K := fun j hj => hK ⟨j, hj⟩
      simp [h]
  simp only [h1]
  rw [Finset.sum_comm]
  simp only [Finset.sum_ite_eq, Finset.mem_univ, if_true]
  rw [← Finset.sum_subset (Finset.subset_univ J)]
  · refine Finset.sum_congr rfl fun j hj => ?_
    rw [Finset.sum_eq_single (J.erase j)]
    · rw [if_pos (by rw [← Finset.insert_eq, Finset.insert_erase hj])]
    · intro K _ hK
      split_ifs with h
      · rw [coeff_of_not_disjoint, zero_smul]
        intro hd
        refine hK ?_
        rw [← h, ← Finset.insert_eq, Finset.erase_insert (Finset.disjoint_singleton_left.1 hd)]
      · rfl
    · simp
  · intro j _ hj
    refine Finset.sum_eq_zero fun K _ => if_neg ?_
    rintro rfl
    exact hj (by simp)

/-- Expansion along one row, multiplied from the right. -/
theorem laplace_row_right {y : Fin n → Fin n → B} (hy : IsFRT (R := R) (q := q) y) (i : Fin n)
    (I J : Finset (Fin n)) : coeff (-(q : R)) I {i} • minor q y (insert i I) J =
      ∑ j ∈ J, coeff (-(q : R)) (J.erase j) {j} • (minor q y I (J.erase j) * y i j) := by
  rw [Finset.insert_eq, Finset.union_comm, laplace hy, Finset.sum_comm]
  have h1 : ∀ K, (∑ K', if K' ∪ K = J then
      coeff (-(q : R)) K' K • (minor q y I K' * minor q y {i} K) else 0) =
      ∑ j, if {j} = K then (∑ K', if K' ∪ {j} = J then
        coeff (-(q : R)) K' {j} • (minor q y I K' * y i j) else 0) else 0 := fun K => by
    rw [minor_singleton]
    simp only [Finset.mul_sum, Finset.smul_sum]
    by_cases hK : ∃ j, {j} = K
    · obtain ⟨j, rfl⟩ := hK
      simp only [Finset.singleton_inj]
      rw [Finset.sum_ite_eq' Finset.univ j, if_pos (Finset.mem_univ _)]
      refine Finset.sum_congr rfl fun K' _ => ?_
      split_ifs with h
      · simp
      · rfl
    · have h : ∀ j, ¬{j} = K := fun j hj => hK ⟨j, hj⟩
      simp [h]
  simp only [h1]
  rw [Finset.sum_comm]
  simp only [Finset.sum_ite_eq, Finset.mem_univ, if_true]
  rw [← Finset.sum_subset (Finset.subset_univ J)]
  · refine Finset.sum_congr rfl fun j hj => ?_
    rw [Finset.sum_eq_single (J.erase j)]
    · rw [if_pos (by rw [Finset.union_comm, ← Finset.insert_eq, Finset.insert_erase hj])]
    · intro K _ hK
      split_ifs with h
      · rw [coeff_of_not_disjoint, zero_smul]
        intro hd
        refine hK ?_
        rw [← h, Finset.union_comm, ← Finset.insert_eq,
          Finset.erase_insert (Finset.disjoint_singleton_right.1 hd)]
      · rfl
    · simp
  · intro j _ hj
    refine Finset.sum_eq_zero fun K _ => if_neg ?_
    rintro rfl
    exact hj (by simp)

theorem coeff_min {p : R} {m : Fin n} {I : Finset (Fin n)} (hm : ∀ i ∈ I, m < i) :
    coeff p {m} I = 1 := by
  rw [coeff_of_disjoint, inv_eq_zero (by simpa using hm), pow_zero]
  simpa using fun hi => lt_irrefl _ (hm m hi)

theorem coeff_insert_min {p : R} {m i : Fin n} {I : Finset (Fin n)} (hm : ∀ i ∈ I, m < i)
    (hi : m < i) : coeff p {i} (insert m I) = p * coeff p {i} I := by
  have hmI : m ∉ I := fun h => lt_irrefl _ (hm m h)
  by_cases h : i ∈ I
  · rw [coeff_of_not_disjoint p (by simp [h]), coeff_of_not_disjoint p (by simp [h]), mul_zero]
  · rw [coeff_of_disjoint p (by simp [h, hi.ne, hi.ne']), coeff_of_disjoint p (by simp [h]),
      inv_singleton_left, inv_singleton_left, Finset.filter_insert, if_pos hi,
      Finset.card_insert_of_notMem (by simp [hmI]), pow_succ']

/-- Expansion along the first row. -/
theorem minor_insert_min {y : Fin n → Fin n → B} (hy : IsFRT (R := R) (q := q) y) {m : Fin n}
    {I : Finset (Fin n)} (hm : ∀ i ∈ I, m < i) (J : Finset (Fin n)) : minor q y (insert m I) J =
      ∑ j ∈ J, coeff (-(q : R)) {j} (J.erase j) • (y m j * minor q y I (J.erase j)) := by
  rw [← laplace_row hy, coeff_min hm, one_smul]

/-- Expansion along the first row, with the term of the first column split off. -/
theorem minor_insert_min_insert_min {y : Fin n → Fin n → B} (hy : IsFRT (R := R) (q := q) y)
    {m l : Fin n} {I J : Finset (Fin n)} (hm : ∀ i ∈ I, m < i) (hl : ∀ j ∈ J, l < j) :
    minor q y (insert m I) (insert l J) = y m l * minor q y I J +
      ∑ j ∈ J, (-(q : R) * coeff (-(q : R)) {j} (J.erase j)) •
        (y m j * minor q y I (insert l (J.erase j))) := by
  have hlJ : l ∉ J := fun h => lt_irrefl _ (hl l h)
  rw [minor_insert_min hy hm, Finset.sum_insert hlJ, Finset.erase_insert hlJ, coeff_min hl,
    one_smul]
  congr 1
  refine Finset.sum_congr rfl fun j hj => ?_
  rw [Finset.erase_insert_of_ne (hl j hj).ne,
    coeff_insert_min (fun i hi => hl i (Finset.mem_of_mem_erase hi)) (hl j hj)]

/-- **Transposition.** The minors of the transposed array are the minors with rows and columns
exchanged. -/
theorem minor_transpose {y : Fin n → Fin n → B} (hy : IsFRT (R := R) (q := q) y)
    (I J : Finset (Fin n)) : minor q (fun i j => y j i) J I = minor q y I J := by
  induction hN : I.card using Nat.strong_induction_on generalizing I J with
  | _ N ih =>
    by_cases hc : I.card = J.card
    swap
    · rw [minor_eq_zero hy hc, minor_eq_zero hy.transpose (Ne.symm hc)]
    rcases I.eq_empty_or_nonempty with rfl | hI
    · obtain rfl : J = ∅ := Finset.card_eq_zero.1 (by rw [← hc, Finset.card_empty])
      rw [minor_empty, minor_empty]
    have hJ : J.Nonempty := by rw [← Finset.card_pos, ← hc]; exact hI.card_pos
    set m := I.min' hI with hmdef
    set l := J.min' hJ with hldef
    have hm : ∀ i ∈ I.erase m, m < i := fun i hi => I.min'_lt_of_mem_erase_min' hI hi
    have hl : ∀ j ∈ J.erase l, l < j := fun j hj => J.min'_lt_of_mem_erase_min' hJ hj
    have hIm : insert m (I.erase m) = I := Finset.insert_erase (I.min'_mem hI)
    have hJl : insert l (J.erase l) = J := Finset.insert_erase (J.min'_mem hJ)
    have hIc : (I.erase m).card < N := by
      rw [← hN]; exact Finset.card_erase_lt_of_mem (I.min'_mem hI)
    generalize I.erase m = I' at *
    generalize J.erase l = J' at *
    rw [← hIm, ← hJl, minor_insert_min_insert_min hy hm hl,
      minor_insert_min_insert_min hy.transpose hl hm, ih _ hIc _ _ rfl]
    congr 1
    -- both sides are the same double sum
    have hrow : ∀ j ∈ J', minor q y I' (insert l (J'.erase j)) = ∑ i ∈ I',
        coeff (-(q : R)) {i} (I'.erase i) • (y i l * minor q y (I'.erase i) (J'.erase j)) :=
      fun j hj => by
        rw [← ih _ hIc _ _ rfl, minor_insert_min hy.transpose
          fun i hi => hl i (Finset.mem_of_mem_erase hi)]
        refine Finset.sum_congr rfl fun i hi => ?_
        rw [ih _ ((Finset.card_erase_lt_of_mem hi).trans hIc) _ _ rfl]
    have hcol : ∀ i ∈ I', minor q (fun i j => y j i) J' (insert m (I'.erase i)) = ∑ j ∈ J',
        coeff (-(q : R)) {j} (J'.erase j) • (y m j * minor q y (I'.erase i) (J'.erase j)) :=
      fun i hi => by
        have hlt : (insert m (I'.erase i)).card < N := by
          have hmi : m ∉ I'.erase i := fun h =>
            lt_irrefl _ (hm m (Finset.mem_of_mem_erase h))
          rw [Finset.card_insert_of_notMem hmi, Finset.card_erase_add_one hi]
          exact hIc
        rw [ih _ hlt _ _ rfl, minor_insert_min hy fun i hi => hm i (Finset.mem_of_mem_erase hi)]
    have hL := Finset.sum_congr (rfl : I' = I') fun i hi =>
      congrArg (fun b => (-(q : R) * coeff (-(q : R)) {i} (I'.erase i)) • (y i l * b)) (hcol i hi)
    have hR := Finset.sum_congr (rfl : J' = J') fun j hj =>
      congrArg (fun b => (-(q : R) * coeff (-(q : R)) {j} (J'.erase j)) • (y m j * b)) (hrow j hj)
    refine hL.trans (Eq.trans ?_ hR.symm)
    simp only [Finset.mul_sum, Finset.smul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun j hj => Finset.sum_congr rfl fun i hi => ?_
    rw [mul_smul_comm, mul_smul_comm, smul_smul, smul_smul, ← mul_assoc, ← mul_assoc,
      hy.anti (hm i hi) (hl j hj)]
    congr 1
    ring

/-! ### Cofactors -/

theorem coeff_erase_mul (p : R) (j : Fin n) :
    coeff p {j} (Finset.univ.erase j) * coeff p (Finset.univ.erase j) {j} = p ^ (n - 1) := by
  rw [coeff_of_disjoint p (by simp), coeff_of_disjoint p (by simp), ← pow_add, inv_singleton_left,
    inv_singleton_right, ← Finset.card_union_of_disjoint]
  · congr 1
    rw [← Finset.filter_or, Finset.filter_true_of_mem, Finset.card_erase_of_mem (Finset.mem_univ _),
      Finset.card_univ, Fintype.card_fin]
    intro i hi
    exact lt_or_gt_of_ne (Finset.ne_of_mem_erase hi)
  · rw [Finset.disjoint_filter]
    exact fun i _ h => h.not_gt

variable (q) in
/-- The unit `(-q)^i`. -/
def signUnit (i : ℕ) : Rˣ := (-q) ^ i

theorem coeff_erase (j : Fin n) :
    coeff (-(q : R)) {j} (Finset.univ.erase j) = signUnit q j := by
  rw [coeff_of_disjoint _ (by simp), inv_singleton_left, signUnit, Units.val_pow_eq_pow_val,
    Units.val_neg]
  congr 1
  rw [Finset.filter_erase, Finset.erase_eq_of_notMem (by simp)]
  exact (congrArg Finset.card (by ext; simp)).trans (Fin.card_Iio j)

variable (q) in
/-- The array of cofactors `(-q)^(i-j) minor(j^c, i^c)`. -/
noncomputable def cofactor (y : Fin n → Fin n → B) (i j : Fin n) : B :=
  ((signUnit q i * (signUnit q j)⁻¹ : Rˣ) : R) •
    minor q y (Finset.univ.erase j) (Finset.univ.erase i)

theorem mul_cofactor {y : Fin n → Fin n → B} (hy : IsFRT (R := R) (q := q) y) (i k : Fin n) :
    ∑ j, y i j * cofactor q y j k =
      if i = k then minor q y Finset.univ Finset.univ else 0 := by
  have h := laplace_row hy i (Finset.univ.erase k) Finset.univ
  have h' : ∑ j, y i j * cofactor q y j k = (((signUnit q k)⁻¹ : Rˣ) : R) •
      ∑ j, coeff (-(q : R)) {j} (Finset.univ.erase j) •
        (y i j * minor q y (Finset.univ.erase k) (Finset.univ.erase j)) := by
    rw [Finset.smul_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [cofactor, coeff_erase, mul_smul_comm, smul_smul, Units.val_mul, mul_comm]
  rw [h', ← h]
  split_ifs with hik
  · subst hik
    rw [coeff_erase, smul_smul, Units.inv_mul, one_smul, Finset.insert_erase (Finset.mem_univ _)]
  · rw [coeff_of_not_disjoint _ (by simp [hik]), zero_smul, smul_zero]

theorem cofactor_mul {y : Fin n → Fin n → B} (hy : IsFRT (R := R) (q := q) y) (i k : Fin n) :
    ∑ j, cofactor q y i j * y j k =
      if i = k then minor q y Finset.univ Finset.univ else 0 := by
  have h := laplace_row_right hy.transpose k (Finset.univ.erase i) Finset.univ
  have hs : ∀ j : Fin n, coeff (-(q : R)) (Finset.univ.erase j) {j} =
      (((signUnit q j)⁻¹ * (-q) ^ (n - 1) : Rˣ) : R) := fun j => by
    have := coeff_erase_mul (-(q : R)) j
    rw [coeff_erase] at this
    rw [Units.val_mul, Units.val_pow_eq_pow_val, Units.val_neg, ← this, Units.inv_mul_cancel_left]
  have h' : ∑ j, cofactor q y i j * y j k = (((signUnit q i) * ((-q) ^ (n - 1))⁻¹ : Rˣ) : R) •
      ∑ j, coeff (-(q : R)) (Finset.univ.erase j) {j} • (minor q (fun i j => y j i)
        (Finset.univ.erase i) (Finset.univ.erase j) * y j k) := by
    rw [Finset.smul_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [cofactor, hs, smul_mul_assoc, smul_smul, minor_transpose hy, ← Units.val_mul]
    rw [mul_assoc, mul_comm ((-q) ^ (n - 1))⁻¹, mul_inv_cancel_right]
  rw [h', ← h]
  split_ifs with hik
  · subst hik
    rw [hs, smul_smul, ← Units.val_mul, Finset.insert_erase (Finset.mem_univ _),
      minor_transpose hy]
    convert one_smul R _
    rw [Units.val_eq_one, mul_assoc, mul_comm ((-q) ^ (n - 1))⁻¹, mul_inv_cancel_right,
      mul_inv_cancel]
  · rw [coeff_of_not_disjoint _ (by simp [Ne.symm hik]), zero_smul, smul_zero]

/-- The determinant of an array with the FRT relations commutes with its entries. -/
theorem det_mul_comm {y : Fin n → Fin n → B} (hy : IsFRT (R := R) (q := q) y) (i j : Fin n) :
    minor q y Finset.univ Finset.univ * y i j = y i j * minor q y Finset.univ Finset.univ := by
  have h : ∑ k, (∑ l, y i l * cofactor q y l k) * y k j =
      ∑ l, y i l * ∑ k, cofactor q y l k * y k j := by
    simp only [Finset.sum_mul, Finset.mul_sum, mul_assoc]
    exact Finset.sum_comm
  simpa [mul_cofactor hy, cofactor_mul hy] using h

/-- **The quantum determinant is central**, for every `n`. -/
theorem qdet_mul_comm (a : OqMat R q n) : qdet R q n * a = a * qdet R q n := by
  have h : a ∈ Algebra.adjoin R (Set.range fun p : Fin n × Fin n => x R q n p.1 p.2) := by
    obtain ⟨a, rfl⟩ := RingQuot.mkAlgHom_surjective R (Rel R q n) a
    induction a using FreeAlgebra.induction with
    | grade0 r => rw [AlgHom.commutes]; exact Subalgebra.algebraMap_mem _ r
    | grade1 p => exact Algebra.subset_adjoin ⟨p, rfl⟩
    | mul a b ha hb => rw [map_mul]; exact mul_mem ha hb
    | add a b ha hb => rw [map_add]; exact add_mem ha hb
  induction h using Algebra.adjoin_induction with
  | mem a ha =>
    obtain ⟨p, rfl⟩ := ha
    exact det_mul_comm (isFRT_x R q n) p.1 p.2
  | algebraMap r => exact (Algebra.commutes r _).symm
  | add a b _ _ ha hb => rw [mul_add, add_mul, ha, hb]
  | mul a b _ _ ha hb => rw [← mul_assoc, ha, mul_assoc, hb, mul_assoc]

end QOU.AlgebraicSubstrate.OqMat
