/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.ExistsCentre
import QOU.Transcendental.MathlibExt.ColemanPolylog.HasDerivAtSubFrob
import QOU.Transcendental.MathlibExt.ColemanPolylog.NormOneSubPow
import QOU.Transcendental.MathlibExt.ColemanPolylog.NormPowSubPowLt
import QOU.Transcendental.MathlibExt.ColemanPolylog.OneLtNormInvPowPow
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigCompPow
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigCompU
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigConst
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigEqConst
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigExistsPrim
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigInvAdd
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigSub

/-!
# The recursion step on the residue discs away from `0, 1, ∞`

Archimedean step: T3 `exists_disc_step`

Take a primitive on every residue disc. The defect in the last equation is constant on every disc,
and the constants can be corrected: the equation `h - t h ∘ φ = f` has a solution for the Frobenius
`φ` on residue discs because no power of `t = p^{-(n+1)}` is `1`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology MathlibExt.PadicPolylog

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K]

/-- Let `L` be rigid on the residue discs of the units `a` with `1 - a` a unit, and let `G'(1 / (1 -
z))` have derivative `(L(z) - p^{-n} L(z^p)) / z` there. Then there is such an `L'` with derivative
`L(z) / z` and `L'(z) - p^{-(n+1)} L'(z^p) = G'(1 / (1 - z))`. -/
theorem exists_disc_step {R : ℝ} (hR : 1 < R) (n : ℕ) {L G' : K → K} (hG' : Rig R G')
    (hL : ∀ a, ‖a‖ = 1 → ‖1 - a‖ = 1 → Rig 1 fun x => L (a + x))
    (hd : ∀ z, ‖z‖ = 1 → ‖1 - z‖ = 1 → HasDerivAt (fun z => G' (1 - z)⁻¹)
      ((L z - ((p : K) ^ n)⁻¹ * L (z ^ p)) / z) z) :
    ∃ L' : K → K, (∀ a, ‖a‖ = 1 → ‖1 - a‖ = 1 → Rig 1 fun x => L' (a + x)) ∧
      ∀ z, ‖z‖ = 1 → ‖1 - z‖ = 1 → HasDerivAt L' (L z / z) z ∧
        L' z - ((p : K) ^ (n + 1))⁻¹ * L' (z ^ p) = G' (1 - z)⁻¹ := by
  have hpK : (p : K) ≠ 0 := natCast_p_ne_zero
  obtain ⟨r, hr, hr'⟩ := exists_centre (K := K)
  have hr1 (z : K) (hz : ‖z‖ = 1) : ‖r z‖ = 1 :=
    norm_eq_one_of_near (by rw [norm_sub_rev]; exact hr z) hz
  have hr2 (z : K) (hz : ‖1 - z‖ = 1) : ‖1 - r z‖ = 1 := by
    refine norm_eq_one_of_near ?_ hz
    have e : (1 - r z) - (1 - z) = z - r z := by ring
    rw [e]; exact hr z
  have hP : ∀ a : K, ∃ P : K → K, ‖a‖ = 1 → ‖1 - a‖ = 1 → Rig 1 P ∧
      ∀ x, ‖x‖ < 1 → HasDerivAt P (L (a + x) / (a + x)) x := by
    intro a
    by_cases h : ‖a‖ = 1 ∧ ‖1 - a‖ = 1
    · have ha : a ≠ 0 := norm_ne_zero_iff.1 (by rw [h.1]; exact one_ne_zero)
      have h1 := rig_inv_add ha
      rw [h.1] at h1
      obtain ⟨P, h2, -, h3⟩ := ((hL a h.1 h.2).mul h1).exists_prim p
      exact ⟨P, fun _ _ => ⟨h2, by simpa only [div_eq_mul_inv] using h3⟩⟩
    · exact ⟨0, fun h1 h2 => absurd ⟨h1, h2⟩ h⟩
  choose P hP using hP
  set A : K → K := fun z => P (r z) (z - r z) with hA
  have hArig (a : K) (ha : ‖a‖ = 1) (ha1 : ‖1 - a‖ = 1) : Rig 1 fun x => A (a + x) := by
    refine (((hP _ (hr1 a ha) (hr2 a ha1)).1).comp_affine (r := 1) (a - r a) 1 (hr a)
      (by simp)).congr fun x hx => ?_
    have : r (a + x) = r a := hr' _ _ (by simpa using hx)
    simp only [hA, this]; congr 1; ring
  have hAd (z : K) (hz : ‖z‖ = 1) (hz1 : ‖1 - z‖ = 1) : HasDerivAt A (L z / z) z := by
    have h1 := (hP _ (hr1 z hz) (hr2 z hz1)).2 _ (hr z)
    rw [add_sub_cancel] at h1
    have h2 := HasDerivAt.comp (h₂ := P (r z)) (h := fun w => w - r z) z h1
      ((hasDerivAt_id z).sub_const (r z))
    rw [mul_one] at h2
    refine h2.congr_of_eventuallyEq ?_
    filter_upwards [Metric.ball_mem_nhds z one_pos] with w hw
    have : r w = r z := hr' _ _ (by simpa [dist_eq_norm] using hw)
    show P (r w) (w - r w) = P (r z) (w - r z)
    rw [this]
  have hpow (z : K) (hz : ‖z‖ = 1) : ‖z ^ p‖ = 1 := by rw [norm_pow, hz, one_pow]
  set t : K := ((p : K) ^ (n + 1))⁻¹ with ht
  set E : K → K := fun z => G' (1 - z)⁻¹ - (A z - t * A (z ^ p)) with hE
  have hEc (a : K) (ha : ‖a‖ = 1) (ha1 : ‖1 - a‖ = 1) (x : K) (hx : ‖x‖ < 1) :
      E (a + x) = E a := by
    have h1 : Rig 1 fun x => A ((a + x) ^ p) := by
      have hap := hpow a ha
      have hap1 := norm_one_sub_pow (p := p) ha ha1
      refine ((hP _ (hr1 _ hap) (hr2 _ hap1)).1.comp_pow ha.le p (hr (a ^ p))).congr fun x hx => ?_
      have h2 : ‖a + x‖ ≤ 1 := (IsUltrametricDist.norm_add_le_max _ _).trans (max_le ha.le hx.le)
      have : r ((a + x) ^ p) = r (a ^ p) :=
        hr' _ _ (norm_pow_sub_pow_lt h2 ha.le (by simpa using hx) p)
      simp only [hA, this]
    have h2 : Rig 1 fun x => E (a + x) :=
      (hG'.comp_u hR ha1).sub ((hArig a ha ha1).sub (h1.smul t))
    have h3 := h2.eq_const p one_pos (fun y _ hy => ?_) hx
    · simpa using h3
    · have hz : ‖a + y‖ = 1 := norm_eq_one_of_near (by simpa using hy) ha
      have hz1 : ‖1 - (a + y)‖ = 1 := by
        refine norm_eq_one_of_near ?_ ha1
        have e : 1 - (a + y) - (1 - a) = -y := by ring
        rw [e, norm_neg]; exact hy
      have hz0 : a + y ≠ 0 := norm_ne_zero_iff.1 (by rw [hz]; exact one_ne_zero)
      have h4 := (hd _ hz hz1).sub (hasDerivAt_sub_frob hpK hp.out.ne_zero n hz0 (hAd _ hz hz1)
        (hAd _ (hpow _ hz) (norm_one_sub_pow hz hz1)))
      rw [sub_self] at h4
      have h5 := HasDerivAt.comp (h₂ := E) (h := fun y => a + y) y h4
        ((hasDerivAt_id y).const_add a)
      rw [zero_mul] at h5
      exact h5
  obtain ⟨h, hh⟩ := exists_sub_smul_comp_eq (Field.toIsField K) (fun y : K => r (y ^ p)) t
    (fun N hN h => absurd (one_lt_norm_inv_pow_pow (p := p) (K := K) n N hN)
      (by rw [h, norm_one]; exact lt_irrefl _)) E
  have hh' (z : K) (hz : ‖z‖ = 1) (hz1 : ‖1 - z‖ = 1) : h (r z) - t * h (r (z ^ p)) = E z := by
    have h1 := hh (r z)
    have h2 : r (r z ^ p) = r (z ^ p) :=
      hr' _ _ (norm_pow_sub_pow_lt (hr1 z hz).le hz.le (by rw [norm_sub_rev]; exact hr z) p)
    have h3 := hEc (r z) (hr1 z hz) (hr2 z hz1) (z - r z) (hr z)
    rw [add_sub_cancel] at h3
    rw [h3, ← h1, h2, smul_eq_mul]
  refine ⟨fun z => A z + h (r z), fun a ha ha1 => ?_, fun z hz hz1 => ⟨?_, ?_⟩⟩
  · refine ((hArig a ha ha1).add (rig_const 1 (h (r a)))).congr fun x hx => ?_
    show A (a + x) + h (r (a + x)) = _
    rw [hr' (a + x) a (by simpa using hx)]
  · refine ((hAd z hz hz1).add_const (h (r z))).congr_of_eventuallyEq ?_
    filter_upwards [Metric.ball_mem_nhds z one_pos] with w hw
    show A w + h (r w) = _
    rw [hr' w z (by simpa [dist_eq_norm] using hw)]
  · have h1 := hh' z hz hz1
    simp only [hE] at h1
    linear_combination h1

end MathlibExt.ColemanPolylog
