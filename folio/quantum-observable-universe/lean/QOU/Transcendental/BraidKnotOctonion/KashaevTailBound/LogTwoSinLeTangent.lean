import QOU.Transcendental.BraidKnotOctonion.KashaevTailBound.CotAntitoneOn

/-!
# `KashaevTailBound`, step 2 of 22: `log_two_sin_le_tangent`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevTailBound` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevTailBound.lean`.

Archimedean step: T3 log_two_sin_le_tangent
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-! ## Part 2 — the tangent and secant bounds at `θ* = 5π/6` -/

/-- **Tangent bound (concavity).**  `log(2 sin θ) ≤ −√3 (θ − 5π/6)` on `(0, π)`.
Equality exactly at `θ*`; this is the whole source of the right tail's
Gaussian decay. -/
theorem log_two_sin_le_tangent {θ : ℝ} (h0 : 0 < θ) (hπ : θ < π) :
    Real.log (2 * Real.sin θ) ≤ -Real.sqrt 3 * (θ - 5 * π / 6) := by
  have hpi := Real.pi_pos
  have hs3 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have hs3nn : (0 : ℝ) ≤ Real.sqrt 3 := Real.sqrt_nonneg 3
  have hcotstar : Real.cos (5 * π / 6) / Real.sin (5 * π / 6) = -Real.sqrt 3 :=
    cot_five_pi_div_six
  have hstar0 : (0 : ℝ) < 5 * π / 6 := by linarith
  have hstarpi : (5 : ℝ) * π / 6 < π := by linarith
  -- `u θ = log(2 sin θ) + √3 (θ − θ*)`, with `u θ* = 0` and `u′ = cot θ + √3`
  have hu : ∀ x, 0 < x → x < π →
      HasDerivAt (fun y => Real.log (2 * Real.sin y) + Real.sqrt 3 * (y - 5 * π / 6))
        (Real.cos x / Real.sin x + Real.sqrt 3) x := by
    intro x hx0 hxpi
    have h1 := MathlibExt.hasDerivAt_log_two_sin
      (ne_of_gt (Real.sin_pos_of_pos_of_lt_pi hx0 hxpi))
    have h2 : HasDerivAt (fun y : ℝ => Real.sqrt 3 * (y - 5 * π / 6)) (Real.sqrt 3) x := by
      simpa using ((hasDerivAt_id x).sub_const (5 * π / 6)).const_mul (Real.sqrt 3)
    exact h1.add h2
  have hustar : Real.log (2 * Real.sin (5 * π / 6))
      + Real.sqrt 3 * (5 * π / 6 - 5 * π / 6) = 0 := by
    rw [sin_five_pi_div_six]; norm_num
  rcases le_total θ (5 * π / 6) with hle | hle
  · -- rising up to `θ*`
    have hmono : MonotoneOn
        (fun y => Real.log (2 * Real.sin y) + Real.sqrt 3 * (y - 5 * π / 6))
        (Set.Icc θ (5 * π / 6)) := by
      refine monotoneOn_of_deriv_nonneg (convex_Icc _ _) ?_ ?_ ?_
      · intro x hx
        rw [Set.mem_Icc] at hx
        exact (hu x (lt_of_lt_of_le h0 hx.1)
          (lt_of_le_of_lt hx.2 hstarpi)).continuousAt.continuousWithinAt
      · intro x hx
        rw [interior_Icc, Set.mem_Ioo] at hx
        exact (hu x (lt_trans h0 hx.1)
          (lt_trans hx.2 hstarpi)).differentiableAt.differentiableWithinAt
      · intro x hx
        rw [interior_Icc, Set.mem_Ioo] at hx
        have hx0 : 0 < x := lt_trans h0 hx.1
        have hxpi : x < π := lt_trans hx.2 hstarpi
        rw [(hu x hx0 hxpi).deriv]
        have hanti := cot_antitoneOn (c := x) (d := 5 * π / 6) hx0 hstarpi
          (Set.mem_Icc.mpr ⟨le_rfl, le_of_lt hx.2⟩)
          (Set.mem_Icc.mpr ⟨le_of_lt hx.2, le_rfl⟩) (le_of_lt hx.2)
        dsimp only at hanti
        rw [hcotstar] at hanti
        linarith
    have := hmono (Set.mem_Icc.mpr ⟨le_rfl, hle⟩)
      (Set.mem_Icc.mpr ⟨hle, le_rfl⟩) hle
    dsimp only at this
    rw [hustar] at this
    linarith
  · -- falling after `θ*`
    have hanti : AntitoneOn
        (fun y => Real.log (2 * Real.sin y) + Real.sqrt 3 * (y - 5 * π / 6))
        (Set.Icc (5 * π / 6) θ) := by
      refine antitoneOn_of_deriv_nonpos (convex_Icc _ _) ?_ ?_ ?_
      · intro x hx
        rw [Set.mem_Icc] at hx
        exact (hu x (lt_of_lt_of_le hstar0 hx.1)
          (lt_of_le_of_lt hx.2 hπ)).continuousAt.continuousWithinAt
      · intro x hx
        rw [interior_Icc, Set.mem_Ioo] at hx
        exact (hu x (lt_trans hstar0 hx.1)
          (lt_trans hx.2 hπ)).differentiableAt.differentiableWithinAt
      · intro x hx
        rw [interior_Icc, Set.mem_Ioo] at hx
        have hx0 : 0 < x := lt_trans hstar0 hx.1
        have hxpi : x < π := lt_trans hx.2 hπ
        rw [(hu x hx0 hxpi).deriv]
        have hmono := cot_antitoneOn (c := 5 * π / 6) (d := x) hstar0 hxpi
          (Set.mem_Icc.mpr ⟨le_rfl, le_of_lt hx.1⟩)
          (Set.mem_Icc.mpr ⟨le_of_lt hx.1, le_rfl⟩) (le_of_lt hx.1)
        dsimp only at hmono
        rw [hcotstar] at hmono
        linarith
    have := hanti (Set.mem_Icc.mpr ⟨le_rfl, hle⟩)
      (Set.mem_Icc.mpr ⟨hle, le_rfl⟩) hle
    dsimp only at this
    rw [hustar] at this
    linarith

end QOU.Knot.FigureEightVolume
