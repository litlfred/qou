import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.DeTurckGluck
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Measurability
import Mathlib.MeasureTheory.Function.SpecialFunctions.Inner

/-!
# The transport and the gradient of the distance on hyperbolic 3-space are measurable

Both are continuous functions of the coordinates outside the diagonal.

Archimedean step: T2 `hyperbolicSpace_isMeasurable`
-/

set_option autoImplicit false

open MeasureTheory Real

namespace QOU.FluidDynamics.H3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma continuous_coords : Continuous coords := isOpenEmbedding_coords.continuous

instance : SecondCountableTopology H3 := isOpenEmbedding_coords.isEmbedding.secondCountableTopology

lemma continuous_t : Continuous t := continuous_snd.comp continuous_coords

lemma continuous_pos' : Continuous pos' := by
  have hz : Continuous z := continuous_fst.comp continuous_coords
  refine (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => ?_)
  fin_cases i
  · exact Complex.continuous_re.comp hz
  · exact Complex.continuous_im.comp hz
  · exact continuous_t

lemma continuous_axis : Continuous fun p : H3 × H3 => axis p.1 p.2 := by
  unfold axis
  exact ((continuous_pos'.comp continuous_snd).sub (continuous_pos'.comp continuous_fst)).add
    ((continuous_const.mul (continuous_t.comp continuous_fst)).smul continuous_const)

lemma measurable_gradDist : Measurable fun p : H3 × H3 => gradDist p.1 p.2 := by
  have h1 : Measurable fun p : H3 × H3 => p.1.t := (continuous_t.comp continuous_fst).measurable
  have h2 : Measurable fun p : H3 × H3 => p.2.t := (continuous_t.comp continuous_snd).measurable
  have ha := continuous_axis.measurable
  have hg : Measurable fun p : H3 × H3 => gradCosh p.1 p.2 := by
    unfold gradCosh
    exact h1.inv.smul (ha.sub (((ha.norm.pow_const 2).div (measurable_const.mul h2)).smul
      measurable_const))
  exact hg.norm.inv.smul hg

lemma measurable_transport :
    Measurable fun p : (H3 × H3) × T3 => transport p.1.2 p.1.1 p.2 := by
  simp only [transport_apply]
  have ha : Measurable fun p : (H3 × H3) × T3 => axis p.1.1 p.1.2 :=
    continuous_axis.measurable.comp measurable_fst
  have hf : Measurable fun p : (H3 × H3) × T3 => flip p.2 := by
    unfold H3.flip
    exact ((measurable_const.mul (measurable_const.inner measurable_snd)).smul
      measurable_const).sub measurable_snd
  exact (((measurable_const.mul (ha.inner hf)).div (ha.norm.pow_const 2)).smul ha).sub hf

end QOU.FluidDynamics.H3

namespace QOU.FluidDynamics.DeTurckGluck

/-- The parallel transport and the gradient of the distance of hyperbolic 3-space are measurable. -/
theorem hyperbolicSpace_isMeasurable : hyperbolicSpace.IsMeasurable :=
  ⟨H3.measurable_transport, H3.measurable_gradDist⟩

end QOU.FluidDynamics.DeTurckGluck
