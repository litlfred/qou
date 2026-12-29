/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.ColemanPolylog.Algebra
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvOfLeMul
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvSummable
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvUnshift
import QOU.Transcendental.MathlibExt.ColemanPolylog.HasDerivAtSeries

/-!
# Primitives

Archimedean step: T3 `Rig.exists_prim`

Divide the coefficient of index `j` by `j + 1`. In a `ℚ_p`-algebra the inverse of `j + 1` has norm
at most `j + 1`, and linear growth does not change the radius.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology MathlibExt.PadicPolylog

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K]

variable (p) in
include hp in
/-- A rigid function has a rigid primitive with value `0` at `0`. -/
theorem Rig.exists_prim {r : ℝ} {f : K → K} (h : Rig r f) :
    ∃ F, Rig r F ∧ F 0 = 0 ∧ ∀ x, ‖x‖ < r → HasDerivAt F (f x) x := by
  obtain ⟨c, hc, h⟩ := h
  haveI := charZero_of_padic p K
  set d : ℕ → K := fun j => if j = 0 then 0 else ((j : ℕ) : K)⁻¹ * c (j - 1) with hd
  have hd1 (j : ℕ) : d (j + 1) = ((j + 1 : ℕ) : K)⁻¹ * c j := by simp [hd]
  have hdc : Conv r d := by
    refine Conv.unshift (hc.of_le_mul fun j => ?_)
    rw [hd1, norm_mul]
    gcongr
    have e : ((j + 1 : ℕ) : K)⁻¹ = algebraMap ℚ_[p] K ((j + 1 : ℕ) : ℚ_[p])⁻¹ := by
      rw [map_inv₀, map_natCast]
    rw [e, norm_algebraMap']
    exact_mod_cast norm_inv_natCast_le (p := p) j.succ_ne_zero
  refine ⟨fun x => ∑' j, d j * x ^ j, ⟨d, hdc, fun x hx => (hdc.summable hx).hasSum⟩, ?_,
    fun x hx => hasDerivAt_series hdc (fun x hx => (hdc.summable hx).hasSum) hx ?_⟩
  · refine (tsum_eq_single 0 fun j hj => by simp [hj]).trans (by simp [hd])
  · convert h x hx using 1
    funext j
    rw [hd1, ← mul_assoc, mul_inv_cancel₀ (by exact_mod_cast j.succ_ne_zero), one_mul]

end MathlibExt.ColemanPolylog
