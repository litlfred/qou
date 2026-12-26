import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.Defs

/-!
# Quantum integers at a root of unity

Archimedean step: T3 root_pow_sub

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Finset Filter Topology

theorem root_pow_sub (n j : ℕ) :
    root n ^ j - (root n ^ j)⁻¹ = Complex.I * (2 * Real.sin (Real.pi * j / n) : ℝ) := by
  rw [root, ← Complex.exp_nat_mul, ← Complex.exp_neg,
    show (j : ℂ) * (Real.pi * Complex.I / n) = ((Real.pi * j / n : ℝ) : ℂ) * Complex.I by
      push_cast; ring, ← neg_mul, Complex.exp_mul_I, Complex.exp_mul_I]
  push_cast
  rw [Complex.cos_neg, Complex.sin_neg]
  ring

end QOU.HyperbolicVolume.TruncatedTetrahedron
