import QOU.Transcendental.MathlibExt.QGammaClassicalLimit.QBracketPos

/-!
# `QGammaClassicalLimit`, step 6 of 18: `qGammaReal_one`

One archimedean step per module; the overview is in `QGammaClassicalLimit.lean`.

Archimedean step: T1 qGammaReal_one
-/

set_option autoImplicit false

namespace MathlibExt.QGammaClassicalLimit

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower

variable {q : ℝ}

theorem qGammaReal_one (h0 : 0 < q) (h1 : q < 1) : qGammaReal q 1 = 1 := by
  simp [qGammaReal, (pochInf_pos h0 h1 h0.le h1).ne']

end MathlibExt.QGammaClassicalLimit
