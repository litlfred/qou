import Mathlib.Algebra.Order.AbsoluteValue.Basic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Uniform tail bound for deep truncations of the brane tower: the algebra

Bean `qou-9f4h`; preregistration `docs/audits/2026-12-07-klambda-two-row-prereg.md`.
Algebra only: an absolute value `abv : R → S` on a commutative ring into a linearly ordered
commutative ring; no limit, no measured value, no `q₀`. The one archimedean step (the bound
`Π(1 + a_i) ≤ exp(Σ a_i)`) is in `QOU/Transcendental/MassTheory/MTower/TwoRowDepth.lean`.

* `abv_prod_one_add_sub_one_le`: `abv(Π(1 + y_i) − 1) ≤ Π(1 + abv y_i) − 1`.
* `abv_inv_sub_one_le`: if `(1 − x) w = 1` and `2 abv x ≤ 1`, then `abv(w − 1) ≤ 2 abv x`.
* `abv_prod_inv_sub_one_le`: for inverses `w_j` of `1 − x_j` with every `2 abv x_j ≤ 1`,
  `abv(Π w_j − 1) ≤ Π(1 + 2 abv x_j) − 1`.
* `geom_tail_mul_le`: for `0 ≤ r`, `(Σ_{j<n} r^{K+1+j}) (1 − r) ≤ r^{K+1}`.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.TwoRowDepth

open Finset

variable {R S : Type*} [CommRing R] [Nontrivial R] [CommRing S] [LinearOrder S]
  [IsStrictOrderedRing S] (abv : AbsoluteValue R S)

/-- **Product perturbation.** -/
theorem abv_prod_one_add_sub_one_le {ι : Type*} (s : Finset ι) (y : ι → R) :
    abv (∏ i ∈ s, (1 + y i) - 1) ≤ ∏ i ∈ s, (1 + abv (y i)) - 1 := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    rw [prod_insert ha, prod_insert ha]
    set P := ∏ i ∈ s, (1 + y i)
    set Q := ∏ i ∈ s, (1 + abv (y i))
    have hP : abv P ≤ Q := by
      have h := abv.add_le (P - 1) 1
      rw [sub_add_cancel, abv.map_one] at h
      linarith
    have key : (1 + y a) * P - 1 = (P - 1) + y a * P := by ring
    rw [key]
    have h1 := abv.add_le (P - 1) (y a * P)
    rw [abv.map_mul] at h1
    have h2 : abv (y a) * abv P ≤ abv (y a) * Q := mul_le_mul_of_nonneg_left hP (abv.nonneg _)
    nlinarith

/-- **One factor.** -/
theorem abv_inv_sub_one_le (x w : R) (hw : (1 - x) * w = 1) (hx : 2 * abv x ≤ 1) :
    abv (w - 1) ≤ 2 * abv x := by
  have hid : w - 1 = x * w := by linear_combination hw
  have hw' : w = 1 + x * w := by linear_combination hw
  have hb : abv w ≤ 1 + abv x * abv w := by
    have h := abv.add_le 1 (x * w)
    rw [abv.map_one, abv.map_mul, ← hw'] at h
    exact h
  have ha := abv.nonneg x
  have hbn := abv.nonneg w
  have hb2 : abv w ≤ 2 := by nlinarith
  rw [hid, abv.map_mul]
  nlinarith

/-- **The truncation ratio.** -/
theorem abv_prod_inv_sub_one_le {ι : Type*} (s : Finset ι) (x w : ι → R)
    (hw : ∀ j ∈ s, (1 - x j) * w j = 1) (hx : ∀ j ∈ s, 2 * abv (x j) ≤ 1) :
    abv (∏ j ∈ s, w j - 1) ≤ ∏ j ∈ s, (1 + 2 * abv (x j)) - 1 := by
  have h1 : ∏ j ∈ s, w j = ∏ j ∈ s, (1 + (w j - 1)) := by
    apply prod_congr rfl; intro j _; ring
  rw [h1]
  have h2 := abv_prod_one_add_sub_one_le abv s (fun j => w j - 1)
  have h3 : ∏ j ∈ s, (1 + abv (w j - 1)) ≤ ∏ j ∈ s, (1 + 2 * abv (x j)) := by
    apply prod_le_prod₀
    · intro j _; linarith [abv.nonneg (w j - 1)]
    · intro j hj; linarith [abv_inv_sub_one_le abv (x j) (w j) (hw j hj) (hx j hj)]
  linarith

/-- **Geometric tail**, without division. -/
theorem geom_tail_mul_le {T : Type*} [CommRing T] [LinearOrder T] [IsStrictOrderedRing T]
    (r : T) (h0 : 0 ≤ r) (K n : ℕ) :
    (∑ j ∈ range n, r ^ (K + 1 + j)) * (1 - r) ≤ r ^ (K + 1) := by
  have hid : (∑ j ∈ range n, r ^ (K + 1 + j)) * (1 - r) = r ^ (K + 1) * (1 - r ^ n) := by
    induction n with
    | zero => simp
    | succ n ih => rw [sum_range_succ, add_mul, ih]; ring
  rw [hid]
  have : 0 ≤ r ^ n := pow_nonneg h0 n
  have : 0 ≤ r ^ (K + 1) := pow_nonneg h0 _
  nlinarith

end QOU.MassTheory.MTower.TwoRowDepth
