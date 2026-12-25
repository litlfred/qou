import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.Defs

/-!
# The square root of the root of unity

Archimedean step: T3 exp_mem_slitPlane

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Finset Filter Topology

theorem exp_mem_slitPlane {n : ℕ} (hn : 3 ≤ n) :
    Complex.exp (2 * Real.pi * Complex.I / n) ∈ Complex.slitPlane ∧
      Complex.exp (2 * Real.pi * Complex.I / n) ^ (1 / 2 : ℂ) = root n := by
  have hn' : (3 : ℝ) ≤ n := by exact_mod_cast hn
  have h0 : (0 : ℝ) < n := by linarith
  have e : 2 * Real.pi * Complex.I / n = ((2 * Real.pi / n : ℝ) : ℂ) * Complex.I := by
    push_cast
    ring
  have h1 : 2 * Real.pi / n < Real.pi := by
    rw [div_lt_iff₀ h0]
    nlinarith [Real.pi_pos]
  have h2 : 0 < 2 * Real.pi / n := by positivity
  have hl : Complex.log (Complex.exp (2 * Real.pi * Complex.I / n)) =
      2 * Real.pi * Complex.I / n := by
    rw [e]
    refine Complex.log_exp ?_ ?_ <;> simp only [Complex.im_ofReal_mul,
      Complex.I_im, mul_one] <;> linarith
  refine ⟨?_, ?_⟩
  · rw [Complex.mem_slitPlane_iff_arg]
    refine ⟨?_, Complex.exp_ne_zero _⟩
    rw [← Complex.log_im, hl, e]
    simp only [Complex.im_ofReal_mul, Complex.I_im, mul_one]
    exact h1.ne
  · rw [Complex.cpow_def_of_ne_zero (Complex.exp_ne_zero _), hl, root]
    congr 1
    ring

end QOU.HyperbolicVolume.TruncatedTetrahedron
