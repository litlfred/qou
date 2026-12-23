import Mathlib.RingTheory.Derivation.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# `prop:toroidal-harmonics-delta-lambda` — change of variables and the loop-value identities

Over commutative rings; every division is a unit hypothesis, and no fraction appears.

1. **Change of variables.** On a commutative `R`-algebra `A` with a derivation `D` and an element
   `w` with `D w = 1` and `2w` a unit (inverse `u`), put `x = u - 1 = 1/(2w) - 1` and
   `E = -2w² · D`. Then `E x = 1` (so `E` is `d/dx`), `E (E f) = 4w⁴ D²f + 8w³ D f`, and
   `4 [(1 - x²) E²f - 2x E f] + (4n² - 1) f = 4w²(4w - 1) D²f + 16 w² D f + (4n² - 1) f`
   (the block's `4 [(1 - x²) E²f - 2x E f + (n² - 1/4) f]` with the `4` distributed).
   Here `E` and its square are derived from `D w = 1`, not set by definition.
2. **Loop values.** For `q` and `q² + 1` units, with `q⁻¹`, `(q² + 1)⁻¹` the ring inverses,
   `z = q³ (q² + 1)⁻¹` and `z₋ = z - (q - q⁻¹)`: `q (q² + 1) z₋ = 1`, `z(q⁻¹) = z₋`,
   `(q + q⁻¹)² z z₋ = 1`, and for `x = 1/(2 z z₋) - 1` (i.e. `2 z z₋ (x + 1) = 1`),
   `2x = q² + q⁻²`.

Over `ℝ` with `q = e^η` the coordinate `(q² + q⁻²)/2` is `cosh 2η`; that archimedean step is
`QOU.Transcendental.MassTheory.Backing.ToroidalHarmonicsDeltaLambda.toroidal_coordinate_cosh`.
The numerical comparisons of the block and the open identification with the Markov-parameter
recursion are not part of the proposition and are not formalised.

-- Ref: [leitner2026] quantum-observable-universe/mass-habiro-plancherel/toroidal-harmonics-delta-lambda.md
-/

namespace QOU.MassTheory.Backing.ToroidalHarmonicsDeltaLambda

section ChangeOfVariables

variable {R A : Type*} [CommRing R] [CommRing A] [Algebra R A]

/-- `D (2w) = 2` when `D w = 1`. -/
theorem deriv_two_mul (D : Derivation R A A) {w : A} (hw : D w = 1) : D (2 * w) = 2 := by
  rw [Derivation.leibniz, hw, show (2 : A) = ((2 : ℕ) : A) by norm_num, D.map_natCast]
  simp

/-- `D u = -2u²` for `u` the inverse of `2w`, when `D w = 1`. -/
theorem deriv_inv_two_mul (D : Derivation R A A) {w u : A} (hw : D w = 1)
    (hu : 2 * w * u = 1) : D u = -2 * u ^ 2 := by
  have hD : D (2 * w * u) = 0 := by rw [hu, D.map_one_eq_zero]
  rw [Derivation.leibniz, deriv_two_mul D hw, smul_eq_mul, smul_eq_mul] at hD
  linear_combination u * hD - D u * hu

/-- `E x = 1` for `x = u - 1`, `u = (2w)⁻¹`, and `E = -2w² D`, when `D w = 1`. -/
theorem dx_coordinate (D : Derivation R A A) {w u : A} (hw : D w = 1) (hu : 2 * w * u = 1) :
    -2 * w ^ 2 * D (u - 1) = 1 := by
  rw [map_sub, D.map_one_eq_zero, sub_zero, deriv_inv_two_mul D hw hu]
  linear_combination (2 * w * u + 1) * hu

/-- `E (E f) = 4w⁴ D²f + 8w³ D f` for `E = -2w² D`, when `D w = 1`. -/
theorem dx_sq (D : Derivation R A A) {w : A} (hw : D w = 1) (f : A) :
    -2 * w ^ 2 * D (-2 * w ^ 2 * D f) = 4 * w ^ 4 * D (D f) + 8 * w ^ 3 * D f := by
  have hc : D (-2 * w ^ 2) = -4 * w := by
    rw [show (-2 : A) * w ^ 2 = -(((2 : ℕ) : A) * w ^ 2) by push_cast; ring, map_neg,
      Derivation.leibniz, Derivation.leibniz_pow, D.map_natCast, hw]
    simp; ring
  rw [Derivation.leibniz, hc, smul_eq_mul, smul_eq_mul]
  ring

/-- **The toroidal change of variables.** -/
theorem toroidal_change_of_variables (D : Derivation R A A) {w u : A} (hw : D w = 1)
    (hu : 2 * w * u = 1) (n f : A) :
    let x := u - 1
    let E : A → A := fun g => -2 * w ^ 2 * D g
    E x = 1 ∧
      4 * ((1 - x ^ 2) * E (E f) - 2 * x * E f) + (4 * n ^ 2 - 1) * f =
        4 * w ^ 2 * (4 * w - 1) * D (D f) + 16 * w ^ 2 * D f + (4 * n ^ 2 - 1) * f := by
  intro x E
  refine ⟨dx_coordinate D hw hu, ?_⟩
  simp only [E, x]
  rw [dx_sq D hw f]
  linear_combination
    (D (D f) * (16 * w ^ 3 - 4 * w ^ 2 * (2 * w * u + 1)) + D f * (32 * w ^ 2 - 16 * w ^ 2 * u)) * hu

end ChangeOfVariables

section LoopValues

variable {K : Type*} [CommRing K]

/-- The canonical Markov parameter `z(q) = q³ (q² + 1)⁻¹`, the inverse taken in the ring. -/
noncomputable def zMarkov (q : K) : K := q ^ 3 * Ring.inverse (q ^ 2 + 1)

/-- **Loop-value identities**, with `q⁻¹ = Ring.inverse q`. -/
theorem loop_values {q : K} (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    q * (q ^ 2 + 1) * (zMarkov q - (q - Ring.inverse q)) = 1 ∧
    zMarkov (Ring.inverse q) = zMarkov q - (q - Ring.inverse q) ∧
    (q + Ring.inverse q) ^ 2 * (zMarkov q * (zMarkov q - (q - Ring.inverse q))) = 1 ∧
    ∀ x : K, 2 * (zMarkov q * (zMarkov q - (q - Ring.inverse q))) * (x + 1) = 1 →
      2 * x = q ^ 2 + Ring.inverse q ^ 2 := by
  set qi := Ring.inverse q with hqi
  set s := Ring.inverse (q ^ 2 + 1) with hs
  have e : q * qi = 1 := Ring.mul_inverse_cancel q hq
  have f : (q ^ 2 + 1) * s = 1 := Ring.mul_inverse_cancel _ hq2
  have hzm : zMarkov q - (q - qi) = qi * s := by
    unfold zMarkov
    rw [← hs]
    linear_combination (q - qi) * f + q * s * e
  have hc : (q + qi) ^ 2 * (zMarkov q * (zMarkov q - (q - qi))) = 1 := by
    rw [hzm]; unfold zMarkov; rw [← hs]
    linear_combination ((q + qi) * q * s) ^ 2 * e + ((q + qi) * q * s + 1) * (f + s * e)
  refine ⟨?_, ?_, hc, fun x hx => ?_⟩
  · rw [hzm]
    linear_combination (q ^ 2 + 1) * s * e + f
  · rw [hzm]
    have hqi2 : qi ^ 2 + 1 = qi ^ 2 * (q ^ 2 + 1) := by linear_combination (-(q * qi + 1)) * e
    have hu : IsUnit (qi ^ 2 + 1) := by rw [hqi2]; exact (hq.ringInverse.pow 2).mul hq2
    set v := Ring.inverse (qi ^ 2 + 1) with hv
    have g : (qi ^ 2 + 1) * v = 1 := Ring.mul_inverse_cancel _ hu
    unfold zMarkov
    rw [← hv]
    linear_combination (qi * s) * g + (qi * v * s * (q * qi + 1)) * e - (qi * v * qi ^ 2) * f
  · linear_combination (-2 * (x + 1)) * hc + (q + qi) ^ 2 * hx + 2 * e

end LoopValues

/-- **`prop:toroidal-harmonics-delta-lambda`**: the change of variables and the loop-value
identities together; in particular `x = 1/(2 z z₋) - 1` satisfies `2x = q² + q⁻²`. -/
theorem toroidal_harmonics_delta_lambda
    {R A : Type*} [CommRing R] [CommRing A] [Algebra R A]
    (D : Derivation R A A) {w u : A} (hw : D w = 1) (hu : 2 * w * u = 1) (n f : A)
    {q : A} (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    (-2 * w ^ 2 * D (u - 1) = 1 ∧
      4 * ((1 - (u - 1) ^ 2) * (-2 * w ^ 2 * D (-2 * w ^ 2 * D f))
          - 2 * (u - 1) * (-2 * w ^ 2 * D f)) + (4 * n ^ 2 - 1) * f =
        4 * w ^ 2 * (4 * w - 1) * D (D f) + 16 * w ^ 2 * D f + (4 * n ^ 2 - 1) * f) ∧
    (q * (q ^ 2 + 1) * (zMarkov q - (q - Ring.inverse q)) = 1 ∧
      zMarkov (Ring.inverse q) = zMarkov q - (q - Ring.inverse q) ∧
      (q + Ring.inverse q) ^ 2 * (zMarkov q * (zMarkov q - (q - Ring.inverse q))) = 1 ∧
      ∀ x : A, 2 * (zMarkov q * (zMarkov q - (q - Ring.inverse q))) * (x + 1) = 1 →
        2 * x = q ^ 2 + Ring.inverse q ^ 2) :=
  ⟨toroidal_change_of_variables D hw hu n f, loop_values hq hq2⟩

end QOU.MassTheory.Backing.ToroidalHarmonicsDeltaLambda
