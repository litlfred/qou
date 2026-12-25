import QOU.Transcendental.QCalculus.ExtendedBloch.ZNeOne

/-!
# The extended pre-Bloch group and Neumann's Proposition 2.5: `eq_log_of_slit`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-- Off the cut there is only one admissible logarithm, the principal one. -/
theorem eq_log_of_slit {u z : ℂ} (hu : exp u = z) (hi : |u.im| ≤ Real.pi) (hz : z ∈ slitPlane) :
    u = log z := by
  obtain ⟨h1, h2⟩ := abs_le.mp hi
  have key : ∀ s : ℝ, u.im = s → Real.cos s = -1 → Real.sin s = 0 → False := by
    intro s hs hc hsn
    have hre : z.re = -Real.exp u.re := by rw [← hu, exp_re, hs, hc]; ring
    have him : z.im = 0 := by rw [← hu, exp_im, hs, hsn, mul_zero]
    rcases hz with h | h
    · rw [hre] at h; linarith [Real.exp_pos u.re]
    · exact h him
  have h3 : u.im ≠ -Real.pi := fun h => key _ h (by simp) (by simp)
  rw [← hu, log_exp (lt_of_le_of_ne h1 (Ne.symm h3)) h2]

end ExtendedBloch
