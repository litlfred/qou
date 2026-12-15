import QOU.BraidsAndKnots.SeminormalGeneral
import Mathlib.FieldTheory.RatFunc.Basic

/-!
# Hoefsmit's seminormal data over the rational function field `ℚ(q)`

`SeminormalGeneral.hoefsmitData` builds Hoefsmit's scalars over any commutative ring in which
`q` is a unit and every `q^{2x} − 1` (`x ≠ 0`) is invertible. This file checks that hypothesis
over `ℚ(q) = RatFunc ℚ` at the generic parameter `q = X`: `X^{2x} ≠ 1` for `x ≠ 0`, because
`X^n` is the image of the polynomial `Xⁿ ≠ 1` under the injective map `ℚ[X] → ℚ(X)`.

So the seminormal operators of every shape, and hence every character value of an element with
coefficients in `ℚ(q)`, lie in `ℚ(q)`: no square root is needed. This is the statement of
`conj:knot-indexed-convolution-grid-hoefsmit` (placement depth `0` of the Hoefsmit pairing).

Axioms: `propext`, `Classical.choice`, `Quot.sound`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.SeminormalRationalField

open QOU.BraidKnot.SeminormalGeneral

/-- The generic parameter `q = X` as a unit of `ℚ(q)`. -/
noncomputable def qX : (RatFunc ℚ)ˣ := Units.mk0 RatFunc.X RatFunc.X_ne_zero

theorem X_pow_ne_one {n : ℕ} (hn : n ≠ 0) : (RatFunc.X : RatFunc ℚ) ^ n ≠ 1 := by
  intro h
  rw [← RatFunc.algebraMap_X, ← map_pow, ← map_one (algebraMap (Polynomial ℚ) (RatFunc ℚ))] at h
  have h' := (IsFractionRing.injective (Polynomial ℚ) (RatFunc ℚ)) h
  have := congrArg Polynomial.natDegree h'
  simp [Polynomial.natDegree_X_pow] at this
  exact hn this

theorem X_zpow_ne_one {m : ℤ} (hm : m ≠ 0) : (RatFunc.X : RatFunc ℚ) ^ m ≠ 1 := by
  rcases Int.natAbs_eq m with h | h
  · rw [h, zpow_natCast]; exact X_pow_ne_one (by omega)
  · intro he
    rw [h, zpow_neg, zpow_natCast, inv_eq_one] at he
    exact X_pow_ne_one (by omega) he

/-- `q^{2x} ≠ 1` at the generic parameter, for `x ≠ 0`. -/
theorem qpow2_ne_one {x : ℤ} (hx : x ≠ 0) : qpow2 qX x ≠ (1 : RatFunc ℚ) := by
  intro h
  have hv : ((qX ^ (2 * x) : (RatFunc ℚ)ˣ) : RatFunc ℚ) = RatFunc.X ^ (2 * x) := by
    simp [qX, Units.val_zpow_eq_zpow_val]
  rw [qpow2, hv] at h
  exact X_zpow_ne_one (by omega) h

/-- The inverses `d x = (q^{2x} − 1)⁻¹` (the value at `x = 0` is never used). -/
noncomputable def dX (x : ℤ) : RatFunc ℚ := (qpow2 qX x - 1)⁻¹

theorem hd : ∀ x : ℤ, x ≠ 0 → (qpow2 qX x - 1) * dX x = 1 := fun _ hx =>
  mul_inv_cancel₀ (sub_ne_zero.mpr (qpow2_ne_one hx))

/-- **Hoefsmit's seminormal data over `ℚ(q)`.** -/
noncomputable def ratData : SeminormalData (RatFunc ℚ) := hoefsmitData qX hd

theorem ratData_q : ratData.q = RatFunc.X := rfl

end QOU.BraidKnot.SeminormalRationalField
