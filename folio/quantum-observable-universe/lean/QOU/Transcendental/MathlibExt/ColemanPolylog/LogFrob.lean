/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConstOfZ
import QOU.Transcendental.MathlibExt.ColemanPolylog.ExistsSmallPoly
import QOU.Transcendental.MathlibExt.ColemanPolylog.HasDerivAtSubFrob
import QOU.Transcendental.MathlibExt.ColemanPolylog.HasDerivAtU
import QOU.Transcendental.MathlibExt.ColemanPolylog.IsLogBranchHasDerivAt
import QOU.Transcendental.MathlibExt.ColemanPolylog.IsLogBranchOfPowEqOne
import QOU.Transcendental.MathlibExt.ColemanPolylog.IsLogBranchRig
import QOU.Transcendental.MathlibExt.ColemanPolylog.NormOneSub
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigCompAffine
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigSub

/-!
# The function of index one

Archimedean step: T3 `log_frob`

Both sides are rigid in `u`, with the same derivative and the same value at `z = 0`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K] {log : K → K}

/-- If `‖1 / (1 - z)‖ < p^{1/(p-1)}` and `z ≠ 1`, then `z^p ≠ 1` and `-log (1 - z) + p^{-1} log (1 -
z^p) = G_1`. -/
theorem log_frob (hl : IsLogBranch log) {R : ℝ} (hR : 1 < R) (hRp : R ^ (p - 1) = p)
    {G : ℕ → K → K} (hG : ∀ n, Rig R (G n)) (hG0 : ∀ n, G n 0 = 0)
    (h0 : ∀ z, ‖(1 - z)⁻¹‖ < R → z ≠ 1 → G 0 (1 - z)⁻¹ = z / (1 - z) - z ^ p / (1 - z ^ p))
    (hd : ∀ n z, ‖(1 - z)⁻¹‖ < R → z ≠ 0 → z ≠ 1 →
        HasDerivAt (fun z => G (n + 1) (1 - z)⁻¹) (G n (1 - z)⁻¹ / z) z) :
    ∀ z, ‖(1 - z)⁻¹‖ < R → z ≠ 1 → z ^ p ≠ 1 ∧
      - log (1 - z) + (p : K)⁻¹ * log (1 - z ^ p) = G 1 (1 - z)⁻¹ := by
  have hpK : (p : K) ≠ 0 := natCast_p_ne_zero
  obtain ⟨ε, t, T, hε, hT0, ht, hT, hD⟩ := exists_small_poly (K := K) hR hRp
  have hε0 : ε ≠ 0 := by rintro rfl; simp at hε
  have hTu (u : K) (hu : ‖u‖ < R) : ‖T u‖ < 1 := by
    obtain ⟨s, h3, h4⟩ := exists_between hu
    obtain ⟨τ, h5, h6, h7⟩ := ht s ((norm_nonneg _).trans_lt h3) h4
    refine lt_of_le_of_lt ?_ h6
    rw [← (hT _).tsum_eq]
    refine IsUltrametricDist.norm_tsum_le_of_forall_le_of_nonneg h5.le fun j => ?_
    rw [norm_mul, norm_pow]
    refine le_trans ?_ (h7 j)
    gcongr
  have hT1 (u : K) (hu : ‖u‖ < R) : 1 - T u ≠ 0 := by
    have := norm_one_sub (hTu u hu)
    exact norm_ne_zero_iff.1 (by rw [this]; exact one_ne_zero)
  have hz' (z : K) (hz : ‖(1 - z)⁻¹‖ < R) (hz1 : z ≠ 1) :
      1 - z ^ p = (1 - z) ^ p * (ε * (1 - T (1 - z)⁻¹)) := by
    have h0 : 1 - z ≠ 0 := sub_ne_zero.2 (Ne.symm hz1)
    have h3 := hD (1 - z)⁻¹
    have e1 : (1 - z)⁻¹ - 1 = z * (1 - z)⁻¹ := by field_simp; ring
    rw [e1, mul_pow] at h3
    rw [← h3, inv_pow]; field_simp
  have hne (z : K) (hz : ‖(1 - z)⁻¹‖ < R) (hz1 : z ≠ 1) : 1 - z ^ p ≠ 0 := by
    rw [hz' z hz hz1]
    exact mul_ne_zero (pow_ne_zero _ (sub_ne_zero.2 (Ne.symm hz1))) (mul_ne_zero hε0 (hT1 _ hz))
  have hΛ : Rig R fun u => (p : K)⁻¹ * log (1 - T u) := by
    have h1 : Rig 1 fun x : K => log (1 - x) :=
      ((hl.rig p).comp_affine 0 (-1) (by simp) (by simp)).congr
        fun x _ => by congr 1; ring
    exact (h1.comp ht fun u _ => hT u).smul _
  have hform (z : K) (hz : ‖(1 - z)⁻¹‖ < R) (hz1 : z ≠ 1) :
      - log (1 - z) + (p : K)⁻¹ * log (1 - z ^ p) = (p : K)⁻¹ * log (1 - T (1 - z)⁻¹) := by
    have h0 : 1 - z ≠ 0 := sub_ne_zero.2 (Ne.symm hz1)
    rw [hz' z hz hz1, hl.mul _ _ (pow_ne_zero _ h0) (mul_ne_zero hε0 (hT1 _ hz)), hl.pow h0,
      hl.mul _ _ hε0 (hT1 _ hz), hl.of_pow_eq_one p two_ne_zero hε]
    field_simp; ring
  have hF := (hG 1).sub hΛ
  have hc := fun u hu => const_of_z p hR hF (fun z hz hz0 hz1 => ?_) (u := u) hu
  · intro z hz hz1
    refine ⟨fun h => hne z hz hz1 (by rw [h, sub_self]), ?_⟩
    rw [hform z hz hz1]
    have := hc _ hz
    rw [hG0, hT0, sub_zero, hl.one, mul_zero, sub_zero] at this
    exact (sub_eq_zero.1 this).symm
  · have h1 := hd 0 z hz hz0 hz1
    have h2 : 1 - z ≠ 0 := sub_ne_zero.2 (Ne.symm hz1)
    have hL (w : K) (hw : w ≠ 0) (hw1 : 1 - w ≠ 0) :
        HasDerivAt (fun z => - log (1 - z)) ((w / (1 - w)) / w) w := by
      have := (HasDerivAt.comp (h₂ := log) (h := fun z : K => 1 - z) w (hl.hasDerivAt p hw1)
        ((hasDerivAt_id w).const_sub 1)).neg
      have e : (w / (1 - w)) / w = -((1 - w)⁻¹ * -1) := by field_simp
      rw [e]; exact this
    have h3 := hasDerivAt_sub_frob hpK hp.out.ne_zero 0 hz0 (hL z hz0 h2)
      (hL _ (pow_ne_zero p hz0) (hne z hz hz1))
    have h4 := h1.sub h3
    have e : G 0 (1 - z)⁻¹ / z -
        (z / (1 - z) - ((p : K) ^ 0)⁻¹ * (z ^ p / (1 - z ^ p))) / z = 0 := by
      rw [h0 z hz hz1]; simp
    rw [e] at h4
    refine h4.congr_of_eventuallyEq ?_
    have hcont : ContinuousAt (fun z : K => ‖(1 - z)⁻¹‖) z :=
      (hasDerivAt_u hz1).continuousAt.norm
    filter_upwards [isOpen_ne.mem_nhds hz1, hcont.eventually (gt_mem_nhds hz)] with w hw1 hw
    show G 1 (1 - w)⁻¹ - (p : K)⁻¹ * log (1 - T (1 - w)⁻¹) = _
    rw [← hform w hw hw1]; simp only [zero_add, pow_one, Pi.sub_apply]; ring

end MathlibExt.ColemanPolylog
