import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal.TiltOmegaOneEqKernelValue

/-!
# `YoungDiagramKernelPincerReal`, step 5 of 33: `tilt_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `YoungDiagramKernelPincerReal.lean`.

Archimedean step: T1 tilt_zero
-/

namespace QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-! ### Discharging `mean_zero` on the certified range

`mean_zero` is the one member of `KernelPincerLegs` that is **not** conjectural — it is the exact
identity `k!·E_Planch[ω₃] = 0`. Its ℤ-form `secondMomentKernel k = 0` is `decide`-verified for
`k ≤ 20` (`YoungDiagramKernel.secondMomentKernel_eq_zero_of_le_twenty`). The three lemmas below
build the missing ℝ-side bridge, so that on the certified range the hypothesis is **discharged**
rather than assumed: a `[KernelPincerLegs k]` instance for `3 ≤ k ≤ 20` needs only the two
genuinely open legs `A2` and `A3`.

The general-`k` statement remains open *as Lean* (not as mathematics): the character-orthogonality
proof needs the Jucys–Murphy-eigenvalue ⇒ Plancherel-mean bridge — the identity coefficient of
`Σ_i X_i²` is `#{(i,j) : j < i} = C(k,2)` — which is Sₙ representation-theory infrastructure the
corpus does not yet carry. Recording it as a certified floor keeps a provable premise from sitting
silently beside two open ones (the `conditional-proved ≠ premise-established` discipline). -/

/-- At `θ = 0` the tilt is the plain squared dimension: `tilt 0 f = f²` (no positivity needed —
the exponent `0 · log f` vanishes even at `f = 0`). -/
theorem tilt_zero (f : ℕ) : tilt 0 f = (f : ℝ) ^ 2 := by
  unfold tilt
  rw [zero_mul, Real.exp_zero, mul_one]

end QOU.BraidsAndKnots.YoungDiagramKernelPincer
