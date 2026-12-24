import QOU.Transcendental.QCalculus.ExtendedBloch.ComboZero

/-!
# The lifted five-term relation is the most general lift: `inV_of_altSum`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-- **The lifted five-term relation is the most general lift** of the five-term relation that
is a functional equation for the Rogers dilogarithm modulo `π²`. -/
theorem inV_of_altSum {p q : Fin 5 → ℤ}
    (h : ∀ x y, FTplus x y → altSum (shift p q (zeroLift x y)) = 0) : InV p q := by
  let k : Fin 5 → ℤ := ![q 0 - q 2 + q 3 + p 4, -q 1 + q 2 - q 3, p 0 - q 3 + q 4,
    -p 1 + p 3 + q 3 - p 4 - q 4, p 2 - p 3 + p 4]
  have hk : ∀ i, k i = 0 := by
    refine combo_zero fun x y hxy => ?_
    have h1 := h x y hxy
    rw [altSum_shift_zeroLift hxy] at h1
    obtain ⟨n, hn⟩ := cls_eq_zero h1
    have h2 : combo k x y = (-n : ℤ) * (2 * Real.pi * I) := by
      have hpi : (Real.pi : ℂ) ≠ 0 := ofReal_ne_zero.mpr Real.pi_ne_zero
      have h3 : (Real.pi * I / 2 : ℂ) * combo k x y
          = (Real.pi * I / 2) * ((-n : ℤ) * (2 * Real.pi * I)) := by
        have h4 : (Real.pi * I / 2 : ℂ) * combo k x y = n * (Real.pi : ℂ) ^ 2 := by
          rw [← hn]
          simp only [combo, k]
          simp
        rw [h4]
        push_cast
        linear_combination (n : ℂ) * (Real.pi : ℂ) ^ 2 * I_sq
      exact mul_left_cancel₀ (div_ne_zero (mul_ne_zero hpi I_ne_zero) two_ne_zero) h3
    rw [h2, exp_int_mul_two_pi_mul_I]
  have e0 : q 0 - q 2 + q 3 + p 4 = 0 := hk 0
  have e1 : -q 1 + q 2 - q 3 = 0 := hk 1
  have e2 : p 0 - q 3 + q 4 = 0 := hk 2
  have e3 : -p 1 + p 3 + q 3 - p 4 - q 4 = 0 := hk 3
  have e4 : p 2 - p 3 + p 4 = 0 := hk 4
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> omega

end ExtendedBloch
