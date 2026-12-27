/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Inv
import QOU.Transcendental.MathlibExt.ColemanPolylog.LaurentEqZero
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigEqConst
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigExistsDeriv

/-!
# Derivative zero on a circle

Archimedean step: T3 `annulus_const`

The derivative is a Laurent series that vanishes on the circle, so its coefficients vanish.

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
/-- If `α` is rigid on the open unit disc, `β` on the disc of radius `R`, and `α(x) + β(1/x)` has
derivative zero at all `x` of norm `‖x₀‖`, where `1/R < ‖x₀‖ < 1`, then `α` and `β` are constant. -/
theorem annulus_const (hζ : ∀ N : ℕ, 0 < N → ∃ ζ : K, IsPrimitiveRoot ζ N) {R : ℝ}
    {α β : K → K} (hα : Rig 1 α) (hβ : Rig R β) {x₀ : K} (h0 : x₀ ≠ 0) (h1 : ‖x₀‖ < 1)
    (h2 : ‖x₀⁻¹‖ < R)
    (hd : ∀ x, ‖x‖ = ‖x₀‖ → HasDerivAt (fun x => α x + β x⁻¹) 0 x) :
    (∀ x, ‖x‖ < 1 → α x = α 0) ∧ ∀ y, ‖y‖ < R → β y = β 0 := by
  haveI := charZero_of_padic p K
  obtain ⟨α', ⟨a, ha, hα'⟩, hdα⟩ := hα.exists_deriv
  obtain ⟨β', ⟨b, hb, hβ'⟩, hdβ⟩ := hβ.exists_deriv
  have hx0 (x : K) (hx : ‖x‖ = ‖x₀‖) : x ≠ 0 ∧ ‖x‖ < 1 ∧ ‖x⁻¹‖ < R := by
    refine ⟨norm_ne_zero_iff.1 (by rw [hx]; exact norm_ne_zero_iff.2 h0), by rwa [hx], ?_⟩
    rwa [norm_inv, hx, ← norm_inv]
  have hzero (x : K) (hx : ‖x‖ = ‖x₀‖) : α' x + β' x⁻¹ * -(x ^ 2)⁻¹ = 0 := by
    obtain ⟨h3, h4, h5⟩ := hx0 x hx
    have h6 := HasDerivAt.comp (h₂ := β) (h := fun x : K => x⁻¹) x (hdβ _ h5) (hasDerivAt_inv h3)
    exact ((hdα x h4).add h6).unique (hd x hx)
  let c : ℤ → K := fun m => match m with
    | Int.ofNat k => a k
    | Int.negSucc k => if k = 0 then 0 else - b (k - 1)
  have hc := laurent_eq_zero hζ (c := c) h0 fun ζ N hN hζN => by
    set x := ζ * x₀
    have hx : ‖x‖ = ‖x₀‖ := by
      have : ‖ζ‖ = 1 := by
        refine (pow_eq_one_iff_of_nonneg (norm_nonneg ζ) hN.ne').1 ?_
        rw [← norm_pow, hζN, norm_one]
      rw [norm_mul, this, one_mul]
    obtain ⟨h3, h4, h5⟩ := hx0 x hx
    have h6 := hα' x h4
    have h7 := (hβ' _ h5).mul_right (-(x ^ 2)⁻¹)
    rw [← hzero x hx]
    refine HasSum.of_nat_of_neg_add_one ?_ ?_
    · convert h6 using 1
      funext k; simp [c]
    · rw [← hasSum_nat_add_iff' 1]
      have e (k : ℕ) : -((k : ℤ) + 1) = Int.negSucc k := by omega
      simp only [e, range_one, sum_singleton, c, if_pos, zero_mul, sub_zero, Nat.add_eq_zero,
        one_ne_zero, and_false, if_false, Nat.add_sub_cancel]
      convert h7 using 1
      funext k
      rw [zpow_negSucc, inv_pow]
      field_simp; ring
  have hα0 (x : K) (hx : ‖x‖ < 1) : α' x = 0 := by
    refine (hα' x hx).unique ?_
    have (k : ℕ) : a k = 0 := hc (Int.ofNat k)
    simpa [this] using (hasSum_zero : HasSum (fun _ : ℕ => (0 : K)) 0)
  have hβ0 (x : K) (hx : ‖x‖ < R) : β' x = 0 := by
    refine (hβ' x hx).unique ?_
    have (k : ℕ) : b k = 0 := by
      have := hc (Int.negSucc (k + 1))
      simpa [c] using this
    simpa [this] using (hasSum_zero : HasSum (fun _ : ℕ => (0 : K)) 0)
  have hR : 0 < R := (norm_nonneg _).trans_lt h2
  refine ⟨fun x hx => hα.eq_const p one_pos (fun y _ hy => ?_) hx,
    fun x hx => hβ.eq_const p hR (fun y _ hy => ?_) hx⟩
  · have := hdα y hy; rwa [hα0 y hy] at this
  · have := hdβ y hy; rwa [hβ0 y hy] at this

end MathlibExt.ColemanPolylog
