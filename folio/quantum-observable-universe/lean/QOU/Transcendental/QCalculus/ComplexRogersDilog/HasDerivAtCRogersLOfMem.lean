import QOU.Transcendental.QCalculus.ComplexRogersDilog.IsOpenRogersDomain

/-!
# `ComplexRogersDilog`, step 3 of 18: `hasDerivAt_cRogersL_of_mem`

Split from `QOU.Transcendental.QCalculus.ComplexRogersDilog` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexRogersDilog.lean`.

Archimedean step: T3 hasDerivAt_cRogersL_of_mem
-/

namespace QOU.MathlibExt
open Complex

/-- `hasDerivAt_cRogersL`, with the four hypotheses collapsed to membership of
`rogersDomain`. -/
theorem hasDerivAt_cRogersL_of_mem {z : ℂ} (hz : z ∈ rogersDomain) :
    HasDerivAt cRogersL
      (-(1 / 2) * (Complex.log (1 - z) / z + Complex.log z / (1 - z))) z :=
  hasDerivAt_cRogersL hz.2 (ne_zero_of_mem_rogersDomain hz) hz.1
    (one_sub_mem_slitPlane_iff.mpr hz.2)

end QOU.MathlibExt
