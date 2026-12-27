import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.NoncommRing

/-!
# Exclusion for a pair of matrix coefficients

`E` is an algebra over a commutative ring, in use `End (V ⊗ V)`, and `σ = q e - q⁻¹ f` with
complementary idempotents `e`, `f`. An element `a ∈ E` is the state of two particles, one leg on
each side of `a`. Crossing both legs sends `a` to `σ a σ`.
The other exchange, `σ a σ⁻¹`, takes the values `-q²` and `-q⁻²` on the two mixed parts; it agrees with
this one when `σ² = 1`. This file is about `σ a σ` only.

* `cross_ee`, `cross_ff`, `cross_mixed`: the values are `q²` on `e a e`, `q⁻²` on `f a f`, and `-1`
  on the two mixed parts, for every `q`.
* `exclusion_iff_mixed`: `σ a σ = -a` exactly when `e a e = 0` and `f a f = 0`, if `1 + q²` is a unit.
* `mixed_iff_commutator`: these are exactly the elements `σ b - b σ`, which are the quadratic
  relations of the FRT algebra. So `a` changes sign exactly when the product of its two coefficients
  is zero there.
-/

set_option autoImplicit false

namespace MathlibExt.ChannelExclusion

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E]

/-- `σ = q e - q⁻¹ f`. -/
def crossing (q : Rˣ) (e f : E) : E := (q : R) • e - ((q⁻¹ : Rˣ) : R) • f

/-- Complementary idempotents. -/
structure Split (e f : E) : Prop where
  ee : e * e = e
  ff : f * f = f
  ef : e * f = 0
  fe : f * e = 0
  add : e + f = 1

variable {q : Rˣ} {e f : E}

theorem Split.expand (h : Split e f) (a : E) :
    a = e * a * e + e * a * f + f * a * e + f * a * f := by
  calc a = (e + f) * a * (e + f) := by rw [h.add, one_mul, mul_one]
    _ = _ := by noncomm_ring

theorem cross_ee (h : Split e f) (a : E) :
    crossing q e f * (e * a * e) * crossing q e f = ((q : R) * q) • (e * a * e) := by
  have h1 : crossing q e f * e = (q : R) • e := by simp [crossing, sub_mul, h.ee, h.fe]
  have h2 : e * crossing q e f = (q : R) • e := by simp [crossing, mul_sub, h.ee, h.ef]
  calc _ = (crossing q e f * e) * a * (e * crossing q e f) := by simp only [mul_assoc]
    _ = _ := by rw [h1, h2]; simp [smul_smul]

theorem cross_ff (h : Split e f) (a : E) :
    crossing q e f * (f * a * f) * crossing q e f =
      (((q⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R)) • (f * a * f) := by
  have h1 : crossing q e f * f = -(((q⁻¹ : Rˣ) : R) • f) := by
    simp [crossing, sub_mul, h.ff, h.ef]
  have h2 : f * crossing q e f = -(((q⁻¹ : Rˣ) : R) • f) := by
    simp [crossing, mul_sub, h.ff, h.fe]
  calc _ = (crossing q e f * f) * a * (f * crossing q e f) := by simp only [mul_assoc]
    _ = _ := by rw [h1, h2]; simp [smul_smul]

/-- **On the mixed parts crossing both legs is `-1`**, for every `q`. -/
theorem cross_mixed (h : Split e f) (a : E) :
    crossing q e f * (e * a * f + f * a * e) * crossing q e f = -(e * a * f + f * a * e) := by
  have h1 : crossing q e f * e = (q : R) • e := by simp [crossing, sub_mul, h.ee, h.fe]
  have h2 : e * crossing q e f = (q : R) • e := by simp [crossing, mul_sub, h.ee, h.ef]
  have h3 : crossing q e f * f = -(((q⁻¹ : Rˣ) : R) • f) := by
    simp [crossing, sub_mul, h.ff, h.ef]
  have h4 : f * crossing q e f = -(((q⁻¹ : Rˣ) : R) • f) := by
    simp [crossing, mul_sub, h.ff, h.fe]
  calc _ = (crossing q e f * e) * a * (f * crossing q e f) +
        (crossing q e f * f) * a * (e * crossing q e f) := by
        simp only [mul_add, add_mul, mul_assoc]
    _ = _ := by
        rw [h1, h2, h3, h4]
        simp only [smul_mul_assoc, mul_smul_comm, mul_neg, neg_mul, smul_smul, smul_neg,
          Units.inv_mul, Units.mul_inv, one_smul, neg_add]

/-- **Exclusion.** The state changes sign when both legs are crossed exactly when both of its
diagonal parts vanish. -/
theorem exclusion_iff_mixed (h : Split e f) (hq : IsUnit (1 + (q : R) * q)) (a : E) :
    crossing q e f * a * crossing q e f = -a ↔ e * a * e = 0 ∧ f * a * f = 0 := by
  constructor
  · intro H
    have k : ∀ p : E, p * p = p → ∀ c : R, IsUnit (1 + c) →
        p * (crossing q e f * a * crossing q e f) * p = c • (p * a * p) → p * a * p = 0 := by
      intro p _ c hc hp
      rw [H] at hp
      have : (1 + c) • (p * a * p) = 0 := by
        rw [add_smul, one_smul, ← hp]; simp
      exact hc.smul_eq_zero.1 this
    refine ⟨k e h.ee _ hq ?_, k f h.ff (((q⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R)) ?_ ?_⟩
    · calc _ = (e * crossing q e f) * a * (crossing q e f * e) := by simp only [mul_assoc]
        _ = _ := by
          rw [show e * crossing q e f = (q : R) • e by simp [crossing, mul_sub, h.ee, h.ef],
            show crossing q e f * e = (q : R) • e by simp [crossing, sub_mul, h.ee, h.fe]]
          simp [smul_smul]
    · have : 1 + ((q⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) =
          ((q⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) * (1 + (q : R) * q) := by
        have := q.inv_mul
        linear_combination (-1 - ((q⁻¹ : Rˣ) : R) * q) * this
      rw [this]
      exact ((q⁻¹).isUnit.mul (q⁻¹).isUnit).mul hq
    · calc _ = (f * crossing q e f) * a * (crossing q e f * f) := by simp only [mul_assoc]
        _ = _ := by
          rw [show f * crossing q e f = -(((q⁻¹ : Rˣ) : R) • f) by
              simp [crossing, mul_sub, h.ff, h.fe],
            show crossing q e f * f = -(((q⁻¹ : Rˣ) : R) • f) by
              simp [crossing, sub_mul, h.ff, h.ef]]
          simp [smul_smul]
  · rintro ⟨h1, h2⟩
    have ha : a = e * a * f + f * a * e := by
      conv_lhs => rw [h.expand a, h1, h2]
      simp
    conv_lhs => rw [ha]
    rw [cross_mixed h, ← ha]

/-- **The excluded pairs are the quadratic relations** `σ b - b σ` of the FRT algebra. -/
theorem mixed_iff_commutator (h : Split e f) (hq : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) (a : E) :
    (e * a * e = 0 ∧ f * a * f = 0) ↔
      ∃ b : E, a = crossing q e f * b - b * crossing q e f := by
  constructor
  · rintro ⟨h1, h2⟩
    obtain ⟨c, hc⟩ := hq
    have ha : a = e * a * f + f * a * e := by
      conv_lhs => rw [h.expand a, h1, h2]
      simp
    have k : crossing q e f * (e * a * f - f * a * e) - (e * a * f - f * a * e) * crossing q e f =
        ((q : R) + ((q⁻¹ : Rˣ) : R)) • (e * a * f + f * a * e) := by
      have e1 : ∀ x, e * (e * x) = e * x := fun x => by rw [← mul_assoc, h.ee]
      have e2 : ∀ x, f * (f * x) = f * x := fun x => by rw [← mul_assoc, h.ff]
      have e3 : ∀ x, e * (f * x) = 0 := fun x => by rw [← mul_assoc, h.ef, zero_mul]
      have e4 : ∀ x, f * (e * x) = 0 := fun x => by rw [← mul_assoc, h.fe, zero_mul]
      simp only [crossing, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, mul_assoc, e1, e2, e3,
        e4, h.ee, h.ff, h.ef, h.fe, mul_zero, smul_zero]
      module
    refine ⟨((c⁻¹ : Rˣ) : R) • (e * a * f - f * a * e), ?_⟩
    rw [mul_smul_comm, smul_mul_assoc, ← smul_sub, k, ← ha, ← hc, smul_smul, Units.inv_mul, one_smul]
  · rintro ⟨b, rfl⟩
    have h1 : e * crossing q e f = (q : R) • e := by simp [crossing, mul_sub, h.ee, h.ef]
    have h2 : crossing q e f * e = (q : R) • e := by simp [crossing, sub_mul, h.ee, h.fe]
    have h3 : f * crossing q e f = -(((q⁻¹ : Rˣ) : R) • f) := by
      simp [crossing, mul_sub, h.ff, h.fe]
    have h4 : crossing q e f * f = -(((q⁻¹ : Rˣ) : R) • f) := by
      simp [crossing, sub_mul, h.ff, h.ef]
    constructor
    · calc _ = (e * crossing q e f) * b * e - e * b * (crossing q e f * e) := by noncomm_ring
        _ = 0 := by rw [h1, h2]; simp
    · calc _ = (f * crossing q e f) * b * f - f * b * (crossing q e f * f) := by noncomm_ring
        _ = 0 := by rw [h3, h4]; simp

end MathlibExt.ChannelExclusion
