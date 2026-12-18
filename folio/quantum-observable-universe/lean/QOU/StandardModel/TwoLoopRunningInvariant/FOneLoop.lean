import QOU.Transcendental.StandardModel.TwoLoopRunningInvariant.HasDerivAtF

/-!
# `TwoLoopRunningInvariant`: `F_one_loop`

At `b₁ = 0` the logarithmic term of the two-loop coordinate `F` has coefficient `0`, so `F` is
the one-loop coordinate `u/b₀` whatever the value of the logarithm. The step uses no property
of `log`, so it sits outside the transcendental boundary; it imports the definition of `F` from
`QOU.Transcendental.StandardModel.TwoLoopRunningInvariant.HasDerivAtF`. The overview is in
`QOU/StandardModel/TwoLoopRunningInvariant.lean`.
-/

namespace QOU.StandardModel.TwoLoopRunningInvariant

/-- `F` is the one-loop coordinate when the two-loop coefficient vanishes. -/
theorem F_one_loop (b0 u : ℝ) : F b0 0 u = u / b0 := by
  simp [F]

end QOU.StandardModel.TwoLoopRunningInvariant
