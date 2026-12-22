import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1RootOfUnityKashaev.KpointBeltFused
import BraidKnotOctonion.WhiteheadLemma1RootOfUnity
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLinkScaffold

/-!
# `WhiteheadLemma1RootOfUnityKashaev`, step 4 of 12: `kpoint_clasp_num`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1RootOfUnityKashaev` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 kpoint_clasp_num
-/

namespace QOU.Knot.FigureEightVolume
open Real Complex

/-- One clasp numerator factor is `(2 sin(mπ/N))²`. -/
theorem kpoint_clasp_num {N : ℕ} (hN : 1 ≤ N) (m : ℤ) :
    (1 - Complex.exp (((π / N : ℝ) : ℂ) * I) ^ (2 * ((N : ℤ) - m))) *
        (1 - Complex.exp (((π / N : ℝ) : ℂ) * I) ^ (2 * m))
      = (((2 * Real.sin (m * (π / N))) ^ 2 : ℝ) : ℂ) := by
  have hN0 : (N : ℝ) ≠ 0 := by positivity
  set x : ℝ := m * (π / N)
  rw [kpoint_zpow, kpoint_zpow]
  have h1 : Complex.exp ((((2 * ((N : ℤ) - m) : ℤ) * (π / N) : ℝ) : ℂ) * I)
      = Complex.exp (-(2 * (x : ℂ)) * I) := by
    have hsplit : ((((2 * ((N : ℤ) - m) : ℤ) * (π / N) : ℝ) : ℂ) * I)
        = -(2 * (x : ℂ)) * I + (((2 * π * (1 : ℤ)) : ℝ) : ℂ) * I := by
      simp only [x]; push_cast
      have hNc : (N : ℂ) ≠ 0 := by exact_mod_cast hN0
      field_simp
      ring
    rw [hsplit, Complex.exp_add, exp_two_pi_int 1 _ rfl, mul_one]
  have h2 : Complex.exp ((((2 * m : ℤ) * (π / N) : ℝ) : ℂ) * I)
      = Complex.exp (2 * (x : ℂ) * I) := by
    congr 1; simp only [x]; push_cast; ring
  rw [h1, h2]
  push_cast
  rw [Complex.sin]
  have h3 : Complex.exp (-(x : ℂ) * I) * Complex.exp ((x : ℂ) * I) = 1 := by
    rw [← Complex.exp_add]; simp
  have e1 : Complex.exp (-(2 * (x : ℂ)) * I) = Complex.exp (-(x : ℂ) * I) ^ 2 := by
    rw [← Complex.exp_nat_mul]; ring_nf
  have e2 : Complex.exp (2 * (x : ℂ) * I) = Complex.exp ((x : ℂ) * I) ^ 2 := by
    rw [← Complex.exp_nat_mul]; ring_nf
  rw [e1, e2]
  set a := Complex.exp (-(x : ℂ) * I)
  set b := Complex.exp ((x : ℂ) * I)
  linear_combination (a * b - 1) * h3 + (-(a - b) ^ 2) * Complex.I_sq
end QOU.Knot.FigureEightVolume
