import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEqLink
import QOU.Transcendental.FluidDynamics.TripleLinking.PeriodicCurve

/-!
# Smooth approximation of closed curves in the 3-sphere, and linking numbers: `exists_smooth`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.CurveApproximation`.

Archimedean step: T2 `exists_smooth`

-- Ref: [dgkmsv2009] §2; C. F. Gauss, linking integral.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- **Smooth approximation.** -/
theorem PerCurve.exists_smooth {c : ℝ → S3} (h : PerCurve c) : ∃ C : ℕ → ℝ → S3, (∀ n, ContDiff ℝ 1 fun s => (C n s).v) ∧
    (∀ n, PerCurve (C n)) ∧ ∀ ε > 0, ∀ᶠ n in atTop, ∀ s, ‖(C n s).v - (c s).v‖ ≤ ε := by
  have cv : Continuous fun s => (c s).v := isEmbedding_v.continuous.comp h.cont
  obtain ⟨G, G2, Gp, G1, Gu, -⟩ := exists_approx (f := fun x : E3 => qF (c (x 0)).v) (qF.continuous.comp (cv.comp (continuous_apply 0)))
    (fun x i => by
      show qF (c ((x + Pi.single i 1 : E3) 0)).v = _
      rw [Pi.add_apply, Pi.single_apply]; split_ifs
      · rw [h.per]
      · rw [add_zero]) fun x => by rw [norm_qF, (c (x 0)).norm_v]
  let e : ℝ → E3 := fun s => Pi.single 0 s
  have ce : ContDiff ℝ 1 e := (ContinuousLinearMap.single ℝ (fun _ : Fin 3 => ℝ) 0).contDiff
  have cs : ∀ n, ContDiff ℝ 1 fun s => (ptS (G n (e s)) (G1 n _)).v := fun n =>
    coL.contDiff.comp (((G2 n).of_le (by norm_num)).comp ce)
  refine ⟨fun n s => ptS (G n (e s)) (G1 n _), cs, fun n => ⟨isEmbedding_v.continuous_iff.2 (cs n).continuous, fun s => ?_⟩, fun ε hε => ?_⟩
  · have : G n (e (s + 1)) = G n (e s) := by
      show G n (Pi.single 0 (s + 1)) = _
      rw [Pi.single_add]; exact Gp n _ _
    simp only [this]
  · filter_upwards [Gu ε hε] with n hn s
    have := hn (e s)
    rw [← norm_qF, map_sub, qF_ptS]
    simpa [e] using this

end QOU.TripleLinking
