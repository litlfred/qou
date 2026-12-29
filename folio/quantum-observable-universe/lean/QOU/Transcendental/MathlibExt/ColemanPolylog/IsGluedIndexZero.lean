/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.IsPolylogSeriesIndexZero
import QOU.Transcendental.MathlibExt.ColemanPolylog.Region

/-!
# The glued function of index zero

Archimedean step: T3 `IsGlued.index_zero`

Check every region. At infinity it is `1/(1 - 1/z)` with the sign and the constant of the inversion
formula.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K] {log : K → K}

/-- If `L_0(z) = z / (1 - z)`, the glued function of index `0` is `z / (1 - z)` at every `z ≠ 1`. -/
theorem IsGlued.index_zero {S L g Li : ℕ → K → K} (hS₀ : IsPolylogSeries S)
    (hLi : IsGlued S log L g Li) (hL : ∀ z, L 0 z = z / (1 - z)) {z : K} (hz1 : z ≠ 1) :
    Li 0 z = z / (1 - z) := by
  rcases region z with h | h | h | h
  · rw [hLi.zero 0 _ h, hS₀.index_zero h, div_eq_mul_inv]
  · have h0 : z ≠ 0 := norm_pos_iff.1 (by linarith)
    have hi : ‖z⁻¹‖ < 1 := by rw [norm_inv]; exact inv_lt_one_of_one_lt₀ h
    rw [hLi.infty 0 _ h, inftyShape, hS₀.index_zero hi]
    have h5 : z - 1 ≠ 0 := sub_ne_zero.2 hz1
    have h7 : 1 - z ≠ 0 := sub_ne_zero.2 (Ne.symm hz1)
    have h6 : 1 - z⁻¹ = (z - 1) / z := by field_simp
    rw [h6, inv_div]
    simp only [pow_zero, Nat.factorial_zero, Nat.cast_one, div_one]
    rw [← neg_sub 1 z]
    field_simp; ring
  · exact hLi.one_zero _ hz1 h.2
  · rw [hLi.unit 0 _ h.1 h.2, hL]

end MathlibExt.ColemanPolylog
