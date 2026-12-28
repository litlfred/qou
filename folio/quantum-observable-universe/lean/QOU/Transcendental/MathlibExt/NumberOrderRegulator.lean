import QOU.Transcendental.MathlibExt.NumberOrderRegulator.BorelRegulatorBijective

/-!
# Borel's regulator

Let `R` be a commutative domain of characteristic zero that is finite over `ℤ`, for example the ring of
integers of a number field, and let `K` be its field of fractions. The regulator maps `K_{2 m + 1}(R) ⊗ ℚ`
to the space of the vectors `z`, with a real or complex component for each place of `K`, such that
`star z = (-1)^m z`. For `m ≥ 1` it is an isomorphism after tensoring with the real numbers.

* `IsNumberOrder.borelRegulator`, `IsNumberOrder.borelRegulator_bijective`: the regulator and the theorem
  for the primitive part of `H_{2 m + 1}(GL(R); ℚ)`.
* `IsNumberOrder.quillenRegulator`, `IsNumberOrder.quillenRegulator_bijective`: the same for Quillen's
  K-groups `K_i(R) = π_i(BGL(R)⁺)`.

The proof: a linear form on the space of values that is zero on the image of the regulator gives an
additive linear form on the homology of `GL(R)` that is zero on the primitive classes, so it is zero. By
Borel's comparison theorem the invariant form itself is zero. So the image spans the space of values. The
two dimensions agree by Borel's rank theorem.

Reference: A. Borel (1977), *Cohomologie de SL_n et valeurs de fonctions zeta aux points entiers*, Ann.
Scuola Norm. Sup. Pisa 4, 613-636.

Archimedean step: T3 `IsNumberOrder.quillenRegulator_bijective`
-/

namespace IsNumberOrder

open MathlibExt MathlibExt.GeneralLinear MathlibExt.BorelRegulator MathlibExt.HermitianSquares
  NumberField KTheory TensorProduct Module

variable (R K : Type) [CommRing R] [IsNumberOrder R] [Field K] [NumberField K] [Algebra R K]
  [IsFractionRing R K]

/-- **Borel's regulator on Quillen's K-group** `K_{2 m + 3}(R) = π_{2 m + 3}(BGL(R)⁺)`. -/
noncomputable def quillenRegulator (m : ℕ) :
    ℚ ⊗[ℤ] Additive (KGroupSucc R (2 * m + 2)) →ₗ[ℚ]
      signedPart (fun w : Places K => PlaceField w) (m + 1) :=
  borelRegulator R K (m + 1) ∘ₗ (rationalKEquiv R (2 * m + 1)).toLinearMap

/-- **Borel's theorem on the regulator**: on Quillen's K-groups of odd degree `≥ 3` the regulator is an
isomorphism after tensoring with the real numbers. -/
theorem quillenRegulator_bijective (m : ℕ) :
    Function.Bijective ((quillenRegulator R K m).liftBaseChange ℝ) := by
  unfold quillenRegulator
  exact (borelRegulator R K (m + 1)).liftBaseChange_comp_bijective (rationalKEquiv R (2 * m + 1))
    (borelRegulator_bijective R K m.succ_ne_zero)

end IsNumberOrder
