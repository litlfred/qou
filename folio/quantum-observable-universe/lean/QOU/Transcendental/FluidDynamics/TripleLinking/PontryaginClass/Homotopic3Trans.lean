import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.Defs

/-!
# Pontryagin's invariant is defined modulo twice the greatest common divisor of the degrees: `trans`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass`.

Archimedean step: T2 `trans`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

lemma Homotopic3.trans {g g' g'' : E3 → E3} (h : Homotopic3 g g') (h' : Homotopic3 g' g'') : Homotopic3 g g'' := by
  obtain ⟨H, cH, H0, H1, pH, uH⟩ := h
  obtain ⟨K, cK, K0, K1, pK, uK⟩ := h'
  refine ⟨fun q => if q.1 ≤ 1 / 2 then H (2 * q.1, q.2) else K (2 * q.1 - 1, q.2), ?_, fun x => ?_, fun x => ?_, fun t x i => ?_, fun q => ?_⟩
  · refine Continuous.if_le (cH.comp ((continuous_const.mul continuous_fst).prodMk continuous_snd))
      (cK.comp (((continuous_const.mul continuous_fst).sub continuous_const).prodMk continuous_snd)) continuous_fst continuous_const fun q hq => ?_
    rw [hq, show (2 : ℝ) * (1 / 2) = 1 by norm_num, sub_self, H1, K0]
  · dsimp only; rw [if_pos (by norm_num), mul_zero, H0]
  · dsimp only; rw [if_neg (by norm_num), show (2 : ℝ) * 1 - 1 = 1 by norm_num, K1]
  · have a := pH (2 * t) x i
    have b := pK (2 * t - 1) x i
    simp only at a b ⊢
    rw [a, b]
  · dsimp only; split_ifs
    · exact uH _
    · exact uK _

end QOU.TripleLinking
