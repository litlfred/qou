import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs
import QOU.Transcendental.MathlibExt.MobiusEnergy.InversionLine
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopContinuous
import QOU.Transcendental.MathlibExt.MobiusEnergy.PtolemyEq
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopPtolemyEqZero
import QOU.Transcendental.MathlibExt.MobiusEnergy.ExistsLine
import QOU.Transcendental.MathlibExt.MobiusEnergy.EqAddView
import QOU.Transcendental.MathlibExt.MobiusEnergy.NormView
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopNeOfLintegralNeTop
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopAeLintegralNeTop
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopExistsNe

/-!
# The Möbius energy of a rectifiable loop: `isRoundCircle_of_loopEnergy_eq_four`

Archimedean step: T3 `isRoundCircle_of_loopEnergy_eq_four`

-- Ref: [bryson-freedman-he-wang1993] Theorem A
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace ENNReal

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsLoop
variable {ℓ : ℝ} {γ : ℝ → E} (h : IsLoop ℓ γ)
include h

/-- **A loop of energy `4` runs once around a round circle** (Bryson–Freedman–He–Wang, Theorem A). -/
theorem isRoundCircle_of_loopEnergy_eq_four (h4 : loopEnergy ℓ γ = 4) :
    IsRoundCircle (range γ) ∧ InjOn γ (Ico 0 ℓ) := by
  have hℓ := h.pos
  have hγ := h.continuous
  have hfin : loopEnergy ℓ γ ≠ ∞ := by rw [h4]; simp
  haveI : NeBot (ae (volume.restrict (Ioc 0 ℓ))) := by
    rw [ae_neBot, Ne, Measure.restrict_eq_zero, Real.volume_Ioc, ENNReal.ofReal_eq_zero]; linarith
  obtain ⟨t, ht⟩ := (h.ae_lintegral_ne_top hfin).exists
  have hne (s : ℝ) (hs : s ∈ Ioo t (t + ℓ)) : γ s ≠ γ t := h.ne_of_lintegral_ne_top ht hs
  have hlt : t < t + ℓ := by linarith
  have hsub (s : ℝ) (hs : s ∈ Ioo t (t + ℓ)) : 0 < ‖γ s - γ t‖ := norm_pos_iff.2 (sub_ne_zero.2 (hne s hs))
  have hcV : ContinuousOn (view γ t) (Ioo t (t + ℓ)) := by
    unfold view
    exact ContinuousOn.smul (ContinuousOn.inv₀ (by fun_prop) fun s hs => (pow_pos (hsub s hs) 2).ne') (by fun_prop)
  have hz (x : ℝ) (hx : γ x = γ t) (l : Filter ℝ) (hl : l ≤ 𝓝 x) (hm : ∀ᶠ s in l, s ∈ Ioo t (t + ℓ)) :
      Tendsto (fun s => ‖view γ t s‖) l atTop := by
    have a : Tendsto (fun s => ‖γ s - γ t‖) l (𝓝[>] 0) := by
      refine tendsto_nhdsWithin_iff.2 ⟨?_, hm.mono fun s hs => hsub s hs⟩
      have : Tendsto (fun s => ‖γ s - γ t‖) (𝓝 x) (𝓝 ‖γ x - γ t‖) := (by fun_prop : Continuous _).tendsto _
      rw [hx, sub_self, norm_zero] at this
      exact this.mono_left hl
    exact (tendsto_inv_nhdsGT_zero.comp a).congr' (hm.mono fun s hs => (norm_view (hne s hs)).symm)
  obtain ⟨m, w, r, hw1, hV, hcov⟩ := exists_line hlt hcV
    (hz t rfl _ nhdsWithin_le_nhds (Ioo_mem_nhdsGT hlt))
    (hz (t + ℓ) (h.periodic t) _ nhdsWithin_le_nhds (Ioo_mem_nhdsLT hlt)) (by
      intro x hx y hy z hz hxy hyz
      have h0 := h.ptolemy_eq_zero h4 (a := x - t) (b := y - t) (c := z - t) (by linarith [hx.1]) (by linarith)
        (by linarith) (by linarith [hz.2]) t
      rw [add_sub_cancel, add_sub_cancel, add_sub_cancel, ptolemy_eq (hne x hx) (hne y hy) (hne z hz), mul_eq_zero,
        or_iff_left (mul_pos (mul_pos (hsub x hx) (hsub y hy)) (hsub z hz)).ne'] at h0
      rw [← dist_add_dist_eq_iff, dist_eq_norm, dist_eq_norm, dist_eq_norm]
      linarith)
  constructor
  · set n := m - ⟪m, w⟫ • w with hnd
    have hwn : ⟪w, n⟫ = 0 := by
      rw [hnd, inner_sub_right, inner_smul_right, real_inner_self_eq_norm_sq, hw1, real_inner_comm]; ring
    have hZ (s : ℝ) (hs : s ∈ Ioo t (t + ℓ)) : view γ t s = n + (r s + ⟪m, w⟫) • w := by
      rw [hV s hs, hnd, add_smul]; abel
    have hcov' (a : ℝ) : ∃ s ∈ Ioo t (t + ℓ), r s + ⟪m, w⟫ = a := by
      obtain ⟨s, hs, e⟩ : a - ⟪m, w⟫ ∈ r '' Ioo t (t + ℓ) := hcov ▸ mem_univ _
      exact ⟨s, hs, by rw [e, sub_add_cancel]⟩
    have hn : n ≠ 0 := by
      intro hn
      obtain ⟨s, hs, e⟩ := hcov' 0
      have h2 := eq_add_view (hne s hs)
      rw [hZ s hs, hn, e, zero_smul, add_zero, smul_zero, add_zero] at h2
      exact hne s hs h2
    refine ⟨_, w, ‖n‖⁻¹ • n, (2 * ‖n‖)⁻¹, by have := norm_pos_iff.2 hn; positivity, hw1, ?_, ?_,
      Eq.trans ?_ (inversion_line (b := γ t) hn hw1 hwn)⟩
    · rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.2 hn)]
    · rw [inner_smul_right, hwn, mul_zero]
    · ext z
      constructor
      · rintro ⟨x, rfl⟩
        obtain ⟨s, hs, e⟩ := h.periodic.exists_mem_Ico hℓ x t
        rw [e]
        rcases hs.1.eq_or_lt with rfl | h1
        · exact mem_insert _ _
        · refine .inr ⟨r s + ⟪m, w⟫, ?_⟩
          simp only [← hZ s ⟨h1, hs.2⟩]
          exact (eq_add_view (hne s ⟨h1, hs.2⟩)).symm
      · rintro (rfl | ⟨a, rfl⟩)
        · exact ⟨t, rfl⟩
        · obtain ⟨s, hs, rfl⟩ := hcov' a
          refine ⟨s, ?_⟩
          simp only [← hZ s hs]
          exact eq_add_view (hne s hs)
  · have key {x y : ℝ} (hx : 0 ≤ x) (hxy : x < y) (hy : y < ℓ) : γ x ≠ γ y := by
      intro e
      have hP (u v : ℝ) (hu : u ∈ Ioo x y) (hv : v ∈ Icc y ℓ) (hv' : v < x + ℓ) :
          ‖γ u - γ x‖ = 0 ∨ ‖γ v - γ x‖ = 0 := by
        have h0 := h.ptolemy_eq_zero h4 (a := u - x) (b := y - x) (c := v - x) (by linarith [hu.1])
          (by linarith [hu.2]) (by linarith [hv.1]) (by linarith) x
        rw [add_sub_cancel, add_sub_cancel, add_sub_cancel, ptolemy, ← e, sub_self, norm_zero, mul_zero, sub_zero,
          norm_sub_rev (γ x) (γ v)] at h0
        rw [← mul_eq_zero]; linarith
      obtain ⟨u, hu, u', hu', hne'⟩ := h.exists_ne hfin hx hxy hy.le
      obtain ⟨u, hu, hne'⟩ : ∃ u ∈ Icc x y, γ u ≠ γ x := by
        by_contra hc
        push_neg at hc
        exact hne' ((hc u hu).trans (hc u' hu').symm)
      have hu1 : u ∈ Ioo x y := ⟨hu.1.lt_of_ne (by rintro rfl; exact hne' rfl),
        hu.2.lt_of_ne (by rintro rfl; exact hne' e.symm)⟩
      have hc (v : ℝ) (hv : v ∈ Icc y ((y + ℓ) / 2)) : γ v = γ x :=
        sub_eq_zero.1 (norm_eq_zero.1 ((hP u v hu1 ⟨hv.1, by linarith [hv.2]⟩ (by linarith [hv.2])).resolve_left
          (norm_ne_zero_iff.2 (sub_ne_zero.2 hne'))))
      obtain ⟨v, hv, v', hv', hvv⟩ := h.exists_ne hfin (hx.trans hxy.le) (show y < (y + ℓ) / 2 by linarith)
        (by linarith)
      exact hvv ((hc v hv).trans (hc v' hv').symm)
    intro x hx y hy e
    rcases lt_trichotomy x y with hlt | rfl | hlt
    · exact absurd e (key hx.1 hlt hy.2)
    · rfl
    · exact absurd e.symm (key hy.1 hlt hx.2)

end IsLoop
end MobiusEnergy
