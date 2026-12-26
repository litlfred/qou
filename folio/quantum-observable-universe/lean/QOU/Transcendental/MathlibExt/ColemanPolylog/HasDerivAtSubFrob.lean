/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import QOU.Transcendental.MathlibExt.ColemanPolylog.NonarchimedeanRing

/-!
# The derivative of `f(z) - p^{-(n+1)} f(z^p)`

Archimedean step: T3 `hasDerivAt_sub_frob`

The chain rule: the factor `p z^{p-1}` lowers the power of `p` by one.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K] [CompleteSpace K]

/-- If `z f' = g`, the function `f(z) - p^{-(n+1)} f(z^p)` has derivative `(g(z) - p^{-n} g(z^p)) /
z`. -/
theorem hasDerivAt_sub_frob {p : ℕ} (hp : (p : K) ≠ 0) (hp0 : p ≠ 0) (n : ℕ) {f : K → K}
    {z a b : K} (hz : z ≠ 0)
    (h1 : HasDerivAt f (a / z) z) (h2 : HasDerivAt f (b / z ^ p) (z ^ p)) :
    HasDerivAt (fun z => f z - ((p : K) ^ (n + 1))⁻¹ * f (z ^ p))
      ((a - ((p : K) ^ n)⁻¹ * b) / z) z := by
  have h3 : HasDerivAt (fun z => f (z ^ p)) (b / z ^ p * ((p : K) * z ^ (p - 1))) z :=
    HasDerivAt.comp z (h₂ := f) (h := fun z => z ^ p) h2 (hasDerivAt_pow p z)
  have h4 : z ^ p = z ^ (p - 1) * z := by rw [← pow_succ]; congr 1; omega
  have e : (a - ((p : K) ^ n)⁻¹ * b) / z =
      a / z - ((p : K) ^ (n + 1))⁻¹ * (b / z ^ p * ((p : K) * z ^ (p - 1))) := by
    rw [h4]; field_simp; ring
  rw [e]; exact h1.sub (h3.const_mul _)

end MathlibExt.ColemanPolylog
