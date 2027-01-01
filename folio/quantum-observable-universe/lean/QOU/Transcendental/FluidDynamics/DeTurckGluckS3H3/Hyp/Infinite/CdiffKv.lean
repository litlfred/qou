import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.CdiffCh
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.CdiffHy
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.CdiffT
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.Defs

/-!
# A Biot–Savart field of infinite energy: `cdiff_kv`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite`.

Archimedean step: T3 `cdiff_kv`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics.H3

lemma cdiff_kv (n : ℕ∞) (i : Fin 3) : CDiff n (kv i) := by
  have h0 := cdiff_hy n 0; have h1 := cdiff_hy n 1; have h2 := cdiff_hy n 2; have h3 := cdiff_hy n i
  have h4 := cdiff_t n; have h5 := cdiff_ch n
  have h6 : CDiff n fun p => (ch p)⁻¹ := ContDiffOn.inv h5 fun x _ => (ch_pos _).ne'
  unfold CDiff at *
  have k : ∀ (a : ℝ) {f : T3 → ℝ}, ContDiffOn ℝ n f {x | 0 < x 2} → ContDiffOn ℝ n (fun x => a + hy (ofPos x) i * f x) {x | 0 < x 2} :=
    fun a f hf => contDiffOn_const.add (h3.mul hf)
  refine contDiffOn_euclidean.2 fun j => ?_
  fin_cases j
  · simpa [kv, gch] using (h6.mul ((k _ h0).add ((h4.mul h0).mul (k _ h2)))).sub (h3.mul (h4.mul h0))
  · simpa [kv, gch] using (h6.mul ((k _ h1).add ((h4.mul h1).mul (k _ h2)))).sub (h3.mul (h4.mul h1))
  · simpa [kv, gch] using (h6.mul ((((h0.mul (k _ h0)).neg).sub (h1.mul (k _ h1))).add ((h4.sub h2).mul (k _ h2)))).sub (h3.mul (h4.sub h5))

end QOU.FluidDynamics.H3
