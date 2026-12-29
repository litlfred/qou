/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Inv
import QOU.Transcendental.MathlibExt.ColemanPolylog.HasDerivAtLogSeries
import QOU.Transcendental.MathlibExt.ColemanPolylog.NormEqOfSubLt
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigCompAffine
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigEqConst
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigSub

/-!
# The logarithm series is a homomorphism

Archimedean step: T3 `logSeries_mul`

For fixed `y` both sides are rigid in `x` with the same derivative and the same value at `0`.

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
/-- One has `log ((1 + x)(1 + y)) = log (1 + x) + log (1 + y)` for the logarithm series. -/
theorem logSeries_mul {f : K → K} (hf : ∀ x, ‖x‖ < 1 → HasSum (fun j => logCoeff K j * x ^ j) (f x))
    {x y : K} (hx : ‖x‖ < 1) (hy : ‖y‖ < 1) : f (y + (1 + y) * x) = f x + f y := by
  haveI := charZero_of_padic p K
  have h1y : ‖1 + y‖ = 1 := norm_eq_of_sub_lt (by simpa using hy) |>.trans norm_one
  have hy0 : (1 + y) ≠ 0 := norm_ne_zero_iff.1 (by rw [h1y]; exact one_ne_zero)
  have hin (x : K) (hx : ‖x‖ < 1) : ‖y + (1 + y) * x‖ < 1 :=
    (IsUltrametricDist.norm_add_le_max _ _).trans_lt
      (max_lt hy (by rw [norm_mul, h1y, one_mul]; exact hx))
  have hrig : Rig 1 f := ⟨_, conv_logCoeff p, hf⟩
  have hf0 : f 0 = 0 := by
    refine (hf 0 (by simp)).unique ?_
    convert hasSum_zero using 1
    funext j
    by_cases h : j = 0 <;> simp [logCoeff, h]
  have hg : Rig 1 fun x => f (y + (1 + y) * x) :=
    hrig.comp_affine y (1 + y) hy (by rw [h1y, one_mul])
  have hd (x : K) (hx : ‖x‖ < 1) :
      HasDerivAt (fun x => f (y + (1 + y) * x) - f x) 0 x := by
    have h1 := hasDerivAt_logSeries p hf (hin x hx)
    have h2 : HasDerivAt (fun x => y + (1 + y) * x) (1 + y) x := by
      simpa using ((hasDerivAt_id x).const_mul (1 + y)).const_add y
    have h3 := (h1.comp x h2).sub (hasDerivAt_logSeries p hf hx)
    have hx0 : 1 + x ≠ 0 := by
      intro h
      have : x = -1 := by linear_combination h
      rw [this, norm_neg, norm_one] at hx; exact lt_irrefl _ hx
    convert h3 using 1
    all_goals try (funext w; rfl)
    rw [show 1 + (y + (1 + y) * x) = (1 + y) * (1 + x) by ring, mul_inv]
    field_simp
    ring
  have h := Rig.eq_const p one_pos (hg.sub hrig) (fun x _ => hd x) hx
  simp only [mul_zero, add_zero, hf0, sub_zero] at h
  linear_combination h

end MathlibExt.ColemanPolylog
