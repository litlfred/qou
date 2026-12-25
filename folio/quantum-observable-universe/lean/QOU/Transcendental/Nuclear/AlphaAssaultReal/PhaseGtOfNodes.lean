import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Linarith

/-!
Part of `QOU.Transcendental.Nuclear.AlphaAssaultReal`.

Archimedean step: T3 phase_gt_of_nodes
-/

open Real

namespace QOU.Transcendental.Nuclear.AlphaAssaultReal

/-- **Interior nodes bound the phase from below.** A flat-well state `sin(K·r)` with at least `m`
nodes inside `R` (`mπ < KR`) that joins a decaying wave at `R` (`u·u' < 0`) has
`KR > (m + ½)π`. -/
theorem phase_gt_of_nodes {K R : ℝ} {m : ℕ} (hm : m * π < K * R)
    (hdecay : sin (K * R) * cos (K * R) < 0) : (m + 1 / 2) * π < K * R := by
  by_contra h
  obtain ⟨φ, hφ⟩ : ∃ φ, φ = K * R - m * π := ⟨_, rfl⟩
  have h0 : 0 < φ := by linarith
  have h1 : φ ≤ π / 2 := by linarith
  have h2 : sin (2 * φ) = sin (2 * (K * R)) := by
    rw [hφ, show 2 * (K * R - m * π) = 2 * (K * R) - m * (2 * π) by ring, sin_sub_nat_mul_two_pi]
  have h3 : 0 ≤ sin (2 * φ) := sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith)
  rw [h2, sin_two_mul] at h3
  linarith

end QOU.Transcendental.Nuclear.AlphaAssaultReal
