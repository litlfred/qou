import CompactQuantumMetrics.OqSLStrand
import MathlibExt.KoszulPair.NoSelfPairing

/-!
# The crossing form of `O_q(SL_n)`
-/

set_option autoImplicit false

open TensorProduct MulOpposite

namespace QOU.AlgebraicSubstrate.OqMat

open MathlibExt.KoszulPair

variable {R : Type*} [CommRing R] {n : ℕ} (q r : Rˣ)

/-- The matrix of the crossing with the standard array: `(l, j) ↦ R(x_ki, x_lj)`. -/
def crossMat (k i : Fin n) : Matrix (Fin n) (Fin n) R := Matrix.of fun l j => crossing q r i j l k

theorem crossMat_self (i : Fin n) : crossMat q r i i = Matrix.diagonal fun l => if l = i then (r * q : R) else r := by
  ext l j
  rcases eq_or_ne l j with rfl | h
  · rcases eq_or_ne l i with rfl | h'
    · simp [crossMat, crossing]
    · simp [crossMat, crossing, h', h'.symm]
  · rw [Matrix.diagonal_apply_ne _ h]
    rcases eq_or_ne i j with rfl | h'
    · simp [crossMat, crossing, h]
    · simp [crossMat, crossing, h, h']

/-- The scale of the off-diagonal entries. -/
def offScale (k i : Fin n) : R := if i < k then r * (q - (q⁻¹ : Rˣ)) else 0

theorem offScale_eq_zero {k i : Fin n} (h : ¬ i < k) : offScale q r k i = 0 := ite_eq_right h

theorem crossMat_ne {k i : Fin n} (h : k ≠ i) : crossMat q r k i = Matrix.single i k (offScale q r k i) := by
  ext l j
  rw [Matrix.single_apply]
  simp only [crossMat, crossing, Matrix.of_apply, h, and_false, ite_false, zero_add, offScale]
  by_cases h1 : l = i
  · by_cases h2 : k = j
    · subst h1 h2; simp
    · simp [h1, h2]
  · simp [h1, Ne.symm h1]

section Single

variable (d : Fin n → R) (a b : Fin n) (c : R)

theorem diagonal_mul_single' : Matrix.diagonal d * Matrix.single a b c = Matrix.single a b (d a * c) := by
  ext i j; rw [Matrix.diagonal_mul, Matrix.single_apply, Matrix.single_apply]
  split_ifs with h
  · rw [h.1]
  · rw [mul_zero]

theorem single_mul_diagonal' : Matrix.single a b c * Matrix.diagonal d = Matrix.single a b (c * d b) := by
  ext i j; rw [Matrix.mul_diagonal, Matrix.single_apply, Matrix.single_apply]
  split_ifs with h
  · rw [h.2]
  · rw [zero_mul]

end Single

/-- **The crossing matrices satisfy the FRT relations.** -/
theorem isFRT_crossMat : IsFRT (R := R) (q := q) (crossMat (n := n) q r) where
  row {i j l} h := by
    rcases eq_or_ne i j with rfl | hj
    · rw [crossMat_ne q r h.ne, offScale_eq_zero q r h.not_gt]; simp
    · rcases eq_or_ne i l with rfl | hl
      · rw [crossMat_ne q r hj, crossMat_self, single_mul_diagonal', diagonal_mul_single', Matrix.smul_single]
        congr 1; simp [hj.symm]; ring
      · rw [crossMat_ne q r hj, crossMat_ne q r hl, Matrix.single_mul_single_of_ne _ _ _ _ hl,
          Matrix.single_mul_single_of_ne _ _ _ _ hj, smul_zero]
  col {i k j} h := by
    rcases eq_or_ne i j with rfl | hi
    · rw [crossMat_ne q r h.ne', crossMat_self, single_mul_diagonal', diagonal_mul_single', Matrix.smul_single]
      congr 1; simp [h.ne']; ring
    · rcases eq_or_ne k j with rfl | hk
      · rw [crossMat_ne q r h.ne, offScale_eq_zero q r h.not_gt]; simp
      · rw [crossMat_ne q r hi, crossMat_ne q r hk, Matrix.single_mul_single_of_ne _ _ _ _ hi,
          Matrix.single_mul_single_of_ne _ _ _ _ hk, smul_zero]
  anti {i k j l} h h' := by
    rcases eq_or_ne i j with rfl | hi
    · rw [crossMat_ne q r (h'.trans h).ne', crossMat_self, single_mul_diagonal', diagonal_mul_single']
      congr 1; simp [h'.ne, h.ne']; ring
    · by_cases hj : j < i
      · rw [crossMat_ne q r hi, crossMat_ne q r (h'.trans (hj.trans h)).ne', Matrix.single_mul_single_of_ne _ _ _ _
          (h'.trans hj).ne', Matrix.single_mul_single_of_ne _ _ _ _ (hj.trans h).ne']
      · rw [crossMat_ne q r hi, offScale_eq_zero q r hj]; simp
  diag {i k j l} h h' := by
    rcases eq_or_ne i j with rfl | hi
    · rw [crossMat_ne q r h'.ne, offScale_eq_zero q r h'.not_gt]
      rcases eq_or_ne k l with rfl | hk
      · rw [crossMat_self, crossMat_self, Matrix.diagonal_mul_diagonal, Matrix.diagonal_mul_diagonal]
        simp [mul_comm]
      · rw [crossMat_ne q r hk, crossMat_self, single_mul_diagonal', diagonal_mul_single']
        simp [h'.ne', h.ne', mul_comm]
    · rcases eq_or_ne k l with rfl | hk
      · rw [crossMat_ne q r h.ne, offScale_eq_zero q r h.not_gt, crossMat_ne q r hi, crossMat_self, single_mul_diagonal',
          diagonal_mul_single']
        simp [h'.ne, h.ne, mul_comm]
      · by_cases hj : j < i
        · rw [crossMat_ne q r hi, crossMat_ne q r hk, Matrix.single_mul_single_of_ne _ _ _ _ (hj.trans h).ne', zero_add]
          rcases eq_or_ne i l with rfl | hl
          · rw [crossMat_ne q r (hj.trans h).ne', crossMat_self, Matrix.single_mul_single_same, diagonal_mul_single',
              Matrix.smul_single]
            congr 1; simp [offScale, hj, h, hj.trans h, hj.ne]; ring
          · rw [Matrix.single_mul_single_of_ne _ _ _ _ hl, crossMat_ne q r hl, crossMat_ne q r (hj.trans h).ne',
              Matrix.single_mul_single_of_ne _ _ _ _ hi, smul_zero]
        · rw [crossMat_ne q r hi, offScale_eq_zero q r hj, crossMat_ne q r (fun e => hj (e ▸ h') : i ≠ l),
            offScale_eq_zero q r fun e => hj (h'.trans e)]
          simp

/-- A triangular array with the FRT relations has the determinant of its diagonal. -/
theorem det_of_lower {B : Type*} [Ring B] [Algebra R B] (y : Fin n → Fin n → B) (hy : ∀ k i, k < i → y k i = 0) :
    minor q y Finset.univ Finset.univ = (List.ofFn fun i => y i i).prod := by
  rw [det_eq_sum_perm, Finset.sum_eq_single 1]
  · have h0 : inversions (1 : Equiv.Perm (Fin n)) = 0 := by
      rw [inversions, Finset.filter_false_of_mem, Finset.card_empty]
      rintro ⟨a, b⟩ - ⟨h1, h2⟩
      exact lt_asymm h1 h2
    rw [h0, pow_zero, one_smul]; rfl
  · intro σ _ hσ
    obtain ⟨i, hi⟩ : ∃ i, i < σ i := by
      by_contra hc
      push Not at hc
      have key : ∀ (m : ℕ) (i : Fin n), (i : ℕ) = m → σ i = i := fun m => by
        induction m using Nat.strong_induction_on with
        | _ m ih =>
          intro i him
          refine (hc i).eq_or_lt.resolve_right fun hlt => hlt.ne (σ.injective (ih _ ?_ (σ i) rfl))
          rw [← him]; exact hlt
      exact hσ (Equiv.ext fun i => key i i rfl)
    have h0 : (0 : B) ∈ List.ofFn fun i => y i (σ i) := (List.mem_ofFn' _ _).2 ⟨i, hy _ _ hi⟩
    rw [List.prod_eq_zero h0, smul_zero]
  · simp

theorem crossMat_det (hr : (r : R) ^ n * q = 1) : minor q (crossMat (n := n) q r) Finset.univ Finset.univ = 1 := by
  rw [det_of_lower q _ fun k i h => by rw [crossMat_ne q r h.ne, offScale_eq_zero q r h.not_gt, Matrix.single_zero]]
  simp only [crossMat_self]
  have h : ∀ (m : ℕ) (d : Fin m → Fin n → R), (List.ofFn fun i => Matrix.diagonal (d i)).prod =
      Matrix.diagonal fun l => ∏ i, d i l := fun m d => by
    induction m with
    | zero => simp
    | succ m ih => rw [List.ofFn_succ, List.prod_cons, ih, Matrix.diagonal_mul_diagonal]; simp [Fin.prod_univ_succ]
  rw [h, ← Matrix.diagonal_one]
  congr 1
  funext l
  have h1 : ∀ i : Fin n, (if l = i then (r * q : R) else r) = r * if l = i then (q : R) else 1 := fun i => by
    split_ifs <;> simp
  simp only [h1, Finset.prod_mul_distrib, Finset.prod_ite_eq, Finset.mem_univ, ite_true, Finset.prod_const,
    Finset.card_univ, Fintype.card_fin, hr]

/-- An algebra map out of `O_q(M_n)` sends the determinant to the determinant of the array. -/
theorem lift_qdet {B : Type*} [Ring B] [Algebra R B] {y : Fin n → Fin n → B} (hy : IsFRT (R := R) (q := q) y) :
    lift y hy (qdet R q n) = minor q y Finset.univ Finset.univ := by
  rw [qdet_eq_sum_perm, det_eq_sum_perm, map_sum]
  refine Finset.sum_congr rfl fun σ _ => ?_
  rw [map_smul, map_list_prod, List.map_ofFn]
  simp only [Function.comp_def, lift_x]

/-- **The first slot of the crossing form**: `x ↦ R(x, x_lj)`, an algebra map to matrices. -/
noncomputable def slotHom (hr : (r : R) ^ n * q = 1) : OqSL R q n →ₐ[R] Matrix (Fin n) (Fin n) R :=
  slLift (lift _ (isFRT_crossMat q r)) ((lift_qdet q _).trans (crossMat_det q r hr))

end QOU.AlgebraicSubstrate.OqMat
