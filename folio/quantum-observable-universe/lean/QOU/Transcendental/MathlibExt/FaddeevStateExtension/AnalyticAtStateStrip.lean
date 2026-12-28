import QOU.Transcendental.MathlibExt.FaddeevStateExtension.Defs
import QOU.Transcendental.MathlibExt.FaddeevStateExtension.DerivStateNumer

/-!
# `FaddeevStateExtension`, step 3 of 8: `analyticAt_stateStrip`

One archimedean step per module; the overview is in `FaddeevStateExtension.lean`.

Archimedean step: T2 analyticAt_stateStrip
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory

/-- `stateStrip` is analytic in `(ζ, b)`. -/
theorem analyticAt_stateStrip {h : ℝ} {b ζ : ℂ} (hb : 0 < b.re) (ha : Admissible h b ζ) :
    AnalyticAt ℂ (fun p : ℂ × ℂ => stateStrip h p.2 p.1) (ζ, b) := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hbi : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
  obtain ⟨h0, a1, a2, a3⟩ := ha
  have hR : AnalyticAt ℂ (fun p : ℂ × ℂ => regExtension p.1 p.2) (b, 0) :=
    regExtension_analyticAt hb (by simpa using hb) (by simpa using hbi)
  have r1 : AnalyticAt ℂ (fun p : ℂ × ℂ => regExtension p.2 0) (ζ, b) :=
    AnalyticAt.comp (g := fun p : ℂ × ℂ => regExtension p.1 p.2)
      (f := fun p : ℂ × ℂ => (p.2, (0 : ℂ))) hR (analyticAt_snd.prod analyticAt_const)
  have r2 : AnalyticAt ℂ (fun p : ℂ × ℂ =>
      fderiv ℂ (fun p : ℂ × ℂ => regExtension p.1 p.2) (p.2, 0) (0, 1)) (ζ, b) := by
    have : AnalyticAt ℂ (fun p : ℂ × ℂ =>
        fderiv ℂ (fun p : ℂ × ℂ => regExtension p.1 p.2) (p.2, 0)) (ζ, b) :=
      AnalyticAt.comp (g := fderiv ℂ (fun p : ℂ × ℂ => regExtension p.1 p.2))
        (f := fun p : ℂ × ℂ => (p.2, (0 : ℂ))) hR.fderiv (analyticAt_snd.prod analyticAt_const)
    exact ((ContinuousLinearMap.apply ℂ ℂ ((0, 1) : ℂ × ℂ)).analyticAt _).fun_comp this
  have r3 : AnalyticAt ℂ (fun p : ℂ × ℂ => p.2⁻¹) (ζ, b) := analyticAt_snd.inv hb0
  refine (analyticAt_lineState hb (goodLine_left hb h0 a1 a2) a3).add ?_
  refine analyticAt_const.mul ((((analyticAt_const (v := (2 : ℂ))).mul r1).mul r2).add
    ((r1.pow 2).mul ((analyticAt_const (v := (Real.pi * I : ℂ))).mul
      ((analyticAt_snd.add r3).add ((analyticAt_const (v := (2 : ℂ))).mul analyticAt_fst)))) |>.congr ?_)
  have cr : ContinuousAt (fun p : ℂ × ℂ => p.2.re) (ζ, b) := by fun_prop
  have ct : ContinuousAt (fun p : ℂ × ℂ => (p.2, (0 : ℂ))) (ζ, b) := by fun_prop
  have an : ∀ᶠ p : ℂ × ℂ in 𝓝 (ζ, b),
      AnalyticAt ℂ (fun p : ℂ × ℂ => regExtension p.1 p.2) (p.2, 0) :=
    ct.tendsto.eventually hR.eventually_analyticAt
  filter_upwards [cr.eventually (lt_mem_nhds hb), an] with p hp hp2
  rw [deriv_stateNumer hp]
  have d : deriv (regExtension p.2) 0 =
      fderiv ℂ (fun p : ℂ × ℂ => regExtension p.1 p.2) (p.2, 0) (0, 1) :=
    (HasFDerivAt.comp_hasDerivAt (f := fun w : ℂ => (p.2, w)) (0 : ℂ)
      hp2.differentiableAt.hasFDerivAt ((hasDerivAt_const _ _).prodMk (hasDerivAt_id _))).deriv
  simp only [Pi.add_apply, Pi.mul_apply, Pi.pow_apply, d]

end Complex.Faddeev
