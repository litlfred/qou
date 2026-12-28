import QOU.Transcendental.MathlibExt.BorelBlochWigner.ExistsApplyBorelRegulator

/-!
# Borel's regulator on K₃ is the Bloch–Wigner function, step 5 of 8: `exists_borelRegulator_eq`

The overview is in `QOU.Transcendental.MathlibExt.BorelBlochWigner`.

Archimedean step: T3 `IsNumberOrder.exists_borelRegulator_eq`
-/

set_option autoImplicit false

namespace IsNumberOrder

open MathlibExt MathlibExt.GeneralLinear MathlibExt.BorelRegulator MathlibExt.HermitianSquares
  NumberField KTheory TensorProduct Module StableBloch QOU.Archimedean

/-- **Borel's regulator on `K₃` is a multiple of the Bloch–Wigner function**, with the constant that relates the class of
the imaginary trace form on `GL_N` of any ring with many units to the Bloch–Wigner function of the Bloch class. -/
theorem exists_borelRegulator_eq : ∃ c : ℝ, c ≠ 0 ∧
    (∀ (R α β : Type) [CommRing R] [ManyUnits R] [DecidableEq R] [Fintype (α ⊕ β)]
      (φ : ∀ w : α ⊕ β, R →+* PlaceField w) (w : β) (N : ℕ) (x : groupHomology (Rep.trivial ℚ (levelGL R N) ℚ) 3),
      levelStraight φ N 3 (imAt w) x = c * dilogRat (complexHomAt φ w) (SuslinTheorem.indBloch R (levelToInd R 3 N x))) ∧
    ∀ (R K : Type) [CommRing R] [IsNumberOrder R] [Field K] [NumberField K]
      [Algebra R K] [IsFractionRing R K] [DecidableEq K] (x : RationalK R 3) (w : {w : InfinitePlace K // w.IsComplex}),
      Complex.im ((borelRegulator R K 1 x).1 (Sum.inr w)) =
        c * blochWignerRegulator K (toRationalKInd K 3 (rationalKMap (algebraMap R K) 3 x)) w := by
  obtain ⟨c, hc⟩ := exists_crossIntegral_eq
  refine ⟨c, constant_ne_zero hc, fun R α β _ _ _ _ φ w N x => levelStraight_imAt φ hc w N x, fun R K => ?_⟩
  intros _ _ _ _ _ _ _ x w
  obtain ⟨N, y, hy, h⟩ := exists_apply_borelRegulator R K 1 x
  refine (h (imAt w)).trans ?_
  refine (levelStraight_map (algebraMap R K) (placeEmbedding K) _ 3 _ y).symm.trans ?_
  rw [levelStraight_imAt _ hc]
  refine congrArg (fun z => c * dilogRat (complexEmbedding K w) (SuslinTheorem.indBloch K z)) ?_
  refine congrArg (decomposable K 3).mkQ ?_
  change _ = homologyMap ℚ (mapStableGL (algebraMap R K)) 3 x.1
  rw [← hy]
  refine (homologyMap_comp ℚ _ _ 3 y).symm.trans (Eq.trans ?_ (homologyMap_comp ℚ _ _ 3 y))
  exact congrArg (fun f => homologyMap ℚ f 3 y) (MonoidHom.ext fun g => rfl)

end IsNumberOrder
