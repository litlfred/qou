/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.PLLipschitz
import QOU.Transcendental.BraidKnotOctonion.PLLipschitz.ExistsLipschitzHSymm

set_option autoImplicit false

/-!
# Double points of the swept surface are local (issue #8902, stage 2: general position)

The surface swept by a moving link can meet itself: a point of the link at one time can be hit by
another point of the link at a later time. For a PL ambient isotopy this can only happen between
points that were close to begin with, at a distance bounded by a constant times the time gap. So
general position only has to be arranged inside small boxes of the (time, parameter) square.

## What is a THEOREM here

* `AmbientIsotopy.exists_norm_sub_le_of_H_eq` — for a PL ambient isotopy in finite dimension there
  is `C` with `‖x - y‖ ≤ C * |t₁ - t₂|` whenever `H t₁ x = H t₂ y`.

## What is NOT proved here

* The general-position statement for PL isotopies, and the gluing at event times.
-/

namespace QOU.MathlibExt.PL

open Set

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {L L' : PolygonalLink ℝ E}

namespace AmbientIsotopy

/-- **Double points of a PL ambient isotopy are local.** If two points are carried to the same
place at two times, they were at most `C` times the time gap apart. -/
theorem exists_norm_sub_le_of_H_eq [FiniteDimensional ℝ E] (I : AmbientIsotopy L L')
    (h : IsPL ℝ I.track) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (t₁ t₂ : unitInterval) (x y : E), I.H t₁ x = I.H t₂ y →
      ‖x - y‖ ≤ C * |(t₁ : ℝ) - t₂| := by
  obtain ⟨K, hK⟩ := h.lipschitz
  obtain ⟨K', hK'⟩ := I.exists_lipschitz_H_symm h
  refine ⟨K' * K, by positivity, fun t₁ t₂ x y hxy => ?_⟩
  have h1 : dist x y ≤ K' * dist (I.H t₂ y) (I.H t₁ y) := by
    have := (hK' t₁).dist_le_mul (I.H t₂ y) (I.H t₁ y)
    rw [Homeomorph.symm_apply_apply, ← hxy, Homeomorph.symm_apply_apply] at this
    rwa [hxy] at this
  have h2 : dist (I.H t₂ y) (I.H t₁ y) ≤ K * |(t₁ : ℝ) - t₂| := by
    have := hK.dist_le_mul ((t₂ : ℝ), y) ((t₁ : ℝ), y)
    simp only [track, clamp01, Set.projIcc_val, Prod.dist_eq, dist_self, Real.dist_eq] at this
    rw [max_eq_left (abs_nonneg _), abs_sub_comm] at this
    exact this
  rw [← dist_eq_norm]
  calc dist x y ≤ K' * dist (I.H t₂ y) (I.H t₁ y) := h1
    _ ≤ K' * (K * |(t₁ : ℝ) - t₂|) := mul_le_mul_of_nonneg_left h2 (by positivity)
    _ = K' * K * |(t₁ : ℝ) - t₂| := by ring

end AmbientIsotopy

end QOU.MathlibExt.PL
