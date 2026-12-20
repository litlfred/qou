import MathlibExt.Core
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# `RpowSqrtHelpers`, step 1 of 6: `Real.rpow_half_eq_sqrt`

Split from `QOU.Transcendental.RpowSqrtHelpers` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 Real.rpow_half_eq_sqrt
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

/-! ## §4  `Real.rpow` numerical helpers

The `Real.rpow` function is central to several QOU bounds (skein
mass relation, pair-skein decomposition, q-Planck constant), but
`norm_num` does not yet evaluate it on non-integer exponents. The
lemmas below convert the most common QOU pattern
`q^(1/2 : ℝ) + q^(-(1/2) : ℝ)` to `Real.sqrt q + 1 / Real.sqrt q`,
where Mathlib's existing `Real.sqrt`-based numerics apply. -/

/-- `x^(1/2 : ℝ) = Real.sqrt x` (for any real `x`; both sides
    are zero on the negative reals via the rpow / sqrt
    conventions).  Symmetric form of Mathlib's
    `Real.sqrt_eq_rpow`.

    Upstream status: this is the `.symm` of Mathlib's `Real.sqrt_eq_rpow`
    (present in the pinned v4.24).  A named `Real.rpow_one_div_two` is
    **not** in the pinned Mathlib (probed 2026-06-26 — `unknown constant`),
    so this local convenience wrapper stays until/unless one lands upstream. -/
theorem Real.rpow_half_eq_sqrt (x : ℝ) :
    x ^ (1/2 : ℝ) = Real.sqrt x :=
  (Real.sqrt_eq_rpow x).symm
end QOU.MathlibExt
