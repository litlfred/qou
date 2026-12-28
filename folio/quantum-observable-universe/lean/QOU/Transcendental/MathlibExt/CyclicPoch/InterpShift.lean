import Mathlib.Analysis.Analytic.Uniqueness
import Mathlib.Analysis.Complex.CauchyIntegral
import QOU.Transcendental.MathlibExt.CyclicPoch.InterpUpper
import QOU.Transcendental.MathlibExt.CyclicPoch.UpperShift

/-!
# The functional equation of the interpolation

Archimedean step: T3 interp_add_one
-/

set_option autoImplicit false

namespace QOU.MathlibExt.CyclicPoch

open Complex Set

/-- **The functional equation**: `interp (z + 1) = interp z (1 - q^{z+1})` for `-1 < Re z < 0`. It holds on the upper half plane, where
`interp` is `c exp ∘ upperLog`, and extends by analytic continuation. -/
theorem interp_add_one {N : ℕ} (hN : N ≠ 0) {z : ℂ} (h1 : -1 < z.re) (h2 : z.re < 0) :
    interp N (z + 1) = interp N z * (1 - cexp (2 * Real.pi * I / N * (z + 1))) := by
  obtain ⟨c, _, hc⟩ := interp_eq_upper hN
  have hNr : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
  set S : Set ℂ := {z | -1 < z.re ∧ z.re < 0}
  have oS : IsOpen S := (isOpen_lt continuous_const continuous_re).inter (isOpen_lt continuous_re continuous_const)
  have cS : Convex ℝ S := (convex_halfSpace_re_gt _).inter (convex_halfSpace_re_lt _)
  have d1 : DifferentiableOn ℂ (fun z => interp N (z + 1)) S := fun z hz =>
    ((hasDerivAt_interp hN (z := z + 1) (by simp; constructor <;> linarith [hz.1, hz.2])).comp_add_const z 1).differentiableAt.differentiableWithinAt
  have d2 : DifferentiableOn ℂ (fun z => interp N z * (1 - cexp (2 * Real.pi * I / N * (z + 1)))) S := fun z hz =>
    ((hasDerivAt_interp hN (z := z) ⟨hz.1, by linarith [hz.2]⟩).differentiableAt.mul (by fun_prop)).differentiableWithinAt
  have hp : (-(1 / 2) + I : ℂ) ∈ S := by constructor <;> norm_num
  refine (d1.analyticOnNhd oS).eqOn_of_preconnected_of_eventuallyEq (d2.analyticOnNhd oS) cS.isPreconnected hp ?_ ⟨h1, h2⟩
  have hU : IsOpen (S ∩ {z | 0 < z.im}) := oS.inter (isOpen_lt continuous_const continuous_im)
  filter_upwards [hU.mem_nhds ⟨hp, by simp⟩] with w hw
  have hw0 : 0 < w.im := hw.2
  have hw1 := hw.1.1
  have hw2 := hw.1.2
  rw [hc _ (by simp; linarith) (by simp; linarith) (by simpa using hw0), hc _ hw1 (by linarith) hw0, upperLog_add_one hN, exp_add, exp_log ?_]
  · ring
  intro h
  have : ‖cexp (2 * Real.pi * I / N * (w + 1))‖ < 1 := by
    rw [norm_exp, Real.exp_lt_one_iff, show 2 * Real.pi * I / N * (w + 1) = ((2 * Real.pi / N : ℝ) : ℂ) * (I * (w + 1)) by push_cast; ring,
      re_ofReal_mul]
    have : (I * (w + 1)).re = -w.im := by simp
    rw [this, mul_neg, neg_lt_zero]; positivity
  rw [← sub_eq_zero.1 h] at this
  simp at this

end QOU.MathlibExt.CyclicPoch
