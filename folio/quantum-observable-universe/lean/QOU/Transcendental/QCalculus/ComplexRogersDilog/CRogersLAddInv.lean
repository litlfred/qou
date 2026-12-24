import QOU.Transcendental.QCalculus.ComplexRogersDilog.ClogPentagonExpansions

/-!
# `ComplexRogersDilog`, step 9 of 18: `cRogersL_add_inv`

Split from `QOU.Transcendental.QCalculus.ComplexRogersDilog` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexRogersDilog.lean`.

Archimedean step: T1 cRogersL_add_inv
-/

namespace QOU.MathlibExt
open Complex

/-! ## Rogers inversion

The `Li₂` inversion `Li₂(z) + Li₂(1/z) + ½log(−z)² = −π²/6` is already proved in
`ComplexDilogarithmInversion`. Adding the two Rogers half-`log·log` terms, the
`log z · log(1−z)` pieces cancel against each other through
`log(1−1/z) + log(−z) = log(1−z)`, and what is left is quadratic in `log(−z)` but
**not** in `log z` alone.

That is why an inversion pair evaluates to `π²` plus `π` times an *angle* rather
than to a `log²` — the shape Route 58's link G3 needs. -/

/-- **Rogers inversion on `ℂ ∖ [0,∞)`.**

    L(z) + L(1/z) = −π²/6 − ½·log(−z)² + ½·log z·log(−z)

`z ∈ invDomain` is what both `cLiTwoExt` terms and `log(−z)` need; `arg z ≠ π`
is what `log(1/z) = −log z` needs, and it excludes exactly the negative reals,
where `invDomain` alone would not suffice. -/
theorem cRogersL_add_inv {z : ℂ} (hz : z ∈ invDomain) (harg : z.arg ≠ Real.pi) :
    cRogersL z + cRogersL z⁻¹
      = -((Real.pi ^ 2 / 6 : ℝ) : ℂ) - Complex.log (-z) ^ 2 / 2
        + Complex.log z * Complex.log (-z) / 2 := by
  have hcomb := invCombo_eq hz
  have hlog := log_one_sub_inv_add_log_neg hz
  have hinv : Complex.log z⁻¹ = -Complex.log z := Complex.log_inv z harg
  unfold invCombo at hcomb
  unfold cRogersL
  rw [hinv]
  linear_combination hcomb - (Complex.log z / 2) * hlog

end QOU.MathlibExt
