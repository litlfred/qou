import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.AeRect
import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.AeRectReg
import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.IntegrableVelocity

/-!
# The degree integral of a map of a torus is a homotopy invariant: `integrable_cube`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy`.

Archimedean step: T2 `integrable_cube`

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

lemma integrable_cube {G : (ℝ × ℝ × ℝ) × E × E' → ℝ} (hG : ContinuousOn G ((Icc 0 1 ×ˢ Icc 0 a ×ˢ Icc 0 b) ×ˢ univ)) :
    Integrable (fun q : ℝ × ℝ × ℝ => G (q, deriv x q.2.1, deriv y q.2.2)) (cubeMeas a b) := by
  haveI : CompleteSpace E := FiniteDimensional.complete ℝ E
  haveI : CompleteSpace E' := FiniteDimensional.complete ℝ E'
  obtain ⟨B, hB⟩ := ae_rect_reg hx hy
  refine integrable_velocity (isCompact_Icc.prod (isCompact_Icc.prod isCompact_Icc)) ?_
    (U := fun q : ℝ × ℝ × ℝ => deriv x q.2.1) (V := fun q => deriv y q.2.2)
    ((stronglyMeasurable_deriv x).comp_measurable (by fun_prop)) ((stronglyMeasurable_deriv y).comp_measurable (by fun_prop)) (B := B) ?_ hG
  · unfold cubeMeas
    filter_upwards [Measure.quasiMeasurePreserving_fst.ae (ae_restrict_mem measurableSet_Ioc),
      Measure.quasiMeasurePreserving_snd.ae (ae_rect a b)] with q h1 h2
    exact ⟨Ioc_subset_Icc_self h1, h2.1, h2.2⟩
  · unfold cubeMeas
    filter_upwards [Measure.quasiMeasurePreserving_snd.ae hB] with q h1 using h1.2

end Homotopy

end QOU.TripleLinking
