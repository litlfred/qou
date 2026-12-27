/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.Deriv.Pow
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvBound
import QOU.Transcendental.MathlibExt.ColemanPolylog.NonarchimedeanRing
import QOU.Transcendental.MathlibExt.ColemanPolylog.NormTaylorLe

/-!
# Termwise derivative

Archimedean step: T3 `hasDerivAt_series`

The Taylor remainders of the monomials are bounded by a constant times `‖h‖^2`, uniformly in the
degree.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]
variable [CompleteSpace K]

/-- A power series is differentiable at every point of its disc, with the termwise derivative. -/
theorem hasDerivAt_series {r : ℝ} {f : K → K} {c : ℕ → K} (hc : Conv r c)
    (hf : ∀ x, ‖x‖ < r → HasSum (fun j => c j * x ^ j) (f x)) {x g : K} (hx : ‖x‖ < r)
    (hg : HasSum (fun j => ((j + 1 : ℕ) : K) * c (j + 1) * x ^ j) g) : HasDerivAt f g x := by
  obtain ⟨s, h1, h2⟩ := exists_between hx
  have h0 : 0 < s := (norm_nonneg x).trans_lt h1
  obtain ⟨C, hC0, hC⟩ := hc.bound h0 h2
  rw [hasDerivAt_iff_isLittleO_nhds_zero]
  refine Asymptotics.IsBigO.trans_isLittleO (g := fun h : K => h ^ 2) ?_
    (Asymptotics.isLittleO_pow_id one_lt_two)
  refine Asymptotics.IsBigO.of_bound (C / s ^ 2) ?_
  filter_upwards [Metric.ball_mem_nhds (0 : K) h0] with h hh
  have hh : ‖h‖ < s := by simpa using hh
  have h3 : ‖x + h‖ < r :=
    ((IsUltrametricDist.norm_add_le_max _ _).trans (max_le h1.le hh.le)).trans_lt h2
  have h4 := ((hasSum_nat_add_iff' 1).2 ((hf _ h3).sub (hf _ hx))).sub (hg.mul_left h)
  simp only [range_one, sum_singleton, pow_zero, mul_one, sub_self, sub_zero] at h4
  rw [smul_eq_mul, ← h4.tsum_eq]
  refine IsUltrametricDist.norm_tsum_le_of_forall_le_of_nonneg (by positivity) fun j => ?_
  have h5 := norm_taylor_le h0 h1.le hh.le j
  have e : c (j + 1) * (x + h) ^ (j + 1) - c (j + 1) * x ^ (j + 1) -
      h * (((j + 1 : ℕ) : K) * c (j + 1) * x ^ j) =
      c (j + 1) * ((x + h) ^ (j + 1) - x ^ (j + 1) - h * (((j + 1 : ℕ) : K) * x ^ j)) := by ring
  rw [e, norm_mul, norm_pow, div_mul_eq_mul_div, le_div_iff₀ (by positivity)]
  calc _ = ‖c (j + 1)‖ * s *
        (‖(x + h) ^ (j + 1) - x ^ (j + 1) - h * (((j + 1 : ℕ) : K) * x ^ j)‖ * s) := by ring
    _ ≤ ‖c (j + 1)‖ * s * (‖h‖ ^ 2 * s ^ j) := by gcongr
    _ = ‖c (j + 1)‖ * s ^ (j + 1) * ‖h‖ ^ 2 := by ring
    _ ≤ _ := by gcongr; exact hC _

end MathlibExt.ColemanPolylog
