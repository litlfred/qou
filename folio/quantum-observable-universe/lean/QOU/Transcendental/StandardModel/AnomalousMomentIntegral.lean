/-
  The derivative-GDH integral for the electron anomalous moment is exactly 1.

  With g(x) = 6 − 2x/(1+2x)² − (2 + 3/x) ln(1+2x) (Pascalutsa, Holstein and Vanderhaeghen
  2004, Eq. 12, the κ₀-derivative of the tree Compton helicity difference in units
  2πα²/(M²x)), this file proves that the improper integral ∫₀^∞ g(x)/x² dx equals 1:

  * `hasDerivAt_F` — F(x) = (−x(8x+3) + ½(2x+1)(4x+3) ln(2x+1)) / (x²(2x+1)) has
    derivative g(x)/x² at every x > 0 (its cleared form is proved separately over a
    ring as `AnomalousMomentSumRule.cleared_antiderivative`; this proof does not use it);
  * `integral_eq_F_sub` — ∫_ε^T g/x² = F T − F ε for 0 < ε ≤ T;
  * `tendsto_F_atTop` — F → 0 at +∞;
  * `tendsto_F_zero` — F → −1 as x → 0⁺ (second-order Taylor bound on the logarithm);
  * `improper_integral_eq_one` — ∫_ε^T g/x² → 1 as ε → 0⁺ and T → ∞.

  The steps are one archimedean statement per module, chained under
  `AnomalousMomentIntegral/`. With `AnomalousMomentSumRule.kappa_of_sum_rule` this gives κ = α/(2π). One archimedean
  step (the real logarithm and limits); no measured value appears.

  Archimedean step: T2 improper_integral_eq_one
-/
import QOU.Transcendental.StandardModel.AnomalousMomentIntegral.FAtZero

open Real Filter Topology

namespace QOU.Transcendental.StandardModel.AnomalousMomentIntegral

theorem improper_integral_eq_one :
    Tendsto (fun p : ℝ × ℝ => ∫ x in p.1..p.2, g x / x ^ 2) ((𝓝[>] 0) ×ˢ atTop) (𝓝 1) := by
  have hlim : Tendsto (fun p : ℝ × ℝ => F p.2 - F p.1) ((𝓝[>] 0) ×ˢ atTop) (𝓝 (0 - (-1))) :=
    (tendsto_F_atTop.comp tendsto_snd).sub (tendsto_F_zero.comp tendsto_fst)
  rw [show (0 : ℝ) - (-1) = 1 by norm_num] at hlim
  apply hlim.congr'
  have h1 : ∀ᶠ p : ℝ × ℝ in (𝓝[>] 0) ×ˢ atTop, 0 < p.1 ∧ p.1 < 1 ∧ 1 ≤ p.2 := by
    have a : ∀ᶠ e : ℝ in 𝓝[>] 0, 0 < e ∧ e < 1 := by
      filter_upwards [self_mem_nhdsWithin, Ioo_mem_nhdsGT (show (0:ℝ) < 1 by norm_num)] with e he he2
      exact ⟨he, he2.2⟩
    have b : ∀ᶠ t : ℝ in atTop, 1 ≤ t := eventually_ge_atTop 1
    filter_upwards [a.prod_mk b] with p hp
    exact ⟨hp.1.1, hp.1.2, hp.2⟩
  filter_upwards [h1] with p hp
  exact (integral_eq_F_sub hp.1 (by linarith [hp.2.1, hp.2.2])).symm

end QOU.Transcendental.StandardModel.AnomalousMomentIntegral
