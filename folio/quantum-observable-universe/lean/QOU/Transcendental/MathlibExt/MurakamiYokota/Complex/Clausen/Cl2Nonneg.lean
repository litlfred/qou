import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.Clausen.Cl2LtOfMem

/-!
# The maximum of the Clausen function: `Cl_2_nonneg`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `Cl_2_nonneg`
-/

set_option autoImplicit false

open Filter Topology Set ClausenFunctionMathlibFiller

namespace MathlibExt.MurakamiYokota

theorem Cl_2_nonneg {t : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ Real.pi) : 0 ≤ Cl_2 t := by
  have hpi := Real.pi_pos
  have hd : ∀ s ∈ Ioo 0 Real.pi, HasDerivAt Cl_2 (-Real.log (2 * Real.sin (s / 2))) s :=
    fun s hs => QOU.Knot.hasDerivAt_Cl_2_series hs.1 (by linarith [hs.2])
  have hs3 : ∀ s, 0 < s → s < Real.pi → 0 < Real.sin (s / 2) := fun s a b =>
      Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  rcases le_total t (Real.pi / 3) with h | h
  · rw [← Cl_2_zero]
    refine monotoneOn_of_deriv_nonneg (convex_Icc 0 (Real.pi / 3))
      QOU.Knot.continuous_Cl_2.continuousOn (fun s hs => ?_) (fun s hs => ?_)
      ⟨le_rfl, by positivity⟩ ⟨h0, h⟩ h0
    · rw [interior_Icc] at hs
      exact (hd s ⟨hs.1, by linarith [hs.2]⟩).differentiableAt.differentiableWithinAt
    · rw [interior_Icc] at hs
      rw [(hd s ⟨hs.1, by linarith [hs.2]⟩).deriv]
      have h2 : Real.sin (s / 2) < Real.sin (Real.pi / 6) :=
        Real.sin_lt_sin_of_lt_of_le_pi_div_two (by linarith [hs.1]) (by linarith)
          (by linarith [hs.2])
      rw [Real.sin_pi_div_six] at h2
      have := hs3 s hs.1 (by linarith [hs.2])
      exact neg_nonneg.2 (Real.log_nonpos (by linarith) (by linarith))
  · rw [← Cl_2_pi]
    refine antitoneOn_of_deriv_nonpos (convex_Icc (Real.pi / 3) Real.pi)
      QOU.Knot.continuous_Cl_2.continuousOn (fun s hs => ?_) (fun s hs => ?_)
      ⟨h, h1⟩ ⟨by linarith, le_rfl⟩ h1
    · rw [interior_Icc] at hs
      exact (hd s ⟨by linarith [hs.1], hs.2⟩).differentiableAt.differentiableWithinAt
    · rw [interior_Icc] at hs
      rw [(hd s ⟨by linarith [hs.1], hs.2⟩).deriv]
      have h2 : Real.sin (Real.pi / 6) < Real.sin (s / 2) :=
        Real.sin_lt_sin_of_lt_of_le_pi_div_two (by linarith) (by linarith [hs.2])
          (by linarith [hs.1])
      rw [Real.sin_pi_div_six] at h2
      exact neg_nonpos.2 (Real.log_nonneg (by linarith))

end MathlibExt.MurakamiYokota
