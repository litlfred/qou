/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.SeriesCoefficients
import MathlibExt.QDifferenceModule.HypergeometricDuality

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: contiguity of the terms of the series

* `term_numer`, `term_denom`, `term_succ`, `term_shift`: the terms of the series when a parameter
  moves by a power of `q`;
* `coeff_numPoly_map`, `coeff_denPoly_map`: the coefficients of the equation under evaluation.

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

theorem prod_erase_update {ι S M : Type*} [Fintype ι] [DecidableEq ι] [CommMonoid M] (F : ι → S → M)
    (f : ι → S) (i : ι) (v : S) :
    ∏ m ∈ univ.erase i, F m (Function.update f i v m) = ∏ m ∈ univ.erase i, F m (f m) :=
  prod_congr rfl fun m hm => by rw [Function.update_of_ne (ne_of_mem_erase hm)]

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- the terms of the series -/
noncomputable def term (w : SeriesParam ι) (k : ℕ) : ℂ := ∏ l ∈ range k, termFactor w l

theorem termFactor_split (t q : ℂ) (A B : ι → ℂ) (i : ι) (l : ℕ) :
    termFactor (t, A, B, q) l = (1 - A i * q ^ l) / (1 - B i * q ^ l) *
      (t * ∏ m ∈ univ.erase i, (1 - A m * q ^ l) / (1 - B m * q ^ l)) := by
  rw [termFactor, ← mul_prod_erase univ _ (mem_univ i)]; ring

/-- A numerator parameter is multiplied by `q`. -/
theorem term_numer (t q : ℂ) (A B : ι → ℂ) (i : ι) (k : ℕ) :
    term (t, A, B, q) k * (1 - A i * q ^ k)
      = (1 - A i) * term (t, Function.update A i (q * A i), B, q) k := by
  induction k with
  | zero => simp [term]
  | succ k ih =>
    rw [term, term, prod_range_succ, prod_range_succ, ← term, ← term, ← mul_assoc (1 - A i), ← ih,
      termFactor_split t q A B i, termFactor_split t q _ B i, Function.update_self]
    have e := prod_erase_update (fun m x => (1 - x * q ^ k) / (1 - B m * q ^ k)) A i (q * A i)
    beta_reduce at e
    rw [e]
    ring

/-- A denominator parameter is divided by `q`. -/
theorem term_denom (t : ℂ) {q β : ℂ} (A B : ι → ℂ) (i : ι) (hB : B i = q * β)
    (hβ : ∀ k : ℕ, β * q ^ k ≠ 1) (k : ℕ) :
    term (t, A, B, q) k * (1 - β * q ^ k)
      = (1 - β) * term (t, A, Function.update B i β, q) k := by
  induction k with
  | zero => simp [term]
  | succ k ih =>
    have h1 := sub_ne_zero.2 (hβ k).symm
    have h2 := sub_ne_zero.2 (hβ (k + 1)).symm
    rw [term, term, prod_range_succ, prod_range_succ, ← term, ← term, ← mul_assoc (1 - β), ← ih,
      termFactor_split t q A B i, termFactor_split t q A _ i, Function.update_self, hB,
      show 1 - q * β * q ^ k = 1 - β * q ^ (k + 1) by ring]
    have e := prod_erase_update (fun m x => (1 - A m * q ^ k) / (1 - x * q ^ k)) B i β
    beta_reduce at e
    rw [e]
    have h3 := mul_inv_cancel₀ h1
    have h4 := inv_mul_cancel₀ h2
    simp only [div_eq_mul_inv]
    linear_combination (term (t, A, B, q) k * (1 - A i * q ^ k) *
      (t * ∏ m ∈ univ.erase i, (1 - A m * q ^ k) * (1 - B m * q ^ k)⁻¹)) * (h4 - h3)

/-- The factor `1 - q^k` moves the terms by one step. -/
theorem term_succ (t : ℂ) {q : ℂ} (A B : ι → ℂ) (i : ι) (hB : B i = q)
    (hq : ∀ k : ℕ, q * q ^ k ≠ 1) (k : ℕ) :
    term (t, A, B, q) (k + 1) * (1 - q ^ (k + 1))
      = t * (∏ m, (1 - A m)) / (∏ m ∈ univ.erase i, (1 - B m)) *
        term (t, fun m => q * A m, fun m => if m = i then q else q * B m, q) k := by
  have hf : ∀ k : ℕ, termFactor (t, A, B, q) k * (1 - q ^ (k + 1))
      = t * (∏ m, (1 - A m * q ^ k)) / ∏ m ∈ univ.erase i, (1 - B m * q ^ k) := fun k => by
    have h1 := sub_ne_zero.2 (hq k).symm
    rw [termFactor, prod_div_distrib, ← mul_prod_erase univ (fun m => 1 - B m * q ^ k) (mem_univ i),
      hB, pow_succ' q k]
    rw [mul_assoc, div_mul_eq_mul_div, mul_comm _ (1 - q * q ^ k), mul_div_mul_left _ _ h1,
      mul_div_assoc]
  induction k with
  | zero => simpa [term] using hf 0
  | succ k ih =>
    have h1 := sub_ne_zero.2 (hq k).symm
    have e1 : ∀ (w : SeriesParam ι) k, term w (k + 1) = term w k * termFactor w k := fun w k =>
      prod_range_succ _ _
    have e2 : ∏ m ∈ univ.erase i, (1 - (if m = i then q else q * B m) * q ^ k)
        = ∏ m ∈ univ.erase i, (1 - q * B m * q ^ k) :=
      prod_congr rfl fun m hm => by rw [if_neg (ne_of_mem_erase hm)]
    rw [e1 _ (k + 1), e1 (t, (fun m => q * A m), _) k, mul_assoc, hf (k + 1),
      ← mul_assoc _ (term (t, (fun m => q * A m), _) k), ← ih, termFactor, prod_div_distrib,
      ← mul_prod_erase univ (fun m => 1 - (if m = i then q else q * B m) * q ^ k) (mem_univ i),
      if_pos rfl, e2]
    simp only [show ∀ x : ℂ, q * x * q ^ k = x * q ^ (k + 1) from fun x => by ring, ← pow_succ']
    rw [← pow_succ'] at h1
    simp only [div_eq_mul_inv, mul_inv]
    linear_combination (-(term (t, A, B, q) (k + 1) * t * (∏ m, (1 - A m * q ^ (k + 1))) *
      (∏ m ∈ univ.erase i, (1 - B m * q ^ (k + 1)))⁻¹)) * mul_inv_cancel₀ h1

theorem term_shift (t q : ℂ) (A B : ι → ℂ) (k : ℕ) :
    term (q * t, A, B, q) k = q ^ k * term (t, A, B, q) k := by
  have := prod_termFactor_shiftParam (t, A, B, q) 1 k
  simpa [shiftParam, term] using this

section Coefficients

open MathlibExt.QDifference

variable {R : Type} [CommRing R] {n : ℕ}

theorem coeff_numPoly_map (ρ : R →+* ℂ) (a : Fin (n + 1) → R) (s : ℕ) :
    ρ ((numPoly a).coeff s) = (prodPoly fun i => ρ (a i)).coeff s := by
  rw [← Polynomial.coeff_map, numPoly, prodPoly, Polynomial.map_prod]
  simp

theorem coeff_denPoly_map (ρ : R →+* ℂ) (q : Rˣ) (b : Fin n → R) (s : ℕ) :
    ρ ((denPoly q⁻¹ b).coeff s) = (prodPoly (Fin.cons (ρ q) fun i => ρ q * (ρ q * ρ (b i)) :
      Fin (n + 1) → ℂ)).coeff s * (ρ q)⁻¹ ^ s := by
  have hq : ρ q ≠ 0 := (q.isUnit.map ρ).ne_zero
  rw [denPoly_eq]
  refine (coeff_numPoly_map ρ _ s).trans ?_
  rw [mul_comm, ← prodPoly_smul]
  refine congrArg (fun f => (prodPoly f).coeff s) (funext fun i => ?_)
  refine Fin.cases ?_ (fun i => ?_) i
  · simp [hq]
  · simp [hq]

end Coefficients

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
