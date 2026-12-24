/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.QuantumGroup.PodlesSpinorDirac

/-!
# The two fields on the quantum Hopf fibration: product rule and commutation

`lower` and `raise` are the left-invariant fields on `O_q(SU(2))` that take weight `n` to weight `n - 2` and
`n + 2`. Here, over any commutative ring with a unit `q`:

* `lower_mul`, `raise_mul`: `X(x y) = q⁻ⁿ X(x) y + x X(y)` for `y` of weight `n`;
* `commutation`: `q⁻² raise (lower x) - lower (raise x) = c(n) x` for `x` of weight `n`, where `c = cw q⁻²` is the
  function with `c(0) = 0` and `c(n + 1) = c(n) + q⁻²⁽ⁿ⁺¹⁾`. So `c(1) = q⁻²`, `c(-1) = -1`, `c(2) = q⁻² + q⁻⁴`,
  `c(-2) = -1 - q²`: this is the one relation behind the curvature of the Podleś sphere.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.QuantumGroup.PodlesFields

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2 Finset
open QOU.QuantumGroup.PodlesStrongGrading QOU.QuantumGroup.PodlesSpinorModule QOU.QuantumGroup.PodlesSpinorDirac

variable {R : Type*} [CommRing R] (q : Rˣ)

theorem vec_zero {S : Type*} (a b : S) : ![a, b] 0 = a := rfl

theorem vec_one {S : Type*} (a b : S) : ![a, b] 1 = b := rfl

theorem lower_mul {n : ℤ} (x : OqSU2 R q) {y : OqSU2 R q} (hy : y ∈ F q n) :
    lower q (x * y) = ((q⁻¹ ^ n : Rˣ) : R) • (lower q x * y) + x * lower q y := by
  rw [lower, field_leibniz, rightTrans_F q q⁻¹ n hy, Algebra.mul_smul_comm]

theorem raise_mul {n : ℤ} (x : OqSU2 R q) {y : OqSU2 R q} (hy : y ∈ F q n) :
    raise q (x * y) = ((q⁻¹ ^ n : Rˣ) : R) • (raise q x * y) + x * raise q y := by
  rw [raise, field_leibniz, rightTrans_F q q⁻¹ n hy, Algebra.mul_smul_comm]

/-- `u + u² + ⋯ + uⁿ` for `n ≥ 0`, and `-(1 + u⁻¹ + ⋯ + u^{-(k-1)})` for `n = -k`. -/
def cw (u : Rˣ) : ℤ → R
  | Int.ofNat n => ∑ i ∈ range n, ((u ^ ((i : ℤ) + 1) : Rˣ) : R)
  | Int.negSucc n => -∑ i ∈ range (n + 1), ((u ^ (-(i : ℤ)) : Rˣ) : R)

theorem cw_zero (u : Rˣ) : cw u 0 = 0 := rfl

theorem cw_succ (u : Rˣ) : ∀ n : ℤ, cw u (n + 1) = cw u n + ((u ^ (n + 1) : Rˣ) : R)
  | Int.ofNat n => by
    change cw u (Int.ofNat (n + 1)) = _
    simp only [cw, sum_range_succ]; rfl
  | Int.negSucc 0 => by
    change cw u 0 = _
    simp [cw]
  | Int.negSucc (n + 1) => by
    have h : Int.negSucc (n + 1) + 1 = Int.negSucc n := by rw [Int.negSucc_eq, Int.negSucc_eq]; push_cast; ring
    rw [h]
    simp only [cw]
    rw [sum_range_succ _ (n + 1), Int.negSucc_eq, show (-((n : ℤ) + 1)) = -((n + 1 : ℕ) : ℤ) by push_cast; ring]
    ring

theorem cw_pred (u : Rˣ) (n : ℤ) : cw u (n - 1) = cw u n - ((u ^ n : Rˣ) : R) := by
  have h := cw_succ u (n - 1)
  rw [sub_add_cancel] at h
  rw [h]; ring

/-- The commutation relation for one more generator on the left. -/
theorem commutation_step {n : ℤ} {x y : OqSU2 R q} (hy : y ∈ F q n) {r s : R}
    (h1 : ((q⁻¹ ^ (2 : ℤ) : Rˣ) : R) • raise q (lower q x) - lower q (raise q x) = r • x)
    (h2 : ((q⁻¹ ^ (2 : ℤ) : Rˣ) : R) • raise q (lower q y) - lower q (raise q y) = s • y) :
    ((q⁻¹ ^ (2 : ℤ) : Rˣ) : R) • raise q (lower q (x * y)) - lower q (raise q (x * y))
      = (s + ((q⁻¹ ^ (2 * n) : Rˣ) : R) * r) • (x * y) := by
  have a1 : ((q⁻¹ ^ (2 : ℤ) : Rˣ) : R) * ((q⁻¹ ^ (n - 2) : Rˣ) : R) = ((q⁻¹ ^ n : Rˣ) : R) := by
    rw [← Units.val_mul, ← zpow_add]; congr 2; ring
  have a2 : ((q⁻¹ ^ (2 : ℤ) : Rˣ) : R) * ((q⁻¹ ^ n : Rˣ) : R) = ((q⁻¹ ^ (n + 2) : Rˣ) : R) := by
    rw [← Units.val_mul, ← zpow_add]; congr 2; ring
  have a3 : ((q⁻¹ ^ n : Rˣ) : R) * ((q⁻¹ ^ n : Rˣ) : R) = ((q⁻¹ ^ (2 * n) : Rˣ) : R) := by
    rw [← Units.val_mul, ← zpow_add]; congr 2; ring
  rw [lower_mul q x hy, raise_mul q x hy, map_add, map_add, map_smul, map_smul, raise_mul q _ hy, lower_mul q _ hy,
    raise_mul q x (lower_shift q n hy), lower_mul q x (raise_shift q n hy)]
  have e1 : ((q⁻¹ ^ (2 : ℤ) : Rˣ) : R) • raise q (lower q x) = r • x + lower q (raise q x) := by rw [← h1]; abel
  have e2 : ((q⁻¹ ^ (2 : ℤ) : Rˣ) : R) • raise q (lower q y) = s • y + lower q (raise q y) := by rw [← h2]; abel
  have f1 := congrArg (· * y) e1
  have f2 := congrArg (x * ·) e2
  simp only [smul_mul_assoc, mul_smul_comm, add_mul, mul_add] at f1 f2
  rw [← a3]
  linear_combination (norm := skip) (((q⁻¹ ^ n : Rˣ) : R) * ((q⁻¹ ^ n : Rˣ) : R)) • f1 + f2
  rw [← a2, ← a1]
  module

/-- **The commutation relation** of the two fields on weight `n`. -/
theorem commutation {n : ℤ} {x : OqSU2 R q} (hx : x ∈ F q n) :
    ((q⁻¹ ^ (2 : ℤ) : Rˣ) : R) • raise q (lower q x) - lower q (raise q x) = cw (q⁻¹ ^ (2 : ℤ)) n • x := by
  have hu : ∀ n : ℤ, (q⁻¹ ^ (2 : ℤ)) ^ n = q⁻¹ ^ (2 * n) := fun n => (zpow_mul _ _ _).symm
  have h1 : cw (q⁻¹ ^ (2 : ℤ)) 1 = ((q⁻¹ ^ (2 : ℤ) : Rˣ) : R) := by simp [cw]
  have h2 : cw (q⁻¹ ^ (2 : ℤ)) (-1) = (-1 : R) := by
    change cw _ (Int.negSucc 0) = _; simp [cw]
  have hneg : ∀ x : OqSU2 R q, (-1 : R) • x = -x := fun x => neg_one_smul R x
  have hgen : ∀ i, ((q⁻¹ ^ (2 : ℤ) : Rˣ) : R) • raise q (lower q (gen q i)) - lower q (raise q (gen q i))
      = cw (q⁻¹ ^ (2 : ℤ)) (wt i) • gen (R := R) q i := by
    intro i
    fin_cases i
    · change _ • raise q (lower q (α q)) - lower q (raise q (α q)) = cw _ 1 • α q
      rw [h1]; simp [field_alpha, field_beta]
    · change _ • raise q (lower q (β q)) - lower q (raise q (β q)) = cw _ (-1) • β q
      rw [h2, hneg]; simp [field_alpha, field_beta]
    · change _ • raise q (lower q (γ q)) - lower q (raise q (γ q)) = cw _ 1 • γ q
      rw [h1]; simp [field_gamma, field_delta]
    · change _ • raise q (lower q (δ q)) - lower q (raise q (δ q)) = cw _ (-1) • δ q
      rw [h2, hneg]; simp [field_gamma, field_delta]
  have hmono : ∀ l, ((q⁻¹ ^ (2 : ℤ) : Rˣ) : R) • raise q (lower q (mono q l)) - lower q (raise q (mono q l))
      = cw (q⁻¹ ^ (2 : ℤ)) (wordWt l) • mono (R := R) q l := by
    intro l
    induction l with
    | nil => simp [mono, wordWt, field_one, cw_zero]
    | cons i l ih =>
      have hm : mono (R := R) q (i :: l) = gen q i * mono q l := by simp [mono]
      have hw : wordWt (i :: l) = wt i + wordWt l := by simp [wordWt]
      rw [hm, hw, commutation_step q (mono_mem q l) (hgen i) ih]
      congr 1
      have hi : wt i = 1 ∨ wt i = -1 := by fin_cases i <;> simp [wt]
      rcases hi with hi | hi
      · rw [hi, h1, add_comm (1 : ℤ), cw_succ, hu, ← Units.val_mul, ← zpow_add]; congr 4; ring
      · rw [hi, h2, add_comm (-1 : ℤ), ← sub_eq_add_neg, cw_pred, hu]; ring
  refine F_induction q (P := fun x => ((q⁻¹ ^ (2 : ℤ) : Rˣ) : R) • raise q (lower q x) - lower q (raise q x)
    = cw (q⁻¹ ^ (2 : ℤ)) n • x) (fun l hl => by subst hl; exact hmono l) (by simp) (fun y z hy hz => ?_) (fun r y hy => ?_) hx
  · simp only [map_add, smul_add]; rw [← hy, ← hz]; abel
  · simp only [map_smul]; rw [smul_comm _ r, smul_comm _ r, ← hy, smul_sub]

theorem cw_values : cw (q⁻¹ ^ (2 : ℤ)) 0 = (0 : R) ∧ cw (q⁻¹ ^ (2 : ℤ)) 1 = ((q⁻¹ : Rˣ) : R) ^ 2 ∧
    cw (q⁻¹ ^ (2 : ℤ)) (-1) = (-1 : R) ∧ cw (q⁻¹ ^ (2 : ℤ)) 2 = ((q⁻¹ : Rˣ) : R) ^ 2 + ((q⁻¹ : Rˣ) : R) ^ 4 ∧
    cw (q⁻¹ ^ (2 : ℤ)) (-2) = -1 - (q : R) ^ 2 := by
  have h2 : ((q⁻¹ ^ (2 : ℤ) : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) ^ 2 := by
    rw [← Units.val_pow_eq_pow_val]; rfl
  refine ⟨rfl, ?_, ?_, ?_, ?_⟩
  · rw [← h2]; simp [cw]
  · change cw _ (Int.negSucc 0) = _; simp [cw]
  · have := cw_succ (R := R) (q⁻¹ ^ (2 : ℤ)) 1
    rw [show (1 : ℤ) + 1 = 2 by norm_num] at this
    rw [this, ← zpow_mul, show ((q⁻¹ ^ ((2 : ℤ) * 2) : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) ^ 4 by
      rw [← Units.val_pow_eq_pow_val]; rfl, ← h2]
    simp [cw]
  · have := cw_pred (R := R) (q⁻¹ ^ (2 : ℤ)) (-1)
    rw [show (-1 : ℤ) - 1 = -2 by norm_num] at this
    rw [this, ← zpow_mul, show ((q⁻¹ ^ ((2 : ℤ) * -1) : Rˣ) : R) = (q : R) ^ 2 by
      rw [← Units.val_pow_eq_pow_val]; congr 1]
    change cw _ (Int.negSucc 0) - _ = _; simp [cw]

end QOU.QuantumGroup.PodlesFields
