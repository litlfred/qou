/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.StripUnique
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpNegIntegralAdd
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpNegIntegralAddInv
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ContinuousOnExpNegIntegral
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpNegIntegralNearOne
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ContinuousQPochInf
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpMulAdd
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpMulAddInv
import QOU.Transcendental.MathlibExt.FaddeevIntegral.QPochInfNearOne
import QOU.Transcendental.MathlibExt.FaddeevIntegral.NormNomeLtOne
import QOU.Transcendental.MathlibExt.FaddeevIntegral.NormDualNomeLtOne

/-!
# The integral is the ratio of the two products (`Im b > 0`)

Archimedean step: T3 `expNegIntegral_mul_qPochInf`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift)

namespace Complex.Faddeev

variable {c : ℝ} {b w : ℂ}

/-- **The integral is the ratio of the two products** (`Im b > 0`). -/
theorem expNegIntegral_mul_qPochInf (hg : LineBelow c b) (hg' : LineBelow c b⁻¹) (hi : 0 < b.im) (h0 : 0 < w.re)
    (h1 : w.re < b.re + b⁻¹.re) :
    expNegIntegral c b w * qPochInf (expMul b w) (nome b) = qPochInf (dualNome b * expMul b⁻¹ w) (dualNome b) := by
  have hb := hg.2.1
  obtain ⟨hb0, hr, hi'⟩ := inv_re_pos_im_neg hb hi
  have hq := norm_nome_lt_one hb hi
  have hqt := norm_dualNome_lt_one hb hi
  have cx : ∀ β : ℂ, Continuous (expMul β) := fun β => by unfold expMul; fun_prop
  refine strip_unique hb hi (A := fun w => expNegIntegral c b w * qPochInf (expMul b w) (nome b))
    (B := fun w => qPochInf (dualNome b * expMul b⁻¹ w) (dualNome b)) (μ := fun _ => 1) (ν := fun w => 1 - expMul b⁻¹ w)
    ((continuousOn_expNegIntegral hg hg').mul ((continuous_qPochInf hq).comp (cx b)).continuousOn)
    ((continuous_qPochInf hqt).comp (continuous_const.mul (cx b⁻¹))).continuousOn
    (fun _ _ _ => one_ne_zero) (fun w h0 h1 => ?_) (fun w h0 h1 => ?_) (fun w h0 h1 => ?_) (fun w h0 h1 => ?_)
    ?_ (qPochInf_near_one hr hqt _) h0 h1
  · beta_reduce
    rw [expNegIntegral_add hg hg' h0 h1, expMul_add, qPochInf_eq_mul_shift (expMul b w) hq]
    simp only [expMul, nome]; ring
  · beta_reduce
    have := expMul_add_inv (inv_ne_zero hb0) w
    rw [inv_inv] at this
    rw [this, one_mul]
  · beta_reduce
    rw [expNegIntegral_add_inv hg hg' h0 h1, expMul_add_inv hb0]; simp only [expMul]; ring
  · beta_reduce
    have h2 : dualNome b * expMul b⁻¹ (w + b⁻¹) = expMul b⁻¹ w := by
      rw [expMul_add]; unfold dualNome
      rw [mul_left_comm, ← exp_add, neg_add_cancel, exp_zero, mul_one]
    rw [h2, qPochInf_eq_mul_shift _ hqt, mul_comm (expMul b⁻¹ w)]
  · intro δ hδ ε hε
    have hK : ContinuousAt (fun p : ℂ × ℂ => p.1 * p.2) (1, 1) := continuous_mul.continuousAt
    obtain ⟨η, hη, hηε⟩ := Metric.continuousAt_iff.1 hK ε hε
    obtain ⟨Y, hY⟩ := expNegIntegral_near_one hg hg' δ hδ η hη
    obtain ⟨Y', hY'⟩ := qPochInf_near_one (r := 1) hb hq (b.re + b⁻¹.re) δ hδ η hη
    refine ⟨max Y Y', fun w h2 h3 h4 => ?_⟩
    have h5 := hY w h2 h3 ((le_max_left _ _).trans h4)
    have h6 := hY' w h2 h3 ((le_max_right _ _).trans h4)
    rw [one_mul] at h6
    have := @hηε (expNegIntegral c b w, qPochInf (expMul b w) (nome b)) (by
      rw [Prod.dist_eq, dist_eq_norm, dist_eq_norm]; exact max_lt h5 h6)
    simpa [dist_eq_norm] using this

end Complex.Faddeev
