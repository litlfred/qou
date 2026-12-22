import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1RootOfUnityKashaev.KpointPrefactor
import BraidKnotOctonion.WhiteheadLemma1RootOfUnity
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLinkScaffold

/-!
# `WhiteheadLemma1RootOfUnityKashaev`, step 8 of 12: `kpoint_clasp_factor`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1RootOfUnityKashaev` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 kpoint_clasp_factor
-/

namespace QOU.Knot.FigureEightVolume
open Real Complex

/-- One full clasp factor at the Kashaev point. -/
theorem kpoint_clasp_factor {N n k j : ℕ} (hN : 1 ≤ N) (hjn : j < n) (hn : n < N) :
    (1 - Complex.exp (((π / N : ℝ) : ℂ) * I) ^ (2 * ((N : ℤ) - ((j : ℤ) + 1) - k))) *
        (1 - Complex.exp (((π / N : ℝ) : ℂ) * I) ^ (2 * ((j : ℤ) + 1 + k)))
        / (1 - Complex.exp (((π / N : ℝ) : ℂ) * I) ^ (2 * ((j : ℤ) + 1)))
      = (((2 * Real.sin ((((k + 1 + j : ℕ) : ℝ)) * (π / N))) ^ 2 : ℝ) : ℂ)
        / (((2 * Real.sin ((((1 + j : ℕ) : ℝ)) * (π / N))) : ℝ) : ℂ)
        * (I * Complex.exp (-((((((j : ℤ) + 1 : ℤ) : ℝ) * (π / N) : ℝ) : ℂ)) * I)) := by
  have hsin : Real.sin ((((j : ℤ) + 1 : ℤ) : ℝ) * (π / N)) ≠ 0 := by
    have := sin_grid_pos (N := N) (j := j + 1) (by omega) (by omega)
    push_cast at this ⊢; exact this.ne'
  have e1 : 2 * ((N : ℤ) - ((j : ℤ) + 1) - k) = 2 * ((N : ℤ) - ((j : ℤ) + 1 + k)) := by ring
  rw [e1, div_eq_mul_one_div, kpoint_clasp_num hN, kpoint_clasp_den _ hsin]
  have c1 : (((j : ℤ) + 1 + k : ℤ) : ℝ) = (((k + 1 + j : ℕ) : ℝ)) := by push_cast; ring
  have c2 : ((((j : ℤ) + 1 : ℤ)) : ℝ) = (((1 + j : ℕ) : ℝ)) := by push_cast; ring
  rw [c1]
  rw [show (2 * Real.sin ((((j : ℤ) + 1 : ℤ) : ℝ) * (π / N)) : ℝ)
      = 2 * Real.sin ((((1 + j : ℕ) : ℝ)) * (π / N)) by rw [c2]]
  ring
end QOU.Knot.FigureEightVolume
