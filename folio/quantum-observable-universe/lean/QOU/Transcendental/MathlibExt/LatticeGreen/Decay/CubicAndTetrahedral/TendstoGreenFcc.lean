import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GreenEquation
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.CubicAndTetrahedral.TendstoGreenCubic

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.CubicAndTetrahedral`:
`tendsto_green_fcc`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology Set

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **The Green function of the tetrahedral lattice** decays like `1 / (8 π |X|)`, where `X` is the
position in Euclidean coordinates (nearest-neighbour distance `√2`). -/
theorem tendsto_green_fcc : Tendsto
    (fun n => √((fccPos n 0 : ℝ) ^ 2 + fccPos n 1 ^ 2 + fccPos n 2 ^ 2) * (fccWalk ℝ).green n)
    cofinite (𝓝 (1 / (8 * π))) := by
  obtain ⟨s, hs⟩ : ∃ s : ℝˣ, (s : ℝ) = √8 := ⟨Units.mk0 (√8) (by positivity), rfl⟩
  have hs2 : (s : ℝ) ^ 2 = 8 := by rw [hs, sq_sqrt (by norm_num)]
  have h := ((fccFrame s hs2).tendsto_green (by simp)).const_mul √8
  have hdet : LinearMap.det (((fccFrame s hs2).A : (Fin 3 → ℝ) ≃ₗ[ℝ] (Fin 3 → ℝ)) :
      (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ)) = 4 * √8 := (det_fccA s hs2).trans (by rw [hs])
  rw [hdet, abs_of_pos (by positivity)] at h
  convert h using 1
  · funext n
    rw [← sq_fccFrame s hs2, sqrt_mul (by norm_num), Walk.Frame.rad]
    simp [mul_assoc]
  · congr 1
    rw [Fintype.card_fin, show ((3 : ℕ) : ℝ) / 2 - 1 = 1 / 2 by norm_num, Gamma_one_half_eq,
      show ((3 : ℕ) : ℝ) / 2 = 1 + 1 / 2 by norm_num, rpow_add pi_pos, rpow_one, ← sqrt_eq_rpow]
    have h1 : √8 ≠ 0 := by positivity
    have h2 : √π ≠ 0 := by positivity
    field_simp; norm_num

end LatticeWalk.Decay
