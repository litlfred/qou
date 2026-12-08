import QOU.Transcendental.BraidKnotOctonion.KashaevTailBound.CotTwoPiDivThree

/-!
# `KashaevTailBound`, step 6 of 22: `le_log_two_sin_secant`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevTailBound` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevTailBound.lean`.

Archimedean step: T3 le_log_two_sin_secant
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **Secant bound.**  `log(2 sin θ) ≥ (5π/6 − θ)/√3` on `[2π/3, 5π/6]`.
The left-hand counterpart of `log_two_sin_le_tangent`, and the reason the left
tail is Gaussian too. -/
theorem le_log_two_sin_secant {θ : ℝ} (h1 : 2 * π / 3 ≤ θ) (h2 : θ ≤ 5 * π / 6) :
    (5 * π / 6 - θ) / Real.sqrt 3 ≤ Real.log (2 * Real.sin θ) := by
  have hpi := Real.pi_pos
  have hs3 : (0 : ℝ) < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have h23 : (0 : ℝ) < 2 * π / 3 := by linarith
  have hstarpi : (5 : ℝ) * π / 6 < π := by linarith
  have hθ0 : 0 < θ := lt_of_lt_of_le h23 h1
  have hθpi : θ < π := lt_of_le_of_lt h2 hstarpi
  -- `v y = log(2 sin y) + (y − θ*)/√3`, with `v θ* = 0` and `v′ = cot y + 1/√3`
  have hv : ∀ x, 0 < x → x < π →
      HasDerivAt (fun y => Real.log (2 * Real.sin y) + (y - 5 * π / 6) / Real.sqrt 3)
        (Real.cos x / Real.sin x + 1 / Real.sqrt 3) x := by
    intro x hx0 hxpi
    have hA := MathlibExt.hasDerivAt_log_two_sin
      (ne_of_gt (Real.sin_pos_of_pos_of_lt_pi hx0 hxpi))
    have hB : HasDerivAt (fun y : ℝ => (y - 5 * π / 6) / Real.sqrt 3)
        (1 / Real.sqrt 3) x := by
      simpa using ((hasDerivAt_id x).sub_const (5 * π / 6)).div_const (Real.sqrt 3)
    exact hA.add hB
  have hvstar : Real.log (2 * Real.sin (5 * π / 6))
      + (5 * π / 6 - 5 * π / 6) / Real.sqrt 3 = 0 := by
    rw [sin_five_pi_div_six]; norm_num
  have hanti : AntitoneOn
      (fun y => Real.log (2 * Real.sin y) + (y - 5 * π / 6) / Real.sqrt 3)
      (Set.Icc θ (5 * π / 6)) := by
    refine antitoneOn_of_deriv_nonpos (convex_Icc _ _) ?_ ?_ ?_
    · intro x hx
      rw [Set.mem_Icc] at hx
      exact (hv x (lt_of_lt_of_le hθ0 hx.1)
        (lt_of_le_of_lt hx.2 hstarpi)).continuousAt.continuousWithinAt
    · intro x hx
      rw [interior_Icc, Set.mem_Ioo] at hx
      exact (hv x (lt_trans hθ0 hx.1)
        (lt_trans hx.2 hstarpi)).differentiableAt.differentiableWithinAt
    · intro x hx
      rw [interior_Icc, Set.mem_Ioo] at hx
      have hx0 : 0 < x := lt_trans hθ0 hx.1
      have hxpi : x < π := lt_trans hx.2 hstarpi
      rw [(hv x hx0 hxpi).deriv]
      -- `cot x ≤ cot(2π/3) = −1/√3`, since `x ≥ 2π/3` and `cot` is antitone
      have hx23 : 2 * π / 3 ≤ x := le_trans h1 (le_of_lt hx.1)
      have hcot := cot_antitoneOn (c := 2 * π / 3) (d := x) h23 hxpi
        (Set.mem_Icc.mpr ⟨le_rfl, hx23⟩) (Set.mem_Icc.mpr ⟨hx23, le_rfl⟩) hx23
      dsimp only at hcot
      rw [cot_two_pi_div_three] at hcot
      linarith
  have hle := hanti (Set.mem_Icc.mpr ⟨le_rfl, h2⟩)
    (Set.mem_Icc.mpr ⟨h2, le_rfl⟩) h2
  dsimp only at hle
  rw [hvstar] at hle
  have hrw : (5 * π / 6 - θ) / Real.sqrt 3 = -((θ - 5 * π / 6) / Real.sqrt 3) := by
    ring
  rw [hrw]
  linarith

end QOU.Knot.FigureEightVolume
