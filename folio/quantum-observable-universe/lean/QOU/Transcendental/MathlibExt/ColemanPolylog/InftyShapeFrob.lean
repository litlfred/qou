/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.ColemanPolylog.Algebra
import QOU.Transcendental.MathlibExt.ColemanPolylog.IsLogBranchPow
import QOU.Transcendental.MathlibExt.ColemanPolylog.NormEqOfSubLt

/-!
# The Frobenius equation at infinity

Archimedean step: T3 `inftyShape_frob`

The terms `log^n z` cancel, and the rest is the inversion formula for `Li_n^{(p)}`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K] {log : K → K}

/-- For `‖z‖ > 1` the shape `F_n` at infinity satisfies `F_n(z) - p^{-n} F_n(z^p) = G_n(1 / (1 -
z))`. -/
theorem inftyShape_frob {S : ℕ → K → K} (hl : IsLogBranch log) {R : ℝ} (hR : 1 < R) {G : ℕ → K → K}
    (hS : ∀ n z, ‖z‖ < 1 →
        G n (1 - z)⁻¹ = S n z - ((p : K) ^ n)⁻¹ * S n (z ^ p))
    (hsymm : ∀ n z, ‖(1 - z)⁻¹‖ < R → z ≠ 0 → z ≠ 1 →
      G n (1 - z)⁻¹ + (-1) ^ n * G n (1 - z⁻¹)⁻¹ = 0) (n : ℕ) {z : K} (hz : 1 < ‖z‖) :
    inftyShape S log n z - ((p : K) ^ n)⁻¹ * inftyShape S log n (z ^ p) = G n (1 - z)⁻¹ := by
  have hpK : (p : K) ≠ 0 := natCast_p_ne_zero
  have h0 : z ≠ 0 := norm_pos_iff.1 (by linarith)
  have h1 : z ≠ 1 := by rintro rfl; simp at hz
  have hi : ‖z⁻¹‖ < 1 := by rw [norm_inv]; exact inv_lt_one_of_one_lt₀ hz
  have h2 : ‖(1 - z)⁻¹‖ < R := by
    have : ‖1 - z‖ = ‖z‖ := by
      rw [← norm_neg z]
      exact norm_eq_of_sub_lt (by simpa using hz)
    rw [norm_inv, this]; exact (inv_lt_one_of_one_lt₀ hz).trans hR
  have h3 := hsymm n z h2 h0 h1
  rw [hS n _ hi, inv_pow] at h3
  simp only [inftyShape, hl.pow h0]
  have e : ((p : K) ^ n)⁻¹ * (((p : K) * log z) ^ n / (n.factorial : K)) =
      log z ^ n / (n.factorial : K) := by rw [mul_pow]; field_simp
  linear_combination -h3 + e

end MathlibExt.ColemanPolylog
