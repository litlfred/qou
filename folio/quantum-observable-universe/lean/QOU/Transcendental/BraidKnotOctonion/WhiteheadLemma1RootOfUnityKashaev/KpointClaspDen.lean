import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1RootOfUnityKashaev.KpointClaspNum
import BraidKnotOctonion.WhiteheadLemma1RootOfUnity
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLinkScaffold

/-!
# `WhiteheadLemma1RootOfUnityKashaev`, step 5 of 12: `kpoint_clasp_den`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1RootOfUnityKashaev` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 kpoint_clasp_den
-/

namespace QOU.Knot.FigureEightVolume
open Real Complex

/-- One clasp denominator factor: `1/(1 − e^{2iφ}) = i·e^{−iφ}/(2 sin φ)`. -/
theorem kpoint_clasp_den {N : ℕ} (m : ℤ) (hsin : Real.sin (m * (π / N)) ≠ 0) :
    1 / (1 - Complex.exp (((π / N : ℝ) : ℂ) * I) ^ (2 * m))
      = (I * Complex.exp (-(((m * (π / N) : ℝ) : ℂ)) * I)) / (((2 * Real.sin (m * (π / N))) : ℝ) : ℂ) := by
  set x : ℝ := m * (π / N)
  rw [kpoint_zpow]
  have h2 : Complex.exp ((((2 * m : ℤ) * (π / N) : ℝ) : ℂ) * I)
      = Complex.exp ((x : ℂ) * I) ^ 2 := by
    rw [← Complex.exp_nat_mul]; congr 1; simp only [x]; push_cast; ring
  rw [h2]
  have h3 : Complex.exp (-(x : ℂ) * I) * Complex.exp ((x : ℂ) * I) = 1 := by
    rw [← Complex.exp_add]; simp
  have hsC : Complex.sin (x : ℂ) ≠ 0 := by
    rw [← Complex.ofReal_sin]; exact_mod_cast hsin
  set a := Complex.exp (-(x : ℂ) * I)
  set b := Complex.exp ((x : ℂ) * I)
  have hb : b ≠ 0 := Complex.exp_ne_zero _
  have hsin_def : Complex.sin (x : ℂ) = (a - b) * I / 2 := by
    rw [Complex.sin]
  have hden : (1 : ℂ) - b ^ 2 ≠ 0 := by
    intro h
    apply hsC
    rw [hsin_def]
    have ha : a = b⁻¹ := eq_inv_of_mul_eq_one_left h3
    rw [ha]
    field_simp
    linear_combination I * h
  have hc : ((((2 * Real.sin x) : ℝ)) : ℂ) = 2 * Complex.sin (x : ℂ) := by push_cast; rfl
  rw [hc, hsin_def]
  have ha : a = b⁻¹ := eq_inv_of_mul_eq_one_left h3
  have hab : b⁻¹ - b ≠ 0 := by
    intro h; apply hden; field_simp at h; linear_combination h
  rw [ha]
  field_simp
end QOU.Knot.FigureEightVolume
