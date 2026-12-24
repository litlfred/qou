/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import QOU.Transcendental.BraidKnotOctonion.RivinSimilarityStructure

/-!
# Rivin's uniqueness theorem, with the Euclidean case

Source: I. Rivin, *Combinatorial optimization in geometry*, Theorem 1.4.

A singular Euclidean structure is a similarity structure with a circumscribed diameter for every face, so
that the two lengths `diam f * sin (angle)` of the two sides of an edge agree. Its dilatational holonomy
is trivial, so on a connected surface the dihedral angles determine it up to scale.

Archimedean step: T3 rivin_theorem_1_4 (through `similarityStructure_unique`).
-/

set_option autoImplicit false

namespace QOU.BraidKnotOctonion.RivinSimilarityStructure

open MathlibExt.AngleStructure

variable {F : Type*}

/-- A singular Euclidean structure on the triangulated surface `T`. By the law of sines the length of the
side `s` of the face `s.1` is `diam s.1 * sin (angle s)`. -/
structure EuclideanStructure (T : Triangulation F) extends SimilarityStructure F where
  /-- The diameter of the circumscribed circle of a face. -/
  diam : F → ℝ
  diam_pos : ∀ f, 0 < diam f
  /-- The two sides of an edge have the same length. -/
  length_glue : ∀ s, diam s.1 * Real.sin (angle s) =
    diam (T.glue s).1 * Real.sin (angle (T.glue s))

/-- The length of a side. -/
noncomputable def EuclideanStructure.length {T : Triangulation F} (a : EuclideanStructure T)
    (s : F × ZMod 3) : ℝ := a.diam s.1 * Real.sin (a.angle s)

/-- **Rivin 2003, Theorem 1.4.** Let `Δ` be an assignment of dihedral angles to the edges of a finite
triangulated surface `T`.

1. For every holonomy `H` there is at most one singular similarity structure with dihedral angles `Δ` and
   dilatational holonomy `H`.
2. If the surface is connected, two singular Euclidean structures with dihedral angles `Δ` have the same
   angles, and their lengths are proportional.

Cited result: arxiv-math-9907032v1#theorem:1.4 -/
theorem rivin_theorem_1_4 [Finite F] (T : Triangulation F) (Δ : F × ZMod 3 → ℝ) :
    (∀ (H : List (F × ZMod 3) → ℝ) (a b : SimilarityStructure F),
      T.IsDihedral a.angle Δ → T.IsDihedral b.angle Δ →
      (∀ f l, T.IsGallery f l f → dilatation T a l = H l) →
      (∀ f l, T.IsGallery f l f → dilatation T b l = H l) → a = b) ∧
    (T.IsConnected → ∀ a b : EuclideanStructure T,
      T.IsDihedral a.angle Δ → T.IsDihedral b.angle Δ →
      a.toSimilarityStructure = b.toSimilarityStructure ∧
        ∃ k : ℝ, 0 < k ∧ ∀ s, b.length s = k * a.length s) := by
  refine ⟨fun H a b ha hb hHa hHb => similarityStructure_unique T Δ H ha hb hHa hHb,
    fun hT a b ha hb => ?_⟩
  have hsin : ∀ (x : EuclideanStructure T) (s : F × ZMod 3), 0 < Real.sin (x.angle s) :=
    fun x s => sin_angle_pos x.toSimilarityStructure s
  have hdil : ∀ (x : EuclideanStructure T) (l : List (F × ZMod 3)) (f g : F), T.IsGallery f l g →
      x.diam f * dilatation T x.toSimilarityStructure l = x.diam g := by
    intro x l
    induction l with
    | nil => rintro f g rfl; exact mul_one _
    | cons s l ih =>
      rintro f g ⟨rfl, h⟩
      rw [show dilatation T x.toSimilarityStructure (s :: l) = Real.sin (x.angle s) /
          Real.sin (x.angle (T.glue s)) * dilatation T x.toSimilarityStructure l from List.prod_cons,
        ← ih _ _ h, ← mul_assoc, ← mul_div_assoc, x.length_glue,
        mul_div_cancel_right₀ _ (hsin x _).ne']
  have hone : ∀ (x : EuclideanStructure T) (f : F) (l : List (F × ZMod 3)), T.IsGallery f l f →
      dilatation T x.toSimilarityStructure l = 1 := fun x f l h =>
    mul_left_cancel₀ (x.diam_pos f).ne' ((hdil x l f f h).trans (mul_one _).symm)
  have hab : a.toSimilarityStructure = b.toSimilarityStructure :=
    similarityStructure_unique T Δ (fun _ => 1) ha hb (hone a) (hone b)
  refine ⟨hab, ?_⟩
  rcases isEmpty_or_nonempty F with hF | ⟨⟨f₀⟩⟩
  · exact ⟨1, one_pos, fun s => (hF.false s.1).elim⟩
  refine ⟨b.diam f₀ / a.diam f₀, div_pos (b.diam_pos f₀) (a.diam_pos f₀), fun s => ?_⟩
  obtain ⟨l, hl⟩ := hT f₀ s.1
  have h1 := hdil a l f₀ s.1 hl
  have h2 := hdil b l f₀ s.1 hl
  rw [← hab] at h2
  change b.diam s.1 * Real.sin (b.toSimilarityStructure.angle s) = b.diam f₀ / a.diam f₀ *
    (a.diam s.1 * Real.sin (a.angle s))
  rw [← hab, ← h1, ← h2]
  have := (a.diam_pos f₀).ne'
  field_simp

end QOU.BraidKnotOctonion.RivinSimilarityStructure
