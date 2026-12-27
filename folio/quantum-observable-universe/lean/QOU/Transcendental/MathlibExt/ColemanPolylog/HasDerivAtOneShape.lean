/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.IsLogBranchHasDerivAt
import QOU.Transcendental.MathlibExt.ColemanPolylog.OneAddNeZero

/-!
# The derivative of the shape at one

Archimedean step: T3 `hasDerivAt_oneShape`

The product rule for `log (-x) log^{m+1}(1 + x)`.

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
/-- If `g₁` has derivative `g(x) / (1 + x) + log^{m+1}(1 + x) / ((m + 1)! x)`, the shape of index `m
+ 1` with rigid part `g₁` has derivative the shape of index `m` with rigid part `g`, divided by `1 +
x`. -/
theorem hasDerivAt_oneShape (hl : IsLogBranch log) (m : ℕ) {g g₁ : K → K} {x : K} (h0 : x ≠ 0)
    (hx : ‖x‖ < 1)
    (hg : HasDerivAt g₁ (g x * (1 + x)⁻¹ + log (1 + x) ^ (m + 1) / ((m + 1).factorial : K) / x) x) :
    HasDerivAt (oneShape log (m + 1) g₁) (oneShape log m g x / (1 + x)) x := by
  haveI := charZero_of_padic p K
  have h1x := one_add_ne_zero hx
  have h1 : HasDerivAt (fun x => -log (-x)) (-((-x)⁻¹ * -1)) x :=
    (HasDerivAt.comp (h₂ := log) (h := fun x : K => -x) x (hl.hasDerivAt p (neg_ne_zero.2 h0))
      (hasDerivAt_neg x)).neg
  have h2 := ((hl.hasDerivAt_one_add p hx).pow (m + 1)).div_const ((m + 1).factorial : K)
  have h3 := (h1.mul h2).add hg
  have hf : ((m + 1).factorial : K) = (m + 1 : ℕ) * (m.factorial : K) := by
    rw [Nat.factorial_succ]; push_cast; ring
  have hf0 : (m.factorial : K) ≠ 0 := by exact_mod_cast m.factorial_ne_zero
  have hm0 : ((m + 1 : ℕ) : K) ≠ 0 := by exact_mod_cast m.succ_ne_zero
  have hd0 : ((m + 1).factorial : K) ≠ 0 := by exact_mod_cast (m + 1).factorial_ne_zero
  refine HasDerivAt.congr_deriv h3 ?_
  simp only [oneShape, Nat.add_sub_cancel, Pi.pow_apply]
  have e : ((m + 1 : ℕ) : K) * log (1 + x) ^ m * (1 + x)⁻¹ / ((m + 1).factorial : K) =
      log (1 + x) ^ m / (m.factorial : K) * (1 + x)⁻¹ := by
    rw [hf]; field_simp
  rw [e]
  field_simp
  ring

end MathlibExt.ColemanPolylog
