import QOU.Transcendental.StandardModel.LambRealStateCut.PairMomentumDeriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.ArctanDeriv

/-!
# The derivative of the spanning average in the squared mass

This is the contribution of the double pole.

Archimedean step: T3 hasDerivAt_spanClosed

LaTeX label: `thm:lamb-real-state-cut`
-/

set_option autoImplicit false

open Complex intervalIntegral

namespace QOU.StandardModel.LambRealStateCut

theorem hasDerivAt_spanClosed {w : ℝ} (hw : 2 < w) :
    HasDerivAt (spanClosed w)
      (1 / w * ((-2 * (3 - 6 + w ^ 2 - 5)) * Real.arctan (pairMom w 1)
        + (-2 * (1 - 3 + w ^ 2 - 5 - 3 * w ^ 2 - 1))
          * (1 / (1 + pairMom w 1 ^ 2) * (-(1 / (4 * pairMom w 1)) - pairMom w 1 / 2))
        - 1 / (2 * pairMom w 1) * (2 - 8 - 2 + 2 * w ^ 2 - 8 * pairMom w 1 ^ 2 / 3)
        + 2 * pairMom w 1 * (4 - 8 + 4 / 3))) 1 := by
  obtain ⟨-, h1, h2⟩ := pairMom_one hw
  have hr := hasDerivAt_pairMom hw
  have i := hasDerivAt_id (1 : ℝ)
  have eQ : HasDerivAt (fun M : ℝ => -2 * (M ^ 3 - 3 * M ^ 2 + M * w ^ 2 - 5 * M - 3 * w ^ 2 - 1))
      (-2 * (3 - 6 + w ^ 2 - 5)) 1 := by
    have := (((((((hasDerivAt_pow 3 (1 : ℝ)).sub ((hasDerivAt_pow 2 (1 : ℝ)).const_mul 3)).add
      (i.mul_const (w ^ 2))).sub (i.const_mul 5)).sub_const (3 * w ^ 2)).sub_const 1).const_mul (-2))
    refine HasDerivAt.congr_deriv (f' := _) this ?_
    norm_num
  have eP : HasDerivAt (fun M : ℝ => 2 * M ^ 2 - 8 * M - 2 + 2 * w ^ 2 - 8 * pairMom w M ^ 2 / 3)
      (4 - 8 + 4 / 3) 1 := by
    have := ((((((hasDerivAt_pow 2 (1 : ℝ)).const_mul 2).sub (i.const_mul 8)).sub_const 2).add_const
      (2 * w ^ 2)).sub (((hr.pow 2).const_mul 8).div_const 3))
    refine HasDerivAt.congr_deriv (f' := _) this ?_
    norm_num
    field_simp
    norm_num
  have eA : HasDerivAt (fun M : ℝ => Real.arctan (2 * pairMom w M / (1 + M)))
      (1 / (1 + pairMom w 1 ^ 2) * (-(1 / (4 * pairMom w 1)) - pairMom w 1 / 2)) 1 := by
    have := ((hr.const_mul 2).div (i.const_add 1) (by norm_num)).arctan
    refine HasDerivAt.congr_deriv (f' := _) this ?_
    simp only [id, Pi.div_apply]
    rw [show (2 * pairMom w 1 / (1 + 1)) = pairMom w 1 by ring]
    ring
  have := ((eQ.mul eA).add ((hr.const_mul 2).mul eP)).const_mul (1 / w)
  refine HasDerivAt.congr_deriv (f' := _) this ?_
  rw [show (2 * pairMom w 1 / (1 + 1)) = pairMom w 1 by ring]
  field_simp
  ring

end QOU.StandardModel.LambRealStateCut
