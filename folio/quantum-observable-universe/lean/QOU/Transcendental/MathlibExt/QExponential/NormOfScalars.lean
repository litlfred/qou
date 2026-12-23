/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.QExponential.BoundedOfRecursion

/-!
# The `q`-exponential, step 8 of 29: `norm_ofScalars`

Each module carries one archimedean step (issue #12834). The overview is in
`QOU/Transcendental/MathlibExt/QExponential.lean`; the formal identities are in
`MathlibExt/QExponentialFormal.lean`, over a commutative ring.

Archimedean step: T1 norm_ofScalars
-/

set_option autoImplicit false

open Filter Topology Finset

open scoped ENNReal NNReal

namespace MathlibExt.QExponential

variable {𝕜 : Type*} [RCLike 𝕜] {q : 𝕜}

theorem norm_ofScalars (c : ℕ → 𝕜) (n : ℕ) : ‖FormalMultilinearSeries.ofScalars 𝕜 c n‖ = ‖c n‖ :=
  FormalMultilinearSeries.ofScalars_norm 𝕜 c n

end MathlibExt.QExponential
