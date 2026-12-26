import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.AeRect
import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.AeRectReg
import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.IntegrableVelocity

/-!
# The degree integral of a map of a torus is a homotopy invariant: `integrable_rect`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy`.

Archimedean step: T2 `integrable_rect`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics.S3

namespace QOU.TripleLinking

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup E'] [NormedSpace ℝ E']

variable [FiniteDimensional ℝ E] [FiniteDimensional ℝ E']

section Homotopy

variable {a b : ℝ} {x : ℝ → E} {y : ℝ → E'} {Φ : ℝ × E × E' → E3} (hx : TorusLoop a x) (hy : TorusLoop b y) (hΦ : ContDiff ℝ 2 Φ)

include hx hy

lemma integrable_rect {G : (ℝ × ℝ) × E × E' → ℝ} (hG : ContinuousOn G ((Icc 0 a ×ˢ Icc 0 b) ×ˢ univ)) :
    Integrable (fun q : ℝ × ℝ => G (q, deriv x q.1, deriv y q.2)) (rectMeas a b) := by
  haveI : CompleteSpace E := FiniteDimensional.complete ℝ E
  haveI : CompleteSpace E' := FiniteDimensional.complete ℝ E'
  obtain ⟨B, hB⟩ := ae_rect_reg hx hy
  refine integrable_velocity (isCompact_Icc.prod isCompact_Icc) ?_
    (U := fun q : ℝ × ℝ => deriv x q.1) (V := fun q => deriv y q.2)
    ((stronglyMeasurable_deriv x).comp_measurable (by fun_prop)) ((stronglyMeasurable_deriv y).comp_measurable (by fun_prop)) (B := B) ?_ hG
  · filter_upwards [ae_rect a b] with q h1 using h1
  · filter_upwards [hB] with q h1 using h1.2

end Homotopy

end QOU.TripleLinking
