import QOU.Transcendental.QCalculus.ExtendedBloch.IsLiftExpA

/-!
# Analytic continuation of the lifted five-term sum: `IsLift.exp_b`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

theorem IsLift.exp_b {w : ℂ × ℂ × ℂ} (h : IsLift w) :
    exp (2 * w.2.2) = ((1 - w.1) ^ 2)⁻¹ := by
  obtain ⟨-, h1, -, q, hq⟩ := h
  have h1' : 1 - w.1 ≠ 0 := sub_ne_zero.mpr (Ne.symm h1)
  rw [hq, mul_add, exp_add, two_mul, exp_add, exp_neg, exp_log h1',
    show 2 * (q * ((Real.pi : ℂ) * I)) = q * (2 * Real.pi * I) by ring, exp_int_mul_two_pi_mul_I]
  rw [mul_one, ← mul_inv, sq]

end ExtendedBloch
