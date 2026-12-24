import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut.IntervalIntegrableIntegrandLeft

/-!
# `ComplexDilogarithmOnCut`, step 10 of 26: `intervalIntegrable_clog_one_sub_div_ofReal`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexDilogarithmOnCut.lean`.

Archimedean step: T3 intervalIntegrable_clog_one_sub_div_ofReal
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

open Complex

/-- **`cLiTwoExt`'s integrand is integrable at real `x > 0`** — both
singularities handled: the logarithmic one at `t = 1/x` (if it is in range) and
the removable one at `t = 0`. This is `qou-invr` step (1). -/
theorem intervalIntegrable_clog_one_sub_div_ofReal {x : ℝ} (hx : 0 < x) :
    IntervalIntegrable (fun t : ℝ => Complex.log ((1 : ℂ) - (x : ℂ) * (t : ℂ)) / (t : ℂ))
      MeasureTheory.volume 0 1 :=
  (intervalIntegrable_integrand_left hx).trans
    (intervalIntegrable_integrand_right (by positivity))

/-! ## Continuity on the cut, along the real ray

`continuousAt_liTwoKernel` asks for `1 − y·t ∈ slitPlane`, which real `x > 1`
fails for `t > 1/x`. That hypothesis is **sufficient, not necessary**: along the
real ray `1 − x·u` stays on the real axis, so it *leaves* the slit plane but
never *crosses* the cut, and `log(1 − x·u) = log|1 − x·u| + iπ` is continuous
there for every `u ≠ 1/x`.

Same phenomenon as `hasDerivAt_log_neg_ofReal` in the transport lane: smooth
along a real path though the complex derivative does not exist. -/

end QOU.MathlibExt
