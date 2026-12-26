import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.IHtpTrans
import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.IsConjTwistTrans

/-!
# Conjugation of maps of the 3-torus into the 2-sphere: `exists_smooth`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Twist`.

Archimedean step: T2 `exists_smooth`

-- Ref: L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*; [dgkmsv2009] §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

/-- A continuous map into the unit quaternions is homotopic to a smooth one. -/
theorem UMap.exists_smooth {w : E3 → ℍ[ℝ]} (h : UMap w) : ∃ g, ContDiff ℝ 1 g ∧ UMap g ∧ UHtp w g := by
  obtain ⟨G, G2, Gp, G1, Gu, -⟩ := exists_approx h.cont h.per h.unit
  obtain ⟨k, hk⟩ := (Gu (1 / 4) (by norm_num)).exists
  have c := (G2 k).of_le (by norm_num : (1 : WithTop ℕ∞) ≤ 2)
  refine ⟨G k, c, ⟨c.continuous, Gp k, G1 k⟩, ?_⟩
  let A : ℝ × E3 → ℍ[ℝ] := fun q => w q.2 + cla q.1 • (G k q.2 - w q.2)
  have cc : Continuous (cla : ℝ → ℝ) := continuous_const.max (continuous_id.min continuous_const)
  have cA : Continuous A := (h.cont.comp continuous_snd).add ((cc.comp continuous_fst).smul ((c.continuous.sub h.cont).comp continuous_snd))
  have A0 : ∀ q, A q ≠ 0 := fun q e => by
    have h1 : ‖cla q.1 • (G k q.2 - w q.2)‖ ≤ 1 / 4 := by
      rw [norm_smul, Real.norm_of_nonneg (cla_mem _).1]
      exact (mul_le_of_le_one_left (norm_nonneg _) (cla_mem _).2).trans (hk _)
    have h2 : ‖w q.2‖ = ‖cla q.1 • (G k q.2 - w q.2)‖ := by
      rw [← norm_neg (w q.2)]; exact congrArg _ (neg_eq_of_add_eq_zero_right e)
    rw [← h2, h.unit] at h1
    norm_num at h1
  have n1 : ∀ {q : ℍ[ℝ]}, ‖q‖ = 1 → nrmQ q = q := fun h => by rw [nrmQ, h, inv_one, one_smul]
  refine ⟨fun q => nrmQ (A q), continuous_iff_continuousAt.2 fun q => ?_, fun t x i => ?_, fun q => norm_nrmQ (A0 q), fun x => ?_, fun x => ?_⟩
  · exact ContinuousAt.comp (f := A) (contDiffAt_nrmQ (A0 q)).continuousAt cA.continuousAt
  · simp only [A, h.per x i, Gp k x i]
  · have : A (0, x) = w x := by simp [A, cla]
    simp only [this]; exact n1 (h.unit x)
  · have : A (1, x) = G k x := by simp [A, cla]
    simp only [this]; exact n1 (G1 k x)

end QOU.TripleLinking
