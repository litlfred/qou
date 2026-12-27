import QOU.Transcendental.MathlibExt.EisensteinHalf.Voronoi.KerDen

/-!
# Voronoi's formula at spectral parameter ½: `continuous_ker`

A step of `Voronoi`.

Archimedean step: T2 continuous_ker
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace MathlibExt.EisensteinHalf

theorem continuous_ker {a : ℂ} (ha : 0 < a.re) : Continuous (ker a) := by
  unfold ker
  refine Continuous.div (by fun_prop) (by fun_prop) fun x h => ?_
  have := ker_den ha x
  rw [h, norm_zero] at this
  nlinarith

end MathlibExt.EisensteinHalf
