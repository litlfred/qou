import BraidKnotOctonion.CyclotomicCl3OrbitSum
import Mathlib.NumberTheory.ZetaValues
import MathlibExt.Polylogarithm

/-!
# Archimedean `tsum` / `Real.cos` Specialisation of `CyclotomicCl3OrbitSum`

Preserves the analytic series evaluation
`∑_{k=1}^{N-1} ∑'_{m≥1} cos(2πkm/N) / m³ = -((N² - 1)/N²) · ζ(3)` behind the
`QOU/Transcendental/` boundary.

Archimedean step: T3 `sum_cos_roots_real`. The remaining 3 statement(s) of this file are one per module in the `CyclotomicCl3OrbitSumReal/` chain; import `QOU.Transcendental.BraidKnotOctonion.CyclotomicCl3OrbitSumReal.Cl3OrbitSumReal` for all of them.

-/

namespace QOU.Transcendental.BraidKnotOctonion.CyclotomicCl3OrbitSumReal

open QOU.BraidKnot.CyclotomicCl3OrbitSum

theorem sum_cos_roots_real (N m : ℕ) (hN : 1 ≤ N) :
    ∑ k ∈ Finset.range N, Real.cos (2 * Real.pi * k * m / N)
      = if N ∣ m then (N : ℝ) else 0 := by
  set z : ℂ := Complex.exp (2 * Real.pi * m / N * Complex.I) with hz
  have hterm : ∀ k : ℕ, Real.cos (2 * Real.pi * k * m / N) = (z ^ k).re := by
    intro k
    rw [hz, ← Complex.exp_nat_mul]
    have : (k : ℂ) * (2 * Real.pi * m / N * Complex.I)
        = ((2 * Real.pi * k * m / N : ℝ) : ℂ) * Complex.I := by
      push_cast; ring
    rw [this, Complex.exp_ofReal_mul_I_re]
  simp_rw [hterm]
  rw [← Complex.re_sum]
  by_cases hd : N ∣ m
  · obtain ⟨j, rfl⟩ := hd
    have hN0 : (N : ℂ) ≠ 0 := by exact_mod_cast (show N ≠ 0 by omega)
    have hz1 : z = 1 := by
      rw [hz, Complex.exp_eq_one_iff]
      refine ⟨j, ?_⟩
      push_cast
      field_simp
    simp [hz1]
  · have hN0 : (N : ℂ) ≠ 0 := by exact_mod_cast (show N ≠ 0 by omega)
    have hz1 : z ≠ 1 := by
      intro h
      rw [hz, Complex.exp_eq_one_iff] at h
      obtain ⟨n, hn⟩ := h
      have h2 : (m : ℂ) = n * N := by
        have hpi : (2 * (Real.pi : ℂ) * Complex.I) ≠ 0 := by
          simp [Real.pi_ne_zero, Complex.I_ne_zero]
        field_simp at hn
        linear_combination hn
      have h3 : (m : ℤ) = n * N := by exact_mod_cast h2
      apply hd
      have : (N : ℤ) ∣ (m : ℤ) := ⟨n, by rw [h3]; ring⟩
      exact_mod_cast this
    have hzN : z ^ N = 1 := by
      rw [hz, ← Complex.exp_nat_mul, Complex.exp_eq_one_iff]
      exact ⟨m, by push_cast; field_simp⟩
    rw [geom_sum_eq hz1, hzN]
    simp [hd]


end QOU.Transcendental.BraidKnotOctonion.CyclotomicCl3OrbitSumReal
