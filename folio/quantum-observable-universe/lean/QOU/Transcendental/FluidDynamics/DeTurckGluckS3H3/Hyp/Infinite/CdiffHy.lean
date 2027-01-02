import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.CdiffIm
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.CdiffRe
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.CdiffT
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.CdiffTinv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.Defs

/-!
# A Biot–Savart field of infinite energy: `cdiff_hy`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite`.

Archimedean step: T3 `cdiff_hy`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics.H3

lemma cdiff_hy (n : ℕ∞) (i : Fin 3) : CDiff n fun p => hy p i := by
  have h0 := cdiff_re n; have h1 := cdiff_im n; have h2 := cdiff_t n; have h3 := cdiff_tinv n
  unfold CDiff at *
  fin_cases i
  · simpa [hy] using h0.mul h3
  · simpa [hy] using h1.mul h3
  · simpa [hy] using ((((h0.pow 2).add (h1.pow 2)).add (h2.pow 2)).sub contDiffOn_const).mul h3 |>.div_const 2

end QOU.FluidDynamics.H3
