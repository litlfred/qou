import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.ContinuousPosPrime
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.IsOpenHalf
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.OfPosPosPrime
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.PosPrimeMem
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.PosPrimeOfPos

/-!
# Convolutions in hyperbolic space: `isOpenEmbedding_pos'`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv`.

Archimedean step: T2 `isOpenEmbedding_pos'`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open scoped Pointwise

namespace QOU.FluidDynamics.H3

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

lemma isOpenEmbedding_pos' : IsOpenEmbedding pos' := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap continuous_pos' (fun x y h => by rw [← ofPos_pos' x, h, ofPos_pos']) ?_
  have hc : ContinuousOn ofPos half := by
    refine (isOpenEmbedding_coords.isInducing.continuousOn_iff).2 ?_
    have h : ContinuousOn (fun x : T3 => ((x 0 : ℂ) + (x 1 : ℂ) * Complex.I, x 2)) half := by
      refine Continuous.continuousOn (Continuous.prodMk ?_ ?_) <;> fun_prop
    refine h.congr fun x hx => ?_
    simp only [Function.comp, ofPos, dif_pos (show 0 < x 2 from hx), coords]
    refine Prod.ext (Complex.ext ?_ ?_) rfl <;> simp
  intro U hU
  have e : pos' '' U = half ∩ ofPos ⁻¹' U := by
    ext x; constructor
    · rintro ⟨y, hy, rfl⟩; exact ⟨pos'_mem y, by rwa [mem_preimage, ofPos_pos']⟩
    · rintro ⟨h1, h2⟩; exact ⟨ofPos x, h2, pos'_ofPos h1⟩
  rw [e]; exact hc.isOpen_inter_preimage isOpen_half hU

end QOU.FluidDynamics.H3
