import QOU.Transcendental.BorromeanComplement.BraidCarrier
import QOU.Transcendental.BorromeanComplement.HyperbolicStructure
import QOU.Transcendental.BorromeanComplement.RhombiCarrier
import QOU.Transcendental.PolygonMoves.Run

/-!
# The complement of the closed braid `(σ₀ σ₁⁻¹)³` is hyperbolic of volume `8 G`

There is a homeomorphism of space that carries the closure of the braid `(σ₀ σ₁⁻¹)³` onto the three rhombi `rings ℝ`. So the complement of
this closed braid in the 3-sphere is homeomorphic to the space glued from two ideal octahedra, and this space has a complete hyperbolic
structure in which the eight ideal tetrahedra have the volume `8 G` together.

**Why.** The homeomorphism is the composition of 83 moves of polygons, each checked with integers (`run_moves`), and of two affine maps. It
extends to the point at infinity.

Archimedean step: T3 `closedBraid_hyperbolic`

-- Ref: [thurston1978] W. P. Thurston, The geometry and topology of three-manifolds, Section 3.4.
-/

set_option autoImplicit false

namespace QOU.Core.BorromeanComplement

open Set QOU.Core.PolygonMoves QOU.Core.SimplexGluing QOU.MathlibExt.PL.GeomBraid QOU.HyperbolicVolume.Angled
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincareGlobalStep QOU.FluidDynamics Topology

/-- The complement of the closed braid `(σ₀ σ₁⁻¹)³` in the 3-sphere. -/
def braidCompl : Set (OnePoint (Fin 3 → ℝ)) :=
  {y | ∀ x ∈ (closureLink braidWord).carrier, y ≠ (x : OnePoint (Fin 3 → ℝ))}

/-- **The closed braid `(σ₀ σ₁⁻¹)³` is the Borromean rings, and its complement in the 3-sphere is two ideal octahedra with a complete
hyperbolic structure of volume `8 G`.** -/
theorem closedBraid_hyperbolic :
    (∃ h : (Fin 3 → ℝ) ≃ₜ (Fin 3 → ℝ), h '' (closureLink braidWord).carrier = rings ℝ) ∧
    ∃ (_ : braidCompl ≃ₜ Octahedra) (A : Set (OpenPartialHomeomorph Octahedra H3)) (φ : Fin 8 → Point (Fin 4) ℝ 2 → H3),
      IsHyperbolicAtlas A ∧ IsCompleteAtlasOfFiniteVolume A ∧
      (∀ t, IsIdealTet ![Real.pi / 2, Real.pi / 4, Real.pi / 4] (φ t)) ∧
      (∀ e ∈ A, ∀ t x, Glue.pt _ t x ∈ e.source →
        ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt _ t y) = g (φ t y)) ∧
      ∑ t, H3.vol (Set.range (φ t)) = ENNReal.ofReal (8 * ClausenFunctionMathlibFiller.Catalan_constant) := by
  obtain ⟨S, hS, h1, h2⟩ := run_moves
  obtain ⟨e, he⟩ := exists_homeomorph_of_run moves hS
  have hc : carrier ℝ S = carrier ℝ rhombi := by
    ext x
    constructor
    · rintro ⟨s, hs, hx⟩; exact ⟨s, h1 s hs, hx⟩
    · rintro ⟨s, hs, hx⟩
      rcases h2 s hs with h | h
      · exact ⟨s, h, hx⟩
      · exact ⟨_, h, (segment_symm ℝ _ _).subset hx⟩
  -- the affine map of the rhombi has an inverse
  let G : (Fin 3 → ℝ) ≃ₜ (Fin 3 → ℝ) :=
    { toFun := placeReal
      invFun := fun y => ![(y 0 - 36) / 96 + y 1 / 144 - y 2 / 54, -((y 0 - 36) / 96) + y 1 / 144 - y 2 / 54, -(y 1 / 72) - y 2 / 54]
      left_inv := fun x => by
        funext i
        fin_cases i <;> simp [placeReal] <;> ring
      right_inv := fun y => by
        funext i
        fin_cases i <;> simp [placeReal] <;> ring
      continuous_toFun := by
        refine continuous_pi fun i => ?_
        fin_cases i
        exacts [(by fun_prop : Continuous fun x : Fin 3 → ℝ => 36 + 48 * (x 0 - x 1)),
          (by fun_prop : Continuous fun x : Fin 3 → ℝ => 24 * (x 0 + x 1 - 2 * x 2)),
          (by fun_prop : Continuous fun x : Fin 3 → ℝ => -18 * (x 0 + x 1 + x 2))]
      continuous_invFun := by
        refine continuous_pi fun i => ?_
        fin_cases i
        exacts [(by fun_prop : Continuous fun x : Fin 3 → ℝ => (x 0 - 36) / 96 + x 1 / 144 - x 2 / 54),
          (by fun_prop : Continuous fun x : Fin 3 → ℝ => -((x 0 - 36) / 96) + x 1 / 144 - x 2 / 54),
          (by fun_prop : Continuous fun x : Fin 3 → ℝ => -(x 1 / 72) - x 2 / 54)] }
  let m : (Fin 3 → ℝ) ≃ₜ (Fin 3 → ℝ) := Homeomorph.smulOfNeZero (12 : ℝ) (by norm_num)
  let h := (m.trans e).trans G.symm
  have hh : ∀ x, h x ∈ rings ℝ ↔ x ∈ (closureLink braidWord).carrier := by
    intro x
    rw [← mem_carrier_rhombi, ← smul_mem_carrier_braidEdges, ← hc, ← he]
    show G (G.symm (e (m x))) ∈ _ ↔ _
    rw [G.apply_symm_apply, e.injective.mem_set_image]
    rfl
  refine ⟨⟨h, ?_⟩, ?_⟩
  · ext y
    constructor
    · rintro ⟨x, hx, rfl⟩; exact (hh x).2 hx
    · intro hy; exact ⟨h.symm y, (hh _).1 (by rwa [h.apply_symm_apply]), h.apply_symm_apply y⟩
  · obtain ⟨c, A, φ, hA⟩ := borromeanRings_hyperbolic
    refine ⟨(h.onePointCongr.subtype fun y => ?_).trans c, A, φ, hA⟩
    constructor
    · intro hy x hx hxy
      refine hy (h.symm x) ((hh _).1 (by rwa [h.apply_symm_apply])) (h.onePointCongr.injective (hxy.trans ?_))
      exact congrArg _ (h.apply_symm_apply x).symm
    · intro hy x hx hxy
      exact hy (h x) ((hh x).2 hx) (hxy ▸ rfl)

end QOU.Core.BorromeanComplement
