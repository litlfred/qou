import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal.CovLnFNonposIffNuLog

/-!
# `YoungDiagramKernelPincerReal`, step 30 of 33: `fracMoment_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `YoungDiagramKernelPincerReal.lean`.

Archimedean step: T1 fracMoment_zero
-/

namespace QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-! ## The fractional-moment family and the FMP ⇒ [A2] bridge

The fractional-moment family `M_α = Σ_v v^α·ν_v` interpolates the proved even anchors
(`α = 2, 4, 6`: even hook-power moment positivity) and has [A2] as its `α → 0⁺` boundary: since
`M(0) = Σν_v = 0` (proved, `sum_nuV_eq_zero`) and `M′(0) = Σ ln(v)·ν_v` (proved below), positivity
of `M` on any right neighborhood of `0` forces the log moment — i.e. leg [A2] — to be
nonnegative. **FMP** (`M_α ≥ 0` for all `α > 0`) is the new instance-less target *above*
`KernelPincerLegs.leg_A2`; exact-`Fraction` verified `n ≤ 30`, `α ∈ [0.02, 6]`, with the minimum
always at the [A2] boundary
(`wlambda-covariance-epic-A2-fractional-moment-family.witness.json`). -/

/-- **The fractional-moment family** `M_α = Σ_v v^α·ν_v`, in `exp(α·ln v)` form (the `v = 0` term
is the constant `exp(α·ln 0) = exp(0) = 1` under Lean's `Real.log 0 = 0`, and is annihilated by
`nuV_zero`, so the convention is harmless). -/
noncomputable def fracMoment (k : ℕ) (α : ℝ) : ℝ :=
  ∑ v ∈ Finset.range (2 * k + 1), Real.exp (α * Real.log v) * nuV k v

/-- `M(0) = Σ_v ν_v = 0` — the zeroth-moment constraint. -/
theorem fracMoment_zero (k : ℕ) : fracMoment k 0 = 0 := by
  unfold fracMoment
  simp only [zero_mul, Real.exp_zero, one_mul]
  exact sum_nuV_eq_zero k

end QOU.BraidsAndKnots.YoungDiagramKernelPincer
