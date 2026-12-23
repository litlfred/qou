import QOU.Transcendental.MathlibExt.SphereChart.CoordSq

/-!
# ℝ³ in the three-sphere: `im_lt_one`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MathlibExt.SphereChart`.

Archimedean step: T3 `im_lt_one`
-/

set_option autoImplicit false

open Metric Set Topology

namespace MathlibExt.SphereChart

theorem im_lt_one {x : S3} (h : x ≠ pole) : x.1.snd.im < 1 := by
  have h1 := coord_sq x
  refine lt_of_le_of_ne (by nlinarith [sq_nonneg x.1.fst.re, sq_nonneg x.1.fst.im, sq_nonneg x.1.snd.re]) fun h2 => h ?_
  rw [h2] at h1
  have a : x.1.fst.re = 0 := by nlinarith [sq_nonneg x.1.fst.re, sq_nonneg x.1.fst.im, sq_nonneg x.1.snd.re]
  have b : x.1.fst.im = 0 := by nlinarith [sq_nonneg x.1.fst.re, sq_nonneg x.1.fst.im, sq_nonneg x.1.snd.re]
  have c : x.1.snd.re = 0 := by nlinarith [sq_nonneg x.1.fst.re, sq_nonneg x.1.fst.im, sq_nonneg x.1.snd.re]
  refine Subtype.ext (WithLp.ofLp_injective 2 (Prod.ext (Complex.ext a b) (Complex.ext ?_ ?_)))
  · exact c.trans Complex.I_re.symm
  · exact h2.trans Complex.I_im.symm

end MathlibExt.SphereChart
