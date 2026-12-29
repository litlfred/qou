/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.RingTheory.Localization.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# The ring of rational functions of the `q`-hypergeometric equation

The parameters are `q`, `a_0, …, a_n`, `b_1, …, b_n` and the variable is `t`. `ParamRing n` is the
ring `ℤ[q, a, b]` with inverses of `q`, `a_i - 1`, `b_j - 1`, `a_i - b_j`, `a_i - q b_j`. The ring
`RatRing n` is `ParamRing n [t]` with inverses of `t`, `1 - q^k t` and `∏ b_j - q^k t ∏ a_i`, for
all integers `k`. It is a subring of the field of the rational functions in `t, a, b, q`.

* `shift`: the automorphism `t ↦ q t`;
* `exists_evalParam`, `exists_evalRat`: the evaluation in any ring in which the inverted elements
  are units;
* the ring has no zero divisors, so that it is a subring of its field of fractions.
-/

namespace MathlibExt.QDifference

open Polynomial

variable (n : ℕ)

/-- the index of a parameter: `q`, `a_i` or `b_j` -/
abbrev ParamIndex : Type := Option (Fin (n + 1) ⊕ Fin n)

variable {n} in
/-- the variable `q` -/
noncomputable abbrev polyQ : MvPolynomial (ParamIndex n) ℤ := MvPolynomial.X none

variable {n} in
/-- the variable `a_i` -/
noncomputable abbrev polyA (i : Fin (n + 1)) : MvPolynomial (ParamIndex n) ℤ :=
  MvPolynomial.X (some (Sum.inl i))

variable {n} in
/-- the variable `b_j` -/
noncomputable abbrev polyB (j : Fin n) : MvPolynomial (ParamIndex n) ℤ :=
  MvPolynomial.X (some (Sum.inr j))

/-- the elements that are inverted in the ring of parameters -/
inductive ParamDenom : MvPolynomial (ParamIndex n) ℤ → Prop
  | q : ParamDenom polyQ
  | a (i : Fin (n + 1)) : ParamDenom (polyA i - 1)
  | b (j : Fin n) : ParamDenom (polyB j - 1)
  | ab (i : Fin (n + 1)) (j : Fin n) : ParamDenom (polyA i - polyB j)
  | aqb (i : Fin (n + 1)) (j : Fin n) :
      ParamDenom (polyA i - polyQ * polyB j)

/-- the ring of parameters -/
abbrev ParamRing : Type :=
  Localization (Submonoid.closure {x : MvPolynomial (ParamIndex n) ℤ | ParamDenom n x})

variable {n}

theorem isUnit_param {x : MvPolynomial (ParamIndex n) ℤ} (h : ParamDenom n x) :
    IsUnit (algebraMap _ (ParamRing n) x) :=
  IsLocalization.map_units (ParamRing n)
    (⟨x, Submonoid.subset_closure h⟩ : Submonoid.closure {x | ParamDenom n x})

/-- the parameter `q` -/
noncomputable def paramQ : (ParamRing n)ˣ := (isUnit_param (n := n) ParamDenom.q).unit

/-- the parameter `a_i` -/
noncomputable def paramA (i : Fin (n + 1)) : ParamRing n := algebraMap _ _ (polyA i)

/-- the parameter `b_j` -/
noncomputable def paramB (j : Fin n) : ParamRing n := algebraMap _ _ (polyB j)

/-- the power `q ^ k` -/
noncomputable def qPow (k : ℤ) : ParamRing n := ((paramQ ^ k : (ParamRing n)ˣ) : ParamRing n)

theorem paramQ_val : ((paramQ : (ParamRing n)ˣ) : ParamRing n) = algebraMap _ _ (polyQ (n := n)) :=
  rfl

theorem qPow_succ (k : ℤ) :
    (qPow (k + 1) : ParamRing n) = qPow k * ((paramQ : (ParamRing n)ˣ) : ParamRing n) := by
  rw [qPow, zpow_add_one, Units.val_mul, qPow]

theorem paramA_unit (i : Fin (n + 1)) : IsUnit (paramA i - 1 : ParamRing n) := by
  simpa [paramA] using isUnit_param (n := n) (ParamDenom.a i)

theorem paramB_unit (j : Fin n) : IsUnit (paramB j - 1 : ParamRing n) := by
  simpa [paramB] using isUnit_param (n := n) (ParamDenom.b j)

theorem paramAB_unit (i : Fin (n + 1)) (j : Fin n) :
    IsUnit (paramA i - paramB j : ParamRing n) := by
  simpa [paramA, paramB] using isUnit_param (n := n) (ParamDenom.ab i j)

theorem paramAQB_unit (i : Fin (n + 1)) (j : Fin n) :
    IsUnit (paramA i - ((paramQ : (ParamRing n)ˣ) : ParamRing n) * paramB j) := by
  simpa [paramA, paramB, paramQ_val] using isUnit_param (n := n) (ParamDenom.aqb i j)

/-- the elements that are inverted in the ring of rational functions -/
noncomputable def ratDenom : Fin 3 × ℤ → (ParamRing n)[X]
  | (0, k) => C (qPow k) * X
  | (1, k) => 1 - C (qPow k) * X
  | (2, k) => C (∏ j, paramB j) - C (qPow k * ∏ i, paramA i) * X

variable (n) in
/-- the ring of rational functions -/
abbrev RatRing : Type := Localization (Submonoid.closure (Set.range (ratDenom (n := n))))

theorem isUnit_rat (x : Fin 3 × ℤ) :
    IsUnit (algebraMap (ParamRing n)[X] (RatRing n) (ratDenom x)) :=
  IsLocalization.map_units (R := (ParamRing n)[X]) (RatRing n)
    (M := Submonoid.closure (Set.range ratDenom)) ⟨_, Submonoid.subset_closure ⟨x, rfl⟩⟩

/-- the variable `t` -/
noncomputable def ratT : RatRing n := algebraMap (ParamRing n)[X] _ X

theorem algebraMap_rat (r : ParamRing n) :
    algebraMap (ParamRing n)[X] (RatRing n) (C r) = algebraMap (ParamRing n) (RatRing n) r :=
  (IsScalarTower.algebraMap_apply (ParamRing n) (ParamRing n)[X] (RatRing n) r).symm

theorem ratT_unit : IsUnit (ratT : RatRing n) := by
  have := isUnit_rat (n := n) (0, 0)
  rw [ratDenom, map_mul] at this
  exact (IsUnit.mul_iff.1 this).2

theorem ratT_unit₁ (k : ℤ) :
    IsUnit (1 - algebraMap (ParamRing n) (RatRing n) (qPow k) * ratT) := by
  have := isUnit_rat (n := n) (1, k)
  rwa [ratDenom, map_sub (algebraMap (ParamRing n)[X] (RatRing n)), map_one, map_mul,
    algebraMap_rat] at this

theorem ratT_unit₂ (k : ℤ) : IsUnit (algebraMap (ParamRing n) (RatRing n) (∏ j, paramB j)
    - ratT * algebraMap (ParamRing n) (RatRing n) (qPow k * ∏ i, paramA i)) := by
  have := isUnit_rat (n := n) (2, k)
  rwa [ratDenom, map_sub (algebraMap (ParamRing n)[X] (RatRing n)), map_mul,
    algebraMap_rat, algebraMap_rat, mul_comm] at this

/-- the substitution `X ↦ q X` of polynomials -/
noncomputable def polyShift : (ParamRing n)[X] ≃ₐ[ParamRing n] (ParamRing n)[X] :=
  algEquivOfCompEqX (C ((paramQ : (ParamRing n)ˣ) : ParamRing n) * X)
    (C ((paramQ⁻¹ : (ParamRing n)ˣ) : ParamRing n) * X)
    (by simp [← mul_assoc, ← C_mul]) (by simp [← mul_assoc, ← C_mul])

theorem polyShift_X : polyShift (n := n) X = C ((paramQ : (ParamRing n)ˣ) : ParamRing n) * X := by
  simp [polyShift, algEquivOfCompEqX]

theorem polyShift_C (r : ParamRing n) : polyShift (n := n) (C r) = C r :=
  polyShift.commutes r

theorem polyShift_denom (i : Fin 3) (k : ℤ) :
    polyShift (n := n) (ratDenom (i, k)) = ratDenom (i, k + 1) := by
  match i with
  | 0 => simp only [ratDenom, map_mul, polyShift_C, polyShift_X, qPow_succ]; ring
  | 1 =>
    rw [ratDenom, map_sub polyShift]
    simp only [ratDenom, map_one, map_mul, polyShift_C, polyShift_X, qPow_succ]
    ring
  | 2 =>
    rw [ratDenom, map_sub polyShift]
    simp only [ratDenom, map_mul, polyShift_C, polyShift_X, qPow_succ]
    ring

theorem polyShift_map : Submonoid.map (polyShift (n := n))
    (Submonoid.closure (Set.range (ratDenom (n := n)))) =
      Submonoid.closure (Set.range (ratDenom (n := n))) := by
  rw [MonoidHom.map_mclosure, ← Set.range_comp]
  congr 1
  ext x
  constructor
  · rintro ⟨⟨i, k⟩, rfl⟩
    exact ⟨(i, k + 1), (polyShift_denom i k).symm⟩
  · rintro ⟨⟨i, k⟩, rfl⟩
    refine ⟨(i, k - 1), ?_⟩
    have := polyShift_denom (n := n) i (k - 1)
    rwa [sub_add_cancel] at this

/-- the automorphism `t ↦ q t` of the ring of rational functions -/
noncomputable def shift : RatRing n ≃ₐ[ParamRing n] RatRing n :=
  IsLocalization.algEquivOfAlgEquiv (M := Submonoid.closure (Set.range ratDenom))
    (T := Submonoid.closure (Set.range ratDenom)) (RatRing n) (RatRing n) polyShift polyShift_map

theorem shift_ratT : shift (ratT : RatRing n) = (paramQ : (ParamRing n)ˣ) • (ratT : RatRing n) := by
  rw [shift, ratT, IsLocalization.algEquivOfAlgEquiv_eq, polyShift_X, map_mul, algebraMap_rat]
  exact (Algebra.smul_def _ _).symm

/-- Evaluation of the parameters. -/
theorem exists_evalParam {S : Type*} [CommRing S] {q : S} {a : Fin (n + 1) → S} {b : Fin n → S}
    (hq : IsUnit q) (ha : ∀ i, IsUnit (a i - 1)) (hb : ∀ j, IsUnit (b j - 1))
    (hab : ∀ i j, IsUnit (a i - b j)) (haqb : ∀ i j, IsUnit (a i - q * b j)) :
    ∃ ρ : ParamRing n →+* S, ρ ((paramQ : (ParamRing n)ˣ) : ParamRing n) = q ∧
      (∀ i, ρ (paramA i) = a i) ∧ ∀ j, ρ (paramB j) = b j := by
  let g : MvPolynomial (ParamIndex n) ℤ →+* S :=
    MvPolynomial.eval₂Hom (Int.castRingHom S) fun
      | none => q
      | some (.inl i) => a i
      | some (.inr j) => b j
  have hg : ∀ x : Submonoid.closure {x | ParamDenom n x}, IsUnit (g x) := by
    rintro ⟨x, hx⟩
    induction hx using Submonoid.closure_induction with
    | mem x hx =>
      rcases hx with _ | i | j | ⟨i, j⟩ | ⟨i, j⟩
      · simpa [g] using hq
      · simpa [g] using ha i
      · simpa [g] using hb j
      · simpa [g] using hab i j
      · simpa [g] using haqb i j
    | one => simp
    | mul x y _ _ hx hy => simpa using hx.mul hy
  refine ⟨IsLocalization.lift (M := Submonoid.closure {x | ParamDenom n x})
    (S := ParamRing n) hg, ?_, fun i => ?_, fun j => ?_⟩
  · rw [paramQ_val, IsLocalization.lift_eq]; simp [g]
  · rw [paramA, IsLocalization.lift_eq]; simp [g]
  · rw [paramB, IsLocalization.lift_eq]; simp [g]

/-- Evaluation of the variable. -/
theorem exists_evalRat {S : Type*} [CommRing S] (ρ : ParamRing n →+* S) {t : S} (ht : IsUnit t)
    (h1 : ∀ k : ℤ, IsUnit (1 - ρ (qPow k) * t))
    (h2 : ∀ k : ℤ, IsUnit (∏ j, ρ (paramB j) - ρ (qPow k) * (∏ i, ρ (paramA i)) * t)) :
    ∃ ψ : RatRing n →+* S, (∀ r, ψ (algebraMap (ParamRing n) (RatRing n) r) = ρ r) ∧
      ψ ratT = t := by
  let f : (ParamRing n)[X] →+* S := eval₂RingHom ρ t
  have fC : ∀ r, f (C r) = ρ r := fun r => eval₂_C _ _
  have fX : f X = t := eval₂_X _ _
  have hd : ∀ x, IsUnit (f (ratDenom x)) := by
    rintro ⟨i, k⟩
    match i with
    | 0 =>
      rw [ratDenom, map_mul, fC, fX]
      exact (((paramQ : (ParamRing n)ˣ) ^ k).isUnit.map ρ).mul ht
    | 1 => rw [ratDenom, map_sub f, map_one, map_mul, fC, fX]; exact h1 k
    | 2 =>
      have := h2 k
      rwa [ratDenom, map_sub f, map_mul, fC, fX, fC, map_mul, map_prod, map_prod]
  have hf : ∀ x : Submonoid.closure (Set.range (ratDenom (n := n))), IsUnit (f x) := by
    rintro ⟨x, hx⟩
    induction hx using Submonoid.closure_induction with
    | mem x hx => obtain ⟨x, rfl⟩ := hx; exact hd x
    | one => simp
    | mul x y _ _ hx hy => simpa using hx.mul hy
  refine ⟨IsLocalization.lift (M := Submonoid.closure (Set.range (ratDenom (n := n))))
    (S := RatRing n) hf, fun r => ?_, ?_⟩
  · rw [← algebraMap_rat, IsLocalization.lift_eq, fC]
  · rw [ratT, IsLocalization.lift_eq, fX]

/-! ### The ring is a subring of the field of rational functions -/

/-- a point at which the inverted elements are not zero -/
theorem paramDenom_ne {x : MvPolynomial (ParamIndex n) ℤ} (h : ParamDenom n x) : x ≠ 0 := by
  intro h0
  have h1 := congrArg (MvPolynomial.eval fun
    | none => (1 : ℤ)
    | some (.inl _) => 2
    | some (.inr _) => 0) h0
  rcases h with _ | i | j | ⟨i, j⟩ | ⟨i, j⟩ <;> simp at h1

theorem paramDenom_le : Submonoid.closure {x : MvPolynomial (ParamIndex n) ℤ | ParamDenom n x}
    ≤ nonZeroDivisors _ :=
  Submonoid.closure_le.2 fun _ h => mem_nonZeroDivisors_of_ne_zero (paramDenom_ne h)

instance : IsDomain (ParamRing n) := IsLocalization.isDomain_localization paramDenom_le

theorem paramB_ne (j : Fin n) : (paramB j : ParamRing n) ≠ 0 := fun h =>
  MvPolynomial.X_ne_zero (R := ℤ) _
    (IsLocalization.injective (ParamRing n) paramDenom_le (h.trans (map_zero _).symm))

theorem ratDenom_ne (x : Fin 3 × ℤ) : (ratDenom x : (ParamRing n)[X]) ≠ 0 := by
  obtain ⟨i, k⟩ := x
  intro h
  match i with
  | 0 =>
    have h1 := congrArg (coeff · 1) h
    simp only [ratDenom, coeff_C_mul, coeff_X_one, mul_one, coeff_zero] at h1
    exact ((paramQ : (ParamRing n)ˣ) ^ k).ne_zero h1
  | 1 =>
    have h1 := congrArg (coeff · 0) h
    simp [ratDenom] at h1
  | 2 =>
    have h1 := congrArg (eval 0) h
    simp only [ratDenom, eval_sub, eval_mul, eval_C, eval_X, mul_zero, sub_zero, eval_zero] at h1
    exact Finset.prod_ne_zero_iff.2 (fun j _ => paramB_ne j) h1

theorem isDomain_localization_closure {A : Type*} [CommRing A] [IsDomain A] {S : Set A}
    (h : ∀ x ∈ S, x ≠ 0) : IsDomain (Localization (Submonoid.closure S)) :=
  IsLocalization.isDomain_localization
    (Submonoid.closure_le.2 fun x hx => mem_nonZeroDivisors_of_ne_zero (h x hx))

/-- The ring `RatRing n` has no zero divisors: it is a subring of its field of fractions, which is
the field of the rational functions in `t, a, b, q`. -/
instance : IsDomain (RatRing n) :=
  isDomain_localization_closure (by rintro _ ⟨x, rfl⟩; exact ratDenom_ne x)

end MathlibExt.QDifference
