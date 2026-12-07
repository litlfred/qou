import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.BringsSurface.BringLatticeSpan

/-!
# Real Triangle-Group Realisation for `QOU.BringsSurface.BringLatticeSpan`

Archimedean (`ℝ`) witness `bring_realisation` separated from the `[CommRing R]` / ordered-field
spanning theorems of `QOU.BringsSurface.BringLatticeSpan` along the `QOU/Transcendental/`
boundary (`epic qou-dk7p`).

-- Ref: [kattan2024] Kattan & Singerman (2024), arXiv:2402.08782v1, §1
-/

set_option autoImplicit false

namespace QOU.Tetraplectic.Split

/-- **The hypotheses are not vacuous.** Over `ℝ`, with `φ = 2cos(π/5)` and `r = 2cos(π/4)`,
the elements `s = i` and `u = φ/2 − (r/2)·i + (√(φ−1)/2)·j` satisfy every hypothesis of
`bring_span_eq_top`. -/
theorem bring_realisation :
    ∃ (s u : SplitBringCone ℝ) (φ r : ℝ),
      φ = 2 * Real.cos (Real.pi / 5) ∧ r = 2 * Real.cos (Real.pi / 4)
      ∧ φ * φ = φ + 1 ∧ r * r = 2 ∧ 0 < φ ∧ 0 < r
      ∧ rnorm s = 1 ∧ rnorm u = 1 ∧ rtr s = 0 ∧ rtr u = φ ∧ rtr (s * u) = r := by
  set φ : ℝ := (1 + Real.sqrt 5) / 2 with hφdef
  set r : ℝ := Real.sqrt 2 with hrdef
  have h5 : Real.sqrt 5 * Real.sqrt 5 = 5 := Real.mul_self_sqrt (by norm_num)
  have h2 : r * r = 2 := Real.mul_self_sqrt (by norm_num)
  have hφ : φ * φ = φ + 1 := by rw [hφdef]; linear_combination h5 / 4
  have hφ0 : 0 < φ := by rw [hφdef]; positivity
  have hr0 : 0 < r := by rw [hrdef]; positivity
  have hφ1 : 0 ≤ φ - 1 := by nlinarith
  set w : ℝ := Real.sqrt (φ - 1) with hwdef
  have hw : w * w = φ - 1 := Real.mul_self_sqrt hφ1
  refine ⟨⟨0, 1, 0, 0⟩, ⟨φ / 2, -(r / 2), w / 2, 0⟩, φ, r, ?_, ?_, hφ, h2, hφ0, hr0,
    ?_, ?_, ?_, ?_, ?_⟩
  · rw [Real.cos_pi_div_five, hφdef]; ring
  · rw [Real.cos_pi_div_four, hrdef]; ring
  · simp [rnorm]
  · simp only [rnorm]; linear_combination hφ / 4 + h2 / 4 - hw / 4
  · simp [rtr]
  · simp [rtr]; ring
  · simp [rtr]; ring

end QOU.Tetraplectic.Split
