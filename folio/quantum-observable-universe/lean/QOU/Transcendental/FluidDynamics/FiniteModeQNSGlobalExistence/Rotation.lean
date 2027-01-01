import QOU.Transcendental.FluidDynamics.FiniteModeQNSGlobalExistence.Field
import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# Non-vacuity: a nonzero advection term on `ℝ²` that does no work

`B(x, y) = x₀ · (-y₁, y₀)`, with `Λ = id` and `ν = 1`, satisfies the finite-mode
hypotheses: `⟪B(x, x), x⟫ = x₀ (-x₁ x₀ + x₀ x₁) = 0`.
-/

open scoped RealInnerProductSpace

namespace QOU.FluidDynamics.FiniteModeQNS

/-- The rotation `J y = (-y₁, y₀)` on `ℝ²`. -/
noncomputable def rotJ : EuclideanSpace ℝ (Fin 2) →L[ℝ] EuclideanSpace ℝ (Fin 2) :=
  ContinuousLinearMap.smulRight (EuclideanSpace.proj (0 : Fin 2)) (EuclideanSpace.single 1 (1 : ℝ)) -
    ContinuousLinearMap.smulRight (EuclideanSpace.proj (1 : Fin 2)) (EuclideanSpace.single 0 (1 : ℝ))

/-- The rotation-type advection term on `ℝ²`: `B(x, y) = x₀ · J y`. -/
noncomputable def rotB :
    EuclideanSpace ℝ (Fin 2) →L[ℝ] EuclideanSpace ℝ (Fin 2) →L[ℝ] EuclideanSpace ℝ (Fin 2) :=
  ContinuousLinearMap.smulRight (EuclideanSpace.proj (0 : Fin 2)) rotJ

/-- **Non-vacuity.** The hypotheses hold with a nonzero advection term (`rotB`),
`Λ = id` and `ν = 1`. -/
theorem finiteModeHypotheses_rotation :
    Hypotheses (1 : ℝ) (ContinuousLinearMap.id ℝ _) rotB ∧ rotB ≠ 0 := by
  refine ⟨⟨zero_le_one, fun x => real_inner_self_nonneg, fun x => ?_⟩, fun h0 => ?_⟩
  · simp [rotB, rotJ, PiLp.inner_apply]
    ring
  · have := congrArg (fun f => f (EuclideanSpace.single 0 1) (EuclideanSpace.single 0 1) 1) h0
    simp [rotB, rotJ] at this

end QOU.FluidDynamics.FiniteModeQNS
