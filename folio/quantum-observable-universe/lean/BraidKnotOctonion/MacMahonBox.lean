/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import BraidKnotOctonion.PrincipalSchurHook
import MathlibExt.PPartitionReciprocity

/-!
# MacMahon's box formula and the `q`-Ehrhart polynomial of a product of two chains

Let `A_a × A_b` be the product of two chains with `a` and `b` elements. An increasing colouring of
it with values in `{0, …, k}` is a plane partition in a box of size `a × b × k`.

* `macMahon`: over every commutative ring and for every `q` in it,
  `∏ [i + j - 1] · Σ q^|σ| = ∏ [i + j - 1 + k]`, over `1 ≤ i ≤ a` and `1 ≤ j ≤ b`.
* `qEhrhart_grid` (Chapoton, arXiv 1301.1844, Proposition 4.12): the `q`-Ehrhart polynomial of
  `A_a × A_b` is `∏ ([i + j - 1] + q^(i + j - 1) x) / [i + j - 1]`.

If `i` is added to the row `i` of a colouring, for `i` from `0`, and the rows and columns are
reversed, the result is a reverse semistandard tableau of rectangular shape with entries below
`k + a`. So the sum is a Schur polynomial at `1, q, …, q^(k + a - 1)`, and the hook formula for its
value, `PrincipalSchur.hook_mul_bsum_principal`, gives the product.
-/

set_option autoImplicit false

namespace QOU.Mathlib.MacMahonBox

open Finset Polynomial YoungDiagram QOU.Mathlib.RSSYTSchur QOU.Mathlib.PrincipalSchur
  MathlibExt.PPartitionLinearExtension MathlibExt.OrderPolytopeQEhrhart
  MathlibExt.ChapotonNewtonConjecture MathlibExt.QEhrhartPolynomial MajStandardization

variable {a b : ℕ}

/-! ### The rectangle -/

/-- The rectangular diagram with `a` rows and `b` columns. -/
def rect (a b : ℕ) : YoungDiagram where
  cells := range a ×ˢ range b
  isLowerSet := by
    intro c d hdc hc
    simp only [coe_product, coe_range, Set.mem_prod, Set.mem_Iio] at hc ⊢
    exact ⟨lt_of_le_of_lt hdc.1 hc.1, lt_of_le_of_lt hdc.2 hc.2⟩

theorem mem_rect {c : ℕ × ℕ} : c ∈ rect a b ↔ c.1 < a ∧ c.2 < b := by
  rw [← mem_cells]; simp [rect]

theorem mem_rect_cells {c : ℕ × ℕ} : c ∈ (rect a b).cells ↔ c.1 < a ∧ c.2 < b := by simp [rect]

theorem rowLen_rect {i : ℕ} (hi : i < a) : (rect a b).rowLen i = b :=
  rowLen_eq_of_mem_iff' fun j => by rw [mem_rect]; exact and_iff_right hi

theorem rowLen_rect_of_le {i : ℕ} (hi : a ≤ i) : (rect a b).rowLen i = 0 :=
  rowLen_eq_of_mem_iff' fun j => by rw [mem_rect]; simp only; omega

theorem colLen_rect {j : ℕ} (hj : j < b) : (rect a b).colLen j = a := by
  have h : ∀ i, i < (rect a b).colLen j ↔ i < a := fun i => by
    rw [← mem_iff_lt_colLen, mem_rect]; exact and_iff_left hj
  have h1 := h a
  have h2 := h ((rect a b).colLen j)
  omega

theorem colLen_rect_le (j : ℕ) : (rect a b).colLen j ≤ a := by
  by_contra h
  have := (mem_rect (a := a) (b := b) (c := (a, j))).1 (mem_iff_lt_colLen.2 (not_le.1 h))
  exact lt_irrefl _ this.1

/-! ### Elements of the grid and cells -/

/-- The order on `Fin (a * b)` as the product of two chains. -/
def grid (a b : ℕ) (x y : Fin (a * b)) : Prop :=
  (finProdFinEquiv.symm x).1 ≤ (finProdFinEquiv.symm y).1 ∧
    (finProdFinEquiv.symm x).2 ≤ (finProdFinEquiv.symm y).2

instance : DecidableRel (grid a b) := fun _ _ => instDecidableAnd

/-- The first coordinate. -/
def row (x : Fin (a * b)) : ℕ := (finProdFinEquiv.symm x).1

/-- The second coordinate. -/
def col (x : Fin (a * b)) : ℕ := (finProdFinEquiv.symm x).2

theorem row_lt (x : Fin (a * b)) : row x < a := (finProdFinEquiv.symm x).1.2

theorem col_lt (x : Fin (a * b)) : col x < b := (finProdFinEquiv.symm x).2.2

theorem grid_iff {x y : Fin (a * b)} : grid a b x y ↔ row x ≤ row y ∧ col x ≤ col y := Iff.rfl

theorem ext_grid {x y : Fin (a * b)} (h1 : row x = row y) (h2 : col x = col y) : x = y :=
  finProdFinEquiv.symm.injective (Prod.ext (Fin.ext h1) (Fin.ext h2))

/-- The element `(i, j)` and the cell `(a - 1 - i, b - 1 - j)`. -/
def cell : Fin (a * b) ≃ Cell (rect a b) where
  toFun x := ⟨(a - 1 - row x, b - 1 - col x), mem_rect_cells.2 (by
    have := row_lt x; have := col_lt x; simp only; omega)⟩
  invFun c := finProdFinEquiv (⟨a - 1 - c.1.1, by have := mem_rect_cells.1 c.2; omega⟩,
    ⟨b - 1 - c.1.2, by have := mem_rect_cells.1 c.2; omega⟩)
  left_inv x := by
    have h1 := row_lt x
    have h2 := col_lt x
    refine ext_grid ?_ ?_
    · simp only [row, Equiv.symm_apply_apply] at h1 ⊢; omega
    · simp only [col, Equiv.symm_apply_apply] at h2 ⊢; omega
  right_inv c := by
    have h := mem_rect_cells.1 c.2
    refine Subtype.ext (Prod.ext ?_ ?_)
    · simp only [row, Equiv.symm_apply_apply]; omega
    · simp only [col, Equiv.symm_apply_apply]; omega

theorem cell_fst (x : Fin (a * b)) : (cell x).1.1 = a - 1 - row x := rfl

theorem cell_snd (x : Fin (a * b)) : (cell x).1.2 = b - 1 - col x := rfl

/-- In a reverse tableau the entry drops by at least one for each row. -/
theorem add_row_le {μ : YoungDiagram} {M : ℕ} {T : Cell μ → Fin M} (hT : IsBT T) (c : Cell μ) :
    ∀ (r j : ℕ) (h : (r, j) ∈ μ.cells), c.1.1 ≤ r → c.1.2 ≤ j →
      (T ⟨(r, j), h⟩ : ℕ) + (r - c.1.1) ≤ T c := by
  intro r j h hr hj
  induction r, hr using Nat.le_induction with
  | base =>
    rcases eq_or_lt_of_le hj with rfl | hj
    · simp
    · have := hT.1 c ⟨(c.1.1, j), h⟩ rfl hj
      simp only at this; omega
  | succ r hr ih =>
    have h' : (r, j) ∈ μ.cells := by
      rw [mem_cells] at h ⊢; exact μ.up_left_mem (Nat.le_succ r) le_rfl h
    have h1 := hT.2 ⟨(r, j), h'⟩ ⟨(r + 1, j), h⟩ rfl (Nat.lt_succ_self r)
    have h2 := ih h'
    simp only at h1; omega

variable {R : Type*} [CommRing R]

/-- **Colourings are tableaux.** -/
theorem sum_partitions_eq_bsum (q : R) (k : ℕ) :
    q ^ (∑ x : Fin (a * b), row x) *
        ∑ σ ∈ partitions (fun x y => grid a b y x) k, q ^ ∑ x, σ x =
      bsum (rect a b) (k + a) (fun i : Fin (k + a) => q ^ (i : ℕ)) := by
  rw [bsum, mul_sum]
  refine sum_nbij' (fun σ c => ⟨min (σ (cell.symm c)) k + row (cell.symm c), ?_⟩)
    (fun T x => (T (cell x) : ℕ) - row x) ?_ ?_ ?_ ?_ ?_
  · have := row_lt (cell.symm c); omega
  · intro σ hσ
    obtain ⟨h1, h2⟩ := mem_partitions.1 hσ
    simp only [mem_filter, mem_univ, true_and]
    refine ⟨fun c c' hr hc => ?_, fun c c' hc hr => ?_⟩
    all_goals
      obtain ⟨x, rfl⟩ := cell.surjective c
      obtain ⟨y, rfl⟩ := cell.surjective c'
      rw [cell_fst, cell_fst] at hr
      rw [cell_snd, cell_snd] at hc
      simp only [Equiv.symm_apply_apply]
      have hx := row_lt x; have hy := row_lt y; have hx' := col_lt x; have hy' := col_lt y
      have h3 := h2 x y (grid_iff.2 ⟨by omega, by omega⟩)
      omega
  · intro T hT
    have hT : IsBT T := by simpa only [mem_filter, mem_univ, true_and] using hT
    refine mem_partitions.2 ⟨fun x => ?_, fun x y hxy => ?_⟩
    · have h0 : (0, (cell x).1.2) ∈ (rect a b).cells := by
        have := mem_rect_cells.1 (cell x).2
        exact mem_rect_cells.2 ⟨by simp only; omega, this.2⟩
      have h1 : (T (cell x) : ℕ) + (a - 1 - row x - 0) ≤ T ⟨_, h0⟩ :=
        add_row_le hT ⟨_, h0⟩ _ _ (cell x).2 (Nat.zero_le _) le_rfl
      have h2 := (T ⟨_, h0⟩).2
      have h3 := row_lt x
      simp only; omega
    · obtain ⟨h1, h2⟩ := grid_iff.1 hxy
      have hx := row_lt x; have hy := row_lt y; have hx' := col_lt x; have hy' := col_lt y
      have h3 : (T (cell y) : ℕ) + (a - 1 - row y - (a - 1 - row x)) ≤ T (cell x) :=
        add_row_le hT (cell x) _ _ (cell y).2 (Nat.sub_le_sub_left h1 _)
          (Nat.sub_le_sub_left h2 (b - 1))
      simp only; omega
  · intro σ hσ
    ext x
    have h1 := (mem_partitions.1 hσ).1 x
    simp only [Equiv.symm_apply_apply]; omega
  · intro T hT
    have hT : IsBT T := by simpa only [mem_filter, mem_univ, true_and] using hT
    funext c
    obtain ⟨x, rfl⟩ := cell.surjective c
    refine Fin.ext ?_
    simp only [Equiv.symm_apply_apply]
    have hx := row_lt x
    have h0 : (0, (cell x).1.2) ∈ (rect a b).cells :=
      mem_rect_cells.2 ⟨by simp only; omega, (mem_rect_cells.1 (cell x).2).2⟩
    have hl : (a - 1, (cell x).1.2) ∈ (rect a b).cells :=
      mem_rect_cells.2 ⟨by simp only; omega, (mem_rect_cells.1 (cell x).2).2⟩
    have h1 : (T (cell x) : ℕ) + (a - 1 - row x - 0) ≤ T ⟨_, h0⟩ :=
      add_row_le hT ⟨_, h0⟩ _ _ (cell x).2 (Nat.zero_le _) le_rfl
    have h2 := (T ⟨_, h0⟩).2
    have h3 : (T ⟨_, hl⟩ : ℕ) + (a - 1 - (a - 1 - row x)) ≤ T (cell x) :=
      add_row_le hT (cell x) _ _ hl (Nat.sub_le _ _) le_rfl
    omega
  · intro σ hσ
    rw [prod_pow_eq_pow_sum, ← pow_add, ← Equiv.sum_comp cell, ← sum_add_distrib]
    refine congrArg _ (sum_congr rfl fun x _ => ?_)
    have h1 := (mem_partitions.1 hσ).1 x
    simp only [Equiv.symm_apply_apply]; omega

/-! ### The product formula -/

theorem sum_row : ∑ x : Fin (a * b), row x = ∑ i ∈ range a, i * b := by
  rw [← Equiv.sum_comp finProdFinEquiv, Fintype.sum_prod_type]
  simp only [row, Equiv.symm_apply_apply, sum_const, card_univ, Fintype.card_fin, smul_eq_mul]
  rw [Fin.sum_univ_eq_sum_range (fun i => b * i)]
  exact sum_congr rfl fun i _ => mul_comm _ _

theorem eExp_rect (k : ℕ) : eExp (k + a) (rect a b) = ∑ i ∈ range a, i * b := by
  rw [eExp, ← sum_subset (range_subset_range.2 (Nat.le_add_left a k)) fun i _ hi => ?_]
  · exact sum_congr rfl fun i hi => by rw [rowLen_rect (mem_range.1 hi)]
  · rw [rowLen_rect_of_le (not_lt.1 fun h => hi (mem_range.2 h)), mul_zero]

/-- **MacMahon's box formula**, over every commutative ring. -/
theorem macMahon (q : R) (a b k : ℕ) :
    (∏ i ∈ range a, ∏ j ∈ range b, ∑ t ∈ range (i + j + 1), q ^ t) *
        ∑ σ ∈ partitions (fun x y => grid a b y x) k, q ^ ∑ x, σ x =
      ∏ i ∈ range a, ∏ j ∈ range b, ∑ t ∈ range (i + j + 1 + k), q ^ t := by
  -- the case of the variable of `ℤ[q]`
  have hX : (∏ i ∈ range a, ∏ j ∈ range b, ∑ t ∈ range (i + j + 1), (X : ℤ[X]) ^ t) *
        ∑ σ ∈ partitions (fun x y => grid a b y x) k, (X : ℤ[X]) ^ ∑ x, σ x =
      ∏ i ∈ range a, ∏ j ∈ range b, ∑ t ∈ range (i + j + 1 + k), (X : ℤ[X]) ^ t := by
    have h1X : ∀ n : ℕ, 0 < n → (1 : ℤ[X]) - X ^ n ≠ 0 := fun n hn h => by
      have := congrArg (Polynomial.eval 0) h
      simp [hn.ne'] at this
    have h := hook_mul_bsum_principal (X : ℤ[X]) X_ne_zero h1X (k + a) (rect a b)
      ((colLen_rect_le 0).trans (Nat.le_add_left a k))
    rw [← sum_partitions_eq_bsum, sum_row, eExp_rect, mul_left_comm] at h
    have h := mul_left_cancel₀ (pow_ne_zero _ X_ne_zero) h
    have hhook : ∏ c ∈ (rect a b).cells,
        ((1 : ℤ[X]) - X ^ QOU.QBeta.WenzlWeight.hook (rect a b) c) =
        ∏ i ∈ range a, ∏ j ∈ range b, (1 - X ^ (i + j + 1)) := by
      rw [show (rect a b).cells = range a ×ˢ range b from rfl, prod_product, ← prod_range_reflect]
      refine prod_congr rfl fun i hi => ?_
      rw [← prod_range_reflect]
      refine prod_congr rfl fun j hj => ?_
      have hi := mem_range.1 hi
      have hj := mem_range.1 hj
      rw [QOU.QBeta.WenzlWeight.hook, rowLen_rect (by omega), colLen_rect (by omega)]
      congr 2; omega
    have hcont : ∏ i ∈ range (k + a), ∏ t ∈ range ((rect a b).rowLen i),
        ((1 : ℤ[X]) - X ^ (k + a - i + t)) =
        ∏ i ∈ range a, ∏ j ∈ range b, (1 - X ^ (i + j + 1 + k)) := by
      rw [← prod_subset (range_subset_range.2 (Nat.le_add_left a k)) fun i _ hi => by
        rw [rowLen_rect_of_le (not_lt.1 fun h => hi (mem_range.2 h)), range_zero, prod_empty],
        ← prod_range_reflect]
      refine prod_congr rfl fun i hi => ?_
      have hi := mem_range.1 hi
      rw [rowLen_rect (by omega)]
      refine prod_congr rfl fun j _ => ?_
      congr 2; omega
    rw [hhook, hcont] at h
    have hg : ∀ f : ℕ → ℕ → ℕ, ∏ i ∈ range a, ∏ j ∈ range b, ((1 : ℤ[X]) - X ^ f i j) =
        ((1 - X) ^ b) ^ a * ∏ i ∈ range a, ∏ j ∈ range b, ∑ t ∈ range (f i j), X ^ t := fun f => by
      rw [← card_range a, ← prod_const, card_range, ← prod_mul_distrib]
      refine prod_congr rfl fun i _ => ?_
      rw [← card_range b, ← prod_const, card_range, ← prod_mul_distrib]
      exact prod_congr rfl fun j _ => (mul_neg_geom_sum _ _).symm
    rw [hg, hg, mul_assoc] at h
    have h1 : (1 : ℤ[X]) - X ≠ 0 := by simpa using h1X 1 one_pos
    exact mul_left_cancel₀ (pow_ne_zero _ (pow_ne_zero _ h1)) h
  have h := congrArg (ev q) hX
  simpa only [map_mul, map_prod, map_sum, map_pow, ev_X] using h

/-- The `q`-Ehrhart polynomial of `A_a × A_b`:
`∏ ([i + j + 1] + q^(i + j + 1) x) / [i + j + 1]`, with `i` and `j` from `0`. -/
noncomputable def gridPoly (a b : ℕ) : (RatFunc ℚ)[X] :=
  ∏ i ∈ range a, ∏ j ∈ range b, C (qz ratQ ((i + j + 1 : ℕ) : ℤ))⁻¹ *
    (C (qz ratQ ((i + j + 1 : ℕ) : ℤ)) + C ((ratQ : RatFunc ℚ) ^ (i + j + 1)) * X)

/-- **Chapoton, Proposition 4.12.** The product is the `q`-Ehrhart polynomial of `A_a × A_b`, and
the only one. -/
theorem qEhrhart_grid (a b : ℕ) : IsQEhrhart (grid a b) (gridPoly a b) ∧
    ∀ E, IsQEhrhart (grid a b) E → E = gridPoly a b := by
  have h1 : IsQEhrhart (grid a b) (gridPoly a b) := fun k => by
    have hne : ∀ i j : ℕ, qz ratQ ((i + j + 1 : ℕ) : ℤ) ≠ 0 := fun i j h =>
      absurd (qz_ratQ_injective (h.trans (by simp : (0 : RatFunc ℚ) = qz ratQ ((0 : ℕ) : ℤ))))
        (Nat.succ_ne_zero _)
    have h2 := macMahon (ratQ : RatFunc ℚ) a b k
    simp_rw [← qz_natCast] at h2
    rw [weight_eq, gridPoly, eval_prod]
    simp_rw [eval_prod, eval_mul, eval_add, eval_mul, eval_C, eval_X]
    have h3 : ∀ i j : ℕ, qz ratQ ((i + j + 1 : ℕ) : ℤ) + (ratQ : RatFunc ℚ) ^ (i + j + 1) *
        qz ratQ (k : ℤ) = qz ratQ ((i + j + 1 + k : ℕ) : ℤ) := fun i j => by
      rw [Nat.cast_add (i + j + 1) k, qz_add, zpow_natCast, Units.val_pow_eq_pow_val]
    simp_rw [h3, prod_mul_distrib]
    rw [← h2, ← mul_assoc, ← prod_mul_distrib, prod_eq_one fun i _ => ?_, one_mul]
    rw [← prod_mul_distrib]
    exact prod_eq_one fun j _ => inv_mul_cancel₀ (hne i j)
  refine ⟨h1, fun E hE => ?_⟩
  refine eq_of_infinite_eval_eq _ _ ((Set.infinite_range_of_injective qz_ratQ_injective).mono ?_)
  rintro _ ⟨n, rfl⟩
  exact (hE n).trans (h1 n).symm

end QOU.Mathlib.MacMahonBox
