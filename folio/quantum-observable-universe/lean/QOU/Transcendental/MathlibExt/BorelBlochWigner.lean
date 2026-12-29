import QOU.Transcendental.MathlibExt.BorelBlochWigner.BlochGroupDilogarithmBijective

/-!
# Borel's regulator on K₃ is the Bloch–Wigner function

There is one constant `c ≠ 0` such that for every order `R` in a number field `K` and every complex place, Borel's
regulator on `K₃(R)` is `c` times the Bloch–Wigner function of the Bloch class. So the Bloch–Wigner
function gives isomorphisms of `K₃^ind(K) ⊗ ℝ` and of `B(K) ⊗ ℝ` with the real vector space with one
coordinate for each complex place.

Archimedean step: T3 `IsNumberOrder.borel_regulator_eq_blochWigner`
-/

set_option autoImplicit false

namespace IsNumberOrder

open MathlibExt MathlibExt.GeneralLinear MathlibExt.BorelRegulator MathlibExt.HermitianSquares
  NumberField KTheory TensorProduct Module StableBloch QOU.Archimedean

/-- **Borel's regulator and the Bloch–Wigner function.** With one constant `c ≠ 0`: the class of the imaginary trace form on
`H₃(GL_N(R), ℚ)` is `c` times the Bloch–Wigner function of the Bloch class, for every ring `R` with many units and every map to
`ℂ`; Borel's regulator on `K₃` of an order in a number field is `c` times the Bloch–Wigner function at each complex place.
For a number field `K` the Bloch–Wigner function gives isomorphisms `K₃^ind(K) ⊗ ℝ ≃ ℝ^{r₂}` and `B(K) ⊗ ℝ ≃ ℝ^{r₂}`. -/
theorem borel_regulator_eq_blochWigner : (∃ c : ℝ, c ≠ 0 ∧
    (∀ (R α β : Type) [CommRing R] [ManyUnits R] [DecidableEq R] [Fintype (α ⊕ β)]
      (φ : ∀ w : α ⊕ β, R →+* PlaceField w) (w : β) (N : ℕ) (x : groupHomology (Rep.trivial ℚ (levelGL R N) ℚ) 3),
      levelStraight φ N 3 (imAt w) x = c * dilogRat (complexHomAt φ w) (SuslinTheorem.indBloch R (levelToInd R 3 N x))) ∧
    ∀ (R K : Type) [CommRing R] [IsNumberOrder R] [Field K] [NumberField K]
      [Algebra R K] [IsFractionRing R K] [DecidableEq K] (x : RationalK R 3) (w : {w : InfinitePlace K // w.IsComplex}),
      Complex.im ((borelRegulator R K 1 x).1 (Sum.inr w)) =
        c * blochWignerRegulator K (toRationalKInd K 3 (rationalKMap (algebraMap R K) 3 x)) w) ∧
    ∀ (K : Type) [Field K] [NumberField K] [DecidableEq K],
      Function.Bijective ((blochWignerRegulator K).liftBaseChange ℝ) ∧
      Function.Bijective ((LinearMap.pi fun w : {w : InfinitePlace K // w.IsComplex} =>
        dilogRat (complexEmbedding K w) ∘ₗ SuslinTheorem.inclBloch K).liftBaseChange ℝ) :=
  ⟨exists_borelRegulator_eq, fun K => ⟨blochWignerRegulator_bijective K, blochGroup_dilogarithm_bijective K⟩⟩

end IsNumberOrder
