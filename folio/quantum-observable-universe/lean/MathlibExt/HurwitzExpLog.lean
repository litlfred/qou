/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.DividedPowerHurwitzRing

/-!
# Exponential and logarithm of a series in the Hurwitz ring, over a commutative ring

Let `R` be any commutative ring and `HurwitzSeries R` the ring of Hurwitz (divided-power)
series `Σ fₙ u^[n]`, with binomial product and the shift derivation `∂ fₙ = fₙ₊₁`
(`MathlibExt.DividedPowerHurwitzRing`). This file composes `exp` and `log` with a general
series, with no factorial inverted anywhere:

* `expH K` is `exp (K − K₀)`. Its coefficients are the complete Bell polynomials in
  `K₁, K₂, …`, given by the integer recursion
  `M₀ = 1`, `Mₙ₊₁ = Σᵢ C(n,i) Kᵢ₊₁ Mₙ₋ᵢ`.
* `dpDeriv_expH`: `∂ (exp K) = ∂K · exp K`; `eq_of_dpDeriv_eq_mul`: a series is fixed by this
  differential equation and its constant term.
* `expH_add`: `exp (K + L) = exp K · exp L`; `expH_zero`; `expH_mul_expH_neg`; `isUnit_expH`.
* `logH F`, for `F₀ = 1`: the series with `logH F₀ = 0` and `∂F = ∂(log F) · F`, by the
  integer recursion `Kₙ₊₁ = Fₙ₊₁ − Σ_{i<n} C(n,i) Kᵢ₊₁ Fₙ₋ᵢ`.
* `expH_logH`: `exp (log F) = F`; `logH_expH`: `log (exp K) = K − K₀`.
* `dpow n K`: the divided powers `γₙ (K − K₀)` of the augmentation ideal, given by the
  partial Bell polynomials (integer recursion), with `dpow_zero`, `dpow_one` and
  `sum_dpow_eq_expH`: `Σₙ γₙ(K) = exp K`, the sum being finite in each degree.

Over `ℚ` the map `toHurwitz : fₙ ↦ n! fₙ` identifies Hurwitz series with power series, and
these become the usual `exp` and `log` of a power series; the point of the file is that the
recursions themselves need no `ℚ`.

This is the Hurwitz-ring form of the divided-power exponential (owner ruling 2026-11-30:
"categorical R" is the commutative ground ring, with divided powers in the Hurwitz ring).
The full Mathlib `DividedPowers` structure on the augmentation ideal (the axioms `dpow_add`,
`mul_dpow` and `dpow_comp` for the `dpow` below) is NOT proved here; see bean `qou-w8fg`.

-- Ref: [keigher1997] Keigher, On the ring of Hurwitz series, Comm. Algebra 25 (1997) 1845-1859
-- Ref: [berthelot1974] Berthelot, Cohomologie cristalline des schémas de caractéristique p > 0, LNM 407, Springer (1974)
-/

set_option autoImplicit false

namespace MathlibExt.DividedPowerHurwitzRing.HurwitzSeries

open scoped BigOperators

variable {R : Type*} [CommRing R]

/-! ## The derivation is additive; uniqueness for `∂F = P · F` -/

@[simp] theorem dpDeriv_add (f g : HurwitzSeries R) : dpDeriv (f + g) = dpDeriv f + dpDeriv g := by
  ext n; rfl

@[simp] theorem dpDeriv_neg (f : HurwitzSeries R) : dpDeriv (-f) = -dpDeriv f := by
  ext n; rfl

@[simp] theorem dpDeriv_sub (f g : HurwitzSeries R) : dpDeriv (f - g) = dpDeriv f - dpDeriv g := by
  ext n; rfl

@[simp] theorem dpDeriv_one : dpDeriv (1 : HurwitzSeries R) = 0 := by
  ext n; simp

@[simp] theorem dpDeriv_C (c : R) : dpDeriv (C c : HurwitzSeries R) = 0 := by
  ext n; simp

@[simp] theorem C_zero : (C (0 : R) : HurwitzSeries R) = 0 := by
  ext n; simp

@[simp] theorem coeff_mul_zero (f g : HurwitzSeries R) : (f * g).coeff 0 = f.coeff 0 * g.coeff 0 := by
  simp

/-- `(P · F)ₙ` written out: the coefficient `n + 1` of a solution of `∂F = P · F`. -/
theorem coeff_succ_of_dpDeriv_eq_mul {P F : HurwitzSeries R} (hF : dpDeriv F = P * F) (n : ℕ) :
    F.coeff (n + 1) = ∑ i ∈ Finset.range (n + 1), (n.choose i : R) * P.coeff i * F.coeff (n - i) := by
  rw [← coeff_dpDeriv, hF, coeff_mul]

/-- **Uniqueness.** A series is fixed by `∂F = P · F` and its constant term. -/
theorem eq_of_dpDeriv_eq_mul {P F G : HurwitzSeries R} (hF : dpDeriv F = P * F)
    (hG : dpDeriv G = P * G) (h0 : F.coeff 0 = G.coeff 0) : F = G := by
  have key : ∀ n, ∀ m ≤ n, F.coeff m = G.coeff m := by
    intro n
    induction n with
    | zero => intro m hm; rw [Nat.le_zero.mp hm]; exact h0
    | succ n ih =>
      intro m hm
      rcases Nat.lt_or_ge m (n + 1) with h | h
      · exact ih m (Nat.lt_succ_iff.mp h)
      · have : m = n + 1 := le_antisymm hm h
        subst this
        rw [coeff_succ_of_dpDeriv_eq_mul hF, coeff_succ_of_dpDeriv_eq_mul hG]
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [ih (n - i) (Nat.sub_le n i)]
  ext n
  exact key n n le_rfl

/-! ## The exponential of a series -/

/-- Coefficients of `exp (K − K₀)`: the complete Bell polynomials in `K₁, K₂, …`, by the
integer recursion `M₀ = 1`, `Mₙ₊₁ = Σᵢ C(n,i) Kᵢ₊₁ Mₙ₋ᵢ`. -/
def expCoeff (K : HurwitzSeries R) : ℕ → R
  | 0 => 1
  | n + 1 => ∑ i ∈ Finset.range (n + 1), (n.choose i : R) * K.coeff (i + 1) * expCoeff K (n - i)
decreasing_by omega

/-- `exp (K − K₀)` in the Hurwitz ring. -/
def expH (K : HurwitzSeries R) : HurwitzSeries R := ⟨expCoeff K⟩

@[simp] theorem coeff_expH_zero (K : HurwitzSeries R) : (expH K).coeff 0 = 1 := by
  simp [expH, expCoeff]

theorem coeff_expH_succ (K : HurwitzSeries R) (n : ℕ) :
    (expH K).coeff (n + 1) =
      ∑ i ∈ Finset.range (n + 1), (n.choose i : R) * K.coeff (i + 1) * (expH K).coeff (n - i) := by
  simp only [expH]; rw [expCoeff]

/-- **The differential equation of `exp`:** `∂ (exp K) = ∂K · exp K`. -/
theorem dpDeriv_expH (K : HurwitzSeries R) : dpDeriv (expH K) = dpDeriv K * expH K := by
  ext n
  rw [coeff_dpDeriv, coeff_expH_succ, coeff_mul]
  rfl

/-- `exp K` is the unique series with constant term `1` and `∂F = ∂K · F`. -/
theorem eq_expH_of_dpDeriv {K F : HurwitzSeries R} (hF : dpDeriv F = dpDeriv K * F)
    (h0 : F.coeff 0 = 1) : F = expH K :=
  eq_of_dpDeriv_eq_mul hF (dpDeriv_expH K) (by rw [h0, coeff_expH_zero])

/-- **Addition law:** `exp (K + L) = exp K · exp L`. -/
theorem expH_add (K L : HurwitzSeries R) : expH (K + L) = expH K * expH L := by
  symm
  refine eq_expH_of_dpDeriv ?_ (by simp)
  rw [dpDeriv_mul, dpDeriv_expH, dpDeriv_expH, dpDeriv_add]
  ring

@[simp] theorem expH_zero : expH (0 : HurwitzSeries R) = 1 := by
  symm
  refine eq_expH_of_dpDeriv ?_ (by simp)
  have : dpDeriv (0 : HurwitzSeries R) = 0 := by ext n; rfl
  rw [dpDeriv_one, this, zero_mul]

/-- The constant term of `K` does not enter: `exp (K + c) = exp K`. -/
theorem expH_add_C (K : HurwitzSeries R) (c : R) : expH (K + C c) = expH K := by
  symm
  refine eq_expH_of_dpDeriv ?_ (by simp)
  rw [dpDeriv_expH, dpDeriv_add, dpDeriv_C, add_zero]

theorem expH_mul_expH_neg (K : HurwitzSeries R) : expH K * expH (-K) = 1 := by
  rw [← expH_add, add_neg_cancel, expH_zero]

theorem isUnit_expH (K : HurwitzSeries R) : IsUnit (expH K) :=
  isUnit_of_mul_eq_one _ _ (expH_mul_expH_neg K)

/-- The scalar case: `exp (a · u)` is `Σ aⁿ u^[n]`, i.e. Mathlib-free `expDPScaled a`. -/
theorem expH_C_mul_dpGamma_one (a : R) : expH (C a * dpGamma 1) = expDPScaled a := by
  symm
  refine eq_expH_of_dpDeriv ?_ (by simp)
  have : dpDeriv (C a * dpGamma 1 : HurwitzSeries R) = C a := by
    rw [dpDeriv_mul, dpDeriv_C, dpDeriv_dpGamma_succ, zero_mul, zero_add]
    ext n; simp [C_mul]
  rw [this, dpDeriv_expDPScaled]

/-! ## The logarithm of a series with constant term `1` -/

/-- Coefficients of `log F` (for `F₀ = 1`): `K₀ = 0`,
`Kₙ₊₁ = Fₙ₊₁ − Σ_{i<n} C(n,i) Kᵢ₊₁ Fₙ₋ᵢ`. -/
def logCoeff (F : HurwitzSeries R) : ℕ → R
  | 0 => 0
  | n + 1 => F.coeff (n + 1) -
      ∑ i : Fin n, (n.choose i : R) * logCoeff F (i + 1) * F.coeff (n - i)
decreasing_by omega

/-- `log F` in the Hurwitz ring; the logarithm when `F₀ = 1`. -/
def logH (F : HurwitzSeries R) : HurwitzSeries R := ⟨logCoeff F⟩

@[simp] theorem coeff_logH_zero (F : HurwitzSeries R) : (logH F).coeff 0 = 0 := by
  simp [logH, logCoeff]

theorem coeff_logH_succ (F : HurwitzSeries R) (n : ℕ) :
    (logH F).coeff (n + 1) = F.coeff (n + 1) -
      ∑ i ∈ Finset.range n, (n.choose i : R) * (logH F).coeff (i + 1) * F.coeff (n - i) := by
  simp only [logH]
  rw [logCoeff, Finset.sum_range (fun i => (n.choose i : R) * logCoeff F (i + 1) * F.coeff (n - i))]

/-- **The differential equation of `log`:** if `F₀ = 1` then `∂F = ∂(log F) · F`. -/
theorem dpDeriv_eq_dpDeriv_logH_mul {F : HurwitzSeries R} (h0 : F.coeff 0 = 1) :
    dpDeriv F = dpDeriv (logH F) * F := by
  ext n
  simp only [coeff_dpDeriv, coeff_mul]
  rw [Finset.sum_range_succ, coeff_logH_succ]
  simp only [Nat.choose_self, Nat.cast_one, one_mul, Nat.sub_self, h0, mul_one]
  ring

/-- **`exp ∘ log = id`** on series with constant term `1`. -/
theorem expH_logH {F : HurwitzSeries R} (h0 : F.coeff 0 = 1) : expH (logH F) = F :=
  (eq_expH_of_dpDeriv (dpDeriv_eq_dpDeriv_logH_mul h0) h0).symm

omit [CommRing R] in
/-- Two series with the same derivative and the same constant term are equal. -/
theorem eq_of_dpDeriv_eq {f g : HurwitzSeries R} (hd : dpDeriv f = dpDeriv g)
    (h0 : f.coeff 0 = g.coeff 0) : f = g := by
  ext n
  cases n with
  | zero => exact h0
  | succ n => rw [← coeff_dpDeriv, hd, coeff_dpDeriv]

/-- **`log ∘ exp`**: `log (exp K) = K − K₀`. -/
theorem logH_expH (K : HurwitzSeries R) : logH (expH K) = K - C (K.coeff 0) := by
  have h1 := dpDeriv_eq_dpDeriv_logH_mul (coeff_expH_zero K)
  rw [dpDeriv_expH] at h1
  have hd : dpDeriv (logH (expH K)) = dpDeriv K :=
    ((isUnit_expH K).mul_left_inj).mp h1.symm
  refine eq_of_dpDeriv_eq ?_ ?_
  · rw [hd, dpDeriv_sub, dpDeriv_C, sub_zero]
  · simp

/-- `log` turns products into sums. -/
theorem logH_mul {F G : HurwitzSeries R} (hF : F.coeff 0 = 1) (hG : G.coeff 0 = 1) :
    logH (F * G) = logH F + logH G := by
  have h := logH_expH (logH F + logH G)
  rw [expH_add, expH_logH hF, expH_logH hG] at h
  rw [h]
  simp

/-! ## Divided powers of the augmentation ideal: partial Bell polynomials -/

/-- `bell K m n` is the coefficient of `u^[m]` in `γₙ(K − K₀)`, the partial Bell polynomial
`B_{m,n}(K₁, K₂, …)`, by the integer recursion
`B_{0,0} = 1`, `B_{m+1,n+1} = Σᵢ C(m,i) Kᵢ₊₁ B_{m−i,n}`, zero otherwise. -/
def bell (K : HurwitzSeries R) : ℕ → ℕ → R
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 0
  | m + 1, n + 1 => ∑ i ∈ Finset.range (m + 1), (m.choose i : R) * K.coeff (i + 1) * bell K (m - i) n

/-- `γₙ (K − K₀)`, the `n`-th divided power in the augmentation ideal. -/
def dpow (n : ℕ) (K : HurwitzSeries R) : HurwitzSeries R := ⟨fun m => bell K m n⟩

theorem bell_eq_zero_of_lt (K : HurwitzSeries R) : ∀ {m n : ℕ}, m < n → bell K m n = 0
  | 0, 0, h => absurd h (lt_irrefl 0)
  | 0, _ + 1, _ => by simp [bell]
  | _ + 1, 0, h => absurd h (Nat.not_lt_zero _)
  | m + 1, n + 1, h => by
      simp only [bell]
      refine Finset.sum_eq_zero fun i _ => ?_
      rw [bell_eq_zero_of_lt K (by omega : m - i < n), mul_zero]

/-- `γ₀ = 1`. -/
theorem dpow_zero (K : HurwitzSeries R) : dpow 0 K = 1 := by
  ext m; cases m <;> simp [dpow, bell]

/-- `γ₁ (K) = K − K₀`. -/
theorem dpow_one (K : HurwitzSeries R) : dpow 1 K = K - C (K.coeff 0) := by
  ext m
  cases m with
  | zero => simp [dpow, bell]
  | succ m =>
    simp only [dpow, bell, coeff_sub, coeff_C, Nat.succ_ne_zero, if_false, sub_zero]
    rw [Finset.sum_eq_single m]
    · simp [bell]
    · intro i hi hne
      have : m - i ≠ 0 := by have := Finset.mem_range.mp hi; omega
      obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero this
      rw [hk]; simp [bell]
    · intro h; exact absurd (Finset.self_mem_range_succ m) h

/-- `γₙ (K)` lies in the augmentation ideal for `n ≥ 1`. -/
theorem coeff_dpow_zero {n : ℕ} (hn : n ≠ 0) (K : HurwitzSeries R) : (dpow n K).coeff 0 = 0 := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn
  simp [dpow, bell]

/-- **`exp = Σ γₙ`**: in degree `m`, `exp(K)ₘ = Σ_{n ≤ m} γₙ(K)ₘ` (the higher `γₙ` vanish there). -/
theorem sum_dpow_eq_expH (K : HurwitzSeries R) (m : ℕ) :
    ∑ n ∈ Finset.range (m + 1), (dpow n K).coeff m = (expH K).coeff m := by
  induction m using Nat.strong_induction_on with
  | _ m ih =>
    cases m with
    | zero => simp [dpow, bell]
    | succ m =>
      rw [Finset.sum_range_succ', coeff_expH_succ]
      simp only [dpow, bell, add_zero]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun i hi => ?_
      have hi' := Finset.mem_range.mp hi
      rw [← Finset.mul_sum, ← ih (m - i) (by omega)]
      congr 1
      -- extend the range `n < m + 1` down to `n < m - i + 1`: the extra terms vanish
      have hsplit : Finset.range (m + 1) =
          Finset.range (m - i + 1) ∪ Finset.Ico (m - i + 1) (m + 1) := by
        rw [Finset.range_eq_Ico, Finset.Ico_union_Ico_eq_Ico] <;> omega
      rw [hsplit, Finset.sum_union (Finset.disjoint_left.mpr fun x hx hx' => by
        simp only [Finset.mem_range, Finset.mem_Ico] at hx hx'; omega)]
      rw [Finset.sum_eq_zero (s := Finset.Ico (m - i + 1) (m + 1)) fun n hn => by
        simp only [Finset.mem_Ico] at hn
        exact bell_eq_zero_of_lt K (by omega), add_zero]
      rfl

end MathlibExt.DividedPowerHurwitzRing.HurwitzSeries
