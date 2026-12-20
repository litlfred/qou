import Mathlib.Analysis.Meromorphic.Order
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Algebra.Ring.Periodic

/-!
# EllipticAnnulusDescent — step 1 of Liouville's third theorem

Bean `qou-z4jb` (owner ruling 2026-11-20 on #8526, option 3). The planned proof of
`EllipticDivisorDegree.elliptic_divisor_degree_zero` pulls an elliptic
function back along `w = exp (2πi z / ω₁)`, which turns the `ω₁`-periodicity into
single-valuedness on `ℂ*` and the `ω₂`-periodicity into invariance under the
dilation `w ↦ p w`, `p = exp (2πi ω₂/ω₁)`. The divisor sum over a fundamental cell
then becomes the zero-minus-pole count on the annulus `R < |w| < |p| R`, which the
annulus argument principle equates to a difference of two circle integrals of
`logDeriv`, and the dilation invariance makes that difference `0`.

This file is the **descent** half, all sorry-free:

* `meromorphicOrderAt_comp_of_deriv_ne_zero` — the meromorphic order is invariant
  under a local biholomorphism (`φ` analytic, `φ' x ≠ 0`). Mathlib v4.24.0 has
  `MeromorphicAt.comp_analyticAt` but no order statement; the corpus had only the
  translation case.
* `exists_local_log` — an analytic local logarithm at every `w₀ ≠ 0`.
* `annulusPullback`, with `annulusPullback_eventuallyEq` (branch independence for
  `ω₁`-periodic `f`), `annulusPullback_meromorphicAt_order` (meromorphy on `ℂ*` and
  `ord_{w₀} g = ord_{(ω₁/2πi) log w₀} f`), and `annulusPullback_mul`
  (`g (p w) = g w`).

Still to do (tracked on `qou-z4jb`): the annulus argument principle with `ℤ`
orders for a meromorphic function on a neighbourhood of a closed annulus; the
winding identity from `annulusPullback_mul` via `circleIntegral_scale`; and the
transfer of the divisor sum between the annulus and the fundamental parallelogram.

Archimedean step: T3 `exists_sub_eq_mul_of_deriv_ne_zero`. The remaining 8 statement(s) of this file are one per module in the `EllipticAnnulusDescent/` chain; import `QOU.Transcendental.MathlibExt.EllipticAnnulusDescent.AnnulusPullbackMul` for all of them.
-/

open Filter Topology

namespace EllipticAnnulusDescent

/-- An analytic map `φ` with `φ' x ≠ 0` factors as `φ z - φ x = (z - x) * h z`
with `h` analytic at `x` and `h x = φ' x ≠ 0` (namely `h = dslope φ x`). -/
theorem exists_sub_eq_mul_of_deriv_ne_zero {φ : ℂ → ℂ} {x : ℂ}
    (hφ : AnalyticAt ℂ φ x) (hd : deriv φ x ≠ 0) :
    ∃ h : ℂ → ℂ, AnalyticAt ℂ h x ∧ h x ≠ 0 ∧ ∀ z, φ z - φ x = (z - x) * h z := by
  obtain ⟨p, hp⟩ := hφ
  refine ⟨dslope φ x, hp.has_fpower_series_dslope_fslope.analyticAt, ?_, ?_⟩
  · rwa [dslope_same]
  · intro z; rw [← smul_eq_mul, sub_smul_dslope]

open Complex Real

/-- The annulus pull-back of `f` along `w = exp (2πi z / ω₁)`:
`annulusPullback f ω₁ w = f ((ω₁ / (2πi)) · log w)`. For `ω₁`-periodic `f`
this does not depend on the branch of `log` (`annulusPullback_eventuallyEq`). -/
noncomputable def annulusPullback (f : ℂ → ℂ) (ω₁ : ℂ) (w : ℂ) : ℂ :=
  f (ω₁ / (2 * π * I) * log w)

end EllipticAnnulusDescent
