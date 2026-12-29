/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.FoxCalculusClosedBraid
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Algebra.Polynomial.Monic

/-!
# The Alexander polynomials of the lepton ladder

The Alexander polynomial of the closure of a coloured braid is the greatest common divisor of the first elementary
ideal of the Alexander matrix of Artin's presentation (`ClosedBraid.IsAlexander`). It is computed here for the word
`e = σ₀σ₁σ₀` and for every word `σ₀²ᵏσ₁⁻¹`, `k ≥ 0`; the words `μ` and `τ` are the cases `k = 2` and `k = 3`.

* `exists_alexander`: over `A[t₁^±]`, for a unit `t₂` of a commutative ring `A` with `t₂ − 1` regular, a closed braid
  whose colours are `t₁`, `t₂`, both used, has exactly one `Δ` with `mⱼ = (cⱼ − 1) Δ` for all `j`.
* `isAlexander_iff`: over a domain, the Alexander polynomials of that closure are the associates of `Δ`.
* `isAlexander_e`, `isAlexander_ladder`: they are `1` and `1 + t₁t₂ + ⋯ + (t₁t₂)ᵏ⁻¹`.

No hypothesis is left: Morton's formula is `ClosedBraid.morton`.
-/

set_option autoImplicit false

namespace QOU.BringsSurface.LeptonAlexander

open ClosedBraid Finset LaurentPolynomial

section Laurent

variable {A : Type*} [CommRing A]

/-- The unit `T`. -/
noncomputable def tee (A : Type*) [CommRing A] : A[T;T⁻¹]ˣ where
  val := T 1
  inv := T (-1)
  val_inv := by rw [← T_add, add_neg_cancel, T_zero]
  inv_val := by rw [← T_add, neg_add_cancel, T_zero]

/-- Evaluation at `T = 1`. -/
noncomputable def ev (A : Type*) [CommRing A] : A[T;T⁻¹] →+* A := eval₂ (RingHom.id A) 1

theorem ev_C (a : A) : ev A (C a) = a := eval₂_C _ _ a

theorem ev_T (n : ℤ) : ev A (T n) = 1 := by rw [ev, eval₂_T, one_zpow, Units.val_one]

theorem dvd_iff (f : A[T;T⁻¹]) : (tee A : A[T;T⁻¹]) - 1 ∣ f ↔ ev A f = 0 := by
  constructor
  · rintro ⟨g, rfl⟩
    rw [map_mul, map_sub, map_one]
    change (ev A (T 1) - 1) * _ = 0
    rw [ev_T, sub_self, zero_mul]
  · intro h
    have h1 : (tee A : A[T;T⁻¹]) - 1 ∣ f - C (ev A f) := by
      rw [← Ideal.mem_span_singleton, ← Ideal.Quotient.eq]
      set π := Ideal.Quotient.mk (Ideal.span {(tee A : A[T;T⁻¹]) - 1}) with hπ
      have h2 : Units.map π.toMonoidHom (tee A) = 1 := Units.ext (by
        change π (tee A) = 1
        rw [← map_one π, hπ, Ideal.Quotient.eq]
        exact Ideal.mem_span_singleton_self _)
      have h3 : ∀ n : ℤ, π (T n) = 1 := fun n => by
        have h4 : (T n : A[T;T⁻¹]) = ((tee A ^ n : A[T;T⁻¹]ˣ) : A[T;T⁻¹]) := by
          have h5 := isUnit_T (R := A)
          induction n using Int.induction_on with
          | zero => rw [zpow_zero, T_zero, Units.val_one]
          | succ m ih => rw [T_add, ih, zpow_add_one, Units.val_mul]; rfl
          | pred m ih => rw [sub_eq_add_neg, T_add, ih, ← sub_eq_add_neg, zpow_sub_one, Units.val_mul]; rfl
        have h5 := congrArg Units.val (map_zpow (Units.map π.toMonoidHom) (tee A) n)
        rw [h2, one_zpow, Units.val_one] at h5
        rw [h4]; exact h5
      induction f using LaurentPolynomial.induction_on' with
      | add p q hp hq =>
        have hall : ∀ g : A[T;T⁻¹], π g = π (C (ev A g)) := fun g => by
          induction g using LaurentPolynomial.induction_on' with
          | add p q hp hq => rw [map_add, hp, hq, map_add, map_add, map_add]
          | C_mul_T n a => rw [map_mul, h3, mul_one, map_mul, ev_T, mul_one, ev_C]
        exact hall _
      | C_mul_T n a => rw [map_mul, h3, mul_one, map_mul, ev_T, mul_one, ev_C]
    rwa [h, map_zero, sub_zero] at h1

theorem regular : IsLeftRegular ((tee A : A[T;T⁻¹]) - 1) := by
  refine isLeftRegular_iff_right_eq_zero_of_mul.2 fun f hf => ?_
  obtain ⟨n, p, hp⟩ := exists_T_pow f
  have h1 : Polynomial.toLaurent ((Polynomial.X - Polynomial.C 1) * p) = Polynomial.toLaurent 0 := by
    rw [map_mul, hp, map_sub, Polynomial.toLaurent_X, Polynomial.toLaurent_C, map_one, map_zero, ← mul_assoc]
    change ((tee A : A[T;T⁻¹]) - 1) * f * _ = 0
    rw [hf, zero_mul]
  have h2 : p = 0 := (Polynomial.monic_X_sub_C (1 : A)).isRegular.left (by
    simpa using Polynomial.toLaurent_injective h1)
  rw [h2, map_zero] at hp
  have h3 : f * T n * T (-n) = 0 := by rw [← hp, zero_mul]
  rwa [mul_T_assoc, add_neg_cancel, T_zero, mul_one] at h3

variable (t : Aˣ)

/-- The two colours `t₁ = T` and `t₂`. -/
noncomputable def col (b : Bool) : A[T;T⁻¹]ˣ := if b then Units.map (C : A →+* A[T;T⁻¹]).toMonoidHom t else tee A

theorem coprime (ht : IsLeftRegular ((t : A) - 1)) (x : A[T;T⁻¹])
    (h : (tee A : A[T;T⁻¹]) - 1 ∣ ((col t true : A[T;T⁻¹]) - 1) * x) : (tee A : A[T;T⁻¹]) - 1 ∣ x := by
  rw [dvd_iff, map_mul, map_sub, map_one] at h
  change (ev A (C (t : A)) - 1) * _ = 0 at h
  rw [ev_C] at h
  rw [dvd_iff]
  exact ht (h.trans (mul_zero _).symm)

variable {n : ℕ} {w : Word n} {s : Fin (n + 1) → Bool}

theorem final_comp {X Y : Type*} (f : X → Y) (w : Word n) (c : Fin (n + 1) → X) :
    final w (f ∘ c) = f ∘ final w c := by
  induction w generalizing c with
  | nil => rfl
  | cons g w ih =>
    have h : step g (f ∘ c) = f ∘ step g c := by
      refine funext fun k => ?_
      by_cases h1 : k = g.1.succ
      · subst h1; rw [Function.comp_apply, step, step, put_succ, put_succ]; rfl
      · by_cases h2 : k = g.1.castSucc
        · subst h2; rw [Function.comp_apply, step, step, put_castSucc, put_castSucc]; rfl
        · rw [Function.comp_apply, step, step, put_of_ne h2 h1, put_of_ne h2 h1]; rfl
    rw [final, h, ih]; rfl

/-- The Alexander polynomial exists and is unique, for every closed braid coloured by `t₁` and `t₂`, both used. -/
theorem exists_alexander (hs : final w s = s) (ht : IsLeftRegular ((t : A) - 1)) {a b : Fin (n + 1)}
    (ha : s a = false) (hb : s b = true) :
    ∃! Δ : A[T;T⁻¹], ∀ j, mainMinor w (col t ∘ s) j = ((col t (s j) : A[T;T⁻¹]) - 1) * Δ := by
  refine ClosedBraid.exists_alexander (a := a) (b := b) (by rw [final_comp, hs]) ?_ ?_
  · rw [Function.comp_apply, ha]; exact regular
  · rw [Function.comp_apply, Function.comp_apply, ha, hb]; exact coprime t ht

/-- The Alexander polynomials of the closure are the associates of `Δ`. -/
theorem isAlexander_iff [IsDomain A] (hs : final w s = s) (ht : (t : A) ≠ 1) {a b : Fin (n + 1)}
    (ha : s a = false) (hb : s b = true) {Δ : A[T;T⁻¹]}
    (h : ∀ j, mainMinor w (col t ∘ s) j = ((col t (s j) : A[T;T⁻¹]) - 1) * Δ) (Δ' : A[T;T⁻¹]) :
    IsAlexander w (col t ∘ s) Δ' ↔ Associated Δ' Δ := by
  have h0 : ∀ x : A[T;T⁻¹], ∀ y, (tee A : A[T;T⁻¹]) - 1 ∣ x * y →
      (tee A : A[T;T⁻¹]) - 1 ∣ x ∨ (tee A : A[T;T⁻¹]) - 1 ∣ y := fun x y h => by
    rw [dvd_iff, map_mul] at h
    rw [dvd_iff, dvd_iff]
    exact mul_eq_zero.1 h
  haveI : IsDomain A[T;T⁻¹] := inferInstance
  refine ClosedBraid.isAlexander_iff (a := a) (b := b) (by rw [final_comp, hs]) ?_ ?_ h Δ'
  · rw [Function.comp_apply, ha]
    refine ⟨fun h1 => one_ne_zero (regular (A := A) ?_), fun h1 => ?_, h0⟩
    · change ((tee A : A[T;T⁻¹]) - 1) * 1 = ((tee A : A[T;T⁻¹]) - 1) * 0
      rw [mul_one, mul_zero]; exact h1
    · exact one_ne_zero (ev_C (1 : A) ▸ (dvd_iff _).1 (h1.dvd (a := C (1 : A))))
  · rw [Function.comp_apply, Function.comp_apply, ha, hb]
    intro h1
    have h2 := (dvd_iff _).1 h1
    rw [map_sub, map_one] at h2
    change ev A (C (t : A)) - 1 = 0 at h2
    rw [ev_C] at h2
    exact ht (sub_eq_zero.1 h2)

/-- `Δ` from the principal minor of `1 − B(w)`. -/
theorem delta_of_minor (hs : final w s = s) (ht : IsLeftRegular ((t : A) - 1)) (h0 : s 0 = false)
    {Δ D : A[T;T⁻¹]} (h : ∀ j, mainMinor w (col t ∘ s) j = ((col t (s j) : A[T;T⁻¹]) - 1) * Δ)
    (hD : burauMinor w (col t ∘ s) = ((tee A : A[T;T⁻¹]) - 1) * D) : Δ = D := by
  have hc : final w (col t ∘ s) = col t ∘ s := by rw [final_comp, hs]
  have h2 : IsLeftRegular ((col t true : A[T;T⁻¹]) - 1) := by
    refine isLeftRegular_iff_right_eq_zero_of_mul.2 fun f hf => ?_
    have h4 : ((t : A) - 1) • f = 0 := by
      rw [LaurentPolynomial.smul_eq_C_mul, map_sub, map_one]; exact hf
    refine LaurentPolynomial.ext fun k => ht ?_
    have h3 : ((t : A) - 1) * f.coeff k = 0 := congrArg (fun g : A[T;T⁻¹] => g.coeff k) h4
    exact h3.trans (mul_zero _).symm
  have hr : ∀ j, IsLeftRegular (1 - ((col t ∘ s) j : A[T;T⁻¹])) := fun j x y hxy => by
    have h3 : IsLeftRegular ((col t (s j) : A[T;T⁻¹]) - 1) := by
      cases s j
      · exact regular
      · exact h2
    refine h3 ?_
    change (1 - (col t (s j) : A[T;T⁻¹])) * x = (1 - (col t (s j) : A[T;T⁻¹])) * y at hxy
    change ((col t (s j) : A[T;T⁻¹]) - 1) * x = ((col t (s j) : A[T;T⁻¹]) - 1) * y
    linear_combination -hxy
  refine regular (A := A) ?_
  change ((tee A : A[T;T⁻¹]) - 1) * Δ = ((tee A : A[T;T⁻¹]) - 1) * D
  rw [← hD, burauMinor_eq hc hr, h 0, h0]; rfl

end Laurent

section Words

variable {A : Type*} [CommRing A] (t : Aˣ)

/-- `σ₀σ₁σ₀`, with strands coloured `t₁, t₂, t₁`. -/
def wordE : Word 2 := [(0, true), (1, true), (0, true)]

def colsE : Fin 3 → Bool := ![false, true, false]

/-- `σ₀²ᵏσ₁⁻¹`, with strands coloured `t₁, t₂, t₂`. -/
def ladder : ℕ → Word 2
  | 0 => [(1, false)]
  | k + 1 => (0, true) :: (0, true) :: ladder k

def colsL : Fin 3 → Bool := ![false, true, true]

/-- `μ = σ₀⁴σ₁⁻¹` and `τ = σ₀⁶σ₁⁻¹`. -/
theorem ladder_words : ladder 2 = [(0, true), (0, true), (0, true), (0, true), (1, false)] ∧
    ladder 3 = [(0, true), (0, true), (0, true), (0, true), (0, true), (0, true), (1, false)] := ⟨rfl, rfl⟩

theorem final_e : final wordE colsE = colsE := by decide

theorem final_ladder (k : ℕ) : final (ladder k) colsL = colsL := by
  induction k with
  | zero => decide
  | succ k ih =>
    have h : step (0, true) (step (0, true) colsL) = colsL := by decide
    change final (ladder k) (step (0, true) (step (0, true) colsL)) = _
    rw [h, ih]

section Rows

variable {R : Type*} [CommRing R]

theorem put_zero {X : Type*} (a b : X) (Y : Fin 3 → X) : put (0 : Fin 2) a b Y = ![a, b, Y 2] := by
  refine funext fun k => ?_
  fin_cases k <;> rfl

theorem put_one {X : Type*} (a b : X) (Y : Fin 3 → X) : put (1 : Fin 2) a b Y = ![Y 0, a, b] := by
  refine funext fun k => ?_
  fin_cases k <;> rfl

theorem burauAct_zero (c : Fin 3 → Rˣ) (V : Fin 3 → Fin 3 → R) :
    burauAct ((0 : Fin 2), true) c V = ![(1 - (c 1 : R)) • V 0 + (c 1 : R) • V 1, V 0, V 2] := put_zero _ _ _

theorem burauAct_one (c : Fin 3 → Rˣ) (V : Fin 3 → Fin 3 → R) :
    burauAct ((1 : Fin 2), true) c V = ![V 0, (1 - (c 2 : R)) • V 1 + (c 2 : R) • V 2, V 1] := put_one _ _ _

theorem burauAct_neg (c : Fin 3 → Rˣ) (V : Fin 3 → Fin 3 → R) :
    burauAct ((1 : Fin 2), false) c V =
      ![V 0, V 2, (((c 1)⁻¹ : Rˣ) : R) • V 1 + (1 - (((c 1)⁻¹ : Rˣ) : R)) • V 2] := put_one _ _ _

/-- The rows of the coloured Burau matrix of `σ₀²ᵏσ₁⁻¹`. -/
theorem burau_ladder (a b : Rˣ) (k : ℕ) : burau (ladder k) ![a, b, b] =
    ![coord R 2 + (((a : R) * b) ^ k + (1 - (a : R)) * ∑ j ∈ range k, ((a : R) * b) ^ j) • (coord R 0 - coord R 2),
      coord R 2 + ((1 - (a : R)) * ∑ j ∈ range k, ((a : R) * b) ^ j) • (coord R 0 - coord R 2),
      ((b⁻¹ : Rˣ) : R) • coord R 1 + (1 - ((b⁻¹ : Rˣ) : R)) • coord R 2] := by
  induction k with
  | zero =>
    change burauAct ((1 : Fin 2), false) ![a, b, b] (coord R) = _
    rw [burauAct_neg, range_zero, sum_empty, pow_zero, mul_zero, add_zero, one_smul, zero_smul, add_zero,
      add_sub_cancel]
    rfl
  | succ k ih =>
    have h1 : step ((0 : Fin 2), true) ![a, b, b] = ![b, a, b] := put_zero _ _ _
    have h2 : step ((0 : Fin 2), true) ![b, a, b] = ![a, b, b] := put_zero _ _ _
    change burauAct ((0 : Fin 2), true) ![a, b, b] (burauAct ((0 : Fin 2), true) (step ((0 : Fin 2), true) ![a, b, b])
      (burau (ladder k) (step ((0 : Fin 2), true) (step ((0 : Fin 2), true) ![a, b, b])))) = _
    rw [h1, h2, ih, burauAct_zero, burauAct_zero, sum_range_succ]
    refine funext fun i => ?_
    fin_cases i
    · refine funext fun j => ?_
      change (1 - (b : R)) * ((1 - (a : R)) * (coord R 2 j + _ * (coord R 0 j - coord R 2 j)) +
        (a : R) * (coord R 2 j + _ * (coord R 0 j - coord R 2 j))) +
        (b : R) * (coord R 2 j + _ * (coord R 0 j - coord R 2 j)) = coord R 2 j + _ * (coord R 0 j - coord R 2 j)
      ring
    · refine funext fun j => ?_
      change (1 - (a : R)) * (coord R 2 j + _ * (coord R 0 j - coord R 2 j)) +
        (a : R) * (coord R 2 j + _ * (coord R 0 j - coord R 2 j)) = coord R 2 j + _ * (coord R 0 j - coord R 2 j)
      ring
    · rfl

/-- `M₀₀ = t₂⁻¹ (1 − t₁) (1 + t₁t₂ + ⋯ + (t₁t₂)ᵏ⁻¹)` for `σ₀²ᵏσ₁⁻¹`. -/
theorem burauMinor_ladder (a b : Rˣ) (k : ℕ) : burauMinor (ladder k) ![a, b, b] =
    ((b⁻¹ : Rˣ) : R) * (1 - (a : R)) * ∑ j ∈ range k, ((a : R) * b) ^ j := by
  rw [burauMinor, minor_two, burau_ladder]
  change (coord R 1 1 - (coord R 2 1 + _ * (coord R 0 1 - coord R 2 1))) *
      (coord R 2 2 - (_ * coord R 1 2 + (1 - _) * coord R 2 2)) -
    (coord R 1 2 - (coord R 2 2 + _ * (coord R 0 2 - coord R 2 2))) *
      (coord R 2 1 - (_ * coord R 1 1 + (1 - _) * coord R 2 1)) = _
  simp only [coord, Pi.single_apply, Fin.reduceEq, if_true, if_false]
  ring

/-- `M₀₀ = 1 − t₁` for `σ₀σ₁σ₀`. -/
theorem burauMinor_e (a b : Rˣ) : burauMinor wordE ![a, b, a] = 1 - (a : R) := by
  have h1 : step ((0 : Fin 2), true) ![a, b, a] = ![b, a, a] := put_zero _ _ _
  have h2 : step ((1 : Fin 2), true) ![b, a, a] = ![b, a, a] := put_one _ _ _
  have h : burau wordE ![a, b, a] = burauAct ((0 : Fin 2), true) ![a, b, a] (burauAct ((1 : Fin 2), true)
      (step ((0 : Fin 2), true) ![a, b, a]) (burauAct ((0 : Fin 2), true)
        (step ((1 : Fin 2), true) (step ((0 : Fin 2), true) ![a, b, a])) (coord R))) := rfl
  rw [burauMinor, minor_two, h, h1, h2, burauAct_zero, burauAct_one, burauAct_zero]
  change (coord R (1 : Fin 3) 1 - ((1 - (a : R)) * coord R (0 : Fin 3) 1 + (a : R) * coord R (1 : Fin 3) 1)) * (coord R (2 : Fin 3) 2 - coord R (0 : Fin 3) 2) -
    (coord R (1 : Fin 3) 2 - ((1 - (a : R)) * coord R (0 : Fin 3) 2 + (a : R) * coord R (1 : Fin 3) 2)) * (coord R (2 : Fin 3) 1 - coord R (0 : Fin 3) 1) = _
  simp only [coord, Pi.single_apply, Fin.reduceEq, if_true, if_false]
  ring

end Rows

theorem col_e : col t ∘ colsE = ![tee A, col t true, tee A] := by
  refine funext fun i => ?_
  fin_cases i <;> rfl

theorem col_ladder : col t ∘ colsL = ![tee A, col t true, col t true] := by
  refine funext fun i => ?_
  fin_cases i <;> rfl

/-- `t₁`. -/
noncomputable abbrev t₁ (A : Type*) [CommRing A] : A[T;T⁻¹] := T 1

/-- `1 + t₁t₂ + ⋯ + (t₁t₂)ᵏ⁻¹`. -/
noncomputable def torus (k : ℕ) : A[T;T⁻¹] := ∑ j ∈ range k, (t₁ A * C (t : A)) ^ j

/-- The minors for `σ₀σ₁σ₀` are `mⱼ = −(cⱼ − 1)`: here `Δ = −1`. -/
theorem minors_e (ht : IsLeftRegular ((t : A) - 1)) (j : Fin 3) :
    mainMinor wordE (col t ∘ colsE) j = ((col t (colsE j) : A[T;T⁻¹]) - 1) * -1 := by
  obtain ⟨Δ, h, -⟩ := exists_alexander t final_e ht (a := 0) (b := 1) rfl rfl
  have h1 : Δ = -1 := delta_of_minor t final_e ht rfl h (by rw [col_e, burauMinor_e]; ring)
  rw [h j, h1]

/-- The minors for `σ₀²ᵏσ₁⁻¹` are `mⱼ = −t₂⁻¹ (cⱼ − 1) (1 + t₁t₂ + ⋯ + (t₁t₂)ᵏ⁻¹)`. -/
theorem minors_ladder (ht : IsLeftRegular ((t : A) - 1)) (k : ℕ) (j : Fin 3) :
    mainMinor (ladder k) (col t ∘ colsL) j =
      ((col t (colsL j) : A[T;T⁻¹]) - 1) * (-((col t true)⁻¹ : A[T;T⁻¹]ˣ) * torus t k) := by
  obtain ⟨Δ, h, -⟩ := exists_alexander t (final_ladder k) ht (a := 0) (b := 1) rfl rfl
  have h1 : Δ = -((col t true)⁻¹ : A[T;T⁻¹]ˣ) * torus t k :=
    delta_of_minor t (final_ladder k) ht rfl h (by
      rw [col_ladder, burauMinor_ladder]
      change _ * _ * torus t k = _
      ring)
  rw [h j, h1]

variable [IsDomain A]

/-- **The Alexander polynomial of the closure of `σ₀σ₁σ₀` is `1`.** -/
theorem isAlexander_e (ht : (t : A) ≠ 1) (Δ : A[T;T⁻¹]) :
    IsAlexander wordE (col t ∘ colsE) Δ ↔ Associated Δ 1 := by
  rw [isAlexander_iff t final_e ht (a := 0) (b := 1) rfl rfl
    (minors_e t (IsLeftCancelMulZero.mul_left_cancel_of_ne_zero (sub_ne_zero.2 ht)))]
  have h : Associated (-1 : A[T;T⁻¹]) 1 := ⟨-1, by rw [Units.val_neg, Units.val_one, neg_mul_neg, one_mul]⟩
  exact ⟨fun h1 => h1.trans h, fun h1 => h1.trans h.symm⟩

/-- **The Alexander polynomial of the closure of `σ₀²ᵏσ₁⁻¹` is `1 + t₁t₂ + ⋯ + (t₁t₂)ᵏ⁻¹`.** -/
theorem isAlexander_ladder (ht : (t : A) ≠ 1) (k : ℕ) (Δ : A[T;T⁻¹]) :
    IsAlexander (ladder k) (col t ∘ colsL) Δ ↔ Associated Δ (torus t k) := by
  rw [isAlexander_iff t (final_ladder k) ht (a := 0) (b := 1) rfl rfl
    (minors_ladder t (IsLeftCancelMulZero.mul_left_cancel_of_ne_zero (sub_ne_zero.2 ht)) k)]
  have h : Associated (-((col t true)⁻¹ : A[T;T⁻¹]ˣ) * torus t k) (torus t k) := ⟨-col t true, by
    rw [Units.val_neg]
    linear_combination torus t k * (col t true).mul_inv⟩
  exact ⟨fun h1 => h1.trans h, fun h1 => h1.trans h.symm⟩

/-- **The Alexander polynomials of the ladder.** -/
theorem ladder_alexander (ht : (t : A) ≠ 1) :
    (∀ (R : Type*) [CommRing R] (a b : Rˣ), burauMinor wordE ![a, b, a] = 1 - (a : R) ∧
      ∀ k, burauMinor (ladder k) ![a, b, b] =
        ((b⁻¹ : Rˣ) : R) * (1 - (a : R)) * ∑ j ∈ range k, ((a : R) * b) ^ j) ∧
    (∀ Δ, IsAlexander wordE (col t ∘ colsE) Δ ↔ Associated Δ 1) ∧
      ∀ k Δ, IsAlexander (ladder k) (col t ∘ colsL) Δ ↔ Associated Δ (torus t k) :=
  ⟨fun _ _ a b => ⟨burauMinor_e a b, burauMinor_ladder a b⟩, isAlexander_e t ht, isAlexander_ladder t ht⟩

end Words

end QOU.BringsSurface.LeptonAlexander
