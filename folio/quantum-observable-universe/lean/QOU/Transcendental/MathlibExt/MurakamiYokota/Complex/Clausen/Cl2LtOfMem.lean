import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.Clausen.ImCLiTwoExp

/-!
# The maximum of the Clausen function: `Cl_2_lt_of_mem`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `Cl_2_lt_of_mem`
-/

set_option autoImplicit false

open Filter Topology Set ClausenFunctionMathlibFiller

namespace MathlibExt.MurakamiYokota

theorem Cl_2_lt_of_mem {t : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ Real.pi) (h : t ≠ Real.pi / 3) :
    Cl_2 t < Cl_2 (Real.pi / 3) := by
  have hpi := Real.pi_pos
  have hd : ∀ s ∈ Ioo 0 Real.pi, HasDerivAt Cl_2 (-Real.log (2 * Real.sin (s / 2))) s :=
    fun s hs => QOU.Knot.hasDerivAt_Cl_2_series hs.1 (by linarith [hs.2])
  rcases lt_or_gt_of_ne h with h | h
  · refine strictMonoOn_of_deriv_pos (convex_Icc 0 (Real.pi / 3))
      QOU.Knot.continuous_Cl_2.continuousOn (fun s hs => ?_) ⟨h0, h.le⟩
      ⟨by positivity, le_rfl⟩ h
    rw [interior_Icc] at hs
    rw [(hd s ⟨hs.1, by linarith [hs.2]⟩).deriv]
    have h2 : Real.sin (s / 2) < Real.sin (Real.pi / 6) :=
      Real.sin_lt_sin_of_lt_of_le_pi_div_two (by linarith [hs.1]) (by linarith)
        (by linarith [hs.2])
    have h3 : 0 < Real.sin (s / 2) :=
      Real.sin_pos_of_pos_of_lt_pi (by linarith [hs.1]) (by linarith [hs.2])
    rw [Real.sin_pi_div_six] at h2
    exact neg_pos.2 (Real.log_neg (by linarith) (by linarith))
  · refine strictAntiOn_of_deriv_neg (convex_Icc (Real.pi / 3) Real.pi)
      QOU.Knot.continuous_Cl_2.continuousOn (fun s hs => ?_) ⟨le_rfl, by linarith⟩ ⟨h.le, h1⟩ h
    rw [interior_Icc] at hs
    rw [(hd s ⟨by linarith [hs.1], hs.2⟩).deriv]
    have h2 : Real.sin (Real.pi / 6) < Real.sin (s / 2) :=
      Real.sin_lt_sin_of_lt_of_le_pi_div_two (by linarith) (by linarith [hs.2])
        (by linarith [hs.1])
    rw [Real.sin_pi_div_six] at h2
    exact neg_neg_of_pos (Real.log_pos (by linarith))

end MathlibExt.MurakamiYokota
