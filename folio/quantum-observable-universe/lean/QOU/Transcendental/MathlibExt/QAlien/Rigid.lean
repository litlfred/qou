import QOU.Transcendental.MathlibExt.QAlien.Rigid.GrWeight

/-!
# There is no strictly triangular intertwiner of the rescaled graded modules

Archimedean step: T1 rigid
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

namespace QModule

variable {A B : QModule}

/-- A strictly triangular holomorphic solution of `T(q z) A₀(c) = B₀(c) T(z)` vanishes if `c` is
not resonant. This is the computation with Laurent series in the proof of Lemma 3.1. -/
theorem rigid {q c : ℂ} (hq : q ≠ 0) (hc : c ≠ 0) (hr : NonResonant q c A B)
    {T : ℂ → A.E →L[ℂ] B.E} (hT : DifferentiableOn ℂ T {0}ᶜ) (hup : ∀ z, Up A.σ B.σ 1 (T z))
    (he : ∀ z, z ≠ 0 → (T (q * z)).comp (A.gr c) = (B.gr c).comp (T z)) {z : ℂ} (hz : z ≠ 0) :
    T z = 0 := by
  have hTq : DifferentiableOn ℂ (fun z => T (q * z)) {0}ᶜ :=
    hT.comp (by fun_prop) fun z hz => mul_ne_zero hq hz
  have hzero : ∀ n, laurentCoeff T n = 0 := fun n => by
    have h1 : q ^ n • (laurentCoeff T n).comp (A.gr c) = (B.gr c).comp (laurentCoeff T n) := by
      have h2 := laurentCoeff_comp ((ContinuousLinearMap.compL ℂ A.E A.E B.E).flip (A.gr c)) hTq n
      have h3 := laurentCoeff_comp (ContinuousLinearMap.compL ℂ A.E B.E B.E (B.gr c)) hT n
      rw [laurentCoeff_scale hq hT, map_smul] at h2
      refine h2.symm.trans (Eq.trans ?_ h3)
      refine congrArg (fun x => (2 * Real.pi * Complex.I : ℂ)⁻¹ • x)
        (circleIntegral.integral_congr zero_le_one fun z hz => ?_)
      have hz0 : z ≠ 0 := by
        rintro rfl
        simp at hz
      exact congrArg (z ^ (-n - 1) • ·) (he z hz0)
    have h4 : Up A.σ B.σ 1 (laurentCoeff T n) := fun μ ν hν x => by
      have h5 := laurentCoeff_comp ((B.σ.P μ).comp (ContinuousLinearMap.apply ℂ B.E (A.σ.P ν x)))
        hT n
      refine h5.symm.trans ?_
      have h6 : (fun z => ((B.σ.P μ).comp (ContinuousLinearMap.apply ℂ B.E (A.σ.P ν x))) (T z)) =
          fun _ => 0 := funext fun z => hup z μ ν hν x
      rw [h6]
      simp [laurentCoeff, circleIntegral]
    by_contra hne
    obtain ⟨μ, ν, x, hx⟩ : ∃ μ ν x, B.σ.P μ (laurentCoeff T n (A.σ.P ν x)) ≠ 0 := by
      by_contra hcon
      push_neg at hcon
      exact hne (ext_blk A.σ B.σ fun μ ν x => (hcon μ ν x).trans (by simp))
    have hμν : μ < ν := by
      by_contra h
      exact hx (h4 μ ν (by linarith) x)
    obtain ⟨l, l', hl, hl', h7⟩ := exists_weights A.σ B.σ (gr_apply_P c) (gr_apply_P c)
      (zpow_ne_zero n hq) (fun x => (DFunLike.congr_fun h1 x).symm) hx
    obtain ⟨m, hm, rfl⟩ := gr_weight hc hl
    obtain ⟨m', hm', rfl⟩ := gr_weight hc hl'
    exact hr μ ν m m' hμν hm hm' n h7.symm
  refine (hasSum_laurent hT hz).unique ?_
  simp only [hzero, smul_zero]
  exact hasSum_zero

end QModule

end MathlibExt.QAlien
