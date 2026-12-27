/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.RingTheory.PowerSeries.Basic
import QOU.Transcendental.MathlibExt.ColemanPolylog.NonarchimedeanRing

/-!
# The product of two convergent power series

Archimedean step: T3 `hasSum_mul_series`

The Cauchy product; in a nonarchimedean ring the family of products is summable.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]
variable [CompleteSpace K]

/-- The product power series converges to the product of the sums. -/
theorem hasSum_mul_series {f g : PowerSeries K} {x a b : K}
    (hf : HasSum (fun j => PowerSeries.coeff j f * x ^ j) a)
        (hg : HasSum (fun j => PowerSeries.coeff j g * x ^ j) b) :
    HasSum (fun j => PowerSeries.coeff j (f * g) * x ^ j) (a * b) := by
  set F : ℕ → K := fun j => PowerSeries.coeff j f * x ^ j with hF
  set G : ℕ → K := fun j => PowerSeries.coeff j g * x ^ j with hG
  have h : Summable fun q : ℕ × ℕ => F q.1 * G q.2 :=
    hf.summable.mul_of_nonarchimedean hg.summable
  have h1 : HasSum (fun n => ∑ q ∈ antidiagonal n, F q.1 * G q.2)
      (∑' n, ∑ q ∈ antidiagonal n, F q.1 * G q.2) :=
    (summable_sum_mul_antidiagonal_of_summable_mul h).hasSum
  rw [← hf.summable.tsum_mul_tsum_eq_tsum_sum_antidiagonal hg.summable h, hf.tsum_eq,
    hg.tsum_eq] at h1
  have e : (fun j => PowerSeries.coeff j (f * g) * x ^ j) =
      fun n => ∑ q ∈ antidiagonal n, F q.1 * G q.2 := by
    funext j
    rw [PowerSeries.coeff_mul, sum_mul]
    refine sum_congr rfl fun i hi => ?_
    rw [← mem_antidiagonal.1 hi, pow_add]; simp only [hF, hG]; ring
  rw [e]; exact h1

end MathlibExt.ColemanPolylog
