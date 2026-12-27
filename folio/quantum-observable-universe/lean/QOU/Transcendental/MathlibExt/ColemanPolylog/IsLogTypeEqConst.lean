/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.IsLogBranchHasDerivAt
import QOU.Transcendental.MathlibExt.ColemanPolylog.IsLogTypeNormal
import QOU.Transcendental.MathlibExt.ColemanPolylog.LaurentDeriv
import QOU.Transcendental.MathlibExt.ColemanPolylog.LogIndependent

/-!
# Derivative zero for functions of log type

Archimedean step: T3 `IsLogType.eq_const`

The derivative is again of log type. By independence of `log`, its coefficients vanish, and this
forces all coefficients of the function to vanish except a constant one.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K] {log : K → K}

variable (p) in
include hp in
/-- A function of log type on the punctured disc whose derivative vanishes is constant. -/
theorem IsLogType.eq_const (hl : IsLogBranch log)
    (hζ : ∀ N : ℕ, 0 < N → ∃ ζ : K, IsPrimitiveRoot ζ N)
    (hden : ∀ a b : ℝ, 0 < a → a < b → ∃ x : K, a < ‖x‖ ∧ ‖x‖ < b) {f : K → K}
    (hf : IsLogType log f) (hd : ∀ x, x ≠ 0 → ‖x‖ < 1 → HasDerivAt f 0 x) :
    ∃ C, ∀ x, x ≠ 0 → ‖x‖ < 1 → f x = C := by
  haveI := charZero_of_padic p K
  obtain ⟨d, c, v, hc, hv, hf⟩ := hf.normal
  have hv0 (x : K) (h0 : x ≠ 0) (hx : ‖x‖ < 1) : v d x = 0 := by
    refine (hv d x h0 hx).unique ?_
    simpa only [hc d le_rfl, zero_mul] using (hasSum_zero : HasSum (fun _ : ℤ => (0 : K)) 0)
  have h1 : ∀ i x, ∃ D, x ≠ 0 → ‖x‖ < 1 → HasDerivAt (v i) D x ∧
      HasSum (fun m : ℤ => ((m : K) * c i m) * x ^ m) (x * D) := by
    intro i x
    by_cases hx : x ≠ 0 ∧ ‖x‖ < 1
    · obtain ⟨D, hD⟩ := laurent_deriv hden (hv i) hx.1 hx.2
      exact ⟨D, fun _ _ => hD⟩
    · exact ⟨0, fun h1 h2 => absurd ⟨h1, h2⟩ hx⟩
  choose D hD using h1
  -- the derivative, sorted by powers of the logarithm
  have h2 (x : K) (h0 : x ≠ 0) (hx : ‖x‖ < 1) :
      ∑ i ∈ range d, (x * D i x + ((i + 1 : ℕ) : K) * v (i + 1) x) * log x ^ i = 0 := by
    have h3 : HasDerivAt (fun x => ∑ i ∈ range (d + 1), v i x * log x ^ i)
        (∑ i ∈ range (d + 1), (D i x * log x ^ i + v i x * ((i : K) * log x ^ (i - 1) * x⁻¹))) x :=
      HasDerivAt.fun_sum fun i _ => (hD i x h0 hx).1.mul ((hl.hasDerivAt p h0).pow i)
    have h4 : HasDerivAt (fun x => ∑ i ∈ range (d + 1), v i x * log x ^ i) 0 x := by
      refine (hd x h0 hx).congr_of_eventuallyEq ?_
      filter_upwards [isOpen_ne.mem_nhds h0, Metric.isOpen_ball.mem_nhds
        (show x ∈ Metric.ball (0 : K) 1 by simpa using hx)] with y hy0 hy
      exact (hf (d + 1) (by omega) y hy0 (by simpa using hy)).symm
    have h5 := h3.unique h4
    have h6 : x * D d x = 0 := by
      refine (hD d x h0 hx).2.unique ?_
      simpa only [hc d le_rfl, mul_zero, zero_mul] using
        (hasSum_zero : HasSum (fun _ : ℤ => (0 : K)) 0)
    have h7 : D d x = 0 := (mul_eq_zero.1 h6).resolve_left h0
    rw [sum_add_distrib, sum_range_succ, h7, zero_mul, add_zero, sum_range_succ'] at h5
    simp only [Nat.cast_zero, zero_mul, mul_zero, add_zero, Nat.add_sub_cancel] at h5
    rw [← sum_add_distrib] at h5
    have h8 := congrArg (fun t => x * t) h5
    simp only [mul_zero, mul_sum] at h8
    rw [← h8]
    refine sum_congr rfl fun i _ => ?_
    field_simp
  have h3 (i : ℕ) (hi : i < d) (m : ℤ) : (m : K) * c i m + ((i + 1 : ℕ) : K) * c (i + 1) m = 0 := by
    refine log_independent p hl hζ (d := d)
      (c := fun i m => (m : K) * c i m + ((i + 1 : ℕ) : K) * c (i + 1) m)
      (v := fun i x => x * D i x + ((i + 1 : ℕ) : K) * v (i + 1) x) (fun i x h0 hx => ?_) h2 hi m
    convert (hD i x h0 hx).2.add ((hv (i + 1) x h0 hx).mul_left ((i + 1 : ℕ) : K)) using 1
    funext m; ring
  have h4 (m : ℤ) (hm : m ≠ 0) (k : ℕ) : ∀ i, d ≤ i + k → c i m = 0 := by
    induction k with
    | zero => exact fun i hi => hc i hi m
    | succ k ih =>
      intro i hi
      by_cases hid : i < d
      · have h5 := h3 i hid m
        rw [ih (i + 1) (by omega), mul_zero, add_zero] at h5
        exact (mul_eq_zero.1 h5).resolve_left (by exact_mod_cast hm)
      · exact hc i (not_lt.1 hid) m
  have h5 (i : ℕ) (m : ℤ) : c (i + 1) m = 0 := by
    by_cases hm : m = 0
    · subst hm
      by_cases hid : i < d
      · have h6 := h3 i hid 0
        rw [Int.cast_zero, zero_mul, zero_add] at h6
        exact (mul_eq_zero.1 h6).resolve_left (by exact_mod_cast i.succ_ne_zero)
      · exact hc _ (by omega) _
    · exact h4 m hm d _ (by omega)
  refine ⟨c 0 0, fun x h0 hx => ?_⟩
  have h6 (i : ℕ) : v (i + 1) x = 0 := by
    refine (hv (i + 1) x h0 hx).unique ?_
    simpa only [h5, zero_mul] using (hasSum_zero : HasSum (fun _ : ℤ => (0 : K)) 0)
  have h7 : v 0 x = c 0 0 := by
    refine (hv 0 x h0 hx).unique ?_
    convert hasSum_single (f := fun m : ℤ => c 0 m * x ^ m) 0 ?_ using 1
    · simp
    · intro m hm; simp only [h4 m hm d 0 (by omega), zero_mul]
  rw [hf (d + 1) (by omega) x h0 hx, sum_range_succ', sum_eq_zero fun i _ => by
    rw [h6, zero_mul], h7]
  simp

end MathlibExt.ColemanPolylog
