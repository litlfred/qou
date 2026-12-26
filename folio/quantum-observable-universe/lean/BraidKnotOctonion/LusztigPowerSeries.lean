import BraidKnotOctonion.LusztigBaseChange
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Algebra.Algebra.Rat

/-!
# Quantum factorials over power series are units

Let `R` be a commutative ring that contains `ℚ` and `q ∈ R⟦h⟧` a unit with constant term `1`. The quantum factorials `[r]!` are units of `R⟦h⟧`, because their constant
terms are the numbers `r!`.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MatrixFock

open PowerSeries QOU.Mass.QuantumSl2

theorem isUnit_qfactOf_series {R : Type*} [CommRing R] [Algebra ℚ R] {q : R⟦X⟧ˣ} (h : Units.map (constantCoeff (R := R)).toMonoidHom q = 1) (r : ℕ) :
    IsUnit (qfactOf ((q ^ 1 : R⟦X⟧ˣ) : R⟦X⟧) (((q ^ 1)⁻¹ : R⟦X⟧ˣ) : R⟦X⟧) r) := by
  rw [PowerSeries.isUnit_iff_constantCoeff, map_qfactOf]
  have h1 : constantCoeff ((q ^ 1 : R⟦X⟧ˣ) : R⟦X⟧) = 1 := by rw [pow_one]; exact congrArg Units.val h
  have h2 : constantCoeff (((q ^ 1)⁻¹ : R⟦X⟧ˣ) : R⟦X⟧) = 1 := by
    rw [pow_one]; exact (congrArg Units.val (map_inv (Units.map (constantCoeff (R := R)).toMonoidHom) q)).trans (by rw [h, inv_one]; rfl)
  rw [h1, h2, qfactOf]
  refine IsUnit.prod_iff.2 fun i _ => ?_
  rw [QOU.SchurWeyl.PolyGl.qintOf_at_one, ← map_natCast (algebraMap ℚ R)]
  exact (isUnit_iff_ne_zero.2 (Nat.cast_ne_zero.2 i.succ_ne_zero)).map (algebraMap ℚ R)

end QOU.SchurWeyl.MatrixFock
