import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity.AbsDotLe
import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayBounds
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension

/-!
# `DecayHelicity`, step 6 of 17: `integrable_majorant`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integrable_majorant
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere


lemma integrable_majorant : Integrable majorant := by
  obtain ⟨K, hK, h0⟩ := exists_ker_h1_le
  have hmk : Measurable fun p : E3 × E3 => AsymptoticLinking.ker (p.1 - p.2) :=
    measurable_ker.comp (measurable_fst.sub measurable_snd)
  have hh : Measurable h1 := continuous_h1.measurable
  have hm : Measurable fun p : E3 × E3 =>
      AsymptoticLinking.ker (p.1 - p.2) * (h1 p.1 * h1 p.2 ^ 2) :=
    hmk.mul ((hh.comp measurable_fst).mul ((hh.comp measurable_snd).pow_const 2))
  have h1' : Integrable fun p : E3 × E3 =>
      AsymptoticLinking.ker (p.1 - p.2) * (h1 p.1 * h1 p.2 ^ 2) := by
    refine ⟨hm.aestronglyMeasurable, ?_⟩
    unfold HasFiniteIntegral
    rw [Measure.volume_eq_prod, lintegral_prod_symm' _ hm.enorm]
    have h2 : ∀ y, ∫⁻ x, ‖AsymptoticLinking.ker (x - y) * (h1 x * h1 y ^ 2)‖ₑ ≤
        K * ENNReal.ofReal (h1 y ^ 2) := by
      intro y
      have e : ∀ x, ‖AsymptoticLinking.ker (x - y) * (h1 x * h1 y ^ 2)‖ₑ =
          ENNReal.ofReal (AsymptoticLinking.ker (x - y)) * ENNReal.ofReal (h1 x) *
            ENNReal.ofReal (h1 y ^ 2) := by
        intro x
        have a1 := ker_nonneg (x - y)
        have a2 := h1_pos x
        rw [Real.enorm_eq_ofReal (by positivity), ← mul_assoc, ENNReal.ofReal_mul (by positivity),
          ENNReal.ofReal_mul a1]
      simp only [e]
      rw [lintegral_mul_const' _ _ ENNReal.ofReal_ne_top]
      gcongr
      exact h0 y
    refine (lintegral_mono h2).trans_lt ?_
    rw [lintegral_const_mul' _ _ hK.ne]
    exact ENNReal.mul_lt_top hK lintegral_weight_lt
  have h2 := h1'.swap
  refine (h1'.add h2).congr (Eventually.of_forall fun p => ?_)
  have hs : AsymptoticLinking.ker (p.2 - p.1) = AsymptoticLinking.ker (p.1 - p.2) := by
    unfold AsymptoticLinking.ker; rw [nrm_sub_comm]
  simp only [Pi.add_apply, Function.comp_apply, Prod.fst_swap, Prod.snd_swap, hs, majorant]
  ring


end MathlibExt.ArnoldSphere
