import QOU.Transcendental.MassTheory.Li2ZetaSixSeries.SummableSinDivSq

/-!
# `Li2ZetaSixSeries`, step 3 of 4: `hasSum_sin_pi_div_three`

Split from `QOU.Transcendental.MassTheory.Li2ZetaSixSeries` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Li2ZetaSixSeries.lean`.

Archimedean step: T2 hasSum_sin_pi_div_three
-/

namespace QOU.Archimedean.Fig8Motive

open Real Complex

/-- **Imaginary part.** `Σ_{n≥1} sin(nπ/3)/n² = Vol(4₁)/2`. -/
theorem hasSum_sin_pi_div_three :
    HasSum (fun n : ℕ => 1 / (n : ℝ) ^ 2 * Real.sin (n * (π / 3)))
      (QOU.Knot.FigureEightVolume.VOL_4_1 / 2) := by
  set g : ℕ → ℝ := fun n => 1 / (n : ℝ) ^ 2 * Real.sin (n * (π / 3)) with hg
  have hshift : (fun k : ℕ => g (k + 1))
      = fun k : ℕ => Real.sin ((k + 1) * (π / 3)) / ((k : ℝ) + 1) ^ 2 := by
    ext k; simp only [hg]; push_cast; ring
  have hsum : Summable (fun k : ℕ => g (k + 1)) :=
    (summable_nat_add_iff 1).mpr (summable_sin_div_sq (π / 3))
  have h1 : HasSum (fun k : ℕ => g (k + 1)) (ClausenFunctionMathlibFiller.Cl_2 (π / 3)) := by
    unfold ClausenFunctionMathlibFiller.Cl_2
    rw [← hshift]
    exact hsum.hasSum
  have hv : QOU.Knot.FigureEightVolume.VOL_4_1 / 2 = ClausenFunctionMathlibFiller.Cl_2 (π / 3) := by
    rw [QOU.Knot.FigureEightVolume.VOL_4_1]; ring
  rw [hv]
  have h0 : ∑ i ∈ Finset.range 1, g i = 0 := by simp [hg]
  have := (hasSum_nat_add_iff' 1).mp (by rw [h0, sub_zero]; exact h1)
  exact this

end QOU.Archimedean.Fig8Motive
