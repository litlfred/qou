import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The aether deformation parameter from the braiding eigenvalues

Content blocks `thm:aether-parameter-exists` and `thm:aether-parameter-unique`.
The braiding `T = c_{V,V}` lives in an `R`-algebra `E` (endomorphisms of
`V ⊗ V`), with `R = End(𝟙)`. Step 1 of the narrative proof (simplicity gives
a scalar on each summand) supplies the quadratic relation
`(T − λ₊)(T − λ₋) = 0`; everything after that is the algebra below.
-/

namespace QOU.AetherParameterAlgebra

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E]

local notation "ι" => algebraMap R E

/-- **Hecke relation.** With `λ₊λ₋ = −1` and `q := λ₊` a unit, `λ₋ = −q⁻¹` and
the quadratic relation is `(T − q)(T + q⁻¹) = 0`. -/
theorem hecke_of_eigenvalues (T : E) (lp lm : R) (q : Rˣ) (hq : lp = q)
    (hprod : lp * lm = -1) (h : (T - ι lp) * (T - ι lm) = 0) :
    (T - ι q) * (T + ι ↑q⁻¹) = 0 := by
  have hlm : lm = -↑q⁻¹ := by
    have : (q : R) * lm = -1 := hq ▸ hprod
    calc lm = (↑q⁻¹ * q) * lm := by simp
      _ = ↑q⁻¹ * (q * lm) := by ring
      _ = -↑q⁻¹ := by rw [this]; ring
  rw [hq, hlm, map_neg, sub_neg_eq_add] at h
  exact h

/-- The Hecke relation as a formula for `T²`. -/
theorem sq_of_hecke (T : E) (q : Rˣ) (h : (T - ι q) * (T + ι ↑q⁻¹) = 0) :
    T * T = ι (q - ↑q⁻¹) * T + 1 := by
  have hc : ι (q : R) * ι ↑q⁻¹ = 1 := by rw [← map_mul, Units.mul_inv, map_one]
  have hcomm : T * ι ↑q⁻¹ = ι ↑q⁻¹ * T := (Algebra.commutes _ T).symm
  rw [← sub_eq_zero, ← h, map_sub]
  have e : (T - ι ↑q) * (T + ι ↑q⁻¹) = T * T + T * ι ↑q⁻¹ - ι ↑q * T - ι ↑q * ι ↑q⁻¹ := by
    noncomm_ring
  rw [e, hcomm, hc]; noncomm_ring

/-- **`q ≠ ±1` from `c² ≠ id`.** If `q² = 1` the Hecke relation forces `T² = 1`. -/
theorem sq_ne_one_of_braid_sq_ne_one (T : E) (q : Rˣ)
    (h : (T - ι q) * (T + ι ↑q⁻¹) = 0) (hT : T * T ≠ 1) : (q : R) ^ 2 ≠ 1 := by
  intro hq2
  apply hT
  have : (q : R) = ↑q⁻¹ := by
    calc (q : R) = q * q * ↑q⁻¹ := by simp
      _ = ↑q⁻¹ := by rw [← sq, hq2, one_mul]
  rw [sq_of_hecke T q h, this, sub_self, map_zero, zero_mul, zero_add]

/-- **The inverse braiding has parameter `q⁻¹`.** -/
theorem hecke_inv (T : Eˣ) (q : Rˣ) (h : ((T : E) - ι q) * (T + ι ↑q⁻¹) = 0) :
    ((↑T⁻¹ : E) - ι ↑q⁻¹) * (↑T⁻¹ + ι ↑q⁻¹⁻¹) = 0 := by
  have hsq := sq_of_hecke (T : E) q h
  have hcomm : ∀ r : R, ι r * (↑T⁻¹ : E) = ↑T⁻¹ * ι r := fun r => Algebra.commutes r _
  have hc : ι ↑q⁻¹ * ι (q : R) = 1 := by rw [← map_mul, Units.inv_mul, map_one]
  have key : (1 : E) = ι (q - ↑q⁻¹) * ↑T⁻¹ + ↑T⁻¹ * ↑T⁻¹ := by
    have := congrArg (fun x => (↑T⁻¹ : E) * x * ↑T⁻¹) hsq
    simp only [mul_add, add_mul, mul_one] at this
    have a1 : (↑T⁻¹ : E) * (↑T * ↑T) * ↑T⁻¹ = 1 := by
      rw [← mul_assoc, T.inv_mul, one_mul, T.mul_inv]
    have a2 : (↑T⁻¹ : E) * (ι (↑q - ↑q⁻¹) * ↑T) * ↑T⁻¹ = ι (↑q - ↑q⁻¹) * ↑T⁻¹ := by
      rw [mul_assoc, mul_assoc, T.mul_inv, mul_one, hcomm]
    rw [a1, a2] at this
    exact this
  simp only [inv_inv]
  rw [map_sub] at key
  have e : ((↑T⁻¹ : E) - ι ↑q⁻¹) * (↑T⁻¹ + ι ↑q)
      = ↑T⁻¹ * ↑T⁻¹ + ↑T⁻¹ * ι ↑q - ι ↑q⁻¹ * ↑T⁻¹ - ι ↑q⁻¹ * ι ↑q := by noncomm_ring
  rw [e, hc, ← hcomm, ← sub_eq_zero.mpr key.symm]
  noncomm_ring

end QOU.AetherParameterAlgebra
