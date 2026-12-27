import QOU.Transcendental.MathlibExt.QAlien.Theta.ExistsIsTheta

/-!
# The theta function as a function of the variable and the direction: `analyticAt`

A step of `Theta`.

Archimedean step: T1 analyticAt
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Filter Topology MathlibExt.QDiffSummation

namespace IsTheta

variable {q : ℂ} {Θ : ℂ → ℂ} (h : IsTheta q Θ)

include h

theorem analyticAt {z : ℂ} (hz : z ≠ 0) : AnalyticAt ℂ Θ z :=
  h.holo.analyticAt (isOpen_compl_singleton.mem_nhds hz)

end IsTheta

end MathlibExt.QAlien
