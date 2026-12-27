/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.Defs

/-!
# Coefficients of a function of log type

Archimedean step: T3 `IsLogType.normal`

Set the unused coefficients to zero.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K] {log : K → K}

/-- A function of log type has an expression with functions `v i` given by convergent Laurent series
that vanish from some index on, valid for every larger number of terms. -/
theorem IsLogType.normal {f : K → K} (h : IsLogType log f) :
    ∃ (d : ℕ) (c : ℕ → ℤ → K) (v : ℕ → K → K), (∀ i, d ≤ i → ∀ m, c i m = 0) ∧
      (∀ i x, x ≠ 0 → ‖x‖ < 1 → HasSum (fun m : ℤ => c i m * x ^ m) (v i x)) ∧
      ∀ D, d ≤ D → ∀ x, x ≠ 0 → ‖x‖ < 1 → f x = ∑ i ∈ range D, v i x * log x ^ i := by
  obtain ⟨d, c, h⟩ := h
  have h' : ∀ x : K, ∃ v : ℕ → K, x ≠ 0 → ‖x‖ < 1 →
      (∀ i, HasSum (fun m : ℤ => c i m * x ^ m) (v i)) ∧ f x = ∑ i ∈ range d, v i * log x ^ i := by
    intro x
    by_cases hx : x ≠ 0 ∧ ‖x‖ < 1
    · obtain ⟨v, hv⟩ := h x hx.1 hx.2
      exact ⟨v, fun _ _ => hv⟩
    · exact ⟨0, fun h1 h2 => absurd ⟨h1, h2⟩ hx⟩
  choose v hv using h'
  refine ⟨d, fun i m => if i < d then c i m else 0, fun i x => if i < d then v x i else 0,
    fun i hi m => if_neg (not_lt.2 hi), fun i x h0 hx => ?_, fun D hD x h0 hx => ?_⟩
  · by_cases hi : i < d
    · simpa only [if_pos hi] using (hv x h0 hx).1 i
    · simpa only [if_neg hi, zero_mul] using (hasSum_zero : HasSum (fun _ : ℤ => (0 : K)) 0)
  · rw [(hv x h0 hx).2]
    show _ = ∑ i ∈ range D, (if i < d then v x i else 0) * log x ^ i
    rw [← sum_subset (range_subset_range.2 hD) fun i _ hi => by
      rw [if_neg (by simpa using hi), zero_mul]]
    exact sum_congr rfl fun i hi => by rw [if_pos (mem_range.1 hi)]

end MathlibExt.ColemanPolylog
