/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.CharZero.Defs
import Mathlib.Tactic.NormNum

/-!
# One neutral lepton fixes the charges: the division-free form

Bean `qou-sm5m` (SM-27 braid-pullback synthesis), Master Theorem I, first slice. Strangler form of
`QOU.EightfoldWay.NeutralLeptonFixesCharges` (and the trace ratio of
`QOU.StandardModel.Su3Su2U1Z6GroupAndCommutant`). Those files work over `[Field K]` with
`5 × 5` matrices and the fractions `1/2`, `1/6`. Here
everything is cleared by `6` and stated over an arbitrary commutative ring, with weights as
functions `Fin 5 → R`. There are no matrices, no division, and no field. The anomaly
cancellation of one generation is already division-free on main
(`QOU.StandardModel.OddExteriorAnomalyFreedom`,
`QOU.StandardModel.AnomalyFreeHyperchargeUniqueness`)
and is not repeated here.

## Setting

On `5 = C ⊕ V` (colour indices `0, 1, 2`; isospin indices `3, 4`), let `Y₀ = (−2, −2, −2, 3, 3)`
be the traceless commutant direction and `6T₃ = (0, 0, 0, 3, −3)`. The cleared charge with scale
`a` (the old `α` is `a/6`) is `6Q(a) = 6T₃ + a·Y₀`. The `5̄` carries `−6Q`. The ten wedges
`10 = Λ²5` carry `6Q(i) + 6Q(j)` for `i < j`.

## What is proved

* `neutral_product`: `6Q(a)₃ · 6Q(a)₄ = 9(a² − 1)`. So, over a domain of characteristic zero, the
  isospin doublet of `5̄` has a neutral member iff `a = ±1` (`neutral_iff`).
* `weinberg_balance`: `3·Tr_{5̄⊕10}(6Q)² − 8·Tr_{5̄⊕10}(6T₃)² = 360(a² − 1)`. So the `3/8` trace
  ratio holds iff `a² = 1`, which is the same condition as the neutral lepton (`weinberg_iff`).
* `charges_at_one`: at `a = 1` the cleared charges are `(2, 2, 2, −6, 0)` on `5̄`,
  `−4` (colour–colour), `+4` and `−2` (colour–isospin) and `+6` (isospin–isospin) on `10`. These
  are `6×` the charges `1/3, −1, 0` and `−2/3, 2/3, −1/3, 1`.

The inputs are unchanged from the field version: the matter content `5̄ ⊕ Λ²5` (cited,
`[baez-huerta2010]`) and one neutral lepton. Nothing is measured.
-/

namespace QOU.EightfoldWay.NeutralLeptonFixesChargesCleared

open Finset

variable {R : Type*} [CommRing R]

/-- The traceless commutant direction `Y₀ = (−2, −2, −2, 3, 3)`. -/
def y0 : Fin 5 → R
  | 0 => -2 | 1 => -2 | 2 => -2 | 3 => 3 | 4 => 3

/-- Six times the third isospin component, `6T₃ = (0, 0, 0, 3, −3)`. -/
def t3x6 : Fin 5 → R
  | 0 => 0 | 1 => 0 | 2 => 0 | 3 => 3 | 4 => -3

/-- Cleared charge `6Q(a) = 6T₃ + a·Y₀` on the `5`. -/
def q6 (a : R) (i : Fin 5) : R := t3x6 i + a * y0 i

/-- Sum of squares of a weight function over `5̄ ⊕ 10`: the `5̄` carries `−w`, the wedge `i < j`
carries `w i + w j`. -/
def trSq (w : Fin 5 → R) : R :=
  (∑ i, w i ^ 2) + ∑ p ∈ univ.filter (fun p : Fin 5 × Fin 5 => p.1 < p.2), (w p.1 + w p.2) ^ 2

/-- **Neutral-lepton product.** `6Q(a)₃ · 6Q(a)₄ = 9(a² − 1)`. -/
theorem neutral_product (a : R) : q6 a 3 * q6 a 4 = 9 * (a ^ 2 - 1) := by
  simp only [q6, t3x6, y0]; ring

/-- Over a domain of characteristic zero, the isospin doublet has a neutral member iff `a² = 1`. -/
theorem neutral_iff [IsDomain R] [CharZero R] (a : R) :
    (q6 a 3 = 0 ∨ q6 a 4 = 0) ↔ a ^ 2 = 1 := by
  rw [← mul_eq_zero, neutral_product]
  have h9 : (9 : R) ≠ 0 := by exact_mod_cast (by norm_num : (9 : ℕ) ≠ 0)
  constructor
  · intro h
    have := (mul_eq_zero.mp h).resolve_left h9
    linear_combination this
  · intro h; rw [h]; ring

/-- The two traces on `5̄ ⊕ 10`, written out: `Tr(6T₃)² = 72` and `Tr(6Q(a))² = 72 + 120a²`. -/
theorem trSq_t3 : trSq (t3x6 : Fin 5 → R) = 72 := by
  rw [trSq, sum_filter, Fintype.sum_prod_type]; simp [t3x6, Fin.sum_univ_five]; norm_num

theorem trSq_q6 (a : R) : trSq (q6 a) = 72 + 120 * a ^ 2 := by
  rw [trSq, sum_filter, Fintype.sum_prod_type]; simp [q6, t3x6, y0, Fin.sum_univ_five]; ring

/-- **Weinberg balance.** `3·Tr(6Q)² − 8·Tr(6T₃)² = 360(a² − 1)`: the `3/8` ratio is the
neutral-lepton condition. -/
theorem weinberg_balance (a : R) :
    3 * trSq (q6 a) - 8 * trSq (t3x6 : Fin 5 → R) = 360 * (a ^ 2 - 1) := by
  rw [trSq_q6, trSq_t3]; ring

/-- Over a domain of characteristic zero, `8·Tr(6T₃)² = 3·Tr(6Q)²` iff `a² = 1`. -/
theorem weinberg_iff [IsDomain R] [CharZero R] (a : R) :
    8 * trSq (t3x6 : Fin 5 → R) = 3 * trSq (q6 a) ↔ a ^ 2 = 1 := by
  have hb := weinberg_balance a
  have h360 : (360 : R) ≠ 0 := by exact_mod_cast (by norm_num : (360 : ℕ) ≠ 0)
  constructor
  · intro h
    have : (360 : R) * (a ^ 2 - 1) = 0 := by linear_combination -hb - h
    linear_combination (mul_eq_zero.mp this).resolve_left h360
  · intro h; linear_combination -hb - 360 * h

/-- **The charge table at `a = 1`**, cleared by `6`. -/
theorem charges_at_one :
    (-q6 (1 : R) 0 = 2 ∧ -q6 (1 : R) 3 = -6 ∧ -q6 (1 : R) 4 = 0) ∧
      (q6 (1 : R) 0 + q6 1 1 = -4 ∧ q6 (1 : R) 0 + q6 1 3 = 4 ∧ q6 (1 : R) 0 + q6 1 4 = -2 ∧
        q6 (1 : R) 3 + q6 1 4 = 6) := by
  simp only [q6, t3x6, y0]; refine ⟨⟨?_, ?_, ?_⟩, ?_, ?_, ?_, ?_⟩ <;> ring

end QOU.EightfoldWay.NeutralLeptonFixesChargesCleared
