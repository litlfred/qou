/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConstOfZ
import QOU.Transcendental.MathlibExt.ColemanPolylog.IsPolylogSeriesMapZero
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigAdd
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigCompAffine
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigSmul

/-!
# The inversion formula for `Li_n^{(p)}`

Archimedean step: T3 `frob_symm`

Induction on `n`: the derivative vanishes by the previous case, and the constant vanishes at `z =
0`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K]

/-- One has `G_n(z) + (-1)^n G_n(1/z) = 0`. -/
theorem frob_symm {S : ℕ → K → K} (hS₀ : IsPolylogSeries S) {R : ℝ} (hR : 1 < R) {G : ℕ → K → K}
    (hG : ∀ n, Rig R (G n))
    (hG0 : ∀ n, G n 0 = 0)
    (h0 : ∀ z, ‖(1 - z)⁻¹‖ < R → z ≠ 1 → G 0 (1 - z)⁻¹ = z / (1 - z) - z ^ p / (1 - z ^ p))
    (hS : ∀ n z, ‖z‖ < 1 →
        G n (1 - z)⁻¹ = S n z - ((p : K) ^ n)⁻¹ * S n (z ^ p))
    (hd : ∀ n z, ‖(1 - z)⁻¹‖ < R → z ≠ 0 → z ≠ 1 →
        HasDerivAt (fun z => G (n + 1) (1 - z)⁻¹) (G n (1 - z)⁻¹ / z) z)
    (hroot : ∀ z : K, ‖(1 - z)⁻¹‖ < R → z ≠ 1 → z ^ p ≠ 1)
    (n : ℕ) : ∀ z, ‖(1 - z)⁻¹‖ < R → z ≠ 0 → z ≠ 1 →
      G n (1 - z)⁻¹ + (-1) ^ n * G n (1 - z⁻¹)⁻¹ = 0 := by
  have hu (z : K) (hz0 : z ≠ 0) (hz1 : z ≠ 1) : (1 - z⁻¹)⁻¹ = 1 + (-1) * (1 - z)⁻¹ := by
    have h1 : z - 1 ≠ 0 := sub_ne_zero.2 hz1
    have h2 : 1 - z ≠ 0 := sub_ne_zero.2 (Ne.symm hz1)
    have h3 : 1 - z⁻¹ = (z - 1) / z := by field_simp
    rw [h3, inv_div]; field_simp; ring
  have hu' (z : K) (hz : ‖(1 - z)⁻¹‖ < R) (hz0 : z ≠ 0) (hz1 : z ≠ 1) : ‖(1 - z⁻¹)⁻¹‖ < R := by
    rw [hu z hz0 hz1]
    refine (IsUltrametricDist.norm_add_le_max _ _).trans_lt (max_lt (by simpa using hR) ?_)
    simpa using hz
  induction n with
  | zero =>
    intro z hz hz0 hz1
    have h1 : z⁻¹ ≠ 1 := by simpa using hz1
    rw [h0 z hz hz1, h0 _ (hu' z hz hz0 hz1) h1]
    have h2 : 1 - z ≠ 0 := sub_ne_zero.2 (Ne.symm hz1)
    have h3 : 1 - z ^ p ≠ 0 := sub_ne_zero.2 (Ne.symm (hroot z hz hz1))
    have h4 (w : K) (hw : w ≠ 0) (h : 1 - w ≠ 0) : w⁻¹ / (1 - w⁻¹) = - 1 - w / (1 - w) := by
      have h5 : w - 1 ≠ 0 := by rw [← neg_sub]; exact neg_ne_zero.2 h
      have h6 : 1 - w⁻¹ = (w - 1) / w := by field_simp
      rw [h6, ← neg_sub 1 w]; field_simp; ring
    rw [inv_pow, h4 z hz0 h2, h4 _ (pow_ne_zero p hz0) h3]; ring
  | succ n ih =>
    have hF : Rig R fun u => G (n + 1) u + (-1) ^ (n + 1) * G (n + 1) (1 + (-1) * u) :=
      (hG _).add (((hG _).comp_affine 1 (-1) (by simpa using hR)
        (by simp)).smul _)
    have hc := fun u hv => const_of_z p hR hF (fun z hz hz0 hz1 => ?_) (u := u) hv
    · intro z hz hz0 hz1
      rw [hu z hz0 hz1, hc _ hz, hG0]
      have h1 := hS (n + 1) 0 (by simp)
      simp only [sub_zero, inv_one, hS₀.map_zero, zero_pow hp.out.ne_zero, mul_zero] at h1
      simp [h1]
    · have h1 := hd n z hz hz0 hz1
      have h2 := hd n z⁻¹ (hu' z hz hz0 hz1) (inv_ne_zero hz0) (by simpa using hz1)
      have h3 := HasDerivAt.comp (h₂ := fun z => G (n + 1) (1 - z)⁻¹) (h := fun z : K => z⁻¹) z h2
        (hasDerivAt_inv hz0)
      have h4 := h1.add (h3.const_mul ((-1) ^ (n + 1)))
      have e : G n (1 - z)⁻¹ / z +
          (-1) ^ (n + 1) * (G n (1 - z⁻¹)⁻¹ / z⁻¹ * -(z ^ 2)⁻¹) = 0 := by
        have := ih z hz hz0 hz1
        have e2 : G n (1 - z⁻¹)⁻¹ / z⁻¹ * -(z ^ 2)⁻¹ = - (G n (1 - z⁻¹)⁻¹ / z) := by field_simp
        rw [e2, pow_succ]
        linear_combination this / z
      rw [e] at h4
      refine h4.congr_of_eventuallyEq ?_
      filter_upwards [isOpen_ne.mem_nhds hz0, isOpen_ne.mem_nhds hz1] with w hw0 hw1
      rw [← hu w hw0 hw1]; rfl

end MathlibExt.ColemanPolylog
