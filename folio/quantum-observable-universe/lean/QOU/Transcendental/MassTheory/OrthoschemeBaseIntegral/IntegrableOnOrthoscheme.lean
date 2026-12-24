import QOU.Transcendental.MassTheory.OrthoschemeBaseIntegral.IntervalIntegrableLogSinSub

/-!
# `OrthoschemeBaseIntegral`, step 11 of 12: `integrableOn_orthoscheme`

Split from `QOU.Transcendental.MassTheory.OrthoschemeBaseIntegral` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeBaseIntegral.lean`.

Archimedean step: T3 integrableOn_orthoscheme
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real MeasureTheory intervalIntegral Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- **The orthoscheme integrand is integrable on the open interval `(0, ψ)`.**

Stated for `Ioo` rather than `Icc`/`Ioc` on purpose: the three-log decomposition
holds pointwise only where `φ < ψ` strictly, and `φ = ψ` is where the integrand
blows up.  This is what makes the improper integral in `integral_orthoscheme` a
real number rather than Lean's junk value. -/
theorem integrableOn_orthoscheme {ψ : ℝ} (hψ0 : 0 < ψ) (hψ : ψ < π / 2) :
    IntegrableOn
      (fun φ => (-(1/4 : ℝ)) * Real.log ((Real.cos φ ^ 2 - Real.cos ψ ^ 2) / Real.cos φ ^ 2))
      (Set.Ioo 0 ψ) volume := by
  have hthree : IntegrableOn (fun φ => (-(1/4 : ℝ)) *
      (Real.log (Real.sin (ψ + φ)) + Real.log (Real.sin (ψ - φ))
        - 2 * Real.log (Real.cos φ))) (Set.Ioo 0 ψ) volume := by
    have h : IntervalIntegrable (fun φ => (-(1/4 : ℝ)) *
        (Real.log (Real.sin (ψ + φ)) + Real.log (Real.sin (ψ - φ))
          - 2 * Real.log (Real.cos φ))) volume 0 ψ :=
      (((intervalIntegrable_log_sin_add.add intervalIntegrable_log_sin_sub).sub
        (intervalIntegrable_log_cos.const_mul 2)).const_mul _)
    exact ((intervalIntegrable_iff_integrableOn_Ioc_of_le hψ0.le).mp h).mono_set
      Set.Ioo_subset_Ioc_self
  refine hthree.congr_fun (fun φ hφ => ?_) measurableSet_Ioo
  rw [log_orthoscheme_eq hψ hφ.1.le hφ.2]

end QOU.Archimedean.HyperbolicVolume
