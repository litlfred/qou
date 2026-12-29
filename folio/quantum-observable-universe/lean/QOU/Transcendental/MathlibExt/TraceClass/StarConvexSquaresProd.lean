import QOU.Transcendental.MathlibExt.TraceClass.TraceClassEqZero

/-!
# Cohomology classes of traces, step 7 of 10: `starConvex_squares_prod`

The overview is in `QOU.Transcendental.MathlibExt.TraceClass`.

Archimedean step: T3 `HermitianSquares.starConvex_squares_prod`
-/

namespace MathlibExt.HermitianSquares

open StandardForm SmoothForms

attribute [local instance] Module.injective_of_isSemisimpleRing

section Prod

variable {A B C : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [NormedRing B] [NormedAlgebra ℝ B] [StarRing B] [StarModule ℝ B]
  [CStarRing B] [FiniteDimensional ℝ B] [CompleteSpace B]
  [NormedRing C] [NormedAlgebra ℝ C] [StarRing C] [StarModule ℝ C]
  [CStarRing C] [FiniteDimensional ℝ C] [CompleteSpace C]

omit [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A] [CStarRing B]
  [FiniteDimensional ℝ B] [CompleteSpace B] in
theorem starConvex_squares_prod (hA : StarConvex ℝ 1 (squares A)) (hB : StarConvex ℝ 1 (squares B)) :
    StarConvex ℝ 1 (squares (A × B)) := by
  rintro y ⟨g, hg⟩ a b ha hb hab
  have hy : IsSelfAdjoint (y : A × B) := y.2
  obtain ⟨u, hu⟩ := hA (y := ⟨(y : A × B).1, congrArg Prod.fst hy⟩)
    ⟨Units.map (MonoidHom.fst A B) g, congrArg Prod.fst hg⟩ ha hb hab
  obtain ⟨v, hv⟩ := hB (y := ⟨(y : A × B).2, congrArg Prod.snd hy⟩)
    ⟨Units.map (MonoidHom.snd A B) g, congrArg Prod.snd hg⟩ ha hb hab
  exact ⟨MulEquiv.prodUnits.symm (u, v), Prod.ext hu hv⟩

end Prod

end MathlibExt.HermitianSquares
