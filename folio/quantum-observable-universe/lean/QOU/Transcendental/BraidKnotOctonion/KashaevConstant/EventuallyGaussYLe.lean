import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.OneAddGeomLe

/-!
# `KashaevConstant`, step 28 of 37: `eventually_gaussY_le`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T3 eventually_gaussY_le
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

theorem eventually_gaussY_le :
    ∀ᶠ N : ℕ in atTop,
      Real.exp (-kashaevGaussCoeff N (5 * N / 6) * ((winW N : ℝ) + 1) ^ 2 / 4)
        * (1 + 2 * Real.exp (-kashaevGaussCoeff N (5 * N / 6) / 4)
             / (1 - Real.exp (-kashaevGaussCoeff N (5 * N / 6) / 4)))
      ≤ 5 * winPhi N := by
  filter_upwards [eventually_gaussCoeff_bounds, eventually_winW_sq_ge, eventually_ge_atTop 6]
    with N ⟨h4, h1⟩ hsq hN
  set a := kashaevGaussCoeff N (5 * N / 6) with ha
  have hNR : (1 : ℝ) ≤ N := by exact_mod_cast (by omega : 1 ≤ N)
  have hapos : 0 < a := gaussCoeff_pos hN
  have hg := one_add_geom_le (x := a / 4) (by positivity)
  rw [show -(a / 4) = -a / 4 by ring] at hg
  have hg2 : 3 + 2 / (a / 4) ≤ 5 * N := by
    have e : 2 / (a / 4) = 8 / a := by field_simp; ring
    have : 8 / a ≤ 2 * N := by rw [div_le_iff₀ hapos]; nlinarith
    rw [e]; linarith
  -- exponent
  have hexp : -a * ((winW N : ℝ) + 1) ^ 2 / 4 ≤ -((N : ℝ) ^ ((1 : ℝ) / 4) / 2) := by
    have hW0 : (0 : ℝ) ≤ winW N := Nat.cast_nonneg _
    have hNpos : (0 : ℝ) < N := by linarith
    have : (N : ℝ) ^ ((1 : ℝ) / 4) / 2 ≤ a * ((winW N : ℝ) + 1) ^ 2 / 4 := by
      refine hsq.trans ?_
      rw [div_le_iff₀ hNpos]
      have : (winW N : ℝ) * (winW N + 1) ≤ ((winW N : ℝ) + 1) ^ 2 := by nlinarith
      nlinarith
    linarith
  unfold winPhi
  calc Real.exp (-a * ((winW N : ℝ) + 1) ^ 2 / 4) * (1 + 2 * Real.exp (-a / 4) / (1 - Real.exp (-a / 4)))
      ≤ Real.exp (-((N : ℝ) ^ ((1 : ℝ) / 4) / 2)) * (5 * N) :=
        mul_le_mul (Real.exp_le_exp.mpr hexp) (hg.trans hg2)
          (by have := Real.exp_pos (-a / 4)
              have hd : 0 < 1 - Real.exp (-a / 4) := by
                have := sub_pos.2 (Real.exp_lt_one_iff.2 (neg_lt_zero.2 (by positivity : (0:ℝ) < a / 4)))
                rwa [show -(a / 4) = -a / 4 by ring] at this
              positivity) (Real.exp_pos _).le
    _ = 5 * ((N : ℝ) * Real.exp (-((N : ℝ) ^ ((1 : ℝ) / 4) / 2))) := by ring

end QOU.Knot.FigureEightVolume
