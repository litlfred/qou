/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.Deriv.Pow
import QOU.Transcendental.MathlibExt.ColemanPolylog.PadicComplexField

/-!
# The norms on `ℂ_p` are dense

Archimedean step: T3 `complex_dense`

Powers of an `n`-th root of `p`, for `n` large.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

attribute [-instance] UniformSpace.Completion.instNorm UniformSpace.Completion.instDist
  UniformSpace.Completion.instMetricSpace
  UniformSpace.Completion.instNormedAddCommGroup UniformSpace.Completion.instNormedRing
  UniformSpace.Completion.instNormedCommRing
  UniformSpace.Completion.instNormedFieldOfCompletableTopField

variable {p : ℕ} [hp : Fact p.Prime]

/-- For `0 < a < b` there is `x` in `ℂ_p` with `a < ‖x‖ < b`. -/
theorem complex_dense (a b : ℝ) (ha : 0 < a) (hab : a < b) : ∃ x : ℂ_[p], a < ‖x‖ ∧ ‖x‖ < b := by
  have hp1 : (1 : ℝ) < p := by exact_mod_cast hp.out.one_lt
  have hρ : 1 < b / a := (one_lt_div ha).2 hab
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (p : ℝ) hρ
  have hn0 : 0 < n := by
    rcases Nat.eq_zero_or_pos n with rfl | h
    · rw [pow_zero] at hn; linarith
    · exact h
  obtain ⟨y, hy⟩ := IsAlgClosed.exists_pow_nat_eq ((p : PadicAlgCl p)) hn0
  set z : ℂ_[p] := (y : ℂ_[p]) with hz
  have hzn : ‖z‖ ^ n = (p : ℝ)⁻¹ := by
    rw [← norm_pow, ← norm_p_complex (p := p), hz, PadicComplex.coe_eq, ← map_pow, hy, map_natCast]
  have hz0 : 0 < ‖z‖ := by
    rcases (norm_nonneg z).eq_or_lt with h | h
    · rw [← h, zero_pow hn0.ne'] at hzn; exact absurd hzn.symm (by positivity)
    · exact h
  have hη : ‖z⁻¹‖ ^ n = p := by rw [norm_inv, inv_pow, hzn, inv_inv]
  have hη1 : 1 < ‖z⁻¹‖ := by
    by_contra h
    have := pow_le_one₀ (n := n) (norm_nonneg z⁻¹) (not_lt.1 h)
    rw [hη] at this; linarith
  have hη2 : ‖z⁻¹‖ < b / a := lt_of_pow_lt_pow_left₀ n (by linarith) (by rw [hη]; exact hn)
  obtain ⟨m, h1, h2⟩ := exists_mem_Ico_zpow ha hη1
  refine ⟨z⁻¹ ^ (m + 1), by rw [norm_zpow]; exact h2, ?_⟩
  rw [norm_zpow, zpow_add_one₀ (by linarith)]
  calc _ ≤ a * ‖z⁻¹‖ := by gcongr
    _ < a * (b / a) := by gcongr
    _ = b := by field_simp

end MathlibExt.ColemanPolylog
