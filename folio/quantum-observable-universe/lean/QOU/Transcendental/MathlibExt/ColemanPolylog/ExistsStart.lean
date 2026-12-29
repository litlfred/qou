/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.ExistsSmallPoly
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigComp
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigGeom
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigId
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigPow
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigSub

/-!
# The function of index zero

Archimedean step: T3 `exists_start`

Write it with the denominator `1 - T(u)` and compose with the geometric series.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K]

/-- The function `z / (1 - z) - z^p / (1 - z^p)` is rigid in `u = 1 / (1 - z)` on the disc of radius
`p^{1/(p-1)}` and vanishes at `u = 0`. -/
theorem exists_start {R : ℝ} (hR : 1 < R) (hRp : R ^ (p - 1) = p) :
    ∃ G : K → K, Rig R G ∧ G 0 = 0 ∧ ∀ z, ‖(1 - z)⁻¹‖ < R → z ≠ 1 →
      G (1 - z)⁻¹ = z / (1 - z) - z ^ p / (1 - z ^ p) := by
  obtain ⟨ε, t, T, hε, hT0, ht, hT, hD⟩ := exists_small_poly (K := K) hR hRp
  have hε0 : ε ≠ 0 := by rintro rfl; simp at hε
  have h1 := rig_geom.comp ht fun u _ => hT u
  refine ⟨fun u => u - u ^ p * (ε * (1 - T u)⁻¹),
    (rig_id R).sub (((rig_id R).pow p).mul (h1.smul ε)), by simp [hp.out.ne_zero], ?_⟩
  intro z hz hz1
  have h0 : 1 - z ≠ 0 := sub_ne_zero.2 (Ne.symm hz1)
  have hTu : ‖T (1 - z)⁻¹‖ < 1 := by
    obtain ⟨s, h3, h4⟩ := exists_between hz
    obtain ⟨τ, h5, h6, h7⟩ := ht s ((norm_nonneg _).trans_lt h3) h4
    refine lt_of_le_of_lt ?_ h6
    rw [← (hT _).tsum_eq]
    refine IsUltrametricDist.norm_tsum_le_of_forall_le_of_nonneg h5.le fun j => ?_
    rw [norm_mul, norm_pow]
    refine le_trans ?_ (h7 j)
    gcongr
  have h2 : 1 - T (1 - z)⁻¹ ≠ 0 := by
    intro h; rw [← sub_eq_zero.1 h, norm_one] at hTu; exact lt_irrefl _ hTu
  have h3 := hD (1 - z)⁻¹
  have e1 : (1 - z)⁻¹ - 1 = z * (1 - z)⁻¹ := by field_simp; ring
  rw [e1, mul_pow] at h3
  have h4 : 1 - z ^ p = (1 - z) ^ p * (ε * (1 - T (1 - z)⁻¹)) := by
    rw [← h3, inv_pow]; field_simp
  have e2 : (ε * (1 - T (1 - z)⁻¹)⁻¹) = (ε * (1 - T (1 - z)⁻¹))⁻¹ := by
    rw [mul_inv]; congr 1; field_simp; exact hε
  have h5 : 1 - z ^ p ≠ 0 := by
    rw [h4]; exact mul_ne_zero (pow_ne_zero _ h0) (mul_ne_zero hε0 h2)
  have e3 : (1 - z)⁻¹ ^ p * (ε * (1 - T (1 - z)⁻¹))⁻¹ = (1 - z ^ p)⁻¹ := by
    rw [h4, mul_inv ((1 - z) ^ p), inv_pow]
  show (1 - z)⁻¹ - (1 - z)⁻¹ ^ p * (ε * (1 - T (1 - z)⁻¹)⁻¹) = _
  rw [e2, e3]
  field_simp; ring

end MathlibExt.ColemanPolylog
