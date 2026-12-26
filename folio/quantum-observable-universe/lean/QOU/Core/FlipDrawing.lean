import QOU.Core.SurfaceGluing

/-!
# QOU.Core.FlipDrawing — the triangles after a flip, read off the square under the tetrahedron

* `FlipMaps.drawn`: let the map `q` of the tetrahedron of a flip depend only on the foot of a point. If `k ∘ q` is a
  map `σ` that also depends only on the foot, on the two triangles before the flip, then it is `σ` everywhere, so the
  two triangles after the flip are given by `σ` too.
* `FlipMaps.unique`: a map that takes one triangulation to another also takes the flipped one to the flipped one.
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

/-- **A flip is determined by the triangles before it.** -/
theorem FlipMaps.unique {S X Y : Type*} {f g : S} {q : Point (Fin 4) R 2 → X} {ν ν' : S → Point (Fin 3) R 2 → X}
    {r : Point (Fin 4) R 2 → Y} {μ μ' : S → Point (Fin 3) R 2 → Y} (h : FlipMaps f g q ν ν')
    (hq : ∀ p p', foot p = foot p' → q p = q p') (h' : FlipMaps f g r μ μ')
    (hr : ∀ p p', foot p = foot p' → r p = r p') {k : X → Y} (hk : ∀ s a, k (ν s a) = μ s a) (s : S)
    (a : Point (Fin 3) R 2) : k (ν' s a) = μ' s a := by
  obtain ⟨h1, h2⟩ := h.drawn hq k (σ := r) (fun p => hr _ _ (foot_of_bottom (foot_bottom p)))
    (fun a => (hk f a).trans (h'.bot_f a)) fun a => (hk g a).trans (h'.bot_g a)
  by_cases hf : s = f
  · rw [hf, h1, h'.top_f]
  · by_cases hg : s = g
    · rw [hg, h2, h'.top_g]
    · rw [h.other s a hf hg, h'.other s a hf hg, hk]

end QOU.Core.SimplexGluing
