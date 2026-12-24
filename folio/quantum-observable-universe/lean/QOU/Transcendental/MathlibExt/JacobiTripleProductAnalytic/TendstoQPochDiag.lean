import QOU.Transcendental.MathlibExt.JacobiTripleProductAnalytic.Defs

/-!
# `JacobiTripleProductAnalytic`, step 1 of 6: `tendsto_qPochDiag`

One archimedean step per module; the overview is in `JacobiTripleProductAnalytic.lean`.

Archimedean step: T2 tendsto_qPochDiag
-/

set_option autoImplicit false

namespace MathlibExt.JacobiTripleProductAnalytic

open Filter Topology Finset MathlibExt.QEulerSeries MathlibExt.JacobiTripleProduct
open MathlibExt.QPochhammerTheta (qPochInf jacobiTheta jacobiThetaTerm jacobiThetaTerm_summable tri)
open QOU.Core.QGammaTower (cPoch)

variable {q : ℂ}

theorem tendsto_qPochDiag (hq : ‖q‖ < 1) :
    Tendsto (qPochDiag q) atTop (𝓝 (pochInf q q)) := by
  have h : ∀ n, qPochDiag q n = cPoch q q n := fun n => prod_congr rfl fun i _ => by ring
  simpa only [← h] using tendsto_cPoch hq q

end MathlibExt.JacobiTripleProductAnalytic
