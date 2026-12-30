import QOU.Transcendental.MathlibExt.StraightTraceClass.StraightClassStarHom

/-!
# The straight classes of the standard trace forms, step 5 of 9: `traceStraight_comp`

The overview is in `QOU.Transcendental.MathlibExt.StraightTraceClass`.

Archimedean step: T3 `MathlibExt.HermitianSquares.traceStraight_comp`
-/

set_option autoImplicit false

namespace MathlibExt.HermitianSquares

open OrderedClique SmoothForms StandardForm Set

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]
  {A' : Type} [NormedRing A'] [NormedAlgebra ℝ A'] [StarRing A'] [StarModule ℝ A']
  [CStarRing A'] [FiniteDimensional ℝ A'] [CompleteSpace A']
  {Γ Γ' : Type} [Group Γ] [Group Γ']

section Traces

/-- The linear form given by the trace form of degree `p` of a trace. -/
noncomputable abbrev traceStraight (hA : Convex ℝ (squares A)) (f : Γ →* Aˣ) (p : ℕ) (τ : traces A) :
    groupHomology (Rep.trivial ℚ Γ ℚ) p →ₗ[ℚ] ℝ := straightClass hA f (traceInvariants p τ)

/-- The classes are natural for homomorphisms of C*-algebras. -/
theorem traceStraight_comp (hA : Convex ℝ (squares A)) (hA' : Convex ℝ (squares A')) (θ : A' →⋆ₐ[ℝ] A)
    (f : Γ →* Aˣ) (f' : Γ' →* A'ˣ) {α : Γ' →* Γ} (h : ∀ γ, f (α γ) = Units.map (θ : A' →* A) (f' γ)) (p : ℕ)
    (τ : traces A) (z) :
    traceStraight hA f p τ (KTheory.homologyMap ℚ α p z) = traceStraight hA' f' p (traces.comp θ τ) z := by
  rw [traceStraight, straightClass_map, straightClass_starHom hA hA' θ (f.comp α) f' h, pullUnitary_traceInvariants]

end Traces

end MathlibExt.HermitianSquares
