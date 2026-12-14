import QOU.Transcendental.QCalculus.ComplexRogersDilog.HasDerivAtCRogersLOfMem

/-!
# `ComplexRogersDilog`, step 4 of 18: `hasDerivAt_cRogersL_comp`

Split from `QOU.Transcendental.QCalculus.ComplexRogersDilog` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexRogersDilog.lean`.

Archimedean step: T3 hasDerivAt_cRogersL_comp
-/

namespace QOU.MathlibExt
open Complex

/-- **The chain rule for `cRogersL`.** This is what assembling the pentagon
needs: each of its five arguments is a rational function of the differentiation
variable, and the composite's derivative is `L′` at the argument times the
argument's own derivative. -/
theorem hasDerivAt_cRogersL_comp {f : ℂ → ℂ} {f' z : ℂ} (hf : HasDerivAt f f' z)
    (hz : f z ∈ rogersDomain) :
    HasDerivAt (fun w => cRogersL (f w))
      (-(1 / 2) * (Complex.log (1 - f z) / f z + Complex.log (f z) / (1 - f z)) * f') z :=
  (hasDerivAt_cRogersL_of_mem hz).comp z hf

end QOU.MathlibExt
