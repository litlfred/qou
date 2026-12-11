/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Data.Rat.Cast.Defs
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Formal Hurwitz–Weierstrass Laurent Differential Equation over `ℚ`-Algebras

-- TODO upstream: Mathlib.RingTheory.PowerSeries.Weierstrass

Constructs the cleared-pole formal Weierstrass power series
$$P(Z) = Z^2 \wp(Z) = 1 + \frac{g_2}{20} Z^4 + \frac{g_3}{28} Z^6 + \sum_{k \ge 4} c_k Z^{2k}$$
and its cleared-pole formal derivative
$$Q(Z) = Z^3 \wp'(Z) = Z P'(Z) - 2 P(Z) = -2 + \frac{g_2}{10} Z^4 + \frac{g_3}{7} Z^6 + \cdots$$
over any commutative `ℚ`-algebra `[CommRing R] [Algebra ℚ R]`, and proves the formal
Weierstrass differential equation unconditionally:
$$Q(Z)^2 = 4 P(Z)^3 - g_2 Z^4 P(Z) - g_3 Z^6.$$

Zero `ℝ`, zero `ℂ`, zero `sorry`, zero custom axioms.

-- Hurwitz (1881), Grundlagen einer independenten Theorie der elliptischen Modulfunctionen, Math. Ann. 18.
-- Ref: [lang2002algebra] https://doi.org/10.1007/978-0-387-09494-6
-/

namespace MathlibExt

open scoped BigOperators

section FormalOperators

variable {R : Type*} [CommRing R]

/-- Formal power-series differentiation `d/dZ` on `PowerSeries R` (`coeff n = (n + 1) f_{n+1}`). -/
noncomputable def psDiff : PowerSeries R →ₗ[R] PowerSeries R where
  toFun f := PowerSeries.mk fun n => ((n + 1 : ℕ) : R) * PowerSeries.coeff (n + 1) f
  map_add' f g := by
    ext n; simp [PowerSeries.coeff_mk]; ring
  map_smul' r f := by
    ext n; simp [PowerSeries.coeff_mk]; ring

/-- Coefficient formula for `psDiff`. -/
@[simp]
theorem coeff_psDiff (n : ℕ) (f : PowerSeries R) :
    PowerSeries.coeff n (psDiff f) = ((n + 1 : ℕ) : R) * PowerSeries.coeff (n + 1) f := by
  simp [psDiff]

/-- Formal Euler operator `Z d/dZ` on `PowerSeries R` (`coeff n = n f_n`). -/
noncomputable def eulerDiff : PowerSeries R →ₗ[R] PowerSeries R where
  toFun f := PowerSeries.mk fun n => (n : R) * PowerSeries.coeff n f
  map_add' f g := by
    ext n; simp [PowerSeries.coeff_mk]; ring
  map_smul' r f := by
    ext n; simp [PowerSeries.coeff_mk]; ring

/-- Coefficient formula for `eulerDiff`. -/
@[simp]
theorem coeff_eulerDiff (n : ℕ) (f : PowerSeries R) :
    PowerSeries.coeff n (eulerDiff f) = (n : R) * PowerSeries.coeff n f := by
  simp [eulerDiff]

private lemma coeff_two_mul (k : ℕ) (f : PowerSeries R) :
    PowerSeries.coeff k (2 * f) = 2 * PowerSeries.coeff k f := by
  change PowerSeries.coeff k (PowerSeries.C (2 : R) * f) = _
  rw [PowerSeries.coeff_C_mul]

private lemma coeff_three_mul (k : ℕ) (f : PowerSeries R) :
    PowerSeries.coeff k (3 * f) = 3 * PowerSeries.coeff k f := by
  change PowerSeries.coeff k (PowerSeries.C (3 : R) * f) = _
  rw [PowerSeries.coeff_C_mul]

private lemma coeff_four_mul (k : ℕ) (f : PowerSeries R) :
    PowerSeries.coeff k (4 * f) = 4 * PowerSeries.coeff k f := by
  change PowerSeries.coeff k (PowerSeries.C (4 : R) * f) = _
  rw [PowerSeries.coeff_C_mul]

private lemma coeff_six_mul (k : ℕ) (f : PowerSeries R) :
    PowerSeries.coeff k (6 * f) = 6 * PowerSeries.coeff k f := by
  change PowerSeries.coeff k (PowerSeries.C (6 : R) * f) = _
  rw [PowerSeries.coeff_C_mul]

/-- `Z · psDiff f = eulerDiff f`. -/
theorem mul_X_psDiff_eq_eulerDiff (f : PowerSeries R) :
    PowerSeries.X * psDiff f = eulerDiff f := by
  ext n
  cases n with
  | zero =>
      rw [coeff_eulerDiff, Nat.cast_zero, zero_mul, PowerSeries.coeff_zero_eq_constantCoeff,
        map_mul, PowerSeries.constantCoeff_X, zero_mul]
  | succ m =>
      rw [PowerSeries.coeff_succ_X_mul, coeff_psDiff, coeff_eulerDiff]

/-- Leibniz derivation law for `eulerDiff`. -/
theorem eulerDiff_mul (f g : PowerSeries R) :
    eulerDiff (f * g) = eulerDiff f * g + f * eulerDiff g := by
  ext n
  rw [map_add, coeff_eulerDiff, PowerSeries.coeff_mul, PowerSeries.coeff_mul,
    PowerSeries.coeff_mul, Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun p hp => ?_
  rw [coeff_eulerDiff, coeff_eulerDiff]
  have hp_eq : p.1 + p.2 = n := Finset.mem_antidiagonal.mp hp
  rw [← hp_eq]
  push_cast
  ring

/-- `eulerDiff` vanishes on constant power series. -/
@[simp]
theorem eulerDiff_C (c : R) : eulerDiff (PowerSeries.C c) = 0 := by
  ext n
  rw [coeff_eulerDiff, map_zero, PowerSeries.coeff_C]
  cases n <;> simp

/-- `eulerDiff 1 = 0`. -/
@[simp]
theorem eulerDiff_one : eulerDiff (1 : PowerSeries R) = 0 := by
  simpa using eulerDiff_C (1 : R)

/-- `eulerDiff X = X`. -/
@[simp]
theorem eulerDiff_X : eulerDiff (PowerSeries.X : PowerSeries R) = PowerSeries.X := by
  ext n
  rw [coeff_eulerDiff, PowerSeries.coeff_X]
  split_ifs with h
  · subst h; simp
  · simp

/-- `eulerDiff (C c * f) = C c * eulerDiff f`. -/
theorem eulerDiff_C_mul (c : R) (f : PowerSeries R) :
    eulerDiff (PowerSeries.C c * f) = PowerSeries.C c * eulerDiff f := by
  rw [eulerDiff_mul, eulerDiff_C, zero_mul, zero_add]

/-- `eulerDiff (f ^ 2) = 2 * f * eulerDiff f`. -/
theorem eulerDiff_sq (f : PowerSeries R) :
    eulerDiff (f ^ 2) = 2 * f * eulerDiff f := by
  rw [sq, eulerDiff_mul]
  ring

/-- `eulerDiff (f ^ 3) = 3 * f ^ 2 * eulerDiff f`. -/
theorem eulerDiff_cube (f : PowerSeries R) :
    eulerDiff (f ^ 3) = 3 * f ^ 2 * eulerDiff f := by
  rw [show (3 : ℕ) = 2 + 1 from rfl, pow_add, pow_one, eulerDiff_mul, eulerDiff_sq]
  ring

/-- `eulerDiff (X ^ k) = k * X ^ k`. -/
theorem eulerDiff_X_pow (k : ℕ) :
    eulerDiff ((PowerSeries.X : PowerSeries R) ^ k) =
      (k : PowerSeries R) * (PowerSeries.X : PowerSeries R) ^ k := by
  induction k with
  | zero => simp
  | succ m ih =>
      rw [pow_succ, eulerDiff_mul, ih, eulerDiff_X]
      push_cast
      ring

/-- Even-degree substitution `T ↦ Z^2` (`∑ c_k T^k ↦ ∑ c_k Z^{2k}`) as a ring homomorphism. -/
noncomputable def evenSeries : PowerSeries R →+* PowerSeries R where
  toFun f := PowerSeries.mk fun m => if m % 2 = 0 then PowerSeries.coeff (m / 2) f else 0
  map_zero' := by ext m; simp
  map_one' := by
    ext m
    simp only [PowerSeries.coeff_mk, PowerSeries.coeff_one]
    by_cases hm : m % 2 = 0
    · rw [if_pos hm]
      by_cases h0 : m = 0
      · subst h0; simp
      · have hd : m / 2 ≠ 0 := by omega
        rw [if_neg hd, if_neg h0]
    · rw [if_neg hm]
      have h0 : m ≠ 0 := by omega
      rw [if_neg h0]
  map_add' f g := by
    ext m
    simp only [PowerSeries.coeff_mk, map_add]
    split_ifs <;> simp
  map_mul' f g := by
    ext m
    simp only [PowerSeries.coeff_mk, PowerSeries.coeff_mul]
    by_cases hm : m % 2 = 0
    · rw [if_pos hm]
      set k := m / 2 with hk
      have hm_eq : m = 2 * k := by omega
      rw [hm_eq]
      let emb : ℕ × ℕ ↪ ℕ × ℕ :=
        ⟨fun p => (2 * p.1, 2 * p.2), fun p q h => by
          simp only [Prod.mk.injEq] at h
          ext <;> omega⟩
      have hemb : ∀ p, emb p = (2 * p.1, 2 * p.2) := fun _ => rfl
      have hsub : (Finset.antidiagonal k).map emb ⊆ Finset.antidiagonal (2 * k) := by
        intro x hx
        rcases Finset.mem_map.mp hx with ⟨p, hp, rfl⟩
        rw [Finset.mem_antidiagonal] at hp ⊢
        simp only [hemb]; omega
      rw [← Finset.sum_subset hsub]
      · rw [Finset.sum_map]
        refine Finset.sum_congr rfl fun p _ => ?_
        simp only [hemb]
        have he1 : (2 * p.1) % 2 = 0 := by omega
        have he2 : (2 * p.2) % 2 = 0 := by omega
        have hd1 : (2 * p.1) / 2 = p.1 := by omega
        have hd2 : (2 * p.2) / 2 = p.2 := by omega
        rw [if_pos he1, if_pos he2, hd1, hd2]
      · intro x hx hnot
        rw [Finset.mem_antidiagonal] at hx
        by_cases hx1 : x.1 % 2 = 0
        · have hx2 : x.2 % 2 = 0 := by omega
          exfalso
          apply hnot
          refine Finset.mem_map.mpr ⟨(x.1 / 2, x.2 / 2), ?_, ?_⟩
          · rw [Finset.mem_antidiagonal]; omega
          · ext <;> simp only [hemb] <;> omega
        · rw [if_neg hx1, zero_mul]
    · rw [if_neg hm]
      symm
      refine Finset.sum_eq_zero fun x hx => ?_
      rw [Finset.mem_antidiagonal] at hx
      by_cases hx1 : x.1 % 2 = 0
      · have hx2 : x.2 % 2 ≠ 0 := by omega
        rw [if_neg hx2, mul_zero]
      · rw [if_neg hx1, zero_mul]

/-- Coefficient formula for `evenSeries`. -/
theorem coeff_evenSeries (m : ℕ) (f : PowerSeries R) :
    PowerSeries.coeff m (evenSeries f) =
      if m % 2 = 0 then PowerSeries.coeff (m / 2) f else 0 := by
  simp [evenSeries]

/-- Coefficient `2k` of `evenSeries f` is `coeff k f`. -/
@[simp]
theorem coeff_evenSeries_two_mul (k : ℕ) (f : PowerSeries R) :
    PowerSeries.coeff (2 * k) (evenSeries f) = PowerSeries.coeff k f := by
  rw [coeff_evenSeries, if_pos (by omega), show (2 * k) / 2 = k by omega]

/-- Odd coefficients `2k + 1` of `evenSeries f` vanish. -/
@[simp]
theorem coeff_evenSeries_two_mul_add_one (k : ℕ) (f : PowerSeries R) :
    PowerSeries.coeff (2 * k + 1) (evenSeries f) = 0 := by
  rw [coeff_evenSeries, if_neg (by omega)]

/-- `evenSeries (C c) = C c`. -/
@[simp]
theorem evenSeries_C (c : R) : evenSeries (PowerSeries.C c) = PowerSeries.C c := by
  ext m
  rw [coeff_evenSeries]
  by_cases hm : m % 2 = 0
  · rw [if_pos hm, PowerSeries.coeff_C, PowerSeries.coeff_C]
    by_cases h0 : m = 0
    · subst h0; simp
    · have hd : m / 2 ≠ 0 := by omega
      rw [if_neg hd, if_neg h0]
  · rw [if_neg hm, PowerSeries.coeff_C]
    have h0 : m ≠ 0 := by omega
    rw [if_neg h0]

/-- `evenSeries X = X ^ 2`. -/
@[simp]
theorem evenSeries_X : evenSeries (PowerSeries.X : PowerSeries R) = PowerSeries.X ^ 2 := by
  ext m
  rw [coeff_evenSeries, PowerSeries.coeff_X_pow]
  by_cases hm : m % 2 = 0
  · rw [if_pos hm, PowerSeries.coeff_X]
    by_cases h2 : m = 2
    · subst h2; simp
    · have hd : m / 2 ≠ 1 := by omega
      rw [if_neg hd, if_neg h2]
  · rw [if_neg hm]
    have h2 : m ≠ 2 := by omega
    rw [if_neg h2]

/-- Intertwining identity: `Z · d/dZ (f(Z^2)) = (2 T d/dT f)(Z^2)`. -/
theorem eulerDiff_evenSeries (f : PowerSeries R) :
    eulerDiff (evenSeries f) = evenSeries (2 * eulerDiff f) := by
  ext m
  rw [coeff_eulerDiff, coeff_evenSeries, coeff_evenSeries]
  by_cases hm : m % 2 = 0
  · rw [if_pos hm, if_pos hm, coeff_two_mul, coeff_eulerDiff]
    have hm_eq : m = 2 * (m / 2) := by omega
    have hcast : (m : R) = 2 * ((m / 2 : ℕ) : R) := by
      conv_lhs => rw [hm_eq]
      push_cast; ring
    rw [hcast]
    ring
  · rw [if_neg hm, if_neg hm, mul_zero]

end FormalOperators

section HurwitzWeierstrass

variable {R : Type*} [CommRing R] [Algebra ℚ R]

/-- **Hurwitz–Weierstrass recursive coefficients** `c_k(g₂, g₃) ∈ R` for the cleared-pole
expansion `Z^2 ℘(Z) = ∑_{k ≥ 0} c_k Z^{2k}`:
`c_0 = 1`, `c_1 = 0`, `c_2 = g₂ / 20`, `c_3 = g₃ / 28`, and for `k = n + 4`,
`c_{n+4} = \frac{3}{(n+1)(2n+9)} \sum_{j=0}^{n+2} c_{j+1} c_{n+3-j}`. -/
noncomputable def hurwitzCoeff (g₂ g₃ : R) : ℕ → R
  | 0 => 1
  | 1 => 0
  | 2 => algebraMap ℚ R (1 / 20) * g₂
  | 3 => algebraMap ℚ R (1 / 28) * g₃
  | n + 4 =>
      algebraMap ℚ R (3 / (((n + 1) * (2 * n + 9) : ℕ) : ℚ)) *
        ∑ j ∈ (Finset.range (n + 3)).attach,
          hurwitzCoeff g₂ g₃ (j.1 + 1) * hurwitzCoeff g₂ g₃ (n + 3 - j.1)
termination_by k => k
decreasing_by
  all_goals
    have hj := Finset.mem_range.mp j.2
    omega

@[simp] theorem hurwitzCoeff_zero (g₂ g₃ : R) : hurwitzCoeff g₂ g₃ 0 = 1 := by
  simp [hurwitzCoeff]

@[simp] theorem hurwitzCoeff_one (g₂ g₃ : R) : hurwitzCoeff g₂ g₃ 1 = 0 := by
  simp [hurwitzCoeff]

@[simp] theorem hurwitzCoeff_two (g₂ g₃ : R) :
    hurwitzCoeff g₂ g₃ 2 = algebraMap ℚ R (1 / 20) * g₂ := by
  simp [hurwitzCoeff]

@[simp] theorem hurwitzCoeff_three (g₂ g₃ : R) :
    hurwitzCoeff g₂ g₃ 3 = algebraMap ℚ R (1 / 28) * g₃ := by
  simp [hurwitzCoeff]

/-- Unattached Finset-sum unfolding of `hurwitzCoeff (n + 4)`. -/
theorem hurwitzCoeff_add_four (g₂ g₃ : R) (n : ℕ) :
    hurwitzCoeff g₂ g₃ (n + 4) =
      algebraMap ℚ R (3 / (((n + 1) * (2 * n + 9) : ℕ) : ℚ)) *
        ∑ j ∈ Finset.range (n + 3),
          hurwitzCoeff g₂ g₃ (j + 1) * hurwitzCoeff g₂ g₃ (n + 3 - j) := by
  rw [hurwitzCoeff]
  congr 1
  exact Finset.sum_attach (Finset.range (n + 3))
    (fun j => hurwitzCoeff g₂ g₃ (j + 1) * hurwitzCoeff g₂ g₃ (n + 3 - j))

/-- Half-variable formal series `p(T) = ∑_{k ≥ 0} c_k T^k` (`T = Z^2`). -/
noncomputable def weierstrassHalfSeries (g₂ g₃ : R) : PowerSeries R :=
  PowerSeries.mk (hurwitzCoeff g₂ g₃)

@[simp]
theorem coeff_weierstrassHalfSeries (g₂ g₃ : R) (k : ℕ) :
    PowerSeries.coeff k (weierstrassHalfSeries g₂ g₃) = hurwitzCoeff g₂ g₃ k :=
  PowerSeries.coeff_mk k _

/-- Half-variable cleared-pole derivative `q(T) = 2 T p'(T) - 2 p(T)`. -/
noncomputable def weierstrassHalfSlope (g₂ g₃ : R) : PowerSeries R :=
  2 * eulerDiff (weierstrassHalfSeries g₂ g₃) - 2 * weierstrassHalfSeries g₂ g₃

/-- **Second-order formal Weierstrass equation in `T = Z^2`:**
`2 T q'(T) - 3 q(T) = 6 p(T)^2 - (g₂ / 2) T^2`. -/
theorem weierstrassHalf_second_order (g₂ g₃ : R) :
    2 * eulerDiff (weierstrassHalfSlope g₂ g₃) - 3 * weierstrassHalfSlope g₂ g₃ =
      6 * weierstrassHalfSeries g₂ g₃ ^ 2 -
        PowerSeries.C (algebraMap ℚ R (1 / 2) * g₂) * PowerSeries.X ^ 2 := by
  set p := weierstrassHalfSeries g₂ g₃
  set q := weierstrassHalfSlope g₂ g₃
  have hq_coeff : ∀ k : ℕ,
      PowerSeries.coeff k q = (2 * (k : R) - 2) * hurwitzCoeff g₂ g₃ k := by
    intro k
    simp only [q, weierstrassHalfSlope, map_sub, coeff_two_mul, coeff_eulerDiff,
      coeff_weierstrassHalfSeries]
    ring
  have hlhs : ∀ k : ℕ,
      PowerSeries.coeff k (2 * eulerDiff q - 3 * q) =
        (2 * (k : R) - 3) * (2 * (k : R) - 2) * hurwitzCoeff g₂ g₃ k := by
    intro k
    rw [map_sub, coeff_two_mul, coeff_three_mul, coeff_eulerDiff, hq_coeff k]
    ring
  ext k
  rw [hlhs k, map_sub, coeff_six_mul, sq, PowerSeries.coeff_mul,
    PowerSeries.coeff_C_mul, PowerSeries.coeff_X_pow]
  rcases k with _ | _ | _ | _ | n
  · -- k = 0
    rw [Finset.Nat.sum_antidiagonal_eq_sum_range_succ
      (fun i j => PowerSeries.coeff i p * PowerSeries.coeff j p) 0]
    simp [p]
    ring
  · -- k = 1
    rw [Finset.Nat.sum_antidiagonal_eq_sum_range_succ
      (fun i j => PowerSeries.coeff i p * PowerSeries.coeff j p) 1]
    simp [p, Finset.sum_range_succ]
  · -- k = 2
    rw [Finset.Nat.sum_antidiagonal_eq_sum_range_succ
      (fun i j => PowerSeries.coeff i p * PowerSeries.coeff j p) 2]
    simp only [p, Finset.sum_range_succ, Finset.sum_range_zero, zero_add,
      Nat.reduceSub, coeff_weierstrassHalfSeries,
      hurwitzCoeff_zero, hurwitzCoeff_one, hurwitzCoeff_two, ↓reduceIte]
    rw [hurwitzCoeff_two]
    have hrat : (2 : R) * algebraMap ℚ R (1 / 20) =
        (12 : R) * algebraMap ℚ R (1 / 20) - algebraMap ℚ R (1 / 2) := by
      have hq2 : (2 : ℚ) * (1 / 20) = 12 * (1 / 20) - (1 / 2) := by norm_num
      have := congrArg (algebraMap ℚ R) hq2
      rw [map_mul, map_sub, map_mul, map_ofNat, map_ofNat] at this
      exact this
    push_cast
    linear_combination g₂ * hrat
  · -- k = 3
    rw [Finset.Nat.sum_antidiagonal_eq_sum_range_succ
      (fun i j => PowerSeries.coeff i p * PowerSeries.coeff j p) 3]
    simp only [p, Finset.sum_range_succ, Finset.sum_range_zero, zero_add,
      Nat.reduceSub, coeff_weierstrassHalfSeries,
      hurwitzCoeff_zero, hurwitzCoeff_one, hurwitzCoeff_two, hurwitzCoeff_three,
      show (3 : ℕ) ≠ 2 by decide, ↓reduceIte]
    rw [hurwitzCoeff_three]
    push_cast
    ring
  · -- k = n + 4
    have hne2 : n + 4 ≠ 2 := by omega
    rw [if_neg hne2, mul_zero, sub_zero]
    rw [Finset.Nat.sum_antidiagonal_eq_sum_range_succ
      (fun i j => PowerSeries.coeff i p * PowerSeries.coeff j p) (n + 4)]
    simp only [p, coeff_weierstrassHalfSeries]
    rw [Finset.sum_range_succ, Nat.sub_self, hurwitzCoeff_zero, mul_one]
    rw [Finset.sum_range_succ', Nat.sub_zero, hurwitzCoeff_zero, one_mul]
    have hsub_eq : ∑ j ∈ Finset.range (n + 3),
        hurwitzCoeff g₂ g₃ (j + 1) * hurwitzCoeff g₂ g₃ (n + 4 - (j + 1)) =
      ∑ j ∈ Finset.range (n + 3),
        hurwitzCoeff g₂ g₃ (j + 1) * hurwitzCoeff g₂ g₃ (n + 3 - j) :=
      Finset.sum_congr rfl fun j _ => by rw [show n + 4 - (j + 1) = n + 3 - j by omega]
    rw [hsub_eq]
    set S := ∑ j ∈ Finset.range (n + 3),
      hurwitzCoeff g₂ g₃ (j + 1) * hurwitzCoeff g₂ g₃ (n + 3 - j)
    rw [hurwitzCoeff_add_four g₂ g₃ n]
    set d : ℚ := (((n + 1) * (2 * n + 9) : ℕ) : ℚ)
    have hd_pos : (0 : ℚ) < d := by
      simp only [d]; exact_mod_cast Nat.mul_pos (Nat.succ_pos n) (by omega)
    have hd_ne : d ≠ 0 := hd_pos.ne'
    have hq_id : ((2 * ((n + 4 : ℕ) : ℚ) - 3) * (2 * ((n + 4 : ℕ) : ℚ) - 2) - 12) *
        (3 / d) = 6 := by
      rw [mul_div_assoc', div_eq_iff hd_ne]
      simp only [d]
      push_cast
      ring
    have hr_id := congrArg (algebraMap ℚ R) hq_id
    simp only [map_mul, map_sub, map_natCast, map_ofNat] at hr_id
    push_cast at hr_id ⊢
    linear_combination S * hr_id

/-- **First-order formal Weierstrass equation in `T = Z^2`:**
`q(T)^2 = 4 p(T)^3 - g₂ T^2 p(T) - g₃ T^3`. -/
theorem weierstrassHalf_ode (g₂ g₃ : R) :
    weierstrassHalfSlope g₂ g₃ ^ 2 =
      4 * weierstrassHalfSeries g₂ g₃ ^ 3 -
        PowerSeries.C g₂ * PowerSeries.X ^ 2 * weierstrassHalfSeries g₂ g₃ -
        PowerSeries.C g₃ * PowerSeries.X ^ 3 := by
  set p := weierstrassHalfSeries g₂ g₃
  set q := weierstrassHalfSlope g₂ g₃
  set Δ := q ^ 2 - (4 * p ^ 3 - PowerSeries.C g₂ * PowerSeries.X ^ 2 * p -
      PowerSeries.C g₃ * PowerSeries.X ^ 3)
  suffices hΔ : Δ = 0 by exact sub_eq_zero.mp hΔ
  have h2eq : 2 * eulerDiff q =
      3 * q + 6 * p ^ 2 -
        PowerSeries.C (algebraMap ℚ R (1 / 2) * g₂) * PowerSeries.X ^ 2 := by
    linear_combination weierstrassHalf_second_order g₂ g₃
  have h2ep : 2 * eulerDiff p = q + 2 * p := by
    simp only [q, weierstrassHalfSlope]; ring
  have hC2 : (2 : PowerSeries R) * PowerSeries.C (algebraMap ℚ R (1 / 2) * g₂) =
      PowerSeries.C g₂ := by
    change PowerSeries.C (2 : R) * PowerSeries.C (algebraMap ℚ R (1 / 2) * g₂) = PowerSeries.C g₂
    rw [← map_mul]
    congr 1
    have hr2 : (2 : R) * algebraMap ℚ R (1 / 2) = 1 := by
      have := congrArg (algebraMap ℚ R) (show (2 : ℚ) * (1 / 2) = 1 by norm_num)
      rw [map_mul, map_ofNat, map_one] at this
      exact this
    calc (2 : R) * (algebraMap ℚ R (1 / 2) * g₂)
        = ((2 : R) * algebraMap ℚ R (1 / 2)) * g₂ := by ring
      _ = 1 * g₂ := by rw [hr2]
      _ = g₂ := one_mul g₂
  have heΔ : 2 * eulerDiff Δ - 6 * Δ = 0 := by
    simp only [Δ, map_sub]
    rw [eulerDiff_sq q]
    have hp3 : eulerDiff (4 * p ^ 3) = 4 * (3 * p ^ 2 * eulerDiff p) := by
      change eulerDiff (PowerSeries.C (4 : R) * p ^ 3) = _
      rw [eulerDiff_C_mul, eulerDiff_cube]; rfl
    have hg2p : eulerDiff (PowerSeries.C g₂ * PowerSeries.X ^ 2 * p) =
        PowerSeries.C g₂ * (2 * PowerSeries.X ^ 2 * p + PowerSeries.X ^ 2 * eulerDiff p) := by
      rw [mul_assoc, eulerDiff_C_mul, eulerDiff_mul, eulerDiff_X_pow 2]
      push_cast; ring
    have hg3 : eulerDiff (PowerSeries.C g₃ * PowerSeries.X ^ 3) =
        3 * PowerSeries.C g₃ * PowerSeries.X ^ 3 := by
      rw [eulerDiff_C_mul, eulerDiff_X_pow 3]
      push_cast; ring
    rw [hp3, hg2p, hg3]
    calc 2 * (2 * q * eulerDiff q - (4 * (3 * p ^ 2 * eulerDiff p) -
            PowerSeries.C g₂ * (2 * PowerSeries.X ^ 2 * p + PowerSeries.X ^ 2 * eulerDiff p) -
            3 * PowerSeries.C g₃ * PowerSeries.X ^ 3)) -
          6 * (q ^ 2 - (4 * p ^ 3 - PowerSeries.C g₂ * PowerSeries.X ^ 2 * p -
            PowerSeries.C g₃ * PowerSeries.X ^ 3))
        = 2 * q * (2 * eulerDiff q) - 12 * p ^ 2 * (2 * eulerDiff p) +
            PowerSeries.C g₂ * PowerSeries.X ^ 2 * (2 * eulerDiff p) +
            4 * PowerSeries.C g₂ * PowerSeries.X ^ 2 * p +
            6 * PowerSeries.C g₃ * PowerSeries.X ^ 3 -
            6 * q ^ 2 + 24 * p ^ 3 - 6 * PowerSeries.C g₂ * PowerSeries.X ^ 2 * p -
            6 * PowerSeries.C g₃ * PowerSeries.X ^ 3 := by ring
      _ = 2 * q * (3 * q + 6 * p ^ 2 -
            PowerSeries.C (algebraMap ℚ R (1 / 2) * g₂) * PowerSeries.X ^ 2) -
            12 * p ^ 2 * (q + 2 * p) +
            PowerSeries.C g₂ * PowerSeries.X ^ 2 * (q + 2 * p) +
            4 * PowerSeries.C g₂ * PowerSeries.X ^ 2 * p -
            6 * q ^ 2 + 24 * p ^ 3 - 6 * PowerSeries.C g₂ * PowerSeries.X ^ 2 * p := by
          rw [h2eq, h2ep]; ring
      _ = (PowerSeries.C g₂ - (2 : PowerSeries R) *
            PowerSeries.C (algebraMap ℚ R (1 / 2) * g₂)) *
            (q * PowerSeries.X ^ 2) := by ring
      _ = 0 := by rw [hC2, sub_self, zero_mul]
  ext k
  rw [map_zero]
  by_cases hk3 : k = 3
  · subst hk3
    have hq_coeff : ∀ m : ℕ,
        PowerSeries.coeff m q = (2 * (m : R) - 2) * hurwitzCoeff g₂ g₃ m := by
      intro m
      simp only [q, weierstrassHalfSlope, map_sub, coeff_two_mul, coeff_eulerDiff,
        coeff_weierstrassHalfSeries]
      ring
    have hp2_coeff : ∀ m : ℕ, PowerSeries.coeff m (p ^ 2) =
        ∑ i ∈ Finset.range (m + 1), hurwitzCoeff g₂ g₃ i * hurwitzCoeff g₂ g₃ (m - i) := by
      intro m
      rw [sq, PowerSeries.coeff_mul,
        Finset.Nat.sum_antidiagonal_eq_sum_range_succ
          (fun i j => PowerSeries.coeff i p * PowerSeries.coeff j p) m]
      simp [p, coeff_weierstrassHalfSeries]
    simp only [Δ, map_sub]
    rw [sq, PowerSeries.coeff_mul,
      Finset.Nat.sum_antidiagonal_eq_sum_range_succ
        (fun i j => PowerSeries.coeff i q * PowerSeries.coeff j q) 3]
    rw [coeff_four_mul 3 (p ^ 3), show p ^ 3 = p ^ 2 * p by ring,
      PowerSeries.coeff_mul,
      Finset.Nat.sum_antidiagonal_eq_sum_range_succ
        (fun i j => PowerSeries.coeff i (p ^ 2) * PowerSeries.coeff j p) 3]
    have hg2_term : PowerSeries.coeff 3 (PowerSeries.C g₂ * PowerSeries.X ^ 2 * p) = 0 := by
      rw [mul_assoc, PowerSeries.coeff_C_mul, sq, mul_assoc,
        PowerSeries.coeff_succ_X_mul, PowerSeries.coeff_succ_X_mul]
      simp [p, coeff_weierstrassHalfSeries]
    have hg3_term : PowerSeries.coeff 3 (PowerSeries.C g₃ * PowerSeries.X ^ 3) = g₃ := by
      rw [PowerSeries.coeff_C_mul, PowerSeries.coeff_X_pow, if_pos rfl, mul_one]
    rw [hg2_term, hg3_term]
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add,
      hq_coeff, hp2_coeff, Nat.reduceSub, p, coeff_weierstrassHalfSeries,
      hurwitzCoeff_zero, hurwitzCoeff_one, hurwitzCoeff_two, hurwitzCoeff_three]
    have h28 : (28 : R) * algebraMap ℚ R (1 / 28) = 1 := by
      have := congrArg (algebraMap ℚ R) (show (28 : ℚ) * (1 / 28) = 1 by norm_num)
      rw [map_mul, map_ofNat, map_one] at this
      exact this
    push_cast
    linear_combination -g₃ * h28
  · have hc : (2 * (k : R) - 6) * PowerSeries.coeff k Δ = 0 := by
      have h0 := congrArg (PowerSeries.coeff k) heΔ
      rw [map_zero, map_sub, coeff_two_mul, coeff_six_mul, coeff_eulerDiff] at h0
      linear_combination h0
    set r : ℚ := 2 * (k : ℚ) - 6
    have hr_ne : r ≠ 0 := by
      dsimp [r]; intro hr0
      have hkQ : (k : ℚ) = 3 := by linarith
      exact hk3 (by exact_mod_cast hkQ)
    have hinv : algebraMap ℚ R r⁻¹ * algebraMap ℚ R r = 1 := by
      rw [← map_mul, inv_mul_cancel₀ hr_ne, map_one]
    have hr_cast : algebraMap ℚ R r = 2 * (k : R) - 6 := by
      dsimp [r]
      rw [map_sub, map_mul, map_ofNat, map_natCast, map_ofNat]
    rw [hr_cast] at hinv
    calc PowerSeries.coeff k Δ
        = 1 * PowerSeries.coeff k Δ := (one_mul _).symm
      _ = (algebraMap ℚ R r⁻¹ * (2 * (k : R) - 6)) * PowerSeries.coeff k Δ := by rw [hinv]
      _ = algebraMap ℚ R r⁻¹ * ((2 * (k : R) - 6) * PowerSeries.coeff k Δ) := by ring
      _ = 0 := by rw [hc, mul_zero]

/-- **Cleared-pole formal Weierstrass series**
`P(Z) = Z^2 ℘(Z) = 1 + (g₂/20) Z^4 + (g₃/28) Z^6 + ⋯ ∈ R⟦Z⟧`. -/
noncomputable def weierstrassPSeries (g₂ g₃ : R) : PowerSeries R :=
  evenSeries (weierstrassHalfSeries g₂ g₃)

/-- **Cleared-pole formal Weierstrass derivative series**
`Q(Z) = Z^3 ℘'(Z) = Z P'(Z) - 2 P(Z) = -2 + (g₂/10) Z^4 + (g₃/7) Z^6 + ⋯ ∈ R⟦Z⟧`. -/
noncomputable def weierstrassQSeries (g₂ g₃ : R) : PowerSeries R :=
  PowerSeries.X * psDiff (weierstrassPSeries g₂ g₃) - 2 * weierstrassPSeries g₂ g₃

/-- Constant term of `P(Z) = Z^2 ℘(Z)` is `1` (principal part `Z^{-2}` of `℘`). -/
@[simp]
theorem coeff_zero_weierstrassPSeries (g₂ g₃ : R) :
    PowerSeries.coeff 0 (weierstrassPSeries g₂ g₃) = 1 := by
  simpa [weierstrassPSeries] using coeff_evenSeries_two_mul 0 (weierstrassHalfSeries g₂ g₃)

/-- Constant term of `Q(Z) = Z^3 ℘'(Z)` is `-2` (principal part `-2 Z^{-3}` of `℘'`). -/
@[simp]
theorem coeff_zero_weierstrassQSeries (g₂ g₃ : R) :
    PowerSeries.coeff 0 (weierstrassQSeries g₂ g₃) = -2 := by
  unfold weierstrassQSeries
  rw [mul_X_psDiff_eq_eulerDiff, map_sub, coeff_eulerDiff,
    Nat.cast_zero, zero_mul, zero_sub, coeff_two_mul, coeff_zero_weierstrassPSeries]
  ring

/-- `Q(Z)` equals the even-series lift of `weierstrassHalfSlope`. -/
theorem weierstrassQSeries_eq_evenSeries (g₂ g₃ : R) :
    weierstrassQSeries g₂ g₃ = evenSeries (weierstrassHalfSlope g₂ g₃) := by
  unfold weierstrassQSeries weierstrassHalfSlope weierstrassPSeries
  rw [mul_X_psDiff_eq_eulerDiff, eulerDiff_evenSeries]
  simp only [map_sub, map_mul, map_ofNat]

/-- **Hurwitz–Weierstrass Formal Laurent Differential Equation** over `[CommRing R] [Algebra ℚ R]`:
$$(Z^3 \wp'(Z))^2 = 4 (Z^2 \wp(Z))^3 - g_2 Z^4 (Z^2 \wp(Z)) - g_3 Z^6.$$ -/
theorem formal_weierstrass_laurent_ode (g₂ g₃ : R) :
    weierstrassQSeries g₂ g₃ ^ 2 =
      4 * weierstrassPSeries g₂ g₃ ^ 3 -
        PowerSeries.C g₂ * PowerSeries.X ^ 4 * weierstrassPSeries g₂ g₃ -
        PowerSeries.C g₃ * PowerSeries.X ^ 6 := by
  rw [weierstrassQSeries_eq_evenSeries, ← map_pow, weierstrassHalf_ode]
  simp only [weierstrassPSeries, map_sub, map_mul, map_pow, map_ofNat, evenSeries_C, evenSeries_X]
  ring

end HurwitzWeierstrass

end MathlibExt
