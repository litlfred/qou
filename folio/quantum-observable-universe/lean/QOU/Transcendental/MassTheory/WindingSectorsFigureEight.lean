import Mathlib.Analysis.PSeries
import QOU.LiftingDescent.QuToQou
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume.VOL41EqVolFigure8

/-!
# The winding sectors of the volume of the figure-eight knot

The volume of the figure-eight knot is `2 Cl₂(π/3) = Σ_{n ≥ 1} 2 sin(nπ/3)/n²`, the sum of the
contributions of the `n`-th powers of the shape parameter `e^{iπ/3}` to the dilogarithm. The terms with
`3 ∣ n` are zero. The Kummer obstruction of Bring's surface at level `n` is the class of `-6` in `ℤ/n`,
which is not zero at `n = 9`. So a non-zero obstruction at level `n` does not give a non-zero `n`-th
contribution.

Archimedean step: T2 figureEight_windingSectors
-/

namespace QOU.MassTheory.WindingSectors

open QOU.Knot.FigureEightVolume ClausenFunctionMathlibFiller

/-- The contribution of the `n`-th powers of the shape parameters to the volume of the figure-eight knot. -/
noncomputable def windingSector (n : ℕ) : ℝ := 2 * (Real.sin (n * (Real.pi / 3)) / (n : ℝ) ^ 2)

/-- **A non-zero Kummer class does not give a non-zero contribution to the volume.** The winding sectors
sum to the volume of the figure-eight knot, they vanish at every multiple of `3`, and at each of those
levels from `9` on the Kummer class of Bring's surface is not zero. -/
theorem figureEight_windingSectors :
    HasSum windingSector VOL_4_1 ∧ (∀ k, windingSector (3 * k) = 0) ∧
      ∀ k ≥ 3, ((-6 : ℤ) : ZMod (3 * k)) ≠ 0 := by
  have hz : ∀ k, windingSector (3 * k) = 0 := fun k => by
    rw [windingSector, show ((3 * k : ℕ) : ℝ) * (Real.pi / 3) = k * Real.pi by push_cast; ring,
      Real.sin_nat_mul_pi, zero_div, mul_zero]
  have hs : Summable fun k : ℕ => Real.sin (((k : ℝ) + 1) * (Real.pi / 3)) / ((k : ℝ) + 1) ^ 2 := by
    have hb : Summable fun k : ℕ => 1 / ((k + 1 : ℕ) : ℝ) ^ 2 :=
      (summable_nat_add_iff 1).2 (Real.summable_one_div_nat_pow.2 one_lt_two)
    refine hb.of_norm_bounded fun k => ?_
    rw [Real.norm_eq_abs, abs_div, abs_of_nonneg (sq_nonneg ((k : ℝ) + 1)), Nat.cast_add_one]
    exact div_le_div_of_nonneg_right (Real.abs_sin_le_one _) (sq_nonneg _)
  have h0 : windingSector 0 = 0 := hz 0
  have hv : HasSum (fun k : ℕ => windingSector (k + 1)) VOL_4_1 := by
    have h1 := hs.hasSum.mul_left 2
    rw [VOL_4_1, Cl_2]
    refine h1.congr_fun ?_
    intro k
    rw [windingSector, Nat.cast_add_one]
  refine ⟨?_, hz, fun k hk h => ?_⟩
  · have h2 := (hasSum_nat_add_iff (f := windingSector) 1).1 hv
    rwa [Finset.sum_range_one, h0, add_zero] at h2
  · have h2 := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).1 h
    have h3 := Int.le_of_dvd (by norm_num) (Int.dvd_neg.1 h2)
    push_cast at h3
    omega

end QOU.MassTheory.WindingSectors
