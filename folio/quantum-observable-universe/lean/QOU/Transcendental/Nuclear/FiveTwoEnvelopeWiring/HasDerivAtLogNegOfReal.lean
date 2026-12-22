import QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring.HasDerivAtLogNegOfSlitPlane
import QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring
import QOU.Transcendental.Nuclear.FiveTwoBranchPinned
import QOU.Transcendental.Nuclear.FiveTwoBranchPinned.LogSumAEqLog
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv
import QOU.Core.FiveTwoEnvelopeWiring

/-!
# `FiveTwoEnvelopeWiring`, step 3 of 10: `hasDerivAt_log_neg_ofReal`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_log_neg_ofReal
-/


namespace QOU.QBeta.FiveTwoDeformedSaddle

open Complex QOU.MathlibExt


/-- **Route 2: `Y` real and positive — where route 1 is impossible.**

At `y = t > 0` the point `−t` is a *negative real*, so it lies on `log`'s cut and
`hslit` can never hold. Route 30 G2 already showed the consequence for
`∂V/∂y`; Route 31 G4 showed the sharper one — a statement carrying `hslit` is
**vacuous** at the positive real root, which on this arc is one of the three
roots at every single `φ`.

The derivative still exists along a *real* path, because `log(−t) = log t + iπ`
is smooth in `t`, and it has the same value `Y′/Y`, so the path theorem below
does not care which route supplied it. -/
theorem hasDerivAt_log_neg_ofReal {t : ℝ → ℝ} {t' : ℝ} {s : ℝ}
    (ht : HasDerivAt t t' s) (hpos : 0 < t s) :
    HasDerivAt (fun u => Complex.log (-((t u : ℝ) : ℂ))) (((t' : ℝ) : ℂ) / ((t s : ℝ) : ℂ)) s := by
  have hev : ∀ᶠ u in nhds s, 0 < t u :=
    ht.continuousAt.eventually (eventually_gt_nhds hpos)
  have hrw : (fun u => ((Real.log (t u) : ℝ) : ℂ) + (Real.pi : ℂ) * Complex.I)
      =ᶠ[nhds s] fun u => Complex.log (-((t u : ℝ) : ℂ)) :=
    hev.mono fun u hu => (log_neg_ofReal hu).symm
  have hlog : HasDerivAt (fun u => Real.log (t u)) (t' / t s) s := ht.log hpos.ne'
  have hc : HasDerivAt (fun u => ((Real.log (t u) : ℝ) : ℂ) + (Real.pi : ℂ) * Complex.I)
      (((t' / t s : ℝ) : ℂ)) s := by
    simpa using (Complex.ofRealCLM.hasFDerivAt.comp_hasDerivAt s hlog).add_const
      ((Real.pi : ℂ) * Complex.I)
  have hval : ((t' / t s : ℝ) : ℂ) = ((t' : ℝ) : ℂ) / ((t s : ℝ) : ℂ) := by push_cast; ring
  rw [hval] at hc
  exact hc.congr_of_eventuallyEq hrw.symm


end QOU.QBeta.FiveTwoDeformedSaddle
