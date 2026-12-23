import MathlibExt.CobdDuality
import QOU.Transcendental.MathlibExt.AveragedConeOp
import QOU.Transcendental.MathlibExt.InvariantPrimitive

/-!
# A limit of exact invariant forms is exact, step 1 of 15: `integrableOn_eval`

The overview is in `QOU.Transcendental.MathlibExt.AveragedDescent`.

Archimedean step: T3 `SmoothForms.AveragedCones.integrableOn_eval`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare MeasureTheory Filter
open scoped ContDiff Topology

variable {Γ E F P : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}
  [NormedAddCommGroup P] [NormedSpace ℝ P] [MeasurableSpace P] [BorelSpace P]

/-- A compact set of vertices for each element of a group that acts by linear maps on a convex open
set. -/
structure AveragedCones (A : SmoothAction Γ U) (μ : Measure P) where
  convex : Convex ℝ (U : Set E)
  /-- The action by linear maps. -/
  L : Γ → E →L[ℝ] E
  act_eq (g : Γ) : A.act g = L g
  /-- The parameters. -/
  K : Set P
  isCompact : IsCompact K
  measure_eq_one : μ.real K = 1
  /-- The vertices. -/
  v : Γ → P →L[ℝ] E
  mapsTo (γ : Γ) : MapsTo (v γ) K U
  v_mul (g γ : Γ) (p : P) : v (g * γ) p = L g (v γ p)

namespace AveragedCones

variable {A : SmoothAction Γ U} {μ : Measure P} [IsFiniteMeasureOnCompacts μ]
  (B : AveragedCones A μ) (σ : Γ →* (F →L[ℝ] F))

variable (F) in
/-- The mean of the cone operators on families of forms. -/
noncomputable def cone (γ : Γ) : TotalForms F U →ₗ[ℝ] TotalForms F U :=
  LinearMap.pi fun n => avgCone μ (B.v γ) B.convex B.isCompact (B.mapsTo γ) ∘ₗ LinearMap.proj (n + 1)

omit [CompleteSpace F] in
theorem integrableOn_eval (γ : Γ) (η : smoothForms F U 0) :
    IntegrableOn (fun p => η.1 (B.v γ p)) B.K μ :=
  (η.2.1.continuousOn.comp (B.v γ).continuous.continuousOn (B.mapsTo γ)).integrableOn_compact
    B.isCompact

end AveragedCones

end MathlibExt.SmoothForms
