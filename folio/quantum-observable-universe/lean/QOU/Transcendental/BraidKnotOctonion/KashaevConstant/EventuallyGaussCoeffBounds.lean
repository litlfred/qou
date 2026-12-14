import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.EventuallyAbsKashaevSubModel

/-!
# `KashaevConstant`, step 26 of 37: `eventually_gaussCoeff_bounds`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T3 eventually_gaussCoeff_bounds
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

/-! ## Each relative error tends to zero -/

/-- `Φ_N = N·e^{−N^{1/4}/2}`. -/
noncomputable def winPhi (N : ℕ) : ℝ := (N : ℝ) * Real.exp (-((N : ℝ) ^ ((1 : ℝ) / 4) / 2))

theorem eventually_gaussCoeff_bounds :
    ∀ᶠ N : ℕ in atTop, 4 ≤ (N : ℝ) * kashaevGaussCoeff N (5 * N / 6)
      ∧ kashaevGaussCoeff N (5 * N / 6) ≤ 1 := by
  have h3 : (4 : ℝ) < π * Real.sqrt 3 := by
    have hs : (1.7 : ℝ) < Real.sqrt 3 := by
      rw [Real.lt_sqrt (by norm_num)]; norm_num
    nlinarith [Real.pi_gt_three]
  filter_upwards [tendsto_N_mul_gaussCoeff.eventually (eventually_ge_nhds h3),
    tendsto_gaussCoeff_zero.eventually (eventually_le_nhds (by norm_num : (0 : ℝ) < 1))]
    with N h1 h2
  exact ⟨h1, h2⟩

end QOU.Knot.FigureEightVolume
