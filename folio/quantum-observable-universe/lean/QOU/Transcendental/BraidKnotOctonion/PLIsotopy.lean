/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLMaps
import QOU.Transcendental.BraidKnotOctonion.PLMapsTopology
import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy
import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy.AmbientIsotopicOfRelabel

set_option autoImplicit false

/-!
# PL ambient isotopy of polygonal links (issue #8902, stage 2, part 8)

Owner ruling 2026-11-21 ("Both"): after the topological version, PL isotopy and the proof that
the two agree. This file defines the PL version over `ℝ`, consuming the ordered-field `IsPL ℝ`
closure from `BraidKnotOctonion/PLMaps.lean` and `IsPL.of_leftInverse` from
`QOU/Transcendental/BraidKnotOctonion/PLMapsTopology.lean`.
-/

namespace QOU.MathlibExt.PL

open Set

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The clamp of `ℝ` onto the unit interval. -/
noncomputable abbrev clamp01 (t : ℝ) : unitInterval := projIcc 0 1 zero_le_one t

lemma clamp01_one_sub (t : ℝ) : clamp01 (1 - t) = unitInterval.symm (clamp01 t) := by
  apply Subtype.ext
  simp only [clamp01, unitInterval.coe_symm_eq, coe_projIcc]
  rcases le_total t 0 with h | h
  · rw [min_eq_right (by linarith : t ≤ 1), max_eq_left h,
      min_eq_left (by linarith : (1:ℝ) ≤ 1 - t), max_eq_right zero_le_one]
    ring
  rcases le_total t 1 with h' | h'
  · rw [min_eq_right h', max_eq_right h, min_eq_right (by linarith : 1 - t ≤ 1),
      max_eq_right (by linarith : (0:ℝ) ≤ 1 - t)]
  · rw [min_eq_left h', max_eq_right zero_le_one, min_eq_right (by linarith : 1 - t ≤ 1),
      max_eq_left (by linarith : 1 - t ≤ 0)]
    ring

variable {L L' L'' : PolygonalLink ℝ E}

namespace AmbientIsotopy

/-- The track `(t, x) ↦ H (clamp t) x` on `ℝ × E`. -/
noncomputable def track (I : AmbientIsotopy L L') (p : ℝ × E) : E := I.H (clamp01 p.1) p.2

/-- The inverse track `(t, y) ↦ (H (clamp t))⁻¹ y`. -/
noncomputable def trackInv (I : AmbientIsotopy L L') (p : ℝ × E) : E :=
  (I.H (clamp01 p.1)).symm p.2

/-- **The inverse track of a PL isotopy is PL** (finite dimension). -/
theorem isPL_trackInv [FiniteDimensional ℝ E] (I : AmbientIsotopy L L') (h : IsPL ℝ I.track) :
    IsPL ℝ I.trackInv := by
  have hΦ : IsPL ℝ (fun p : ℝ × E => (p.1, I.track p)) := (IsPL.fst ℝ).prodMk h
  have hΨ : IsPL ℝ (fun p : ℝ × E => (p.1, I.trackInv p)) := by
    refine IsPL.of_leftInverse hΦ (fun p => ?_) (fun p => ?_)
    · simp [track, trackInv]
    · simp [track, trackInv]
  have := (IsPL.snd ℝ).comp hΨ
  simpa [Function.comp_def] using this

lemma track_refl (L : PolygonalLink ℝ E) (p : ℝ × E) : (AmbientIsotopy.refl L).track p = p.2 :=
  rfl

lemma track_trans (I : AmbientIsotopy L L') (J : AmbientIsotopy L' L'') (p : ℝ × E) :
    (I.trans J).track p = J.track (p.1, I.track p) :=
  rfl

lemma track_symm (I : AmbientIsotopy L L') (p : ℝ × E) :
    I.symm.track p = I.track (1 - p.1, I.trackInv (1, p.2)) := by
  simp only [track, trackInv, AmbientIsotopy.symm, Homeomorph.trans_apply, clamp01_one_sub]
  have : clamp01 1 = 1 := Subtype.ext (by simp [clamp01])
  rw [this]

end AmbientIsotopy

/-- Two oriented polygonal links are **PL ambient isotopic**: some ambient isotopy between them
has a PL track. -/
def PLAmbientIsotopic (L L' : PolygonalLink ℝ E) : Prop :=
  ∃ I : AmbientIsotopy L L', IsPL ℝ I.track

namespace PLAmbientIsotopic

/-- **A PL ambient isotopy is an ambient isotopy.** -/
theorem ambientIsotopic (h : PLAmbientIsotopic L L') : AmbientIsotopic L L' :=
  let ⟨I, _⟩ := h; ⟨I⟩

theorem refl (L : PolygonalLink ℝ E) : PLAmbientIsotopic L L :=
  ⟨AmbientIsotopy.refl L, by
    have : (AmbientIsotopy.refl L).track = Prod.snd := funext (AmbientIsotopy.track_refl L)
    rw [this]
    exact IsPL.snd ℝ⟩

theorem trans (h : PLAmbientIsotopic L L') (h' : PLAmbientIsotopic L' L'') :
    PLAmbientIsotopic L L'' := by
  obtain ⟨I, hI⟩ := h
  obtain ⟨J, hJ⟩ := h'
  refine ⟨I.trans J, ?_⟩
  have : (I.trans J).track = J.track ∘ (fun p => (p.1, I.track p)) :=
    funext (AmbientIsotopy.track_trans I J)
  rw [this]
  exact hJ.comp ((IsPL.fst ℝ).prodMk hI)

theorem symm [FiniteDimensional ℝ E] (h : PLAmbientIsotopic L L') : PLAmbientIsotopic L' L := by
  obtain ⟨I, hI⟩ := h
  refine ⟨I.symm, ?_⟩
  have : I.symm.track =
      I.track ∘ (fun p : ℝ × E => (1 + -p.1, I.trackInv (1, p.2))) := by
    funext p
    rw [AmbientIsotopy.track_symm, Function.comp_apply, ← sub_eq_add_neg]
  rw [this]
  refine hI.comp (((IsPL.const ℝ 1).add (IsPL.fst ℝ).neg) |>.prodMk ?_)
  exact (I.isPL_trackInv hI).comp ((IsPL.const ℝ 1).prodMk (IsPL.snd ℝ))

end PLAmbientIsotopic

end QOU.MathlibExt.PL
