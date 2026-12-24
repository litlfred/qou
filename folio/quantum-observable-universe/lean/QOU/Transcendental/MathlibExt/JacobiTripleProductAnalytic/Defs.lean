import MathlibExt.JacobiTripleProduct
import QOU.Transcendental.MathlibExt.QEulerSeries
import QOU.Transcendental.MathlibExt.QPochhammerTheta

/-!
# `JacobiTripleProductAnalytic`: definitions

The overview is in `JacobiTripleProductAnalytic.lean`.
-/

set_option autoImplicit false

namespace MathlibExt.JacobiTripleProductAnalytic

open Filter Topology Finset MathlibExt.QEulerSeries MathlibExt.JacobiTripleProduct
open MathlibExt.QPochhammerTheta (qPochInf jacobiTheta jacobiThetaTerm jacobiThetaTerm_summable tri)
open QOU.Core.QGammaTower (cPoch)

variable {q : ℂ}

/-- The central `q`-binomial `[2N, N+k]`, zero outside `|k| ≤ N`. -/
noncomputable def central (q : ℂ) (N : ℕ) (k : ℤ) : ℂ :=
  if k.natAbs ≤ N then qBinom q (2 * N) (k + N).toNat else 0

end MathlibExt.JacobiTripleProductAnalytic
