import QOU.Transcendental.QCalculus.ComplexRogersDilog.HasDerivAtCRogersL

/-!
# `ComplexRogersDilog`, step 2 of 18: `isOpen_rogersDomain`

Split from `QOU.Transcendental.QCalculus.ComplexRogersDilog` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexRogersDilog.lean`.

Archimedean step: T1 isOpen_rogersDomain
-/

namespace QOU.MathlibExt
open Complex

/-! ## The domain, and the chain rule

`hasDerivAt_cRogersL` takes four hypotheses, but only two of them are
independent: `1 − z ∈ slitPlane` says exactly `z ∉ [1,∞)`, which is `notCut`,
and `z ∈ slitPlane` already gives `z ≠ 0`. So the domain is the plane with
**both** real cuts removed, and that is what `rogersDomain` names. -/

theorem isOpen_rogersDomain : IsOpen rogersDomain :=
  Complex.isOpen_slitPlane.inter isOpen_notCut

end QOU.MathlibExt
