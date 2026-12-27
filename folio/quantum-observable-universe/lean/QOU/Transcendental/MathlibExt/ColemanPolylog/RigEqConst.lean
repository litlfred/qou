/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvDeriv
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvSummable
import QOU.Transcendental.MathlibExt.ColemanPolylog.HasDerivAtSeries
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigEqZero

/-!
# Derivative zero

Archimedean step: T3 `Rig.eq_const`

The coefficients of the derivative vanish, and the characteristic is zero.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K]

variable (p) in
include hp in
/-- A rigid function whose derivative vanishes at the nonzero points of some disc about `0` is
constant. -/
theorem Rig.eq_const {r δ : ℝ} (hδ : 0 < δ) {f : K → K} (hf : Rig r f)
    (h : ∀ x, x ≠ 0 → ‖x‖ < δ → HasDerivAt f 0 x) {x : K} (hx : ‖x‖ < r) : f x = f 0 := by
  haveI := charZero_of_padic p K
  have hr : 0 < r := (norm_nonneg x).trans_lt hx
  obtain ⟨c, hc, h'⟩ := hf
  have h1 (y : K) (hy : ‖y‖ < r) : (∑' j : ℕ, ((j + 1 : ℕ) : K) * c (j + 1) * y ^ j) = 0 := by
    refine Rig.eq_zero p (lt_min hδ hr)
        (f := fun y => ∑' j : ℕ, ((j + 1 : ℕ) : K) * c (j + 1) * y ^ j)
      ⟨_, hc.deriv, fun x hx => (hc.deriv.summable hx).hasSum⟩ (fun z h0 hz => ?_) hy
    have hz' := hz.trans_le (min_le_right _ _)
    exact (hasDerivAt_series hc h' hz' (hc.deriv.summable hz').hasSum).unique
      (h z h0 (hz.trans_le (min_le_left _ _)))
  have h2 (j : ℕ) : c (j + 1) = 0 := by
    have := Conv.eq_zero p hr hr hc.deriv (fun y hy => by
      rw [← h1 y hy]; exact (hc.deriv.summable hy).hasSum) j
    exact (mul_eq_zero.1 this).resolve_left (by exact_mod_cast j.succ_ne_zero)
  have h3 (y : K) (hy : ‖y‖ < r) : f y = c 0 := by
    refine (h' y hy).unique ?_
    convert hasSum_single (f := fun j : ℕ => c j * y ^ j) 0 ?_ using 1
    · simp
    · intro j hj
      obtain ⟨i, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hj
      simp [h2]
  rw [h3 x hx, h3 0 (by simpa using hr)]

end MathlibExt.ColemanPolylog
