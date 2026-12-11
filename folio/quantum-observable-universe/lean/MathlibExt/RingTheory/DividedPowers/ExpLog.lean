/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.RingTheory.DividedPowers.Basic
import Mathlib.NumberTheory.Bernoulli
import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.RingTheory.PowerSeries.WellKnown
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Divided-power exponential and logarithm over a commutative ring

Let `A` be a commutative ring with a divided-power structure `hI` on an ideal `I`, and let
`a, h ∈ I`. Mathlib's `hI.exp a = Σ γ_n(a) Xⁿ` is the series `exp(aX)`. This file proves,
with no factorial inverted:

* `exp_mul_exp_neg`: `exp(a) · exp(−a) = 1`;
* `coeff_oneSubExpNeg`: `1 − exp(−a) = Σ_{n ≥ 1} (−1)^{n+1} γ_n(a) Xⁿ`;
* `mul_oneSubExpNeg_sq_eq_iff`: `M (1 − q⁻¹)² = V ↔ M (q − 1)² = V q²` for `q = exp a`;
* `derivative_exp`: `d/dX exp(aX) = a · exp(aX)`;
* `pdLog_ode`: the series `pdLog h = Σ_{n ≥ 1} (n−1)! γ_n(h) Xⁿ` satisfies
  `(1 − hX) · d/dX pdLog h = h`, the differential equation of `−log(1 − hX)`.

Divided-power generating functions (each stated first without `1/n!`; the `exp` form follows):

* `dpSeries_mul`: `(Σ bₙ γₙ(a)Xⁿ)(Σ cₙ γₙ(a)Xⁿ) = Σ (b ⋆ c)ₙ γₙ(a)Xⁿ`, binomial convolution;
* `derivative_dpSeries`, and `dpSeries_eq_egf` / `exp_eq_rescale_exp`: over a `ℚ`-algebra the
  series is `Σ bₙ (aX)ⁿ/n!`, and `hI.exp a = exp(aX)`;
* `moment_cumulant_ode`: the integer moment–cumulant recursion gives `M' = K'M`, i.e. `M = exp K`;
* `involution_ode`: `Σ I(n) γₙ(a)Xⁿ` solves `F' = (a + a²X)F`, i.e. `F = exp(aX + a²X²/2)`;
* `todd_mul_oneSubExpNeg`: `Todd · (1 − e^{−aX}) = aX` from an integer recursion on the
  coefficients, solved over `ℚ` by `B'ₙ`.

Over a `ℚ`-algebra the differential equations, with their constant terms, identify the
series as `exp(aX)`, `−log(1 − hX)`, `exp K` and `exp(aX + a²X²/2)`.

-- Ref: [berthelot1974] Berthelot, Cohomologie cristalline des schémas de caractéristique p > 0, LNM 407, Springer (1974)
-/

set_option autoImplicit false

namespace DividedPowers

open PowerSeries Nat

variable {A : Type*} [CommRing A] {I : Ideal A} (hI : DividedPowers I)

/-- `exp 0 = 1`. -/
theorem exp_zero : hI.exp 0 = 1 := by
  ext n
  by_cases h : n = 0
  · subst h; simp [DividedPowers.exp, hI.dpow_zero I.zero_mem]
  · simp [DividedPowers.exp, coeff_one, h, hI.dpow_eval_zero h]

/-- `exp(a) · exp(−a) = 1`: the divided-power exponential is a unit. -/
theorem exp_mul_exp_neg {a : A} (ha : a ∈ I) : hI.exp a * hI.exp (-a) = 1 := by
  rw [← hI.exp_add ha (I.neg_mem ha), add_neg_cancel, exp_zero]

/-- `γ_n(−a) = (−1)^n γ_n(a)`. -/
theorem dpow_neg {n : ℕ} {a : A} (ha : a ∈ I) :
    hI.dpow n (-a) = (-1) ^ n * hI.dpow n a := by
  rw [← neg_one_mul, hI.dpow_mul ha]

/-- `1 − exp(−a)`, the series `1 − q⁻¹` for `q = exp a`. -/
noncomputable def oneSubExpNeg (a : A) : PowerSeries A := 1 - hI.exp (-a)

/-- `1 − exp(−a) = Σ_{n ≥ 1} (−1)^{n+1} γ_n(a) Xⁿ`: no factorial is inverted. -/
theorem coeff_oneSubExpNeg {a : A} (ha : a ∈ I) (n : ℕ) :
    coeff n (oneSubExpNeg hI a) = if n = 0 then 0 else (-1) ^ (n + 1) * hI.dpow n a := by
  by_cases h : n = 0
  · subst h; simp [oneSubExpNeg, DividedPowers.exp, hI.dpow_zero (I.neg_mem ha)]
  · simp only [oneSubExpNeg, map_sub, coeff_one, h, if_false, DividedPowers.exp, coeff_mk,
      dpow_neg hI ha, zero_sub, pow_succ]
    ring

/-- `exp(a) · (1 − exp(−a)) = exp(a) − 1`. -/
theorem exp_mul_oneSubExpNeg {a : A} (ha : a ∈ I) : hI.exp a * oneSubExpNeg hI a = hI.exp a - 1 := by
  rw [oneSubExpNeg, mul_sub, mul_one, exp_mul_exp_neg hI ha]

/-- Clearing `1 − q⁻¹`: `M (1 − q⁻¹)² = V ↔ M (q − 1)² = V q²`, with `q = exp a` a unit. -/
theorem mul_oneSubExpNeg_sq_eq_iff {a : A} (ha : a ∈ I) (V M : A) :
    C M * oneSubExpNeg hI a ^ 2 = C V ↔ C M * (hI.exp a - 1) ^ 2 = C V * hI.exp a ^ 2 := by
  have hu : IsUnit (hI.exp a ^ 2) :=
    (isUnit_of_mul_eq_one _ _ (exp_mul_exp_neg hI ha)).pow 2
  have key : (hI.exp a - 1) ^ 2 = hI.exp a ^ 2 * oneSubExpNeg hI a ^ 2 := by
    rw [← exp_mul_oneSubExpNeg hI ha]; ring
  rw [key]
  constructor
  · intro h; rw [← h]; ring
  · intro h; apply hu.mul_left_cancel; linear_combination h

/-! ## The ODEs that identify `exp(aX)` and `−log(1 − hX)` over `A`

Over a commutative ring nothing is divided by `n!`.  The two series below are
characterised by their formal derivatives; over a ℚ-algebra these ODEs (with
constant term 1, resp. 0) determine them as `exp(aX)` and `−log(1 − hX)`. -/

open scoped PowerSeries

/-- `d/dX exp(aX) = a · exp(aX)`. -/
theorem derivative_exp {a : A} (ha : a ∈ I) : d⁄dX A (hI.exp a) = C a * hI.exp a := by
  ext n
  have h := hI.mul_dpow (m := 1) (n := n) ha
  rw [hI.dpow_one ha, Nat.choose_one_right, add_comm 1 n] at h
  simp only [coeff_derivative, coeff_C_mul, DividedPowers.exp, coeff_mk, h]
  push_cast; ring

/-- The divided-power logarithm `Σ_{n ≥ 1} (n−1)! γ_n(h) Xⁿ`, i.e. `−log(1 − hX)`.
All coefficients lie in `A`. -/
noncomputable def pdLog (h : A) : PowerSeries A :=
  PowerSeries.mk fun n => match n with
    | 0 => 0
    | k + 1 => (k ! : A) * hI.dpow (k + 1) h

/-- `d/dX pdLog(h) = Σ h^{m+1} Xᵐ`. -/
theorem derivative_pdLog {h : A} (hh : h ∈ I) :
    d⁄dX A (pdLog hI h) = PowerSeries.mk fun m => h ^ (m + 1) := by
  ext m
  rw [coeff_derivative, coeff_mk, ← hI.factorial_mul_dpow_eq_pow hh]
  simp only [pdLog, coeff_mk, Nat.factorial_succ]
  push_cast; ring

/-- `(1 − hX) · Σ h^{m+1} Xᵐ = h`. -/
theorem one_sub_mul_geom (h : A) :
    (1 - C h * X) * (PowerSeries.mk fun m => h ^ (m + 1)) = C h := by
  ext n
  rw [sub_mul, one_mul, mul_assoc, map_sub, coeff_C_mul, coeff_mk, coeff_C]
  cases n with
  | zero => rw [coeff_zero_X_mul, if_pos rfl]; ring
  | succ k => rw [coeff_succ_X_mul, coeff_mk, if_neg (Nat.succ_ne_zero k)]; ring

/-- The ODE of `−log(1 − hX)`: `(1 − hX) · d/dX pdLog(h) = h`, over any commutative ring. -/
theorem pdLog_ode {h : A} (hh : h ∈ I) :
    (1 - C h * X) * d⁄dX A (pdLog hI h) = C h := by
  rw [derivative_pdLog hI hh, one_sub_mul_geom]

/-! ## Divided-power series and binomial convolution

`dpSeries b a = Σ bₙ γₙ(a) Xⁿ` is the divided-power form of the exponential generating
function `Σ bₙ (aX)ⁿ / n!`. The product of two such series is the series of the binomial
convolution, with integer binomial coefficients; nothing is divided by `n!`. -/

/-- The divided-power series `Σ bₙ γₙ(a) Xⁿ`, i.e. `Σ bₙ (aX)ⁿ/n!` written without `1/n!`. -/
noncomputable def dpSeries (b : ℕ → A) (a : A) : PowerSeries A :=
  PowerSeries.mk fun n => b n * hI.dpow n a

/-- Binomial convolution `(b ⋆ c)ₙ = Σ_{i+j=n} C(n,i) bᵢ cⱼ`. -/
def binConv (b c : ℕ → A) (n : ℕ) : A :=
  ∑ p ∈ Finset.antidiagonal n, (n.choose p.1 : A) * b p.1 * c p.2

/-- Divided-power series multiply by binomial convolution. -/
theorem dpSeries_mul {a : A} (ha : a ∈ I) (b c : ℕ → A) :
    dpSeries hI b a * dpSeries hI c a = dpSeries hI (binConv b c) a := by
  ext n
  simp only [coeff_mul, dpSeries, coeff_mk, binConv, Finset.sum_mul]
  refine Finset.sum_congr rfl fun p hp => ?_
  rw [Finset.mem_antidiagonal] at hp
  have h := hI.mul_dpow (m := p.1) (n := p.2) ha
  rw [hp] at h
  linear_combination (b p.1 * c p.2) * h

/-- The derivative of a divided-power series: `d/dX Σ bₙ γₙ(a) Xⁿ = a · Σ bₙ₊₁ γₙ(a) Xⁿ`. -/
theorem derivative_dpSeries {a : A} (ha : a ∈ I) (b : ℕ → A) :
    d⁄dX A (dpSeries hI b a) = C a * dpSeries hI (fun n => b (n + 1)) a := by
  ext n
  have h := hI.mul_dpow (m := n) (n := 1) ha
  rw [hI.dpow_one ha, Nat.choose_succ_self_right] at h
  simp only [coeff_derivative, coeff_C_mul, dpSeries, coeff_mk]
  push_cast at h ⊢
  linear_combination (-b (n + 1)) * h

/-- Over a `ℚ`-algebra the divided-power series is the exponential generating function:
`Σ bₙ γₙ(a) Xⁿ = Σ bₙ aⁿ/n! Xⁿ`. -/
theorem dpSeries_eq_egf [Algebra ℚ A] {a : A} (ha : a ∈ I) (b : ℕ → A) :
    dpSeries hI b a = PowerSeries.mk fun n => b n * a ^ n * algebraMap ℚ A (1 / n !) := by
  ext n
  simp only [dpSeries, coeff_mk]
  have hf : (n ! : A) * algebraMap ℚ A (1 / n !) = 1 := by
    rw [← map_natCast (algebraMap ℚ A), ← map_mul, mul_one_div_cancel
      (by exact_mod_cast (Nat.factorial_pos n).ne'), map_one]
  rw [← hI.factorial_mul_dpow_eq_pow ha]
  linear_combination (-(b n * hI.dpow n a)) * hf

/-- Over a `ℚ`-algebra, `exp(aX)` in divided powers is Mathlib's `exp` rescaled by `a`. -/
theorem exp_eq_rescale_exp [Algebra ℚ A] {a : A} (ha : a ∈ I) :
    hI.exp a = rescale a (PowerSeries.exp A) := by
  have h := dpSeries_eq_egf hI ha (fun _ => 1)
  ext n
  have hn := congrArg (coeff n) h
  simp only [dpSeries, coeff_mk, one_mul] at hn
  simp only [DividedPowers.exp, coeff_mk, coeff_rescale, coeff_exp, hn]

/-! ## Moments and cumulants

`M = exp K` for exponential generating functions is the differential equation `M' = K' M`.
In divided powers this is the integer moment–cumulant recursion
`μₙ₊₁ = Σ_{i+j=n} C(n,i) κᵢ₊₁ μⱼ`. -/

/-- If `μ` satisfies the moment–cumulant recursion for `κ`, then `M' = K' · M` for the
divided-power series `M = Σ μₙ γₙ(a)Xⁿ`, `K = Σ κₙ γₙ(a)Xⁿ`. -/
theorem moment_cumulant_ode {a : A} (ha : a ∈ I) (μ κ : ℕ → A)
    (hrec : ∀ n, μ (n + 1) = binConv (fun i => κ (i + 1)) μ n) :
    d⁄dX A (dpSeries hI μ a) = d⁄dX A (dpSeries hI κ a) * dpSeries hI μ a := by
  rw [derivative_dpSeries hI ha, derivative_dpSeries hI ha, mul_assoc, dpSeries_mul hI ha]
  congr 2
  funext n
  exact hrec n

/-! ## The involution numbers

`I(0) = I(1) = 1`, `I(n+2) = I(n+1) + (n+1) I(n)` counts involutions of `n` points. Its
exponential generating function is `exp(aX + a²X²/2)`. -/

/-- The involution numbers. -/
def involution : ℕ → ℕ
  | 0 => 1
  | 1 => 1
  | n + 2 => involution (n + 1) + (n + 1) * involution n

/-- The divided-power involution series `Σ I(n) γₙ(a) Xⁿ` satisfies
`d/dX F = (a + a²X) F`, the differential equation of `exp(aX + a²X²/2)`. -/
theorem involution_ode {a : A} (ha : a ∈ I) :
    d⁄dX A (dpSeries hI (fun n => (involution n : A)) a) =
      (C a + C (a ^ 2) * X) * dpSeries hI (fun n => (involution n : A)) a := by
  rw [derivative_dpSeries hI ha]
  ext n
  have hs : ∀ m, ((m + 1 : ℕ) : A) * hI.dpow (m + 1) a = a * hI.dpow m a := by
    intro m
    have h := hI.mul_dpow (m := m) (n := 1) ha
    rw [hI.dpow_one ha, Nat.choose_succ_self_right] at h
    push_cast at h ⊢
    linear_combination -h
  simp only [coeff_C_mul, add_mul, map_add, mul_assoc, dpSeries, coeff_mk]
  cases n with
  | zero =>
    simp [involution, coeff_zero_X_mul]
  | succ k =>
    rw [coeff_succ_X_mul, coeff_mk]
    have h1 := hs k
    simp only [involution]
    push_cast at h1 ⊢
    linear_combination (a * (involution k : A)) * h1

/-! ## The Todd series

`t/(1 − e^{−t}) = Σ B'ₙ tⁿ/n!`. In divided powers the defining identity
`Todd · (1 − e^{−t}) = t` is an integer recursion on the coefficients; the Bernoulli
numbers enter only as its solution over `ℚ`. -/

/-- If `b` satisfies `Σ_{i+j=n, j ≥ 1} (−1)^{j+1} C(n,i) bᵢ = [n = 1]`, then
`(Σ bₙ γₙ(a) Xⁿ) · (1 − exp(−a)) = aX`. Over `ℚ` the solution is `bₙ = B'ₙ` (`B'₁ = +1/2`). -/
theorem todd_mul_oneSubExpNeg {a : A} (ha : a ∈ I) (b : ℕ → A)
    (hb : ∀ n, binConv b (fun j => if j = 0 then 0 else (-1) ^ (j + 1)) n =
      if n = 1 then 1 else 0) :
    dpSeries hI b a * oneSubExpNeg hI a = C a * X := by
  have hh : oneSubExpNeg hI a =
      dpSeries hI (fun j => if j = 0 then (0 : A) else (-1) ^ (j + 1)) a := by
    ext n
    rw [coeff_oneSubExpNeg hI ha, dpSeries, coeff_mk]
    split_ifs <;> simp
  rw [hh, dpSeries_mul hI ha]
  ext n
  rw [dpSeries, coeff_mk, hb n, coeff_C_mul, coeff_X]
  split_ifs with h
  · subst h; rw [hI.dpow_one ha]; ring
  · ring

/-- Over a `ℚ`-algebra the Todd recursion is solved by `B'ₙ` (`B'₁ = +1/2`):
`(Σ B'ₙ γₙ(a) Xⁿ) · (1 − exp(−aX)) = aX`, i.e. `Σ B'ₙ tⁿ/n! = t/(1 − e^{−t})` at `t = aX`. -/
theorem todd_bernoulli'_mul_oneSubExpNeg [Algebra ℚ A] {a : A} (ha : a ∈ I) :
    dpSeries hI (fun n => algebraMap ℚ A (bernoulli' n)) a * oneSubExpNeg hI a = C a * X := by
  have hB : dpSeries hI (fun n => algebraMap ℚ A (bernoulli' n)) a =
      rescale a (bernoulli'PowerSeries A) := by
    rw [dpSeries_eq_egf hI ha]
    ext n
    simp only [coeff_mk, coeff_rescale, bernoulli'PowerSeries, one_div]
    rw [div_eq_mul_inv, map_mul]; ring
  have hE : hI.exp (-a) = rescale a (evalNegHom (PowerSeries.exp A)) := by
    rw [exp_eq_rescale_exp hI (I.neg_mem ha)]
    rw [show -a = (-1) * a by ring, rescale_mul]
    rfl
  have key : bernoulli'PowerSeries A * (1 - evalNegHom (PowerSeries.exp A)) = X := by
    have h1 := bernoulli'PowerSeries_mul_exp_sub_one A
    have h2 := exp_mul_exp_neg_eq_one (A := A)
    linear_combination (evalNegHom (PowerSeries.exp A)) * h1 + (X - bernoulli'PowerSeries A) * h2
  rw [hB, oneSubExpNeg, hE, ← map_one (rescale a), ← map_sub, ← map_mul, key, rescale_X]

/-- **`thm:divided-power-generating-functions`, items (1)–(4) over a commutative ring.**
For `a ∈ I`: (1) divided-power series multiply by binomial convolution and differentiate by
shift; (2) the moment–cumulant recursion gives `M' = K' M`; (3) the involution series solves
`F' = (a + a²X) F`; (4) the integer Todd recursion gives `Todd · (1 − exp(−aX)) = aX`.
No factorial is inverted. -/
theorem divided_power_generating_functions {a : A} (ha : a ∈ I) :
    (∀ b c : ℕ → A, dpSeries hI b a * dpSeries hI c a = dpSeries hI (binConv b c) a) ∧
    (∀ b : ℕ → A, d⁄dX A (dpSeries hI b a) = C a * dpSeries hI (fun n => b (n + 1)) a) ∧
    (∀ μ κ : ℕ → A, (∀ n, μ (n + 1) = binConv (fun i => κ (i + 1)) μ n) →
      d⁄dX A (dpSeries hI μ a) = d⁄dX A (dpSeries hI κ a) * dpSeries hI μ a) ∧
    (d⁄dX A (dpSeries hI (fun n => (involution n : A)) a) =
      (C a + C (a ^ 2) * X) * dpSeries hI (fun n => (involution n : A)) a) ∧
    (∀ b : ℕ → A, (∀ n, binConv b (fun j => if j = 0 then 0 else (-1) ^ (j + 1)) n =
        if n = 1 then 1 else 0) →
      dpSeries hI b a * oneSubExpNeg hI a = C a * X) :=
  ⟨fun b c => dpSeries_mul hI ha b c, fun b => derivative_dpSeries hI ha b,
    fun μ κ h => moment_cumulant_ode hI ha μ κ h, involution_ode hI ha,
    fun b hb => todd_mul_oneSubExpNeg hI ha b hb⟩

/-- **`thm:divided-power-generating-functions`, the `ℚ`-algebra reading.** Over a `ℚ`-algebra
the divided-power series is the exponential generating function, `exp_γ(aX) = e^{aX}`, and
`B'ₙ` solves the Todd recursion, giving `Σ B'ₙ tⁿ/n! = t/(1 − e^{−t})`. -/
theorem divided_power_generating_functions_rat [Algebra ℚ A] {a : A} (ha : a ∈ I) :
    (∀ b : ℕ → A, dpSeries hI b a =
      PowerSeries.mk fun n => b n * a ^ n * algebraMap ℚ A (1 / n !)) ∧
    hI.exp a = rescale a (PowerSeries.exp A) ∧
    dpSeries hI (fun n => algebraMap ℚ A (bernoulli' n)) a * oneSubExpNeg hI a = C a * X :=
  ⟨fun b => dpSeries_eq_egf hI ha b, exp_eq_rescale_exp hI ha,
    todd_bernoulli'_mul_oneSubExpNeg hI ha⟩

end DividedPowers
