import QOU.Transcendental.Core.PolylogBernoulliCoeff
import QOU.Transcendental.MathlibExt.Polylog.Basic
import QOU.Transcendental.MathlibExt.Polylog.Basic.RealPolylogLeZeta
import QOU.Transcendental.MassTheory.BlochDefectJetAssembly
import QOU.Transcendental.MassTheory.BlochDefectCalculus
import QOU.Transcendental.MassTheory.BlochDefectExactJet
import QOU.Transcendental.MassTheory.BernoulliInvExpSeries
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import QOU.Transcendental.Core.GeometricSeriesLocatedCut
import QOU.Transcendental.Core.GeometricSeriesLocatedCut.ConvergesToTsumOfAbsLeGeometric
import Mathlib.NumberTheory.Harmonic.Defs
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues

/-!
# The exact expansion of `Li_s(e^{−x})` near `x = 0`, every weight `s ≥ 1`

For every integer `s ≥ 1` and every `0 < x < 2π` (Wood, *The computation of polylogarithms*,
eq. (9.3); Lewin):

    Li_s(e^{−x}) = (−x)^{s−1}/(s−1)! · (H_{s−1} − log x)
                 + Σ_{k=0}^{s−2} ζ(s−k) (−x)^k / k!
                 + Σ_{m ≥ 0} ζ(−m) (−x)^{m+s} / (m+s)!,

where `H_n` is the harmonic number, `ζ(j)` for `j ≥ 2` is the real value `Σ_{n≥1} n^{−j}`, and
`ζ(−m) = (−1)^m B_{m+1}/(m+1)` with Mathlib's `bernoulli` (`B₁ = −1/2`); the odd Bernoulli
numbers beyond `B₁` vanish, so all but the `m = 0` and odd-`m` coefficients of the tail are zero.
The value `ζ(1)` never appears (the `k = s − 1` slot is the logarithmic term).

The statement is an exact `HasSum` of the infinite tail (`hasSum_realPolylog_exp_neg`), not an
estimate.

## Route

* The tail `T_s(x) = Σ_m ζ(−m)(−x)^{m+s}/(m+s)!` converges on `|x| < 2π`
  (`abs_tailTerm_le`, Euler's bound on `B_{2k}`), with `T_{s+1}' = −T_s` termwise
  (`hasDerivAt_tail`), and `T_0(x) = 1/(eˣ − 1) − 1/x` on `(0, 2π)` (`hasSum_tailTerm_zero`,
  from `BernoulliInvExpSeries.hasSum_bernoulli_inv_exp_sub_one`).
* The tail is a located cut on `|x| < 2π`, by the geometric rate `|x|/2π` of the same bound
  (`tail_convergesTo`; coev routing, route (a), owner ruling 2026-11-30).
* The full jet `J_s = logPart + zetaPart + tail` satisfies `J_{s+1}' = −J_s` for `s ≥ 1`
  (`hasDerivAt_jet_succ_succ`) and `J_1' = −1/(eˣ − 1)` (`hasDerivAt_jet_one`).
* `d/dx Li_{s+1}(e^{−x}) = −Li_s(e^{−x})` (`hasDerivAt_polylog_exp_neg`), and
  `Li₀(e^{−x}) = 1/(eˣ − 1)`.
* Boundary values at `0⁺`: `Li_1(e^{−x}) − J_1(x) → 0` (from
  `BlochDefectCalculus.tendsto_F2_sub_log`), and for `s ≥ 2` both `Li_s(e^{−x})` and `J_s(x)`
  tend to `ζ(s)`.
* Induction on `s` with `BlochDefectJetAssembly.eq_zero_of_deriv_zero`.

No real constant enters except `π`, `exp`, `log`, `ζ` and Bernoulli numbers; no measured value.

Archimedean step: T2 zetaNeg_eq_riemannZeta

The other archimedean statements of this file are one per module in the `BernoulliJet/` chain; import `QOU.Transcendental.MathlibExt.Polylog.BernoulliJet.HasSumRealPolylogExpNegBernoulli` for all of them.
-/

set_option autoImplicit false
namespace Polylog
namespace BernoulliJet
open Real Filter Topology Set

/-! ## The coefficients -/


/-- **`zetaNeg m` is `ζ(−m)`.** The rational `(−1)^m B_{m+1}/(m+1)` is the value of the
Riemann zeta function at the non-positive integer `−m`. -/
theorem zetaNeg_eq_riemannZeta (m : ℕ) : ((zetaNeg m : ℚ) : ℂ) = riemannZeta (-(m : ℂ)) := by
  rw [riemannZeta_neg_nat_eq_bernoulli, zetaNeg]; push_cast; ring

/-- The real number `ζ(j)` for a natural `j` (the real part of `riemannZeta j`). -/
noncomputable def zetaR (j : ℕ) : ℝ := (riemannZeta (j : ℂ)).re

/-! ## The four pieces of the jet -/


/-- The Bernoulli tail `T_s(x) = Σ_{m ≥ 0} ζ(−m) (−x)^{m+s}/(m+s)!`. -/
noncomputable def tail (s : ℕ) (x : ℝ) : ℝ := ∑' m : ℕ, tailTerm s x m

/-- The logarithmic term `(−x)^{s−1}/(s−1)! · (H_{s−1} − log x)`. -/
noncomputable def logPart (s : ℕ) (x : ℝ) : ℝ :=
  (-x) ^ (s - 1) / ((s - 1).factorial : ℝ) * ((harmonic (s - 1) : ℝ) - Real.log x)

/-- The finite zeta part `Σ_{k=0}^{s−2} ζ(s−k) (−x)^k/k!`. -/
noncomputable def zetaPart (s : ℕ) (x : ℝ) : ℝ :=
  ∑ k ∈ Finset.range (s - 1), zetaR (s - k) * (-x) ^ k / (k.factorial : ℝ)

/-- The full jet `J_s = logPart + zetaPart + tail`. -/
noncomputable def jet (s : ℕ) (x : ℝ) : ℝ := logPart s x + zetaPart s x + tail s x

end BernoulliJet
end Polylog
