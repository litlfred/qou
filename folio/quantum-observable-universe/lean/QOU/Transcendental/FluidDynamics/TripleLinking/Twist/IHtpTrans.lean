import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.Defs

/-!
# Conjugation of maps of the 3-torus into the 2-sphere: `trans`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Twist`.

Archimedean step: T2 `trans`

-- Ref: L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*; [dgkmsv2009] §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma IHtp.trans {G G' G'' : E3 → ℍ[ℝ]} (h : IHtp G G') (h' : IHtp G' G'') : IHtp G G'' := by
  obtain ⟨H, cH, pH, uH, H0, H1⟩ := h
  obtain ⟨K, cK, pK, uK, K0, K1⟩ := h'
  refine ⟨fun q => if q.1 ≤ 1 / 2 then H (2 * q.1, q.2) else K (2 * q.1 - 1, q.2), ?_, fun t x i => ?_, fun q => ?_, fun x => ?_, fun x => ?_⟩
  · refine Continuous.if_le (cH.comp ((continuous_const.mul continuous_fst).prodMk continuous_snd))
      (cK.comp (((continuous_const.mul continuous_fst).sub continuous_const).prodMk continuous_snd)) continuous_fst continuous_const fun q hq => ?_
    rw [hq, show (2 : ℝ) * (1 / 2) = 1 by norm_num, sub_self, H1, K0]
  · have a := pH (2 * t) x i
    have b := pK (2 * t - 1) x i
    simp only at a b ⊢
    rw [a, b]
  · dsimp only; split_ifs
    · exact uH _
    · exact uK _
  · dsimp only; rw [if_pos (by norm_num), mul_zero, H0]
  · dsimp only; rw [if_neg (by norm_num), show (2 : ℝ) * 1 - 1 = 1 by norm_num, K1]

end QOU.TripleLinking
