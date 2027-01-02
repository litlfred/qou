import HeckeTemperleyLieb.JonesThreeBraidKnot
import Mathlib.Tactic.LinearCombination

/-!
# The Jones polynomial of the Borromean rings and its ratio to the three-component unlink

`(σ₀σ₁⁻¹)³` closes to the Borromean rings. The Jones polynomial comes from the trace of the reduced Burau representation. All
statements are over a commutative ring, at a unit `s = √t`.
-/

namespace QOU.BraidKnot.BorromeanJones

open QOU.LinkCarrier QOU.SchurWeyl.MarkovTraceAtOne

variable {R : Type*} [CommRing R]

/-- The braid word `(σ₀σ₁⁻¹)³` of the Borromean rings. -/
def bor : Braid 2 := σ 0 * (σ 1)⁻¹ * (σ 0 * (σ 1)⁻¹) * (σ 0 * (σ 1)⁻¹)

theorem writhe_bor : Multiplicative.toAdd (writhe 2 bor) = 0 := by
  simp [bor, _root_.map_mul, _root_.map_inv, writhe_σ]

theorem trace_bor (x : Rˣ) : LinearMap.trace R _ (burau x bor : Op R (Fin 2)) = (x + 1 + ↑x⁻¹ : R) ^ 3 - 3 * (x + 1 + ↑x⁻¹) := by
  have hx : (x : R) * ↑x⁻¹ = 1 := Units.mul_inv x
  simp only [bor, _root_.map_mul, _root_.map_inv, burau_σ0, burau_σ1, Units.val_mul]
  change LinearMap.trace R _ (op2 (x : R) 1 0 1 * op2 1 0 1 (↑x⁻¹ : R) * (op2 (x : R) 1 0 1 * op2 1 0 1 (↑x⁻¹ : R)) *
    (op2 (x : R) 1 0 1 * op2 1 0 1 (↑x⁻¹ : R))) = _
  simp only [op2_mul, trace_op2]
  linear_combination (-3 * ((x : R) + 1 + ↑x⁻¹)) * hx

/-- The Jones polynomial of the Borromean rings, for every function with the skein rules, at `t = s²`. -/
theorem jones_bor {s : Rˣ} {V : BraidClosure → R} (hV : IsJones s V) : V (close ⟨2, bor⟩) =
    -(s ^ 2 : R) ^ 3 + 3 * (s ^ 2 : R) ^ 2 - 2 * s ^ 2 + 4 - 2 * (↑s⁻¹ : R) ^ 2 + 3 * ((↑s⁻¹ : R) ^ 2) ^ 2 - ((↑s⁻¹ : R) ^ 2) ^ 3 := by
  have hi : (s : R) * ↑s⁻¹ = 1 := Units.mul_inv s
  have h := jones_eq_burau_trace hV bor
  rw [writhe_bor, trace_bor] at h
  simp only [zpow_zero, Units.val_one, one_mul, mul_one, inv_neg, inv_pow, inv_inv, Units.val_neg, Units.val_pow_eq_pow_val] at h
  have e : (↑(s ^ 2)⁻¹ : R) = (↑s⁻¹ : R) ^ 2 := by rw [← inv_pow, Units.val_pow_eq_pow_val]
  rw [h, e]
  linear_combination (6 - 3 * (s : R) ^ 2 - 3 * (↑s⁻¹ : R) ^ 2) * (s * ↑s⁻¹ + 1) * hi

/-- The ratio to the unlink of three components, `V / δ² = 1 - y`, and the forms of `y`. `u = t + t⁻¹ - 2`, and `w` is the inverse of
`u + 4 = δ²`. -/
theorem ratio_forms (t : Rˣ) {u w : R} (hu : u = t + ↑t⁻¹ - 2) (hw : w * (u + 4) = 1) :
    w * (-(t : R) ^ 3 + 3 * t ^ 2 - 2 * t + 4 - 2 * ↑t⁻¹ + 3 * (↑t⁻¹ : R) ^ 2 - (↑t⁻¹ : R) ^ 3) = 1 - w * (u ^ 2 * (u + 3)) ∧
      w * (u ^ 2 * (u + 3)) * (t ^ 2 * (t + 1) ^ 2) = (t - 1) ^ 4 * (t ^ 2 + t + 1) ∧
      4 * (w * (u ^ 2 * (u + 3))) = 3 * u ^ 2 + w * u ^ 3 := by
  have h : (t : R) * ↑t⁻¹ = 1 := t.mul_inv
  have a : (t : R) * u = (t - 1) ^ 2 := by rw [hu]; linear_combination h
  refine ⟨?_, ?_, by linear_combination 3 * u ^ 2 * hw⟩
  · have : -(t : R) ^ 3 + 3 * t ^ 2 - 2 * t + 4 - 2 * ↑t⁻¹ + 3 * (↑t⁻¹ : R) ^ 2 - (↑t⁻¹ : R) ^ 3 = (u + 4) - u ^ 2 * (u + 3) := by
      rw [hu]; linear_combination (3 * (t : R) + 3 * ↑t⁻¹ - 6) * h
    rw [this]; linear_combination hw
  · have b : ((t : R) + 1) ^ 2 = t * (u + 4) := by linear_combination -a
    have c : (t : R) ^ 2 + t + 1 = t * (u + 3) := by linear_combination -a
    rw [b, c, show ((t : R) - 1) ^ 4 = ((t - 1) ^ 2) ^ 2 by ring, ← a]
    linear_combination (t : R) ^ 3 * u ^ 2 * (u + 3) * hw

end QOU.BraidKnot.BorromeanJones
