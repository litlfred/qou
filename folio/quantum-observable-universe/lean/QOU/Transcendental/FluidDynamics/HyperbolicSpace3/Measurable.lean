import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.DeTurckGluck
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Measurability
import Mathlib.MeasureTheory.Function.SpecialFunctions.Inner

/-!
# The transport and the gradient of the distance on hyperbolic 3-space are measurable

Both are continuous functions of the coordinates outside the diagonal.
-/

set_option autoImplicit false

open MeasureTheory

namespace QOU.FluidDynamics.DeTurckGluck

open H3

instance : SecondCountableTopology hyperbolicSpace.M :=
  isOpenEmbedding_coords.isEmbedding.secondCountableTopology

/-- The parallel transport and the gradient of the distance of hyperbolic 3-space are measurable. -/
instance : hyperbolicSpace.IsMeasurable := by
  have hc : Continuous coords := isOpenEmbedding_coords.continuous
  have ht : Continuous H3.t := continuous_snd.comp hc
  have hz : Continuous H3.z := continuous_fst.comp hc
  have hp : Continuous pos' := by
    refine (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => ?_)
    fin_cases i
    · exact Complex.continuous_re.comp hz
    · exact Complex.continuous_im.comp hz
    · exact ht
  haveI : SecondCountableTopology H3 := isOpenEmbedding_coords.isEmbedding.secondCountableTopology
  have ha : Measurable fun p : H3 × H3 => axis p.1 p.2 := by
    unfold axis
    exact (((hp.comp continuous_snd).sub (hp.comp continuous_fst)).add
      ((continuous_const.mul (ht.comp continuous_fst)).smul continuous_const)).measurable
  refine ⟨?_, ?_⟩
  · change Measurable fun p : (H3 × H3) × T3 => H3.transport p.1.2 p.1.1 p.2
    simp only [transport_apply]
    have ha' : Measurable fun p : (H3 × H3) × T3 => axis p.1.1 p.1.2 := ha.comp measurable_fst
    have hf : Measurable fun p : (H3 × H3) × T3 => H3.flip p.2 := by
      unfold H3.flip
      exact ((measurable_const.mul (measurable_const.inner (𝕜 := ℝ) measurable_snd)).smul
        measurable_const).sub measurable_snd
    exact (((measurable_const.mul (ha'.inner hf)).div (ha'.norm.pow_const 2)).smul ha').sub hf
  · change Measurable fun p : H3 × H3 => H3.gradDist p.1 p.2
    have hg : Measurable fun p : H3 × H3 => gradCosh p.1 p.2 := by
      unfold gradCosh
      exact (ht.comp continuous_fst).measurable.inv.smul (ha.sub (((ha.norm.pow_const 2).div
        (measurable_const.mul (ht.comp continuous_snd).measurable)).smul measurable_const))
    exact hg.norm.inv.smul hg

end QOU.FluidDynamics.DeTurckGluck
