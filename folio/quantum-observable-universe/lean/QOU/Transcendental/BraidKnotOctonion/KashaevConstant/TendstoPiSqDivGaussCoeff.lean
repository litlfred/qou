import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.TendstoGaussCoeffZero

/-!
# `KashaevConstant`, step 5 of 37: `tendsto_pi_sq_div_gaussCoeff`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T2 tendsto_pi_sq_div_gaussCoeff
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

/-- `π²/a_N → ∞`. -/
theorem tendsto_pi_sq_div_gaussCoeff :
    Tendsto (fun N : ℕ => π ^ 2 / kashaevGaussCoeff N (5 * N / 6)) atTop atTop := by
  have hpos : ∀ᶠ N : ℕ in atTop, 0 < kashaevGaussCoeff N (5 * N / 6) := by
    filter_upwards [eventually_ge_atTop 6] with N hN; exact gaussCoeff_pos hN
  have h := (tendsto_inv_nhdsGT_zero.comp
    (tendsto_nhdsWithin_iff.mpr ⟨tendsto_gaussCoeff_zero, hpos⟩))
  exact (h.const_mul_atTop (by positivity : (0 : ℝ) < π ^ 2)).congr fun N => by
    simp [Function.comp, div_eq_mul_inv]

end QOU.Knot.FigureEightVolume
