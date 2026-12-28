import QOU.Transcendental.QCalculus.FigureEightResurgence.SectorDefs
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic

/-!
# The square root

One step of the chain in `FigureEightResurgence.lean`.

Properties of the principal branch that are used for the change of variable `τ = b²`.

Archimedean step: T3 csq_spec
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The principal square root on the closed right half plane.** -/
theorem csq_spec {τ : ℂ} (h0 : τ ≠ 0) (hr : 0 ≤ τ.re) : τ ∈ slitPlane ∧ csq τ ^ 2 = τ ∧ 0 < (csq τ).re ∧
    (0 ≤ τ.im → 0 ≤ (csq τ).im) ∧ (0 < τ.im → 0 < (csq τ).im) ∧ AnalyticAt ℂ csq τ ∧
    (‖τ‖ ≤ 1 → ‖csq τ‖ ≤ 1) ∧ csq ((starRingEnd ℂ) τ) = (starRingEnd ℂ) (csq τ) ∧
    ∀ x : ℂ, 0 < x.re → x ^ 2 = τ → csq τ = x := by
  have sl : τ ∈ slitPlane := by
    rcases hr.eq_or_lt with e | e
    · exact Or.inr fun h => h0 (Complex.ext e.symm h)
    · exact Or.inl e
  have uu : ∀ z : ℂ, csq z ^ 2 = z := fun z => by rw [csq, one_div]; exact cpow_nat_inv_pow z two_ne_zero
  have pr : ∀ z : ℂ, z ∈ slitPlane → 0 < (csq z).re := by
    intro z hz
    have z0 : z ≠ 0 := slitPlane_ne_zero hz
    rw [csq, cpow_def_of_ne_zero z0, exp_re]
    refine mul_pos (Real.exp_pos _) (Real.cos_pos_of_mem_Ioo ?_)
    have e : (log z * (1 / 2)).im = arg z / 2 := by
      rw [show (1 / 2 : ℂ) = ((1 / 2 : ℝ) : ℂ) by push_cast; rfl, im_mul_ofReal, log_im]; ring
    have h1 := neg_pi_lt_arg z
    have h2 := lt_of_le_of_ne (arg_le_pi z) (mem_slitPlane_iff_arg.1 hz).1
    rw [e]
    constructor <;> linarith
  have uniq : ∀ x y : ℂ, 0 < x.re → 0 < y.re → x ^ 2 = y ^ 2 → x = y := by
    intro x y hx hy h
    rcases sq_eq_sq_iff_eq_or_eq_neg.1 h with h | h
    · exact h
    · rw [h, neg_re] at hx; linarith
  have im2 : τ.im = 2 * (csq τ).re * (csq τ).im := by
    conv_lhs => rw [← uu τ, sq, mul_im]
    ring
  have p := pr τ sl
  have an : AnalyticAt ℂ csq τ := by
    have := (analyticAt_id (𝕜 := ℂ) (z := τ)).cpow (analyticAt_const (v := (1 / 2 : ℂ))) sl
    exact this
  refine ⟨sl, uu τ, p, fun h => ?_, fun h => ?_, an, fun h => ?_, ?_, fun x hx e => uniq _ _ p hx (by rw [uu, e])⟩
  · by_contra hc; push_neg at hc
    have := mul_neg_of_pos_of_neg p hc
    linarith
  · rw [im2] at h; exact (pos_iff_pos_of_mul_pos h).1 (by linarith)
  · refine (pow_le_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 ?_
    rw [← norm_pow, uu]; exact h
  · refine uniq _ _ (pr _ ?_) (by rw [conj_re]; exact p) (by rw [uu, ← map_pow, uu])
    rcases sl with h | h
    · exact Or.inl (by rwa [conj_re])
    · exact Or.inr (by rw [conj_im]; exact neg_ne_zero.2 h)

end QOU.QCalculus.FigureEightResurgence
