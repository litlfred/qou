/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.HasSumMulSeries

/-!
# The power of a convergent power series

Archimedean step: T3 `hasSum_pow_series`

Induction on `k`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]
variable [CompleteSpace K]

/-- The power series `f^k` converges to the `k`-th power of the sum of `f`. -/
theorem hasSum_pow_series {f : PowerSeries K} {x a : K}
    (hf : HasSum (fun j => PowerSeries.coeff j f * x ^ j) a) (k : ℕ) :
    HasSum (fun j => PowerSeries.coeff j (f ^ k) * x ^ j) (a ^ k) := by
  induction k with
  | zero =>
    convert hasSum_single (f := fun j : ℕ => PowerSeries.coeff j ((f : PowerSeries K) ^ 0) * x ^ j)
        0 ?_ using 1
    · simp
    · intro j hj; simp [PowerSeries.coeff_one, hj]
  | succ k ih => rw [pow_succ, pow_succ]; exact hasSum_mul_series ih hf

end MathlibExt.ColemanPolylog
