import QOU.Transcendental.QCalculus.FiveTwoResurgence.ThirdUp
import QOU.Transcendental.QCalculus.FiveTwoResurgence.ThirdDown
import QOU.Transcendental.QCalculus.FiveTwoResurgence.ThirdHalf
import QOU.Transcendental.QCalculus.FiveTwoResurgence.ThirdSmall
import QOU.Transcendental.QCalculus.FiveTwoResurgence.LeftHalf
import QOU.Transcendental.QCalculus.FiveTwoResurgence.LfConj
import QOU.Transcendental.MathlibExt.CauchyHeine.SectorsOfSmall

/-!
# The hypotheses of the general theorem for the third saddle point

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 third_sectors
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

/-- **The function of the third saddle point satisfies the hypotheses of the general theorem.** There is no jump on `ℝ₊`. -/
theorem third_sectors {z : ℂ} {p c : ℝ} (h : IsCrit z p c) {G G' : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) (hG' : IsPower 1 2 G') {δ : ℝ}
    (δ0 : 0 < δ) (h1 : δ < -(thirdExpo c + (expo z).im)) (h2 : δ ≤ 2) :
    ∃ r₀ : ℝ, 0 < r₀ ∧ ∀ r : ℝ, 0 < r → r ≤ r₀ →
      Complex.CauchyHeine.Sectors r δ δ (lf G (-1) (I * thirdExpo c)) (secT G' (I * thirdExpo c)) (secT G' (I * thirdExpo c)) := by
  obtain ⟨r₁, C₁, p1, q1, up⟩ := third_up h hG hG' h1
  obtain ⟨r₂, C₂, p2, q2, dn⟩ := third_down h hG hG' h2
  obtain ⟨r₄, C₄, p4, q4, le⟩ := left_half h hG hG'
  obtain ⟨r₅, C₅, p5, q5, ri⟩ := third_half h hG hG'
  refine ⟨min (min r₁ r₂) (min r₄ r₅), by positivity, fun r r0 hr => ?_⟩
  have a1 : r ≤ r₁ := hr.trans ((min_le_left _ _).trans (min_le_left _ _))
  have a2 : r ≤ r₂ := hr.trans ((min_le_left _ _).trans (min_le_right _ _))
  have a4 : r ≤ r₄ := hr.trans ((min_le_right _ _).trans (min_le_left _ _))
  have a5 : r ≤ r₅ := hr.trans ((min_le_right _ _).trans (min_le_right _ _))
  refine Complex.CauchyHeine.sectors_of_small r0 δ0 δ0 le_rfl
    (fun τ h0 hn hr => (lf_conj (by norm_num) two_ne_zero one_ne_zero hG hG' (-1) (I * thirdExpo c) h0 hr (by linarith)).1)
    (fun τ h0 hn hr _ => (ri τ h0 (hn.trans a5) hr).1) (fun τ h0 hn hr _ => (ri τ h0 (hn.trans a5) hr).1)
    ⟨10, |C₄| + |C₅|, fun τ h0 hn => ⟨fun hr => (le τ h0 (hn.trans a4) hr).2.2.1.trans (by
          linarith [le_abs_self C₄, abs_nonneg C₅]), fun hr hi => (ri τ h0 (hn.trans a5) hr).2.trans (by
          linarith [le_abs_self C₅, abs_nonneg C₄]), fun hr hi => (ri τ h0 (hn.trans a5) hr).2.trans (by
          linarith [le_abs_self C₅, abs_nonneg C₄])⟩⟩
    (g := fun t => 16 * √√t) (C₀ := 16) (fun t ht => ?_) (fun t ht => ?_) ?_
    ⟨C₁, fun t ht => up t ht.1 (ht.2.trans a1)⟩ ⟨C₂, fun t ht => dn t ht.1 (ht.2.trans a2)⟩ ⟨0, fun t _ => by simp⟩
  · have t0 := ht.1
    have t1 : t ≤ 1 / 10 := by linarith [ht.2]
    have k := third_small hG √t (Real.sqrt_pos.2 t0) (by
      rw [show (1 / 2 : ℝ) = √(1 / 4) by rw [show (1 / 4 : ℝ) = (1 / 2) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
      exact Real.sqrt_le_sqrt (by linarith))
    rw [Real.sq_sqrt t0.le] at k
    have tc : (t : ℂ) ≠ 0 := by exact_mod_cast t0.ne'
    obtain ⟨-, -, -, -, -, -, -, -, u⟩ := FigureEightResurgence.csq_spec tc (by simpa using t0.le)
    have e := u (√t : ℝ) (by simpa using Real.sqrt_pos.2 t0) (by exact_mod_cast Real.sq_sqrt t0.le)
    have n : ‖exp (I * thirdExpo c / (-(t : ℂ)))‖ = 1 := by
      rw [show (I * thirdExpo c / (-(t : ℂ)) : ℂ) = ((-(thirdExpo c / t) : ℝ) : ℂ) * I by push_cast; field_simp, norm_exp_ofReal_mul_I]
    rw [lf, neg_neg, norm_mul, n, mul_one, e]
    exact k
  · have : √√t ≤ 1 := by
      exact Real.sqrt_le_iff.2 ⟨zero_le_one, by rw [one_pow]; exact Real.sqrt_le_iff.2 ⟨zero_le_one, by linarith [ht.2]⟩⟩
    linarith
  · have : Continuous fun t : ℝ => 16 * √√t := by fun_prop
    simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds

end QOU.QCalculus.FiveTwoResurgence
