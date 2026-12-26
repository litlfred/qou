import QOU.Transcendental.Observations.QCltEsseenSharp.IntegrableIdOfExp

/-! Chain step of `QOU.Transcendental.Observations.QCltEsseenSharp`: `esseen_const_le`. Statement and proof unchanged. -/

namespace QOU.Observations.QCltEsseenSharp
open MeasureTheory ProbabilityTheory Real Complex Set
open QOU.Observations.QCltEsseenSharpKernel QOU.Observations.QCltEsseenSharpFourier
variable {T : ℝ}
section Esseen
open QOU.Observations.QCltEsseenSmoothing QOU.Observations.QCltEsseenCharFun
open QOU.Observations.QCltBerryEsseenCited
variable {ν : Measure ℝ}

/-- The numerical constant: `4/√π + 96/(π√(2π)) ≈ 14.45 ≤ 15`. -/
theorem esseen_const_le : 4 / √π + 96 * (√(2 * π))⁻¹ / π ≤ 15 := by
  have hπ := Real.pi_gt_d2
  have h1 : (1.77 : ℝ) ≤ √π := Real.le_sqrt_of_sq_le (by nlinarith)
  have h2 : (2.5 : ℝ) ≤ √(2 * π) := Real.le_sqrt_of_sq_le (by nlinarith)
  have hp : 0 < π := Real.pi_pos
  have e1 : 4 / √π ≤ 2.26 := by
    rw [div_le_iff₀ (by linarith)]; nlinarith
  have hs : (√(2 * π))⁻¹ ≤ 0.4 := by
    rw [inv_le_comm₀ (by linarith) (by norm_num)]; linarith
  have e2 : 96 * (√(2 * π))⁻¹ / π ≤ 12.24 := by
    rw [div_le_iff₀ hp]; nlinarith
  linarith

end Esseen
end QOU.Observations.QCltEsseenSharp
