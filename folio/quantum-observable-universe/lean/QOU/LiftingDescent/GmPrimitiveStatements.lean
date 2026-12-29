import QOU.LiftingDescent.GmDistPrimitive
import Mathlib.Algebra.Algebra.Rat
import Mathlib.RingTheory.Localization.Basic
import Mathlib.RingTheory.Localization.FractionRing

/-!
# The tangent vector of the multiplicative formal group, in one statement

`gm_primitive_distribution` states every item of the page `gm-primitive-distribution`: `δ₁` reads the
first coefficient, left convolution by `δ₁` is the transpose of `(1 + t) d/dt`, and, if every positive
integer is invertible, then `log(1 + t)` is dual to `δ₁`.

**Status:** no sorry; no axioms beyond Lean's standard three.
-/

namespace FormalGroups

/-- A ring in which every positive integer is invertible is an algebra over `ℚ`. -/
theorem nonempty_ratAlgebra {R : Type*} [CommRing R] (h : ∀ n : ℕ, 0 < n → IsUnit (n : R)) :
    Nonempty (Algebra ℚ R) := by
  have hu : ∀ y : nonZeroDivisors ℤ, IsUnit (Int.castRingHom R y) := by
    intro y
    have hy : (y : ℤ) ≠ 0 := nonZeroDivisors.coe_ne_zero y
    have h1 := h (y : ℤ).natAbs (Int.natAbs_pos.2 hy)
    rcases Int.natAbs_eq (y : ℤ) with e | e
    · rw [e]; simpa using h1
    · rw [e]; simpa using h1
  exact ⟨(IsLocalization.lift (M := nonZeroDivisors ℤ) (S := ℚ) hu).toAlgebra⟩

/-- **The tangent vector at the origin of `Ĝ_m`.** Over every commutative ring `⟨δ₁, f⟩ = f'(0)` and
`⟨δ₁ * μ, f⟩ = ⟨μ, (1 + t) f'⟩`. If every positive integer is a unit, then the ring is a `ℚ`-algebra,
in a unique way, and `⟨δ₁ * μ, log(1 + t)⟩ = μ₀`. -/
theorem gm_primitive_distribution {R : Type*} [CommRing R] :
    (∀ f : PowerSeries R, pair (deltaOne (R := R)) f = PowerSeries.coeff 0 (PowerSeries.derivative (R := R) f)) ∧
    (∀ (μ : Dist R Unit) (f : PowerSeries R),
      pair (conv (multiplicative (R := R)) deltaOne μ) f =
        pair μ ((1 + PowerSeries.X) * PowerSeries.derivative (R := R) f)) ∧
    ((∀ n : ℕ, 0 < n → IsUnit (n : R)) →
      Nonempty (Algebra ℚ R) ∧ Subsingleton (Algebra ℚ R) ∧
      ∀ [Algebra ℚ R] (μ : Dist R Unit),
        pair (conv (multiplicative (R := R)) deltaOne μ) (GmLog.formalLog (1 + PowerSeries.X)) = μ 0) := by
  refine ⟨fun f => ?_, pair_conv_deltaOne, fun h =>
    ⟨nonempty_ratAlgebra h, inferInstance, fun μ => pair_conv_deltaOne_log μ⟩⟩
  rw [deltaOne, pair_single, one_mul, PowerSeries.coeff_derivative]
  simp [PowerSeries.coeff]

end FormalGroups
