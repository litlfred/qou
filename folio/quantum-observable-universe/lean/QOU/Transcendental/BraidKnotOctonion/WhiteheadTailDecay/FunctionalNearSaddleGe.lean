import QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay.LogTwoSinMem

/-!
# `WhiteheadTailDecay`, step 16 of 17: `functional_near_saddle_ge`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadTailDecay.lean`.

Archimedean step: T3 functional_near_saddle_ge
-/

namespace QOU.Knot.WhiteheadInner
open Real QOU.Knot.FigureEightVolume

/-- **Saddle Lipschitz brick (generic).** -/
theorem functional_near_saddle_ge {u0 v0 h : ℝ} (hh0 : 0 ≤ h) (hh12 : h ≤ π / 24)
    (hu0π : |u0 - π| ≤ 2 * h) (hv0π : |v0 - π / 2| ≤ 2 * h) :
    4 * clausen (π / 2) - 8 * h ≤ whiteheadFunctional2 u0 v0 := by
  have hpi := Real.pi_pos
  obtain ⟨hu1, hu2⟩ := abs_le.mp hu0π
  obtain ⟨hv1, hv2⟩ := abs_le.mp hv0π
  have hA : |whiteheadFunctional2 π (π / 2) - whiteheadFunctional2 π v0| ≤ 2 * |π / 2 - v0| := by
    refine abs_sub_le_of_hasDerivAt (f := fun v => whiteheadFunctional2 π v)
      (f' := fun v => 2 * -Real.log (2 * Real.sin (v / 2))
        - 2 * (-Real.log (2 * Real.sin ((π + v) / 2)) * 1)) ?_ ?_
    · intro v hv
      have hvr : π / 2 - 2 * h ≤ v ∧ v ≤ π / 2 + 2 * h := by
        rcases Set.mem_uIcc.mp hv with h' | h' <;> constructor <;> linarith [h'.1, h'.2]
      have h1 := QOU.Knot.hasDerivAt_clausen (θ := v) (by linarith) (by linarith)
      have h2 := (QOU.Knot.hasDerivAt_clausen (θ := π + v) (by linarith) (by linarith)).comp v
        ((hasDerivAt_id v).const_add π)
      have := ((h1.const_mul 2).const_add (clausen π)).sub (h2.const_mul 2)
      simp only [Function.comp_def] at this
      first | exact this | simpa [whiteheadFunctional2, Function.comp_def] using this
    · intro v hv
      have hvr : π / 2 - 2 * h ≤ v ∧ v ≤ π / 2 + 2 * h := by
        rcases Set.mem_uIcc.mp hv with h' | h' <;> constructor <;> linarith [h'.1, h'.2]
      have hA1 := log_two_sin_mem (θ := v / 2) (by linarith) (by linarith)
      have hA2 := log_two_sin_mem (θ := (π + v) / 2) (by linarith) (by linarith)
      rw [abs_le]; constructor <;> linarith
  have hB : |whiteheadFunctional2 π v0 - whiteheadFunctional2 u0 v0| ≤ 2 * |π - u0| := by
    refine abs_sub_le_of_hasDerivAt (f := fun u => whiteheadFunctional2 u v0)
      (f' := fun u => -Real.log (2 * Real.sin (u / 2))
        - 2 * (-Real.log (2 * Real.sin ((u + v0) / 2)) * 1)) ?_ ?_
    · intro u hu
      have hur : π - 2 * h ≤ u ∧ u ≤ π + 2 * h := by
        rcases Set.mem_uIcc.mp hu with h' | h' <;> constructor <;> linarith [h'.1, h'.2]
      have h1 := QOU.Knot.hasDerivAt_clausen (θ := u) (by linarith) (by linarith)
      have h2 := (QOU.Knot.hasDerivAt_clausen (θ := u + v0) (by linarith) (by linarith)).comp u
        ((hasDerivAt_id u).add_const v0)
      have := (h1.add_const (2 * clausen v0)).sub (h2.const_mul 2)
      simp only [Function.comp_def] at this
      first | exact this | simpa [whiteheadFunctional2, Function.comp_def] using this
    · intro u hu
      have hur : π - 2 * h ≤ u ∧ u ≤ π + 2 * h := by
        rcases Set.mem_uIcc.mp hu with h' | h' <;> constructor <;> linarith [h'.1, h'.2]
      have hB1 := log_two_sin_mem (θ := u / 2) (by linarith) (by linarith)
      have hB2 := log_two_sin_mem (θ := (u + v0) / 2) (by linarith) (by linarith)
      rw [abs_le]; constructor <;> linarith
  have hsad := whiteheadFunctional2_saddle
  have e1 : |π / 2 - v0| ≤ 2 * h := by rw [abs_sub_comm]; exact hv0π
  have e2 : |π - u0| ≤ 2 * h := by rw [abs_sub_comm]; exact hu0π
  have hA' := (abs_le.mp hA).2
  have hB' := (abs_le.mp hB).2
  linarith

end QOU.Knot.WhiteheadInner
