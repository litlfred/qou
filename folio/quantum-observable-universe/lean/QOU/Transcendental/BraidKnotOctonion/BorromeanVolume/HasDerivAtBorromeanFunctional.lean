import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.ContinuousBorromeanFunctional

/-!
# `BorromeanVolume`, step 8 of 17: `hasDerivAt_borromeanFunctional`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanVolume` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot.FigureEightVolume

open Real

theorem hasDerivAt_borromeanFunctional {a : ℝ} (h1 : π / 2 < a) (h2 : a < π) :
    HasDerivAt borromeanFunctional
      (8 * Real.log (2 * Real.sin a)
        - 4 * Real.log (2 * Real.sin (2 * a - π))) a := by
  have hpi := Real.pi_pos
  have hc1 : HasDerivAt (fun a : ℝ => clausen (2 * a))
      (-Real.log (2 * Real.sin (2 * a / 2)) * 2) a := by
    have hd := hasDerivAt_clausen (θ := 2 * a) (by linarith) (by linarith)
    have hlin : HasDerivAt (fun a : ℝ => 2 * a) 2 a := by
      simpa using (hasDerivAt_id a).const_mul 2
    exact hd.comp a hlin
  have hc2 : HasDerivAt (fun a : ℝ => clausen (4 * a - 2 * π))
      (-Real.log (2 * Real.sin ((4 * a - 2 * π) / 2)) * 4) a := by
    have hd := hasDerivAt_clausen (θ := 4 * a - 2 * π)
      (by linarith) (by linarith)
    have hlin : HasDerivAt (fun a : ℝ => 4 * a - 2 * π) 4 a := by
      simpa using ((hasDerivAt_id a).const_mul 4).sub_const (2 * π)
    exact hd.comp a hlin
  have hsum := (hc1.const_mul (-4)).add hc2
  convert hsum using 1
  all_goals try (funext y; simp only [borromeanFunctional, Pi.add_apply]; done)
  rw [show (2:ℝ) * a / 2 = a by ring,
    show ((4:ℝ) * a - 2 * π) / 2 = 2 * a - π by ring]
  ring

end QOU.Knot.FigureEightVolume
