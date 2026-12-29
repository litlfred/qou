/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.PadicPolylog.EqZeroOfHasSumZero
import QOU.Transcendental.MathlibExt.PadicPolylog.ExistsMomentSeries
import QOU.Transcendental.MathlibExt.PadicPolylog.ExistsRecenter

/-!
# Rigidity

Archimedean step: T3 `hasSum_of_eq_on_disc`

This is the uniqueness in the characterisation of Coleman.

-- Ref: [besser2000] library/arxiv-math-0006051v1, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.PadicPolylog

open Finset PadicInt fwdDiff Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {R : Type*} [NormedCommRing R] [NormOneClass R]
  [NormedAlgebra ℚ_[p] R]
variable [IsUltrametricDist R] [CompleteSpace R]

/-- Two rigid functions of `1 / (1 - z)` that agree on the open unit disc agree. -/
theorem hasSum_of_eq_on_disc (g : C(ℤ_[p], ℤ_[p])) {c : ℕ → R} (hc : Tendsto c atTop (𝓝 0))
    (h : ∀ z u : R, ‖z‖ < 1 → ‖u‖ ≤ 1 → u * (1 - z) = 1 →
      ∀ m, HasMoment g z u m → HasSum (fun j => c j * u ^ j) m)
    {z u : R} (hz : ‖z‖ ≤ 1) (hu : ‖u‖ ≤ 1) (hzu : u * (1 - z) = 1) {m : R}
    (hm : HasMoment g z u m) : HasSum (fun j => c j * u ^ j) m := by
  obtain ⟨a, ha, ha'⟩ := exists_moment_series (R := R) g
  obtain ⟨e, he, he'⟩ := exists_recenter (p := p) hc (s := (1 : R)) norm_one_le_one
  have hab : ∀ j, e j - a j = 0 := by
    refine eq_zero_of_hasSum_zero (p := p) (by simpa using he.sub ha) fun x hx => ?_
    have hun : IsUnit (1 + x) := by
      rw [PadicInt.isUnit_iff]
      have := PadicInt.norm_add_eq_max_of_ne (q := (1 : ℤ_[p])) (r := x)
        (by rw [norm_one]; exact hx.ne')
      rw [this, norm_one, max_eq_left hx.le]
    set w := Ring.inverse (1 + x) with hw
    have hw1 : (1 + x) * w = 1 := Ring.mul_inverse_cancel _ hun
    have hz' : ‖coeff p R (w * x)‖ < 1 := by
      rw [norm_coeff, norm_mul]
      exact lt_of_le_of_lt (mul_le_of_le_one_left (norm_nonneg _) (PadicInt.norm_le_one _)) hx
    have hu' : ‖coeff p R (1 + x)‖ ≤ 1 := by rw [norm_coeff]; exact PadicInt.norm_le_one _
    have hr : coeff p R (1 + x) * (1 - coeff p R (w * x)) = 1 := by
      rw [← map_one (coeff p R), ← map_sub, ← map_mul]
      congr 1
      linear_combination -x * hw1
    obtain ⟨m', hm'⟩ := exists_hasMoment g hz'.le hu'
    have h1 := h _ _ hz' hu' hr m' hm'
    have h2 := ha' _ _ hz'.le hu' hr m' hm'
    have hx1 : coeff p R (1 + x) - 1 = coeff p R x := by rw [map_add, map_one]; ring
    have hx2 : coeff p R (1 + x) = coeff p R x + 1 := by rw [map_add, map_one]; ring
    rw [hx1] at h2
    have h3 : HasSum (fun j => c j * (coeff p R x + 1) ^ j) m' := by rw [← hx2]; exact h1
    have h4 := (he' _ _ (by rw [norm_coeff]; exact hx.le)).1 h3
    have := h4.sub h2
    simpa only [sub_mul, sub_self] using this
  have hea : e = a := funext fun j => sub_eq_zero.1 (hab j)
  have hv : ‖u - 1‖ ≤ 1 := by
    have : z * u = u - 1 := by linear_combination -hzu
    rw [← this]; exact norm_mul_le_one hz hu
  have := (he' (u - 1) m hv).2 (hea ▸ ha' z u hz hu hzu m hm)
  simpa using this

end MathlibExt.PadicPolylog
