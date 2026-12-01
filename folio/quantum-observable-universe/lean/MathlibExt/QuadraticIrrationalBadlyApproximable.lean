/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Order.Group.Abs
import Mathlib.Algebra.Order.Round
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Quadratic irrationals are badly approximable (ordered-field Liouville bound)

-- TODO upstream: Mathlib.NumberTheory.DiophantineApproximation.Quadratic

In any archimedean / floor-equipped ordered field `K` (`[Field K] [LinearOrder K]
[IsStrictOrderedRing K] [FloorRing K]`), every positive quadratic irrational `β : K`
satisfying `A β² + B β + C = 0` (`A, B, C : ℤ`, `A ≠ 0`, `∀ q : ℚ, (q : K) ≠ β`)
obeys the degree-2 Liouville lower bound:

* `quadratic_irrational_fract_badlyApproximable`: `∃ κ > 0, ∀ j ≥ 1, κ / j ≤ Int.fract (j * β)`.
* `surd_fract_badlyApproximable` / `surd_badlyApproximable`: specializations to pure
  quadratic surds `α ^ 2 = D` (`D : ℕ`), proved directly from the non-vanishing integer
  norm `D j² − p² ≠ 0` (`|D j² − p²| ≥ 1`) with zero continued-fraction or `ℝ`-completion
  machinery.

**Base ring (§7c, bean `qou-dk7p`).** Purely algebraic over `[Field K] [LinearOrder K]
[IsStrictOrderedRing K] [FloorRing K]`; zero `ℝ` or `Real.sqrt` imports.

-- Ref: [leitner2026] bean qou-jplv; Liouville-type bound for quadratic irrationals
-/

namespace QOU.MathlibExt

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] [FloorRing K]

/-- **Pure quadratic surds are badly approximable (nearest-integer form).**
For `α : K` with `0 < α`, `α ^ 2 = D` (`D : ℕ`), and `α` irrational over `ℚ`
(`∀ q : ℚ, (q : K) ≠ α`), there is `c > 0` with `c / j ≤ |j * α - round (j * α)|`
for all `j ≥ 1`. -/
theorem surd_badlyApproximable {D : ℕ} {α : K}
    (hα_irr : ∀ q : ℚ, (q : K) ≠ α) (hαpos : 0 < α) (hαsq : α ^ 2 = (D : K)) :
    ∃ c : K, 0 < c ∧ ∀ j : ℕ, 1 ≤ j →
      c / (j : K) ≤ |(j : K) * α - (round ((j : K) * α) : K)| := by
  refine ⟨1 / (2 * α + 1), by positivity, ?_⟩
  intro j hj
  have hjK : (1 : K) ≤ (j : K) := by exact_mod_cast hj
  have hjpos : (0 : K) < (j : K) := by linarith
  set p : ℤ := round ((j : K) * α) with hp
  have hjα0 : 0 ≤ (j : K) * α := by positivity
  have hp0 : 0 ≤ p := by
    have hb := abs_sub_round ((j : K) * α)
    rw [← hp] at hb
    have hb2 : (j : K) * α - (p : K) ≤ 1 / 2 := (abs_le.mp hb).2
    have hlt : (-1 : K) < (p : K) := by linarith [hjα0]
    have hz : (-1 : ℤ) < p := by exact_mod_cast hlt
    omega
  have hpnn : (0 : K) ≤ (p : K) := by exact_mod_cast hp0
  have hne : (D : ℤ) * (j : ℤ) ^ 2 - p ^ 2 ≠ 0 := by
    intro heq
    have hZK : (D : K) * (j : K) ^ 2 = (p : K) ^ 2 := by
      have h2 : (((D : ℤ) * (j : ℤ) ^ 2 - p ^ 2 : ℤ) : K) = 0 := by exact_mod_cast heq
      push_cast at h2; linarith
    have hsq : ((j : K) * α) ^ 2 = (p : K) ^ 2 := by rw [mul_pow, hαsq]; linarith [hZK]
    have hjαp : (j : K) * α = (p : K) := by
      have hfac : ((j : K) * α - (p : K)) * ((j : K) * α + (p : K)) = 0 := by
        linear_combination hsq
      rcases mul_eq_zero.mp hfac with hsub | hsum
      · exact sub_eq_zero.mp hsub
      · exfalso
        have : 0 < (j : K) * α := mul_pos hjpos hαpos
        linarith
    have hdiv : α = (p : K) / (j : K) := by rw [eq_div_iff hjpos.ne', mul_comm]; exact hjαp
    exact hα_irr ((p : ℚ) / (j : ℚ)) (by push_cast; exact hdiv.symm)
  have hge1 : (1 : K) ≤ |(D : K) * (j : K) ^ 2 - (p : K) ^ 2| := by
    have hcast : (D : K) * (j : K) ^ 2 - (p : K) ^ 2
        = (((D : ℤ) * (j : ℤ) ^ 2 - p ^ 2 : ℤ) : K) := by push_cast; ring
    rw [hcast]
    have : (1 : ℤ) ≤ |(D : ℤ) * (j : ℤ) ^ 2 - p ^ 2| := Int.one_le_abs hne
    calc (1 : K) = ((1 : ℤ) : K) := by norm_num
      _ ≤ ((|(D : ℤ) * (j : ℤ) ^ 2 - p ^ 2| : ℤ) : K) := by exact_mod_cast this
      _ = |(((D : ℤ) * (j : ℤ) ^ 2 - p ^ 2 : ℤ) : K)| := by rw [Int.cast_abs]
  have hfac : ((j : K) * α - (p : K)) * ((j : K) * α + (p : K))
      = (D : K) * (j : K) ^ 2 - (p : K) ^ 2 := by
    have : ((j : K) * α) ^ 2 = (D : K) * (j : K) ^ 2 := by rw [mul_pow, hαsq]; ring
    nlinarith [this]
  have hround : |(j : K) * α - (p : K)| ≤ 1 / 2 := by
    rw [hp]; exact abs_sub_round ((j : K) * α)
  have hp_le : (p : K) ≤ (j : K) * α + 1 / 2 := by
    have := (abs_le.mp hround).1; linarith
  have hsum_nn : 0 ≤ (j : K) * α + (p : K) := add_nonneg hjα0 hpnn
  have hsum_le : |(j : K) * α + (p : K)| ≤ (2 * α + 1) * (j : K) := by
    rw [abs_of_nonneg hsum_nn]; nlinarith [hp_le, hjK, hαpos.le]
  have habs_prod : |(j : K) * α - (p : K)| * |(j : K) * α + (p : K)|
      = |(D : K) * (j : K) ^ 2 - (p : K) ^ 2| := by rw [← abs_mul, hfac]
  have hlb : 1 ≤ |(j : K) * α - (p : K)| * |(j : K) * α + (p : K)| := by
    rw [habs_prod]; exact hge1
  have hstep : 1 / ((2 * α + 1) * (j : K)) ≤ |(j : K) * α - (p : K)| := by
    rw [div_le_iff₀ (by positivity)]
    calc (1 : K) ≤ |(j : K) * α - (p : K)| * |(j : K) * α + (p : K)| := hlb
      _ ≤ |(j : K) * α - (p : K)| * ((2 * α + 1) * (j : K)) :=
          mul_le_mul_of_nonneg_left hsum_le (abs_nonneg _)
  calc (1 / (2 * α + 1)) / (j : K) = 1 / ((2 * α + 1) * (j : K)) := by rw [div_div]
    _ ≤ |(j : K) * α - (p : K)| := hstep

/-- **Pure quadratic surds are badly approximable (fractional-part form).**
For `α : K` with `0 < α`, `α ^ 2 = D` (`D : ℕ`), and `∀ q : ℚ, (q : K) ≠ α`,
there is `c > 0` with `c / j ≤ Int.fract (j * α)` for all `j ≥ 1`. -/
theorem surd_fract_badlyApproximable {D : ℕ} {α : K}
    (hα_irr : ∀ q : ℚ, (q : K) ≠ α) (hαpos : 0 < α) (hαsq : α ^ 2 = (D : K)) :
    ∃ c : K, 0 < c ∧ ∀ j : ℕ, 1 ≤ j → c / (j : K) ≤ Int.fract ((j : K) * α) := by
  refine ⟨1 / (2 * α), by positivity, ?_⟩
  intro j hj
  have hjK : (1 : K) ≤ (j : K) := by exact_mod_cast hj
  have hjpos : (0 : K) < (j : K) := by linarith
  have hjα0 : 0 ≤ (j : K) * α := by positivity
  set p : ℤ := ⌊(j : K) * α⌋ with hp
  have hp0 : 0 ≤ p := Int.floor_nonneg.mpr hjα0
  have hpnn : (0 : K) ≤ (p : K) := by exact_mod_cast hp0
  have hple : (p : K) ≤ (j : K) * α := by rw [hp]; exact Int.floor_le _
  have hfr : Int.fract ((j : K) * α) = (j : K) * α - (p : K) := by rw [hp, Int.fract]
  rw [hfr]
  have hne : (D : ℤ) * (j : ℤ) ^ 2 - p ^ 2 ≠ 0 := by
    intro heq
    have hZK : (D : K) * (j : K) ^ 2 = (p : K) ^ 2 := by
      have h2 : (((D : ℤ) * (j : ℤ) ^ 2 - p ^ 2 : ℤ) : K) = 0 := by exact_mod_cast heq
      push_cast at h2; linarith
    have hsq : ((j : K) * α) ^ 2 = (p : K) ^ 2 := by rw [mul_pow, hαsq]; linarith [hZK]
    have hjαp : (j : K) * α = (p : K) := by
      have hfac : ((j : K) * α - (p : K)) * ((j : K) * α + (p : K)) = 0 := by
        linear_combination hsq
      rcases mul_eq_zero.mp hfac with hsub | hsum
      · exact sub_eq_zero.mp hsub
      · exfalso
        have : 0 < (j : K) * α := mul_pos hjpos hαpos
        linarith
    have hdiv : α = (p : K) / (j : K) := by rw [eq_div_iff hjpos.ne', mul_comm]; exact hjαp
    exact hα_irr ((p : ℚ) / (j : ℚ)) (by push_cast; exact hdiv.symm)
  have hge1 : (1 : K) ≤ (D : K) * (j : K) ^ 2 - (p : K) ^ 2 := by
    have hnn : (0 : K) ≤ (D : K) * (j : K) ^ 2 - (p : K) ^ 2 := by
      have : ((j : K) * α) ^ 2 = (D : K) * (j : K) ^ 2 := by rw [mul_pow, hαsq]; ring
      nlinarith [this, hple, hpnn, hjα0]
    have hcast : (D : K) * (j : K) ^ 2 - (p : K) ^ 2
        = (((D : ℤ) * (j : ℤ) ^ 2 - p ^ 2 : ℤ) : K) := by push_cast; ring
    have hz1 : (1 : ℤ) ≤ (D : ℤ) * (j : ℤ) ^ 2 - p ^ 2 := by
      rcases lt_or_gt_of_ne hne with h | h
      · exfalso; rw [hcast] at hnn
        have : (((D : ℤ) * (j : ℤ) ^ 2 - p ^ 2 : ℤ) : K) < 0 := by exact_mod_cast h
        linarith
      · omega
    calc (1 : K) = ((1 : ℤ) : K) := by norm_num
      _ ≤ (((D : ℤ) * (j : ℤ) ^ 2 - p ^ 2 : ℤ) : K) := by exact_mod_cast hz1
      _ = (D : K) * (j : K) ^ 2 - (p : K) ^ 2 := by rw [hcast]
  have hfac : ((j : K) * α - (p : K)) * ((j : K) * α + (p : K))
      = (D : K) * (j : K) ^ 2 - (p : K) ^ 2 := by
    have : ((j : K) * α) ^ 2 = (D : K) * (j : K) ^ 2 := by rw [mul_pow, hαsq]; ring
    nlinarith [this]
  have hsum_le : (j : K) * α + (p : K) ≤ 2 * α * (j : K) := by nlinarith [hple]
  have hkey : 1 ≤ ((j : K) * α - (p : K)) * ((j : K) * α + (p : K)) := by rw [hfac]; exact hge1
  have hjmp : 0 ≤ (j : K) * α - (p : K) := by linarith [hple]
  rw [div_div, div_le_iff₀ (by positivity : (0 : K) < 2 * α * (j : K))]
  calc (1 : K) ≤ ((j : K) * α - (p : K)) * ((j : K) * α + (p : K)) := hkey
    _ ≤ ((j : K) * α - (p : K)) * (2 * α * (j : K)) :=
        mul_le_mul_of_nonneg_left hsum_le hjmp

/-- **Every quadratic irrational in an ordered floor field is badly approximable (fract form).**
If `β > 0` satisfies `∀ q : ℚ, (q : K) ≠ β` and an integer quadratic `A β² + B β + C = 0`
(`A ≠ 0`), then `∃ κ > 0, ∀ j ≥ 1, κ / j ≤ Int.fract (j * β)`. -/
theorem quadratic_irrational_fract_badlyApproximable {A B C : ℤ} {β : K}
    (hA : A ≠ 0) (hβ : ∀ q : ℚ, (q : K) ≠ β) (hβ0 : 0 < β)
    (hroot : (A : K) * β ^ 2 + (B : K) * β + (C : K) = 0) :
    ∃ κ : K, 0 < κ ∧ ∀ j : ℕ, 1 ≤ j → κ / (j : K) ≤ Int.fract ((j : K) * β) := by
  have hAK : (A : K) ≠ 0 := Int.cast_ne_zero.mpr hA
  have hApos_abs : 0 < |(A : K)| := abs_pos.mpr hAK
  set M : K := 2 * |(A : K)| * β + |(B : K)| with hM
  have hMpos : 0 < M := by
    rw [hM]; have := mul_pos (mul_pos (by norm_num : (0 : K) < 2) hApos_abs) hβ0
    linarith [abs_nonneg (B : K)]
  refine ⟨1 / M, one_div_pos.mpr hMpos, ?_⟩
  intro j hj
  have hjK : (1 : K) ≤ (j : K) := by exact_mod_cast hj
  have hjpos : (0 : K) < (j : K) := by linarith
  have hjQ : (j : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  have hjβ_pos : 0 < (j : K) * β := mul_pos hjpos hβ0
  set p : ℤ := ⌊(j : K) * β⌋ with hp
  have hple : (p : K) ≤ (j : K) * β := by rw [hp]; exact Int.floor_le _
  have hfr : Int.fract ((j : K) * β) = (j : K) * β - (p : K) := by rw [hp, Int.fract]
  rw [hfr]
  have hfr_nn : 0 ≤ (j : K) * β - (p : K) := by linarith [hple]
  set N : ℤ := A * p ^ 2 + B * p * (j : ℤ) + C * (j : ℤ) ^ 2 with hN
  set F2 : K := (A : K) * ((p : K) + (j : K) * β) + (B : K) * (j : K) with hF2
  have hfacK : (N : K) = -(((j : K) * β - (p : K)) * F2) := by
    rw [hF2]; push_cast [hN]; linear_combination (j : K) ^ 2 * hroot
  have hf1 : (j : K) * β - (p : K) ≠ 0 := by
    intro hsub
    have hdiv : β = (p : K) / (j : K) := by
      rw [eq_div_iff hjpos.ne', mul_comm]
      exact sub_eq_zero.mp hsub
    exact hβ ((p : ℚ) / (j : ℚ)) (by push_cast; exact hdiv.symm)
  have hf2 : F2 ≠ 0 := by
    rw [hF2]; intro h
    have hdiv : β = (-(A * p + B * (j : ℤ)) : K) / ((A : K) * (j : K)) := by
      rw [eq_div_iff (mul_ne_zero hAK hjpos.ne')]
      push_cast
      linear_combination h
    exact hβ (((-(A * p + B * (j : ℤ)) : ℤ) : ℚ) / ((A : ℚ) * (j : ℚ)))
      (by push_cast at hdiv ⊢; exact hdiv.symm)
  have hNne : N ≠ 0 := by
    have : (N : K) ≠ 0 := by rw [hfacK]; simp [hf1, hf2]
    exact_mod_cast this
  have tri : ∀ a b : K, |a + b| ≤ |a| + |b| := fun a b =>
    abs_le.mpr ⟨by linarith [neg_abs_le a, neg_abs_le b], by linarith [le_abs_self a, le_abs_self b]⟩
  have hNabs : (1 : K) ≤ |(N : K)| := by
    have h1 : (1 : ℤ) ≤ |N| := Int.one_le_abs hNne
    calc (1 : K) = ((1 : ℤ) : K) := by norm_num
      _ ≤ ((|N| : ℤ) : K) := by exact_mod_cast h1
      _ = |(N : K)| := by rw [Int.cast_abs]
  have hNeq : |(N : K)| = ((j : K) * β - (p : K)) * |F2| := by
    rw [hfacK, abs_neg, abs_mul, abs_of_nonneg hfr_nn]
  have hF2_le : |F2| ≤ (j : K) * M := by
    have hpnn : (0 : K) ≤ (p : K) := by exact_mod_cast Int.floor_nonneg.mpr hjβ_pos.le
    have hpjβ : (0 : K) ≤ (p : K) + (j : K) * β := by positivity
    rw [hF2, hM]
    calc |(A : K) * ((p : K) + (j : K) * β) + (B : K) * (j : K)|
        ≤ |(A : K) * ((p : K) + (j : K) * β)| + |(B : K) * (j : K)| := tri _ _
      _ = |(A : K)| * ((p : K) + (j : K) * β) + |(B : K)| * (j : K) := by
          rw [abs_mul, abs_mul, abs_of_nonneg hpjβ, abs_of_pos hjpos]
      _ ≤ |(A : K)| * (2 * ((j : K) * β)) + |(B : K)| * (j : K) := by
          gcongr; linarith [hple]
      _ = (j : K) * (2 * |(A : K)| * β + |(B : K)|) := by ring
  have hfinal : 1 ≤ ((j : K) * β - (p : K)) * ((j : K) * M) :=
    calc (1 : K) ≤ |(N : K)| := hNabs
      _ = ((j : K) * β - (p : K)) * |F2| := hNeq
      _ ≤ ((j : K) * β - (p : K)) * ((j : K) * M) :=
          mul_le_mul_of_nonneg_left hF2_le hfr_nn
  rw [div_div, div_le_iff₀ (by positivity : (0 : K) < M * (j : K))]
  nlinarith [hfinal]

end QOU.MathlibExt
