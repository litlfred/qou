import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
import Mathlib.RingTheory.Polynomial.Cyclotomic.Expand
import Mathlib.RingTheory.Polynomial.UniqueFactorization
import Mathlib.Topology.Algebra.Polynomial
import Mathlib.Topology.Instances.Rat
import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# Laws in one half-twist: a closing pair of cell factors has three possible splits

Let `u` be the square root of `q` and `[2] = u² + u⁻²`, so `u² [2] = u⁴ + 1`. A *law* is an element
of `ℤ[u, u⁻¹, [2]⁻¹]`, written `P(u) / (u^i (u⁴ + 1)^s)` with `P` an integer polynomial.

* `factor_form`: two laws `f, g` with `f g u² = 1` are `± u^k [2]^m` up to the shift of exponents.
* `three_splits`: if moreover `0 < f ≤ 1` and `0 < g ≤ 1` for every `u > 1`, then
  `(f, g) = (1, u⁻²)`, `(u⁻¹, u⁻¹)` or `(u⁻², 1)`.
* `equal_split`: if both are strictly below `1`, then `f = g = u⁻¹`.

No root of `u` is needed, and that `f` and `g` are units is a conclusion.
-/

set_option autoImplicit false

open Polynomial

namespace MathlibExt.CellSplit

/-- The value at `u` of the law `P / (u^i (u⁴ + 1)^s)`. -/
noncomputable def law (P : ℤ[X]) (i s : ℕ) (u : ℚ) : ℚ := aeval u P / (u ^ i * (u ^ 4 + 1) ^ s)

theorem prime_p : Prime (X ^ 4 + 1 : ℤ[X]) := by
  have h : cyclotomic 8 ℤ = X ^ 4 + 1 := by
    have := cyclotomic_prime_pow_eq_geom_sum (R := ℤ) (n := 2) Nat.prime_two
    norm_num [Finset.sum_range_succ] at this
    rw [this]; ring
  rw [← h]
  exact (cyclotomic.irreducible (by norm_num)).prime

/-- A divisor of `X^A (X⁴ + 1)^M` is `± X^a (X⁴ + 1)^b`. -/
theorem divisor_form {P : ℤ[X]} {A M : ℕ} (h : P ∣ X ^ A * (X ^ 4 + 1) ^ M) :
    ∃ (e : ℤ) (a b : ℕ), (e = 1 ∨ e = -1) ∧ P = C e * (X ^ a * (X ^ 4 + 1) ^ b) := by
  obtain ⟨P1, P2, h1, h2, rfl⟩ := exists_dvd_and_dvd_of_dvd_mul h
  obtain ⟨a, _, ha⟩ := (dvd_prime_pow prime_X _).1 h1
  obtain ⟨b, _, hb⟩ := (dvd_prime_pow prime_p _).1 h2
  obtain ⟨v, hv⟩ := (ha.mul_mul hb).symm
  obtain ⟨e, he, hev⟩ := Polynomial.isUnit_iff.1 v.isUnit
  refine ⟨e, a, b, Int.isUnit_iff.1 he, ?_⟩
  rw [← hv, ← hev, mul_comm]

theorem factor_form {P Q : ℤ[X]} {i j s t : ℕ}
    (h : ∀ u : ℚ, 1 < u → law P i s u * law Q j t u * u ^ 2 = 1) :
    P * Q * X ^ 2 = X ^ (i + j) * (X ^ 4 + 1) ^ (s + t) := by
  apply Polynomial.map_injective (Int.castRingHom ℚ) Int.cast_injective
  apply Polynomial.eq_of_infinite_eval_eq
  refine (Set.Ioi_infinite (1 : ℚ)).mono fun u hu => ?_
  have hu : 1 < u := hu
  have h0 : u ≠ 0 := by linarith
  have h1 : u ^ 4 + 1 ≠ 0 := by positivity
  have := h u hu
  rw [law, law, div_mul_div_comm, div_mul_eq_mul_div, div_eq_one_iff_eq (by positivity)] at this
  simp only [Set.mem_ofPred_eq, Polynomial.eval_map_algebraMap, ← algebraMap_int_eq, map_mul,
    map_pow, map_add, map_one, aeval_X]
  rw [pow_add, pow_add]
  linear_combination this

/-- The value of a law of the form `u^a (u⁴ + 1)^b / (u^i (u⁴ + 1)^s)`. -/
theorem law_form {P : ℤ[X]} {e : ℤ} {a b : ℕ} (i s : ℕ) (hP : P = C e * (X ^ a * (X ^ 4 + 1) ^ b))
    {u : ℚ} (hu : 0 < u) :
    law P i s u = e * (u ^ ((a : ℤ) - i) * (u ^ 4 + 1) ^ ((b : ℤ) - s)) := by
  have h1 : u ^ 4 + 1 ≠ 0 := by positivity
  rw [law, hP, zpow_sub₀ hu.ne', zpow_sub₀ h1]
  simp only [map_mul, map_pow, map_add, map_one, aeval_X, aeval_C, zpow_natCast]
  rw [algebraMap_int_eq, eq_intCast, mul_div_assoc, mul_div_mul_comm]

/-- `u^k (u⁴ + 1)^m ≤ 1` for all `u > 1` forces `m ≤ 0`. -/
theorem exponent_nonpos {k m : ℤ} (h : ∀ u : ℚ, 1 < u → u ^ k * (u ^ 4 + 1) ^ m ≤ 1) : m ≤ 0 := by
  have hc : ContinuousAt (fun u : ℚ => u ^ k * (u ^ 4 + 1) ^ m) 1 :=
    (continuousAt_id.zpow₀ k (Or.inl one_ne_zero)).mul
      (((continuousAt_id.pow 4).add continuousAt_const).zpow₀ m (Or.inl (by norm_num)))
  have h1 : (1 : ℚ) ^ k * (1 ^ 4 + 1) ^ m ≤ 1 :=
    le_of_tendsto (hc.tendsto.mono_left nhdsWithin_le_nhds)
      (Filter.eventually_of_mem (self_mem_nhdsWithin (s := Set.Ioi 1)) h)
  by_contra hm
  have : (1 : ℚ) < 2 ^ m := one_lt_zpow₀ (by norm_num) (by omega)
  norm_num at h1
  linarith

/-- **Three splits.** -/
theorem three_splits {P Q : ℤ[X]} {i j s t : ℕ}
    (h : ∀ u : ℚ, 1 < u → law P i s u * law Q j t u * u ^ 2 = 1)
    (hP : ∀ u : ℚ, 1 < u → 0 < law P i s u ∧ law P i s u ≤ 1)
    (hQ : ∀ u : ℚ, 1 < u → 0 < law Q j t u ∧ law Q j t u ≤ 1) :
    ∃ k : ℤ, (k = 0 ∨ k = -1 ∨ k = -2) ∧
      ∀ u : ℚ, 1 < u → law P i s u = u ^ k ∧ law Q j t u = u ^ (-2 - k) := by
  have hf := factor_form h
  obtain ⟨e, a, b, he, hPe⟩ := divisor_form (P := P) ⟨Q * X ^ 2, by rw [← hf, mul_assoc]⟩
  have key : ∀ u : ℚ, 1 < u → law P i s u = u ^ ((a : ℤ) - i) * (u ^ 4 + 1) ^ ((b : ℤ) - s) := by
    intro u hu
    have h0 : 0 < u := by linarith
    have hl := law_form i s hPe h0
    have hp : 0 < u ^ ((a : ℤ) - i) * (u ^ 4 + 1) ^ ((b : ℤ) - s) := by positivity
    rcases he with rfl | rfl
    · simpa using hl
    · have := (hP u hu).1
      rw [hl] at this
      push_cast at this
      linarith
  generalize (a : ℤ) - i = k at key
  generalize (b : ℤ) - s = m at key
  have keyQ : ∀ u : ℚ, 1 < u → law Q j t u = u ^ (-2 - k) * (u ^ 4 + 1) ^ (-m) := by
    intro u hu
    have h0 : 0 < u := by linarith
    have h1 : (0 : ℚ) < u ^ 4 + 1 := by positivity
    have hh := h u hu
    rw [key u hu] at hh
    have hk : (0 : ℚ) < u ^ k := by positivity
    have hm : (0 : ℚ) < (u ^ 4 + 1) ^ m := by positivity
    rw [zpow_sub₀ h0.ne', zpow_neg, zpow_neg]
    have : (u : ℚ) ^ (2 : ℤ) = u ^ 2 := by norm_cast
    rw [this]
    rw [show (u ^ 2)⁻¹ / u ^ k * ((u ^ 4 + 1) ^ m)⁻¹ = (u ^ k * (u ^ 4 + 1) ^ m * u ^ 2)⁻¹ by
      rw [mul_inv, mul_inv, div_eq_mul_inv]; ring]
    exact eq_inv_of_mul_eq_one_left (by linear_combination hh)
  have m1 : m ≤ 0 := exponent_nonpos fun u hu => key u hu ▸ (hP u hu).2
  have m2 : -m ≤ 0 := exponent_nonpos fun u hu => keyQ u hu ▸ (hQ u hu).2
  obtain rfl : m = 0 := by omega
  simp only [zpow_zero, mul_one, neg_zero] at key keyQ
  have k1 : k ≤ 0 := by
    by_contra hk
    have := key 2 (by norm_num) ▸ (hP 2 (by norm_num)).2
    have : (1 : ℚ) < 2 ^ k := one_lt_zpow₀ (by norm_num) (by omega)
    linarith
  have k2 : -2 - k ≤ 0 := by
    by_contra hk
    have := keyQ 2 (by norm_num) ▸ (hQ 2 (by norm_num)).2
    have : (1 : ℚ) < 2 ^ (-2 - k) := one_lt_zpow₀ (by norm_num) (by omega)
    linarith
  exact ⟨k, by omega, fun u hu => ⟨key u hu, keyQ u hu⟩⟩

/-- **The equal split.** If each factor is strictly below `1`, both are `u⁻¹`. -/
theorem equal_split {P Q : ℤ[X]} {i j s t : ℕ}
    (h : ∀ u : ℚ, 1 < u → law P i s u * law Q j t u * u ^ 2 = 1)
    (hP : ∀ u : ℚ, 1 < u → 0 < law P i s u ∧ law P i s u < 1)
    (hQ : ∀ u : ℚ, 1 < u → 0 < law Q j t u ∧ law Q j t u < 1) :
    ∀ u : ℚ, 1 < u → law P i s u = u⁻¹ ∧ law Q j t u = u⁻¹ := by
  obtain ⟨k, hk, H⟩ := three_splits h (fun u hu => ⟨(hP u hu).1, (hP u hu).2.le⟩)
    (fun u hu => ⟨(hQ u hu).1, (hQ u hu).2.le⟩)
  have a := (hP 2 (by norm_num)).2
  have b := (hQ 2 (by norm_num)).2
  rw [(H 2 (by norm_num)).1] at a
  rw [(H 2 (by norm_num)).2] at b
  rcases hk with rfl | rfl | rfl
  · norm_num at a
  · intro u hu
    simpa using H u hu
  · norm_num at b

end MathlibExt.CellSplit
