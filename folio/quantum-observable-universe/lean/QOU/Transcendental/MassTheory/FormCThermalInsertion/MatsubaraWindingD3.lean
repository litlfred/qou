import QOU.Transcendental.MassTheory.FormCThermalInsertion.FormCc2EqRateMu1Insertion

/-!
# `FormCThermalInsertion`, step 5 of 8: `matsubara_winding_D3`

Bean `qou-l4t2`. Audit `docs/audits/2026-12-11-formc-thermal-insertion.md`. One archimedean step
per module (issue #12834). The overview is in `FormCThermalInsertion.lean`. No instance, no axiom,
nothing wired, no measured value.

Archimedean step: T3 matsubara_winding_D3
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCThermalInsertion

open Real MeasureTheory Set
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.FormCMellinOrder (planeNorm plane_linear thermalWinding_power deltaB3_eq_plane_linear)
open QOU.Archimedean.FormCTwoLoopStructure (mu1 formCc2)

/-- **Matsubara winding term in `D = 3`, `β = 1`.** For `n > 0`,
`∫₀^∞ (4πs)^{−3/2} e^{−n²/(4s)} ds/s = 1/(2π n³)`. -/
theorem matsubara_winding_D3 {n : ℝ} (hn : 0 < n) :
    ∫ s in Ioi (0 : ℝ), (4 * π * s) ^ (-((3 : ℝ) / 2)) * exp (-((n * 1) ^ 2 / (4 * s))) / s =
      1 / (2 * π * n ^ 3) := by
  have hΓ : Real.Gamma (3 / 2) = √π / 2 := by
    rw [show (3 / 2 : ℝ) = 1 / 2 + 1 by norm_num, Real.Gamma_add_one (by norm_num),
      Real.Gamma_one_half_eq]
    ring
  have hp : π ^ ((3 : ℝ) / 2) = π * √π := by
    rw [show (3 : ℝ) / 2 = 1 + 1 / 2 by norm_num, Real.rpow_add pi_pos, Real.rpow_one,
      Real.sqrt_eq_rpow]
  rw [thermalWinding_power (by norm_num) one_pos hn, hΓ]
  rw [show π * (1 : ℝ) ^ 2 = π by ring, hp,
    show n ^ (3 : ℝ) = n ^ (3 : ℕ) by exact_mod_cast Real.rpow_natCast n 3]
  have hs : √π ≠ 0 := (Real.sqrt_pos.mpr pi_pos).ne'
  have hπ : π ≠ 0 := pi_pos.ne'
  have hn' : n ≠ 0 := hn.ne'
  field_simp

end FormCThermalInsertion
end QOU.Archimedean
