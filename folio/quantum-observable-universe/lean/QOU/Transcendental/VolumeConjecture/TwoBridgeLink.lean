import QOU.Transcendental.PillowSolid.LinkPolygon
import QOU.Transcendental.PolygonMoves.ClosedBraid
import QOU.Transcendental.VolumeConjecture.Statement

/-!
# The complement of a drawn 2-bridge link and of a closed braid

* `exists_homeomorph_linkCompl`: let `w` be a 2-bridge word and `b` a braid word. If a homeomorphism of space takes the polygon of `w` onto the closure of `b`, then
  the complement of the link drawn by the diagram of `w` in the 3-sphere is homeomorphic to the complement of the closure of `b`. This holds for every choice of the
  half twists and of the homeomorphism from the bridge space to the sphere.

Archimedean step: T3 `exists_homeomorph_linkCompl`
-/

set_option autoImplicit false

namespace QOU.VolumeConjecture

open Set QOU.Core QOU.Core.OctahedralGluing QOU.Core.SimplexGluing QOU.Core.PolygonMoves QOU.LinkCarrier QOU.MathlibExt.PL.GeomBraid QOU.BraidKnot
open _root_.MathlibExt.SphereChart

/-- **The complements of the two drawings are homeomorphic.** -/
theorem exists_homeomorph_linkCompl {n m : ℕ} (w : Word n) {Ψ : Bool → ℝ → Pillowcase ℝ ≃ Pillowcase ℝ} (hΨ : HalfTwists Ψ) (b : BraidWord m) {c : ℤ}
    (hc : c ≠ 0) (h : ∃ e : (Fin 3 → ℝ) ≃ₜ (Fin 3 → ℝ), e '' carrier ℝ w.edges = carrier ℝ (closureEdges b c))
    (s : Bridge ℝ 0 1 w.cupSlope.1 w.cupSlope.2 ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1) :
    Nonempty (((s '' w.drawnLink Ψ)ᶜ : Set _) ≃ₜ linkCompl (closureLink b)) := by
  obtain ⟨f, hf⟩ := w.exists_link_polygon hΨ
  obtain ⟨e, he⟩ := h
  let m₁ : (Fin 3 → ℝ) ≃ₜ (Fin 3 → ℝ) := Homeomorph.smulOfNeZero (2 : ℝ) two_ne_zero
  let m₂ : (Fin 3 → ℝ) ≃ₜ (Fin 3 → ℝ) := Homeomorph.smulOfNeZero (2 * c : ℝ) (mul_ne_zero two_ne_zero (Int.cast_ne_zero.2 hc))
  let g : (Fin 3 → ℝ) ≃ₜ (Fin 3 → ℝ) := (m₁.trans e).trans m₂.symm
  have hg : ∀ x, (2 : ℝ) • x ∈ carrier ℝ w.edges ↔ g x ∈ (closureLink b).carrier := fun x => by
    have : (2 * c : ℝ) • g x = e ((2 : ℝ) • x) := m₂.apply_symm_apply (e (m₁ x))
    rw [← smul_mem_carrier_closureEdges b hc, this, ← he, e.injective.mem_set_image]
  let k := OnePoint.equivOfIsEmbeddingOfRangeEq pole chart isEmbedding_chart range_chart
  have hk : ∀ p : Fin 3 → ℝ, k p = chart p := fun _ => rfl
  let H : Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1 ≃ₜ HyperbolicVolume.S3 := ((s.symm.trans f).trans g.onePointCongr).trans k
  refine ⟨H.subtype fun y => not_congr ?_⟩
  obtain ⟨y, rfl⟩ := s.surjective y
  have hy : f y ∈ f '' w.drawnLink Ψ ↔ y ∈ w.drawnLink Ψ := f.injective.mem_set_image
  have hH : H (s y) = k (g.onePointCongr (f y)) := by
    change k (g.onePointCongr (f (s.symm (s y)))) = _
    rw [s.symm_apply_apply]
  rw [s.injective.mem_set_image, ← hy, hf, hH]
  constructor
  · rintro ⟨x, hx, h⟩
    refine ⟨g x, (hg x).1 hx, ?_⟩
    rw [← h, ← hk]; rfl
  · rintro ⟨x, hx, h⟩
    refine ⟨g.symm x, (hg _).2 (by rwa [g.apply_symm_apply]), g.onePointCongr.injective (k.injective (Eq.trans ?_ h))⟩
    rw [← hk]
    change k ((g (g.symm x) : Fin 3 → ℝ) : OnePoint (Fin 3 → ℝ)) = _
    rw [g.apply_symm_apply]

end QOU.VolumeConjecture
