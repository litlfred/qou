import QOU.Core.TwistFillingQr
import QOU.Core.ImaginaryUnitZpow
import QOU.Core.TwistFillingNZAlgebra
import QOU.Core.FillingContraction
import QOU.Transcendental.BraidKnotOctonion.KummerRadial
import QOU.Transcendental.BraidKnotOctonion.KummerRadial.Kummer
import QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume
import QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume.CurveVolumeEqTwistVolume
import QOU.Transcendental.BraidKnotOctonion.TwistFillingHornPrune
import QOU.Transcendental.BraidKnotOctonion.TwistFillingHornPrune.CrossingBoundOfVolLe
import QOU.Transcendental.MassTheory.Cl2PentagonFromBlochWigner
import Mathlib.Topology.MetricSpace.Contracting
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# `TwistFillingNZ`, step 1 of 17: `hasDerivAt_D_comp`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TwistFillingNZ.lean`.

Archimedean step: T3 hasDerivAt_D_comp
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

/-! ## The chain rule for `D` along a curve in the upper half plane -/

/-- `d/dt D(γ t) = log|γ| · Im(γ′/(γ − 1)) − log|1 − γ| · Im(γ′/γ)` for `Im γ > 0`. -/
theorem hasDerivAt_D_comp {γ : ℝ → ℂ} {γ' : ℂ} {t : ℝ} (hγ : HasDerivAt γ γ' t)
    (him : 0 < (γ t).im) :
    HasDerivAt (fun s => BlochWigner_lob (γ s))
      (Real.log ‖γ t‖ * (γ' / (γ t - 1)).im - Real.log ‖1 - γ t‖ * (γ' / γ t).im) t := by
  have hz0 : γ t ≠ 0 := by intro h; rw [h] at him; simp at him
  have hcont : ContinuousAt (fun s => (γ s).im) t :=
    (Complex.continuous_im.continuousAt).comp hγ.continuousAt
  have hev : ∀ᶠ s in nhds t, 0 < (γ s).im := hcont.eventually (lt_mem_nhds him)
  -- Kummer form, valid near t
  have hK : (fun s => BlochWigner_lob (γ s)) =ᶠ[nhds t]
      fun s => (QOU.MathlibExt.cLiTwoExt (γ s)).im
        + (Complex.log (γ s)).re * (Complex.log (1 - γ s)).im := by
    filter_upwards [hev] with s hs
    rw [QOU.Knot.KummerRadial.kummer hs, Complex.log_re, Complex.log_im]
  refine HasDerivAt.congr_of_eventuallyEq ?_ hK
  have hnot : γ t ∈ QOU.MathlibExt.notCut :=
    QOU.MathlibExt.mem_notCut_iff.mpr (Or.inl (ne_of_gt him))
  have hL := (QOU.MathlibExt.hasDerivAt_cLiTwoExt' hnot hz0).comp t hγ
  have hLim : HasDerivAt (fun s => (QOU.MathlibExt.cLiTwoExt (γ s)).im)
      ((-(Complex.log (1 - γ t) / γ t)) * γ').im t := by
    simpa [Function.comp_def, Complex.imCLM_apply] using Complex.imCLM.hasFDerivAt.comp_hasDerivAt t hL
  have hlog := hγ.clog_real (mem_slitPlane_of_im_pos him)
  have hlogre : HasDerivAt (fun s => (Complex.log (γ s)).re) (γ' / γ t).re t := by
    simpa [Function.comp_def, Pi.sub_def] using Complex.reCLM.hasFDerivAt.comp_hasDerivAt t hlog
  have h1 : HasDerivAt (fun s => 1 - γ s) (-γ') t := by
    simpa [Function.comp_def, Pi.sub_def] using (hasDerivAt_const t (1 : ℂ)).sub hγ
  have hlog1 := h1.clog_real (one_sub_mem_slitPlane him)
  have hlog1im : HasDerivAt (fun s => (Complex.log (1 - γ s)).im) (-γ' / (1 - γ t)).im t := by
    simpa [Function.comp_def, Pi.sub_def] using Complex.imCLM.hasFDerivAt.comp_hasDerivAt t hlog1
  convert hLim.add (hlogre.mul hlog1im) using 1
  have h1z : (1 : ℂ) - γ t ≠ 0 := by
    intro h; have := congrArg Complex.im h; simp at this; linarith
  have hz1 : γ t - 1 ≠ 0 := by intro h; apply h1z; linear_combination -h
  -- algebra: split log(1-γ) = α + iβ
  set A := Complex.log (1 - γ t) with hA
  have hAre : A.re = Real.log ‖1 - γ t‖ := Complex.log_re _
  have hlz : (Complex.log (γ t)).re = Real.log ‖γ t‖ := Complex.log_re _
  rw [hlz, ← hAre]
  have e1 : -γ' / (1 - γ t) = γ' / (γ t - 1) := by
    field_simp; ring
  rw [e1]
  have e2 : (-(A / γ t)) * γ' = -(A * (γ' / γ t)) := by ring
  rw [e2]
  simp only [Complex.neg_im, Complex.mul_im]
  ring

end QOU.Transcendental.TwistFillingNZ
