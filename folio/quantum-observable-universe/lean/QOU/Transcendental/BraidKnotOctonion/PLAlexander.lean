/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.AlexanderTrack
import QOU.Transcendental.BraidKnotOctonion.PLHomeo
import Mathlib.Topology.Algebra.ConstMulAction

set_option autoImplicit false

/-!
# The PL Alexander trick (issue #8902, Moise build part A)
-/

namespace QOU.MathlibExt.PL

open Set

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-! ## The Alexander family -/

/-- The Alexander family as homeomorphisms: `x ↦ s • h (s⁻¹ • x)`, the identity at `s = 0`. -/
noncomputable def alexH (h : E ≃ₜ E) (s : ℝ) : E ≃ₜ E :=
  if hs : s = 0 then Homeomorph.refl E else
    ((Homeomorph.smulOfNeZero s⁻¹ (inv_ne_zero hs)).trans h).trans (Homeomorph.smulOfNeZero s hs)

lemma alexH_apply (h : E ≃ₜ E) (s : ℝ) (x : E) : alexH h s x = alexFun h s x := by
  by_cases hs : s = 0
  · simp [alexH, alexFun, hs]
  · simp [alexH, alexFun, hs]

lemma alexH_symm_apply (h : E ≃ₜ E) (s : ℝ) (x : E) :
    (alexH h s).symm x = alexFun h.symm s x := by
  by_cases hs : s = 0
  · simp [alexH, alexFun, hs]
  · simp [alexH, alexFun, hs, Homeomorph.smulOfNeZero, Units.smul_def]

/-! ## The Alexander trick -/

/-- **From PL Alexander tracks to a PL isotopy.** -/
theorem PLIsotopicToId.of_alexTrack [FiniteDimensional ℝ E] (h : E ≃ₜ E)
    (hT : IsPL ℝ fun p : ℝ × E => alexFun h (clamp01 p.1 : ℝ) p.2)
    (hTs : IsPL ℝ fun p : ℝ × E => alexFun h.symm (clamp01 p.1 : ℝ) p.2) : PLIsotopicToId h := by
  have hval : ∀ s : unitInterval, (clamp01 (s : ℝ) : ℝ) = s := fun s => by
    rw [clamp01_of_mem s.2.1 s.2.2]
  have hemb : Continuous fun p : unitInterval × E => ((p.1 : ℝ), p.2) :=
    (continuous_subtype_val.comp continuous_fst).prodMk continuous_snd
  refine ⟨{ H := fun s => alexH h s
            continuous := ?_
            continuous_symm := ?_
            start := fun x => by simp [alexH_apply, alexFun_zero]
            finish := fun x => by simp [alexH_apply, alexFun_one]
            isPL := ?_ }⟩
  · convert hT.continuous.comp hemb using 1
    funext p
    simp only [Function.comp_apply, alexH_apply, hval]
  · convert hTs.continuous.comp hemb using 1
    funext p
    simp only [Function.comp_apply, alexH_symm_apply, hval]
  · convert hT using 1
    funext p
    exact alexH_apply _ _ _

/-- **The PL Alexander trick.** In finite dimension, a homeomorphism that is PL and the identity
outside a ball is PL isotopic to the identity. -/
theorem plIsotopicToId_of_eq_outside [FiniteDimensional ℝ E] (h : E ≃ₜ E) (hPL : IsPL ℝ h)
    (R : ℝ) (hR : ∀ y, R ≤ ‖y‖ → h y = y) : PLIsotopicToId h := by
  classical
  let b := Module.finBasis ℝ E
  let c : Fin (Module.finrank ℝ E) → E →ₗ[ℝ] ℝ := fun k => b.coord k
  let cCLM : Fin (Module.finrank ℝ E) → E →L[ℝ] ℝ := fun k =>
    LinearMap.toContinuousLinearMap (c k)
  have hc : ∀ y, (∀ k, c k y = 0) → y = 0 := fun y hy =>
    b.ext_elem fun k => by simpa [c] using hy k
  set S : ℝ := ∑ k, ‖cCLM k‖ + 1 with hS
  have hSpos : 0 < S := by positivity
  have hR' : ∀ y, (∃ k, R * S ≤ |c k y|) → h y = y := by
    rintro y ⟨k, hk⟩
    apply hR
    by_contra hlt
    push_neg at hlt
    have hck : ‖cCLM k‖ ≤ S := by
      rw [hS]
      have := Finset.single_le_sum (f := fun k => ‖cCLM k‖) (fun k _ => norm_nonneg _)
        (Finset.mem_univ k)
      linarith
    have h1 : |c k y| ≤ ‖cCLM k‖ * ‖y‖ := by
      rw [← Real.norm_eq_abs]; exact (cCLM k).le_opNorm y
    have h2 : ‖cCLM k‖ * ‖y‖ ≤ S * ‖y‖ := mul_le_mul_of_nonneg_right hck (norm_nonneg _)
    have h3 : S * ‖y‖ < S * R := mul_lt_mul_of_pos_left hlt hSpos
    linarith [mul_comm R S]
  have hR'' : ∀ y, (∃ k, R * S ≤ |c k y|) → h.symm y = y := fun y hy =>
    h.symm_apply_eq.mpr (hR' y hy).symm
  have hPLs : IsPL ℝ h.symm :=
    IsPL.of_leftInverse hPL (fun x => h.symm_apply_apply x) (fun y => h.apply_symm_apply y)
  exact PLIsotopicToId.of_alexTrack h (isPL_alexTrack c (R * S) hc hPL hR')
    (isPL_alexTrack c (R * S) hc hPLs hR'')

/-- **A compactly supported PL homeomorphism carrying `L` onto `L'` gives a PL ambient
isotopy.** -/
theorem PLAmbientIsotopic.of_eq_outside [FiniteDimensional ℝ E] {L L' : PolygonalLink ℝ E}
    (h : E ≃ₜ E) (hPL : IsPL ℝ h) (R : ℝ) (hR : ∀ y, R ≤ ‖y‖ → h y = y)
    (e : Fin L.k ≃ Fin L'.k)
    (hfin : ∀ i, ∃ φ : ℝ → ℝ, OrientedReparam φ ∧
      ∀ t, h ((L.comp i).param t) = (L'.comp (e i)).param (φ t)) :
    PLAmbientIsotopic L L' :=
  PLAmbientIsotopic.of_plIsotopy (plIsotopicToId_of_eq_outside h hPL R hR).some e hfin

end QOU.MathlibExt.PL
