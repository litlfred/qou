import QOU.Transcendental.Zeta.HasseConvergence
import QOU.Transcendental.Zeta.HasseRate
import QOU.Core.CutLimit
import QOU.Transcendental.Zeta.ContinuationBoundary.SummableEulerMajorant
import QOU.Transcendental.Zeta.ContinuationBoundary.Summable
import QOU.Transcendental.Zeta.ContinuationBoundary.Differentiable
import QOU.Transcendental.Zeta.ContinuationBoundary.Continuation

/-!
# `continuation_of_mathlib`

One link of `QOU.Transcendental.Zeta.ContinuationBoundary`:
Where analysis enters the continuation of `ζ`.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T1 continuation_of_mathlib
-/

namespace QOU.Transcendental.Zeta.ContinuationBoundary
open QOU.Transcendental.Zeta.HasseConvergence Filter Set

/-- **Every field filled.** (H1) by Sondow's bound (the fundamental theorem of calculus), (H1′)
by Euler's transform, (H2) by Weierstrass, (H3) by the identity principle, (H4) by Euler's
transform of the alternating Dirichlet series, (H5) by `differentiableAt_riemannZeta`. -/
noncomputable def standardInputs : ContinuationInputs where
  sondow := fun k _ _ hx hk => QOU.Transcendental.Zeta.SondowBound.norm_fwdDiff_cpow_le k hx hk
  euler := fun ha => QOU.Transcendental.Core.EulerTransform.hasSum_euler ha
  holo_tsum := fun _ _ _ hU hu hF hle => Complex.differentiableOn_tsum_of_summable_norm hu hF hU hle
  identity := fun _ _ _ _ hU hc hz hf hg hev =>
    (hf.analyticOnNhd hU).eqOn_of_preconnected_of_eventuallyEq (hg.analyticOnNhd hU) hc hz hev
  dirichlet := hasSum_hasse_zeta
  zeta_holo := fun hs => differentiableAt_riemannZeta hs

end QOU.Transcendental.Zeta.ContinuationBoundary

namespace QOU.Transcendental.Zeta.ContinuationBoundary
open QOU.Transcendental.Zeta.HasseConvergence Filter Set

/-- The continuation, with every analytic input discharged. -/
theorem continuation_of_mathlib {s : ℂ} (hs : s ≠ 1) :
    HasSum (fun n : ℕ => (1 / 2 : ℂ) ^ (n + 1) * delta n s)
      ((1 - 2 ^ (1 - s)) * riemannZeta s) :=
  standardInputs.continuation hs

/-! ## The Hasse value as a located cut

`hasse s` is defined as an infinite sum. It is not a new transcendental quantity: its real and
imaginary parts are the located cuts (`QOU.Core.CutLimit.ConvergesTo`) of the explicit
rational-coefficient partial sums, with the explicit modulus `N ↦ C/(N+1)` of
`HasseRate.norm_tsum_sub_partial_le` (no ε–N limit is taken). -/

end QOU.Transcendental.Zeta.ContinuationBoundary
