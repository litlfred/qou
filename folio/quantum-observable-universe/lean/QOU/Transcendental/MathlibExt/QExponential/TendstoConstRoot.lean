/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.QExponential.RadiusOfNormEqOne

/-!
# The `q`-exponential, step 14 of 28: `tendsto_const_root`

Each module carries one archimedean step (issue #12834). The overview is in
`QOU/Transcendental/MathlibExt/QExponential.lean`; the formal identities are in
`MathlibExt/QExponentialFormal.lean`, over a commutative ring.

Archimedean step: T1 tendsto_const_root
-/

set_option autoImplicit false

open Filter Topology Finset

open scoped ENNReal NNReal

namespace MathlibExt.QExponential

variable {𝕜 : Type*} [RCLike 𝕜] {q : 𝕜}

theorem tendsto_const_root {c : ℝ} (hc : 0 < c) :
    Tendsto (fun n : ℕ => c ^ (1 / (n : ℝ))) atTop (𝓝 1) := by
  have h := (Real.continuousAt_const_rpow hc.ne' (b := 0)).tendsto.comp
    tendsto_one_div_atTop_nhds_zero_nat
  rwa [Real.rpow_zero] at h

end MathlibExt.QExponential
