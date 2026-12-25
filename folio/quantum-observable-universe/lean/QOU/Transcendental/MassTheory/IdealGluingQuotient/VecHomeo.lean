import QOU.Transcendental.HyperbolicVolume.Unknot.NotHyperbolicOfCircleProd
import QOU.Transcendental.MathlibExt.CoveringAction.OfMulAction
import QOU.Transcendental.MassTheory.HyperbolicVolumeFubini.MeasurePreservingSplitEquiv
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PoincareExtContinuous
import QOU.Core.PoincareDistanceInvariant
import QOU.Core.DevelopedTets

/-!
# The space of an ideal gluing: `H³` in real coordinates

A definition; the overview is in
`QOU.Transcendental.MassTheory.IdealGluingQuotient`.
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics QOU.Core.QuaternionPoincare QOU.Core.DevelopedTets QOU.Core.GeodesicHermitianMobius
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.IdealPoincareGlobalStep QOU.Core.UnitSphereInversion

namespace QOU.HyperbolicVolume

/-- The upper half-space `{z + t j}` in real coordinates. -/
def vecHomeo : H3 ≃ₜ ↥(upperHalf : Set (Fin 3 → ℝ)) where
  toFun p := ⟨![p.z.re, p.z.im, p.t], p.pos⟩
  invFun v := ⟨⟨v.1 0, v.1 1⟩, v.1 2, v.2⟩
  left_inv p := rfl
  right_inv v := Subtype.ext (funext fun i => by fin_cases i <;> rfl)
  continuous_toFun := by
    have h := H3.isOpenEmbedding_coords.continuous
    have h1 : Continuous H3.z := continuous_fst.comp h
    have h2 : Continuous H3.t := continuous_snd.comp h
    refine Continuous.subtype_mk (continuous_pi fun i => ?_) _
    fin_cases i
    · exact Complex.continuous_re.comp h1
    · exact Complex.continuous_im.comp h1
    · exact h2
  continuous_invFun := by
    rw [H3.isOpenEmbedding_coords.toIsEmbedding.continuous_iff]
    have hc : ∀ i, Continuous fun v : ↥(upperHalf : Set (Fin 3 → ℝ)) => v.1 i := fun i =>
      (continuous_apply i).comp continuous_subtype_val
    exact (Complex.equivRealProdCLM.symm.continuous.comp ((hc 0).prodMk (hc 1))).prodMk (hc 2)

end QOU.HyperbolicVolume
