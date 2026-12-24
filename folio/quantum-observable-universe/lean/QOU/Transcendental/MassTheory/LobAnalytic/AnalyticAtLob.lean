import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf.KummerUnitCircle
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# `LobAnalytic`, step 1 of 2: `analyticAt_Lob`

Split from `QOU.Transcendental.MassTheory.LobAnalytic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LobAnalytic.lean`.

Archimedean step: T3 analyticAt_Lob
-/

namespace QOU.Archimedean
open _root_.DilogReflection _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller
open _root_.BlochWignerLobachevsky

open Real Set
open QOU.MathlibExt (cLiTwoExt notCut)

/-- **`Λ` is real-analytic at every interior dihedral angle `t ∈ (0, π)`.**
On `(0, π)`, `Λ t = Im cLiTwoExt(e^{2it}) / 2`, and the right-hand side is
analytic as a composition (entire `exp` ∘ real-analytic linear map, then the
ℂ-analytic `cLiTwoExt` on the open `notCut`, then the ℝ-linear `Im`). -/
theorem analyticAt_Lob {t : ℝ} (h0 : 0 < t) (hπ : t < π) : AnalyticAt ℝ Lob t := by
  -- s ↦ (↑(2·s)) * I  is real-analytic
  have hlin : AnalyticAt ℝ (fun s : ℝ => ((2 * s : ℝ) : ℂ) * Complex.I) t := by
    have hcast : (fun s : ℝ => ((2 * s : ℝ) : ℂ) * Complex.I)
        = fun s : ℝ => (2 : ℂ) * (s : ℂ) * Complex.I := by
      funext s; push_cast; ring
    rw [hcast]
    exact (analyticAt_const.mul (Complex.ofRealCLM.analyticAt t)).mul analyticAt_const
  -- s ↦ exp((↑(2s)) * I).  The `∘`-shaped statement pins the composition
  -- decomposition, which higher-order unification otherwise gets wrong.
  have hexpC : AnalyticAt ℝ
      (Complex.exp ∘ fun s : ℝ => ((2 * s : ℝ) : ℂ) * Complex.I) t :=
    AnalyticAt.comp (g := Complex.exp)
      (f := fun s : ℝ => ((2 * s : ℝ) : ℂ) * Complex.I) (x := t)
      analyticAt_cexp.restrictScalars hlin
  have hexp : AnalyticAt ℝ
      (fun s : ℝ => Complex.exp (((2 * s : ℝ) : ℂ) * Complex.I)) t := hexpC
  -- the point lies in the open cut-complement
  have hmem : Complex.exp (((2 * t : ℝ) : ℂ) * Complex.I) ∈ notCut :=
    QOU.Knot.Kummer.exp_mem_notCut (by linarith) (by linarith [Real.pi_pos])
  -- s ↦ cLiTwoExt (exp((↑(2s)) * I))  is real-analytic
  have hcliC : AnalyticAt ℝ
      (cLiTwoExt ∘ fun s : ℝ => Complex.exp (((2 * s : ℝ) : ℂ) * Complex.I)) t :=
    AnalyticAt.comp (g := cLiTwoExt)
      (f := fun s : ℝ => Complex.exp (((2 * s : ℝ) : ℂ) * Complex.I)) (x := t)
      (QOU.MathlibExt.analyticOnNhd_cLiTwoExt _ hmem).restrictScalars hexp
  have hcli : AnalyticAt ℝ
      (fun s : ℝ => cLiTwoExt (Complex.exp (((2 * s : ℝ) : ℂ) * Complex.I))) t := hcliC
  -- take the imaginary part (ℝ-linear)
  have himC : AnalyticAt ℝ
      (⇑Complex.imCLM ∘ fun s : ℝ =>
        cLiTwoExt (Complex.exp (((2 * s : ℝ) : ℂ) * Complex.I))) t :=
    AnalyticAt.comp (g := ⇑Complex.imCLM)
      (f := fun s : ℝ => cLiTwoExt (Complex.exp (((2 * s : ℝ) : ℂ) * Complex.I))) (x := t)
      (Complex.imCLM.analyticAt _) hcli
  have him : AnalyticAt ℝ
      (fun s : ℝ => (cLiTwoExt (Complex.exp (((2 * s : ℝ) : ℂ) * Complex.I))).im) t := by
    simpa [Function.comp, Complex.imCLM_apply] using himC
  -- divide by two
  have hhalf : AnalyticAt ℝ
      (fun s : ℝ => (cLiTwoExt (Complex.exp (((2 * s : ℝ) : ℂ) * Complex.I))).im
        * (2 : ℝ)⁻¹) t := him.mul analyticAt_const
  -- Λ agrees with this on the open interval, so Λ is analytic at t
  refine hhalf.congr ?_
  filter_upwards [isOpen_Ioo.mem_nhds (show t ∈ Ioo (0 : ℝ) π from ⟨h0, hπ⟩)] with s hs
  have hk := QOU.Knot.Kummer.im_cLiTwoExt_exp (θ := 2 * s)
    (by linarith [hs.1]) (by linarith [hs.2, Real.pi_pos])
  show (cLiTwoExt (Complex.exp (((2 * s : ℝ) : ℂ) * Complex.I))).im * (2 : ℝ)⁻¹ = Lob s
  rw [show Lob s = Cl_2 (2 * s) / 2 from rfl, div_eq_mul_inv, hk]

end QOU.Archimedean
