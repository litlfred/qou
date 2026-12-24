import QOU.Core.FlipDrawing
import QOU.Transcendental.SimplexGluing.SurfaceFlip

/-!
# SimplexGluing: a flip of a triangulated surface, as a pair of maps

* `exists_flip_layer`: two adjacent triangles of a triangulated surface can be flipped, and the map of the tetrahedron
  depends only on the foot of a point.

Archimedean step: T3 `exists_flip_layer`
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

open Point

/-- **Two adjacent triangles can be flipped.** -/
theorem exists_flip_layer {S Z : Type*} [Finite S] [DecidableEq S] [TopologicalSpace Z]
    {μ : S → Point (Fin 3) ℝ 2 → Z} (hμ : IsMarked μ) (hp : ∀ s, IsProperMap (μ s)) {f g : S} (hfg : f ≠ g)
    (hadj : ∀ a, a.coord 2 = 0 → μ f a = μ g a) :
    ∃ (q : Point (Fin 4) ℝ 2 → Z) (μ' : S → Point (Fin 3) ℝ 2 → Z), Continuous q ∧ FlipMaps f g q μ μ' ∧
      (∀ p p', foot p = foot p' → q p = q p') ∧ IsMarked μ' ∧ ∀ s, IsProperMap (μ' s) := by
  obtain ⟨q, H, μ', ⟨cq, -, -, -, a3⟩, q1, q2, -, -, -, -, c1, c2, c3, c4⟩ :=
    hμ.exists_layer (fun s => (hp s).continuous) hp hfg hadj
  refine ⟨q, μ', cq, ⟨fun a => (q1 (face a) a (foot_of_bottom (min_eq_right (a.nonneg 2))).symm).symm,
    fun a => (q2 _ a (foot_of_bottom (min_eq_left (a.nonneg 2))).symm).symm, c1, c2, c3⟩, fun p p' hp => ?_, c4, a3⟩
  rcases min_choice ((foot p).coord 2) ((foot p).coord 3) with h | h
  · obtain ⟨a, ha⟩ := exists_face ((foot p).map permB₂) (h.symm.trans (foot_bottom p))
    have : (face a).map permB₂ = foot p := by
      rw [ha]; exact Point.ext (funext fun i => congrArg (foot p).coord (by revert i; decide))
    exact (q2 p a this).trans (q2 p' a (this.trans hp)).symm
  · obtain ⟨a, ha⟩ := exists_face _ (h.symm.trans (foot_bottom p))
    exact (q1 p a ha).trans (q1 p' a (ha.trans hp)).symm

end QOU.Core.SimplexGluing
