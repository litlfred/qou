import QOU.Core.SurfaceGluing

/-!
# QOU.Core.FlipDrawing — the triangles after a flip, read off the square under the tetrahedron

* `FlipMaps.drawn`: let the map `q` of the tetrahedron of a flip depend only on the foot of a point. If `k ∘ q` is a
  map `σ` that also depends only on the foot, on the two triangles before the flip, then it is `σ` everywhere, so the
  two triangles after the flip are given by `σ` too.
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

open Point

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **The triangles after a flip, from those before it.** -/
theorem FlipMaps.drawn {S X Y : Type*} {f g : S} {q : Point (Fin 4) R 2 → X} {ν ν' : S → Point (Fin 3) R 2 → X}
    (h : FlipMaps f g q ν ν') (hq : ∀ p p', foot p = foot p' → q p = q p') (k : X → Y) {σ : Point (Fin 4) R 2 → Y}
    (hσ : ∀ p, σ (foot p) = σ p) (hf : ∀ a, k (ν f a) = σ (face a))
    (hg : ∀ a, k (ν g a) = σ ((face a).map permB₂)) :
    (∀ a, k (ν' f a) = σ ((face a).map permT₁)) ∧ ∀ a, k (ν' g a) = σ ((face a).map permT₀) := by
  have key : ∀ p, k (q p) = σ p := fun p => by
    rw [← hσ p, hq p (foot p) (foot_of_bottom (foot_bottom p)).symm]
    rcases min_choice ((foot p).coord 2) ((foot p).coord 3) with h' | h'
    · obtain ⟨a, ha⟩ := exists_face ((foot p).map permB₂) (h'.symm.trans (foot_bottom p))
      have : (face a).map permB₂ = foot p := by
        rw [ha]; exact Point.ext (funext fun i => congrArg (foot p).coord (by revert i; decide))
      rw [← this, ← hg, h.bot_g]
    · obtain ⟨a, ha⟩ := exists_face _ (h'.symm.trans (foot_bottom p))
      rw [← ha, ← hf, h.bot_f]
  exact ⟨fun a => by rw [h.top_f, key], fun a => by rw [h.top_g, key]⟩

end QOU.Core.SimplexGluing
