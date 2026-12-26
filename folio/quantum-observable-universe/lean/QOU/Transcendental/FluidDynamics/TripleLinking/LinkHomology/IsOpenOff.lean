import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.Defs

/-!
# Additive functions of loops in the complement of a two-component link: `isOpen_off`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology`.

Archimedean step: T2 `isOpen_off`

-- Ref: J. W. Alexander, *A proof and extension of the Jordan–Brouwer separation theorem*, Trans. AMS 23 (1922); [dgkmsv2009] §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

lemma isOpen_off {X Y : ℝ → S3} (h : CurvePair X Y) : IsOpen (Off X Y) := by
  have cl : ∀ {c : ℝ → S3}, PerCurve c → IsOpen {z | ∀ s, c s ≠ z} := fun {c} hc => by
    have e0 : {z | ∀ s, c s ≠ z} = (c '' Icc (0 : ℝ) 1)ᶜ := by
      ext z; constructor
      · rintro hz ⟨s, -, e⟩; exact hz s e
      · intro hz s e; exact hz ⟨_, fract_mem s, by rw [← eq_fract hc.per]; exact e⟩
    haveI : T2Space S3 := isEmbedding_v.t2Space
    rw [e0]; exact (isCompact_Icc.image hc.cont).isClosed.isOpen_compl
  exact (cl h.curveX).inter (cl h.curveY)

end QOU.TripleLinking
