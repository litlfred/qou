/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.AbsDerivAntitone
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Basic
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.KernelBall
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.PointsNull
import QOU.Transcendental.MathlibExt.BathtubBound

/-!
# DeTurck–Gluck on `S³` and `H³`: the rearrangement bound for the kernel

Archimedean step: T3 `lintegral_absDeriv_le`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real Set Filter

variable {g : Geometry} (X : ConstCurvature3Space g)

/-- `∫_Ω |φ'(d(x, y))| dx ≤ N(R)` when `Ω` has the volume of a ball of radius `R`. -/
theorem lintegral_absDeriv_le {Ω : Set X.M} (hΩ : MeasurableSet Ω) {R : ℝ} (hR : 0 < R)
    (hRπ : g = .sphere → R ≤ π) (hvol : X.vol Ω = ENNReal.ofReal (ballVolume g R)) (y : X.M) :
    ∫⁻ x in Ω, ENNReal.ofReal |deriv (kernel g) (dist x y)| ∂X.vol
      ≤ ENNReal.ofReal (normBound g R) := by
  have hy : X.vol {y} = 0 := X.vol_singleton y
  have hball := X.ball_volume y R hR hRπ
  let k : X.M → ENNReal :=
    ({y}ᶜ : Set X.M).indicator fun x => ENNReal.ofReal |deriv (kernel g) (dist x y)|
  have hk : (fun x => ENNReal.ofReal |deriv (kernel g) (dist x y)|) =ᵐ[X.vol] k := by
    filter_upwards [compl_mem_ae_iff.mpr hy] with x hx
    exact (indicator_of_mem hx fun x => ENNReal.ofReal |deriv (kernel g) (dist x y)|).symm
  calc _ = ∫⁻ x in Ω, k x ∂X.vol := lintegral_congr_ae (ae_restrict_of_ae hk)
    _ ≤ ∫⁻ x in Metric.ball y R \ {y}, k x ∂X.vol := by
        refine MathlibExt.lintegral_le_of_level
          (c := ENNReal.ofReal |deriv (kernel g) R|) hΩ
          (Metric.isOpen_ball.measurableSet.diff (measurableSet_singleton y)) ?_ ?_ ?_ ?_
        · rw [measure_diff_null hy, hball, hvol]
        · rw [measure_diff_null hy, hball]; exact ENNReal.ofReal_ne_top
        · intro x hx
          simp only [k]
          rw [indicator_of_mem hx.2]
          exact ENNReal.ofReal_le_ofReal
            (absDeriv_le_of_le (dist_pos.mpr hx.2) (Metric.mem_ball.mp hx.1).le hRπ)
        · intro x hx
          by_cases hxy : x = y
          · simp only [k]
            rw [indicator_of_notMem (by simp [hxy])]
            exact zero_le _
          · have h1 : R ≤ dist x y := by
              by_contra h
              exact hx ⟨Metric.mem_ball.mpr (not_le.mp h), hxy⟩
            simp only [k]
            rw [indicator_of_mem (by simpa using hxy)]
            exact ENNReal.ofReal_le_ofReal
              (absDeriv_le_of_le hR h1 fun h => X.dist_le_pi h x y)
    _ ≤ ∫⁻ x in Metric.ball y R, k x ∂X.vol := lintegral_mono_set diff_subset
    _ = ∫⁻ x in Metric.ball y R, ENNReal.ofReal |deriv (kernel g) (dist x y)| ∂X.vol :=
        lintegral_congr_ae (ae_restrict_of_ae hk.symm)
    _ = _ := lintegral_ball_absDeriv hR hRπ fun r h0 hr =>
        X.ball_volume y r h0 fun h => hr.trans (hRπ h)

end QOU.FluidDynamics.DeTurckGluck
