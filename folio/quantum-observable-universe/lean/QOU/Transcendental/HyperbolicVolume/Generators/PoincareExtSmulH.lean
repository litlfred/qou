import QOU.Core.HyperbolicVolume.ToSL2C
import QOU.Transcendental.HyperbolicVolume.Generators.SmulHDm
import QOU.Transcendental.HyperbolicVolume.Generators.SmulHJm
import QOU.Transcendental.HyperbolicVolume.Generators.SmulHTm
import QOU.Transcendental.HyperbolicVolume.Moebius.SmulHMul
import QOU.Transcendental.MassTheory.IdealGluingQuotient.VecHomeo

/-!
# The two forms of the action of `SL(2, ℂ)` on `ℍ³` agree

`smulH` is the action through Hermitian forms, `poincareExt` the Poincaré extension of a Möbius
transformation. Both respect products, so it is enough to compare them on translations, diagonal
elements and the inversion.

Archimedean step: T3 poincareExt_smulH
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

open Mat2 SLtwo QOU.FluidDynamics QOU.Core.QuaternionPoincare QOU.Core.UnitSphereInversion
open QOU.Core.DevelopedTets

/-- **The two forms of the action agree.** -/
theorem poincareExt_smulH (g : SL2) (y : H3) :
    poincareExt (toSL2C g : SL2C) (vecHomeo y).1 = (vecHomeo (smulH g y)).1 := by
  have hmul : ∀ {g h : SL2},
      (∀ y, poincareExt (toSL2C g : SL2C) (vecHomeo y).1 = (vecHomeo (smulH g y)).1) →
      (∀ y, poincareExt (toSL2C h : SL2C) (vecHomeo y).1 = (vecHomeo (smulH h y)).1) →
      ∀ y, poincareExt (toSL2C (g * h) : SL2C) (vecHomeo y).1 = (vecHomeo (smulH (g * h) y)).1 := by
    intro g h hg hh y
    rw [toSL2C_mul, poincareExt_mul_SL _ _ (vecHomeo y).2, hh, hg, smulH_mul]
  have hT : ∀ (b : ℂ) (y : H3),
      poincareExt (toSL2C (Tm b) : SL2C) (vecHomeo y).1 = (vecHomeo (smulH (Tm b) y)).1 := by
    intro b y
    rw [(toSL2C_gen b one_ne_zero).1, poincareExt_translation, smulH_Tm]
    funext j; fin_cases j
    · show b.re + y.z.re = (y.z + b).re; rw [Complex.add_re, add_comm]
    · show b.im + y.z.im = (y.z + b).im; rw [Complex.add_im, add_comm]
    · show (0 : ℝ) + y.t = y.t; rw [zero_add]
  have hD : ∀ (l : ℂ) (hl : l ≠ 0) (y : H3),
      poincareExt (toSL2C (Dm l hl) : SL2C) (vecHomeo y).1 = (vecHomeo (smulH (Dm l hl) y)).1 := by
    intro l hl y
    rw [(toSL2C_gen 0 hl).2.1, poincareExt_diagonal hl, smulH_Dm, diagMap_apply]
    funext j; fin_cases j
    · show (l.re ^ 2 - l.im ^ 2) * y.z.re - 2 * l.re * l.im * y.z.im = (l ^ 2 * y.z).re
      rw [sq l, Complex.mul_re, Complex.mul_re, Complex.mul_im]; ring
    · show 2 * l.re * l.im * y.z.re + (l.re ^ 2 - l.im ^ 2) * y.z.im = (l ^ 2 * y.z).im
      rw [sq l, Complex.mul_im, Complex.mul_re, Complex.mul_im]; ring
    · show (l.re ^ 2 + l.im ^ 2) * y.t = ‖l‖ ^ 2 * y.t
      rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply]; ring
  have hJ : ∀ y : H3, poincareExt (toSL2C Jm : SL2C) (vecHomeo y).1 = (vecHomeo (smulH Jm y)).1 := by
    intro y
    have hn : nsq (vecHomeo y).1 = ‖y.z‖ ^ 2 + y.t ^ 2 := by
      rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply]
      show y.z.re ^ 2 + y.z.im ^ 2 + y.t ^ 2 = _
      ring
    have hp : 0 < nsq (vecHomeo y).1 := by have := y.pos; rw [hn]; positivity
    rw [(toSL2C_gen 0 one_ne_zero).2.2, smulH_Jm]
    refine (cqEmb.poincareExt_matS hp.ne'.isUnit).trans ?_
    have hi : Ring.inverse (nsq (vecHomeo y).1) = (‖y.z‖ ^ 2 + y.t ^ 2)⁻¹ := by
      rw [Ring.inverse_eq_inv', hn]
    funext j
    fin_cases j
    · show -(inversion (vecHomeo y).1 0) = (-(starRingEnd ℂ) ((‖y.z‖ ^ 2 + y.t ^ 2)⁻¹ • y.z)).re
      rw [inversion_apply, hi, Complex.neg_re, Complex.conj_re, Complex.smul_re]; rfl
    · show inversion (vecHomeo y).1 1 = (-(starRingEnd ℂ) ((‖y.z‖ ^ 2 + y.t ^ 2)⁻¹ • y.z)).im
      rw [inversion_apply, hi, Complex.neg_im, Complex.conj_im, neg_neg, Complex.smul_im]; rfl
    · show inversion (vecHomeo y).1 2 = 1 * ((‖y.z‖ ^ 2 + y.t ^ 2)⁻¹ * y.t)
      rw [inversion_apply, hi, one_mul]; rfl
  by_cases hγ : e10 (ent g) = 0
  · have hα : e00 (ent g) ≠ 0 := by
      intro h; have := det_SL g; rw [h, hγ] at this; simp at this
    rw [factor_upper g hγ hα]
    exact hmul (hD _ hα) (hT _) y
  · rw [factor_lower g hγ]
    exact hmul (hT _) (hmul hJ (hmul (hD _ hγ) (hT _))) y

end QOU.HyperbolicVolume
