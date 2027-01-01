import HeckeTemperleyLieb.PlancherelFirstMoment.Correlation
import HeckeTemperleyLieb.PlancherelFirstMoment.YoungBridge
import MathlibContrib.QuantumAlgebra.YoungDiagramCells
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Data.Nat.Choose.Vandermonde
import Mathlib.Data.Nat.Choose.Central

/-!
# The hook sum as a constant term

For a Young diagram `μ` let `M_μ = Σ_□ T^{c(□)}`, a Laurent polynomial. The constant term of
`M_μ(T) · M_μ(T⁻¹)` counts pairs of boxes with the same content, and with
`Λ(T^c) = |c|` one has

`Σ_{(i,j) ∈ μ} (i + j + 1) = CT(M_μ(T) M_μ(T⁻¹)) + Λ(M_μ)`.

The left side is the sum of the hook lengths. Applying the two functionals to the correlations of
`Correlation.lean` gives `sum_dim_hook_power`: an exact finite formula for
`Σ_{μ ⊢ m+3} f^μ · (hook sum of μ) · (3-cycle function of μ)`.
-/

namespace QOU.PlancherelFirstMoment

open Finset Function LaurentPolynomial YoungDiagram QOU.Mathlib

/-! ## Two functionals on Laurent polynomials -/

/-- The constant term. -/
noncomputable def constTerm : ℤ[T;T⁻¹] →+ ℤ :=
  (Finsupp.applyAddHom 0).comp AddMonoidAlgebra.coeffAddEquiv.toAddMonoidHom

/-- The functional `T^c ↦ |c|`. -/
noncomputable def absMoment : ℤ[T;T⁻¹] →+ ℤ :=
  (Finsupp.liftAddHom fun c => AddMonoidHom.mulLeft |c|).comp
    AddMonoidAlgebra.coeffAddEquiv.toAddMonoidHom

theorem constTerm_C_mul_T (a c : ℤ) : constTerm (C a * T c) = if c = 0 then a else 0 := by
  rw [← single_eq_C_mul_T]
  show Finsupp.single c a 0 = _
  rw [Finsupp.single_apply]

theorem absMoment_C_mul_T (a c : ℤ) : absMoment (C a * T c) = |c| * a := by
  rw [← single_eq_C_mul_T]
  show Finsupp.liftAddHom _ (Finsupp.single c a) = _
  rw [Finsupp.liftAddHom_apply_single]; rfl

theorem constTerm_C_mul (a : ℤ) (p : ℤ[T;T⁻¹]) : constTerm (C a * p) = a * constTerm p := by
  induction p using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [mul_add, map_add, map_add, hp, hq, mul_add]
  | C_mul_T c b =>
    rw [← mul_assoc, ← map_mul, constTerm_C_mul_T, constTerm_C_mul_T]; split_ifs <;> simp

theorem absMoment_C_mul (a : ℤ) (p : ℤ[T;T⁻¹]) : absMoment (C a * p) = a * absMoment p := by
  induction p using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [mul_add, map_add, map_add, hp, hq, mul_add]
  | C_mul_T c b => rw [← mul_assoc, ← map_mul, absMoment_C_mul_T, absMoment_C_mul_T]; ring

/-- `s = (T - 1)(T⁻¹ - 1)`. -/
noncomputable def sVar : ℤ[T;T⁻¹] := (T 1 - 1) * (T (-1) - 1)

theorem T_mul_T_neg : (T 1 : ℤ[T;T⁻¹]) * T (-1) = 1 := by rw [← T_add]; simp

/-- **Second difference of the absolute value.** -/
theorem absMoment_sVar_mul (p : ℤ[T;T⁻¹]) : absMoment (sVar * p) = -2 * constTerm p := by
  induction p using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [mul_add, map_add, map_add, hp, hq, mul_add]
  | C_mul_T c a =>
    have e : sVar * (C a * T c) = C (2 * a) * T c - C a * T (c + 1) - C a * T (c - 1) := by
      rw [map_mul, show (C (2 : ℤ) : ℤ[T;T⁻¹]) = 2 from rfl, sub_eq_add_neg c, T_add, T_add, sVar]
      linear_combination (C a * T c) * T_mul_T_neg
    rw [e, map_sub, map_sub, absMoment_C_mul_T, absMoment_C_mul_T, absMoment_C_mul_T,
      constTerm_C_mul_T]
    split_ifs with h
    · subst h; norm_num; ring
    · rcases lt_or_gt_of_ne h with h | h
      · rw [abs_of_neg h, abs_of_nonpos (by omega), abs_of_neg (by omega)]; ring
      · rw [abs_of_pos h, abs_of_pos (by omega), abs_of_nonneg (by omega)]; ring

theorem constTerm_sVar_pow (k : ℕ) : constTerm (sVar ^ k) = k.centralBinom := by
  have e : (sVar : ℤ[T;T⁻¹]) ^ k = ∑ j ∈ range (2 * k + 1),
      C ((-1 : ℤ) ^ k * ((-1) ^ (2 * k - j) * ((2 * k).choose j : ℤ))) * T ((j : ℤ) - k) := by
    have h1 : sVar = C (-1) * (T (-1) * (T 1 + C (-1)) ^ 2) := by
      rw [sVar, map_neg, map_one]
      linear_combination (T 1 - 1 : ℤ[T;T⁻¹]) * T_mul_T_neg
    rw [h1, mul_pow, mul_pow, ← pow_mul, add_pow, ← map_pow, T_pow, mul_sum, mul_sum]
    refine sum_congr rfl fun j _ => ?_
    rw [T_pow, ← map_pow, ← map_natCast (C : ℤ →+* ℤ[T;T⁻¹]), sub_eq_add_neg, T_add,
      map_mul, map_mul]
    have a1 : (j : ℤ) * 1 = j := by ring
    have a2 : (k : ℤ) * -1 = -k := by ring
    rw [a1, a2]
    ring
  rw [e, map_sum, sum_eq_single k]
  · rw [constTerm_C_mul_T, if_pos (by ring), show 2 * k - k = k by omega, ← mul_assoc, ← mul_pow]
    simp [Nat.centralBinom]
  · intro j _ hj
    rw [constTerm_C_mul_T, if_neg (by omega)]
  · intro h; simp at h; omega

/-! ## The hook sum -/

/-- The content of a box. -/
@[deprecated QOU.MathlibExt.YoungDiagramCells.content (since := "2026-12-30")]
def cont (x : ℕ × ℕ) : ℤ := (x.2 : ℤ) - x.1

/-- The content generating function of a diagram. -/
noncomputable def contentGen (μ : YoungDiagram) : ℤ[T;T⁻¹] := ∑ x ∈ μ.cells, T (cont x)

/-- Its image under `T ↦ T⁻¹`. -/
noncomputable def contentGenInv (μ : YoungDiagram) : ℤ[T;T⁻¹] := ∑ x ∈ μ.cells, T (-cont x)

/-- `Σ (i + j + 1)` over the boxes, which is the sum of the hook lengths. -/
def cellSum (μ : YoungDiagram) : ℤ := ∑ x ∈ μ.cells, ((x.1 : ℤ) + x.2 + 1)

theorem constTerm_T (c : ℤ) : constTerm (T c) = if c = 0 then 1 else 0 := by
  simpa using constTerm_C_mul_T 1 c

theorem absMoment_T (c : ℤ) : absMoment (T c) = |c| := by
  simpa using absMoment_C_mul_T 1 c

/-- Pairs of boxes on one diagonal, the first weakly before the second. -/
theorem card_diag_le (μ : YoungDiagram) {x : ℕ × ℕ} (hx : x ∈ μ.cells) :
    (μ.cells.filter fun y => cont x = cont y ∧ y.1 ≤ x.1).card = min x.1 x.2 + 1 := by
  have : (μ.cells.filter fun y => cont x = cont y ∧ y.1 ≤ x.1) =
      (range (min x.1 x.2 + 1)).image fun t => (x.1 - t, x.2 - t) := by
    ext ⟨a, b⟩
    simp only [mem_filter, mem_image, mem_range, Prod.mk.injEq]
    simp only [cont]
    constructor
    · rintro ⟨-, h, h'⟩
      exact ⟨x.1 - a, by omega, by omega, by omega⟩
    · rintro ⟨t, ht, rfl, rfl⟩
      exact ⟨μ.up_left_mem (by omega) (by omega) hx, by omega, by omega⟩
  rw [this, card_image_of_injOn, card_range]
  intro s hs t ht h
  simp only [coe_range, Set.mem_Iio, Prod.mk.injEq] at hs ht h
  omega

theorem card_diag_lt (μ : YoungDiagram) {x : ℕ × ℕ} (hx : x ∈ μ.cells) :
    (μ.cells.filter fun y => cont x = cont y ∧ y.1 < x.1).card = min x.1 x.2 := by
  have h := card_diag_le μ hx
  have e : (μ.cells.filter fun y => cont x = cont y ∧ y.1 ≤ x.1) =
      insert x (μ.cells.filter fun y => cont x = cont y ∧ y.1 < x.1) := by
    ext ⟨a, b⟩
    obtain ⟨c, d⟩ := x
    simp only [mem_filter, mem_insert, Prod.mk.injEq]
    simp only [cont]
    constructor
    · rintro ⟨h1, h2, h3⟩
      by_cases h4 : a = c
      · left; omega
      · right; exact ⟨h1, h2, by omega⟩
    · rintro (⟨rfl, rfl⟩ | ⟨h1, h2, h3⟩)
      · exact ⟨hx, rfl, le_rfl⟩
      · exact ⟨h1, h2, h3.le⟩
  rw [e, card_insert_of_notMem (by simp)] at h
  omega

/-- **The hook sum is a constant term.** -/
theorem cellSum_eq (μ : YoungDiagram) :
    cellSum μ = constTerm (contentGen μ * contentGenInv μ) + absMoment (contentGen μ) := by
  have h1 : constTerm (contentGen μ * contentGenInv μ) =
      ∑ x ∈ μ.cells, ∑ y ∈ μ.cells, if cont x = cont y then 1 else 0 := by
    rw [contentGen, contentGenInv, sum_mul_sum, map_sum]
    refine sum_congr rfl fun x _ => ?_
    rw [map_sum]
    refine sum_congr rfl fun y _ => ?_
    rw [← T_add, constTerm_T]
    exact if_congr (by omega) rfl rfl
  have h2 : ∑ x ∈ μ.cells, ∑ y ∈ μ.cells, (if cont x = cont y then (1 : ℤ) else 0) =
      ∑ x ∈ μ.cells, ((min x.1 x.2 + 1 : ℕ) : ℤ) + ∑ x ∈ μ.cells, ((min x.1 x.2 : ℕ) : ℤ) := by
    have split : ∀ x y : ℕ × ℕ, (if cont x = cont y then (1 : ℤ) else 0) =
        (if cont x = cont y ∧ y.1 ≤ x.1 then 1 else 0) +
          (if cont y = cont x ∧ x.1 < y.1 then 1 else 0) := by
      intro x y
      by_cases h : cont x = cont y
      · rcases le_or_gt y.1 x.1 with h' | h'
        · simp [h, h', not_lt.2 h']
        · simp [h, h', not_le.2 h']
      · simp [h, fun e : cont y = cont x => h e.symm]
        exact fun e => absurd e.symm h
    simp only [split, sum_add_distrib]
    congr 1
    · refine sum_congr rfl fun x hx => ?_
      rw [← card_diag_le μ hx, card_filter]; push_cast; rfl
    · rw [sum_comm]
      refine sum_congr rfl fun x hx => ?_
      rw [← card_diag_lt μ hx, card_filter]; push_cast; rfl
  rw [h1, h2, contentGen, map_sum, ← sum_add_distrib, ← sum_add_distrib, cellSum]
  refine sum_congr rfl fun x _ => ?_
  rw [absMoment_T, cont]
  rcases le_total x.1 x.2 with h | h
  · rw [min_eq_left h, abs_of_nonneg (by omega)]; push_cast; ring
  · rw [min_eq_right h, abs_of_nonpos (by omega)]; push_cast; ring

end QOU.PlancherelFirstMoment
