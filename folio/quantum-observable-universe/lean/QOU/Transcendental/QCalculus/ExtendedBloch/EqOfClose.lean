import QOU.Transcendental.QCalculus.ExtendedBloch.IsLiftExpB

/-!
# Analytic continuation of the lifted five-term sum: `eq_of_close`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-- Two logarithms of the same number up to sign that are close to each other are equal. -/
theorem eq_of_close {u v : ℂ} (h : exp (2 * u) = exp (2 * v)) (hc : ‖u - v‖ < 2) : u = v := by
  obtain ⟨n, hn⟩ := exp_eq_exp_iff_exists_int.mp h
  have h1 : u - v = n * (Real.pi * I) := by linear_combination hn / 2
  have h2 : ‖u - v‖ = |(n : ℝ)| * Real.pi := by
    rw [h1, norm_mul, norm_mul, norm_I, mul_one, norm_intCast, norm_real, Real.norm_eq_abs,
      abs_of_pos Real.pi_pos]
  have h3 : n = 0 := by
    by_contra hne
    have : (1 : ℝ) ≤ |(n : ℝ)| := by exact_mod_cast Int.one_le_abs hne
    nlinarith [Real.two_le_pi]
  rw [h3] at h1
  simpa [sub_eq_zero] using h1

end ExtendedBloch
