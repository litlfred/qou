import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle.ContinuousOnDK
import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle.Defs

/-!
# The solid angle form along a map: `continuousOn_dpull`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle`.

Archimedean step: T2 `continuousOn_dpull`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

variable {L : Type*} [NormedAddCommGroup L] [NormedSpace ℝ L]

section Pull

variable {Φ : L → E3} (hΦ : ContDiff ℝ 2 Φ)

include hΦ

lemma continuousOn_dpull : ContinuousOn (fun q : L × L × L × L => dpull Φ q.1 q.2.1 q.2.2.1 q.2.2.2) {q | Φ q.1 ≠ 0} := by
  have c0 : Continuous fun q : L × L × L × L => Φ q.1 := hΦ.continuous.comp continuous_fst
  have c1 : Continuous (fderiv ℝ Φ) := hΦ.continuous_fderiv two_ne_zero
  have c2 : Continuous (fderiv ℝ (fderiv ℝ Φ)) := (hΦ.fderiv_right (m := 1) le_rfl).continuous_fderiv one_ne_zero
  have d1 : ∀ {f : L × L × L × L → L}, Continuous f → Continuous fun q : L × L × L × L => fderiv ℝ Φ q.1 (f q) := fun hf =>
    (c1.comp continuous_fst).clm_apply hf
  have d2 : ∀ {f g : L × L × L × L → L}, Continuous f → Continuous g →
      Continuous fun q : L × L × L × L => fderiv ℝ (fderiv ℝ Φ) q.1 (f q) (g q) := fun hf hg =>
    ((c2.comp continuous_fst).clm_apply hf).clm_apply hg
  have k1 : ContinuousOn (fun q : L × L × L × L => bsK (Φ q.1)) {q | Φ q.1 ≠ 0} := continuousOn_bsK.comp c0.continuousOn fun q hq => hq
  have k2 : ContinuousOn (fun q : L × L × L × L => dK (Φ q.1) (fderiv ℝ Φ q.1 q.2.1)) {q | Φ q.1 ≠ 0} :=
    (continuousOn_dK.comp c0.continuousOn fun q hq => hq).clm_apply (d1 (by fun_prop)).continuousOn
  have t : ∀ {A B C : L × L × L × L → E3}, ContinuousOn A {q | Φ q.1 ≠ 0} → Continuous B → Continuous C →
      ContinuousOn (fun q => A q ⬝ᵥ (B q ⨯₃ C q)) {q | Φ q.1 ≠ 0} := fun hA hB hC =>
    continuous_dot_cross.comp_continuousOn (hA.prodMk (hB.continuousOn.prodMk hC.continuousOn))
  exact (t k2 (d1 (by fun_prop)) (d1 (by fun_prop))).add ((t k1 (d2 (by fun_prop) (by fun_prop)) (d1 (by fun_prop))).add
    (t k1 (d1 (by fun_prop)) (d2 (by fun_prop) (by fun_prop))))

end Pull

end QOU.TripleLinking
