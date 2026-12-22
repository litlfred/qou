import QOU.Transcendental.QCalculus.HabiroTailAction.Li2InvPhiSq
import QOU.Transcendental.QCalculus.HabiroTailAction.ReCLiTwoExtEqLiTwo
import QOU.Transcendental.QCalculus.HabiroTailAction.ReLandenOfNeg
import QOU.Transcendental.MathlibExt.DilogReflection.LiTwoReflectionPrime

/-!
# The three functional equations hold

Euler reflection, duplication and Landen's identity, proved elsewhere in the library, assembled into
an instance of `ClassicalDilog`. The function is the real part of the continued dilogarithm, which is
defined on all of `(-∞, 1]`; the power series alone converges only on `[-1, 1]`, and Landen's identity
is stated for every `x > -1`.

Archimedean step: T1 classicalDilog
-/

namespace QOU.QBeta.HabiroTailAction

open Real _root_.QPochhammer QOU.MathlibExt

/-- The three functional equations of the real dilogarithm hold for `x ↦ Re Li₂(x)`, the
continued dilogarithm on `(-∞, 1]`. -/
noncomputable instance classicalDilog : ClassicalDilog where
  Li2 x := (cLiTwoExt (x : ℂ)).re
  reflection x h0 h1 := by
    rw [re_cLiTwoExt_ofReal_eq_LiTwo (abs_lt.2 ⟨by linarith, h1⟩),
      re_cLiTwoExt_ofReal_eq_LiTwo (abs_lt.2 ⟨by linarith, by linarith⟩)]
    exact DilogReflection.LiTwo_reflection' x h0 h1
  duplication x h0 h1 := by
    have hx : |x| < 1 := abs_lt.2 ⟨h0, h1⟩
    rw [re_cLiTwoExt_ofReal_eq_LiTwo hx, re_cLiTwoExt_ofReal_eq_LiTwo (by rwa [abs_neg]),
      re_cLiTwoExt_ofReal_eq_LiTwo (by rw [abs_pow]; exact pow_lt_one₀ (abs_nonneg x) hx two_ne_zero),
      LiTwo_duplication x hx]
    ring
  landen x hx := by
    have hx1 : 0 < 1 + x := by linarith
    rcases lt_trichotomy x 0 with h | rfl | h
    · have ht : x / (1 + x) < 0 := div_neg_of_neg_of_pos h hx1
      have e1 : x / (1 + x) / (x / (1 + x) - 1) = -x := by field_simp; ring
      have e2 : 1 - x / (1 + x) = (1 + x)⁻¹ := by field_simp; ring
      have := re_landen_of_neg ht
      rw [e1, e2, Real.log_inv, neg_sq] at this
      linarith
    · simp
    · have := re_landen_of_neg (t := -x) (by linarith)
      rw [show -x / (-x - 1) = x / (1 + x) by rw [← neg_div_neg_eq]; congr 1 <;> ring,
        sub_neg_eq_add] at this
      linarith

end QOU.QBeta.HabiroTailAction
