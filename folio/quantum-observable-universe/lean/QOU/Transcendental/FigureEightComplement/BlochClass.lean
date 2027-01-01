import QOU.MassTheory.FigureEightShapeClass
import QOU.Transcendental.FigureEightComplement.CompleteShapes
import QOU.Transcendental.FigureEightComplement.HyperbolicStructure
import QOU.Transcendental.FigureEightComplement.TilingClass
import QOU.Transcendental.MassTheory.NahmRegulator.RegulatorFig8Class

/-!
# The Bloch class of the figure-eight knot complement is `2[ζ]`

Let `ζ = e^{iπ/3}`, a root of `z ^ 2 - z + 1`. The complement of the figure-eight knot in the 3-sphere is glued from two tetrahedra. In every complete
hyperbolic structure in which they are ideal tetrahedra, both have the shape `ζ`. So the sum of the classes of their shapes in the pre-Bloch group of `ℂ` is
`2[ζ]`. It is in the Bloch group, and its regulator is the volume of the complement (`figureEight_blochClass`).

**Why.** By `figureEight_complement` the complement has such a structure. By `regular_of_complete` the shapes are forced: a complete metric solves the
equations of `complete_iff`, and they have one solution with positive imaginary part. So the class is `[ζ] + [ζ]`. The two tetrahedra tile `ℍ³` under Riley's
group (`figureEight_exists_surgery`), so by `regulator_shapeClass` the regulator of the class is the volume.

Archimedean step: T3 figureEight_blochClass

-- Ref: [thurston1978] W. P. Thurston, The geometry and topology of three-manifolds, Section 3.1 and Chapter 4.
-- Ref: [neumann-yang1999] Neumann, Yang, Bloch invariants of hyperbolic 3-manifolds, Duke Math. J. 96 (1999) 29-59.
-/

set_option autoImplicit false

namespace QOU.Core.FigureEightComplement

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.RileyIdealTriangulations
open QOU.Core.SimplexGluing QOU.Core.OctahedralGluing QOU.FluidDynamics Topology
open QOU.HyperbolicVolume.Angled QOU.Core.QuaternionPoincare QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincareGlobalStep
open QOU.Archimedean.KnotComplementVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.HyperbolicVolume
open QOU.HyperbolicVolume.Neumann QOU.Archimedean.ThurstonVolumeAdditivity
open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass QOU.Archimedean.NahmRegulator

/-- **The Bloch class of the figure-eight knot complement is `2[ζ]`** for `ζ = e^{iπ/3}`, with `ζ ^ 2 - ζ + 1 = 0`.

1. Over any commutative ring `R`, the edge equation and the equation of the curve `cuspL` hold exactly when both shapes are one root `z` of
`z ^ 2 - z + 1`, and then the class is `2[z]`, in the Bloch group.
2. The complement of the knot, drawn by its standard diagram, is homeomorphic to the space `Tetrahedra` glued from two tetrahedra, which has a complete
hyperbolic structure with two ideal tetrahedra. It is the quotient of `ℍ³` by Riley's group.
3. In every complete hyperbolic structure on `Tetrahedra` whose two tetrahedra are ideal, with any angles `p`, all angles are `π/3`, both shapes are `ζ`, and
the sum of the classes of the shapes is `2[ζ]`.
4. This class is in the Bloch group, and its regulator is the volume of the quotient, `2 Cl₂(π/3)`. -/
theorem figureEight_blochClass {R : Type*} [CommRing R] [Nontrivial R] [DecidableEq R] {Ψ : Bool → ℝ → Pillowcase ℝ ≃ Pillowcase ℝ} (hΨ : HalfTwists Ψ) :
    (∀ x : Fin 2 × Fin 3 → Rˣ, (∀ i c, (1 - (x (i, c) : R)) * x (i, c + 1) = 1) →
      ((edgeProd figGluing x (0, 0, 1) = 1 ∧ cuspL.eval (linkCochain fun e => Additive.ofMul (x e)) = 0) ↔
        x (1, 0) = x (0, 0) ∧ (x (0, 0) : R) ^ 2 - x (0, 0) + 1 = 0) ∧
      (edgeProd figGluing x (0, 0, 1) = 1 → cuspL.eval (linkCochain fun e => Additive.ofMul (x e)) = 0 →
        shapeClass (fun i => (x (i, 0) : R)) = fig8Class (x (0, 0) : R) ∧ shapeClass (fun i => (x (i, 0) : R)) ∈ BlochGroup R)) ∧
    (∃ s : Bridge ℝ 0 1 Word.figureEight.cupSlope.1 Word.figureEight.cupSlope.2 ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1,
      (∃ (_ : ↥((s '' Word.figureEight.drawnLink Ψ)ᶜ) ≃ₜ Tetrahedra) (A : Set (OpenPartialHomeomorph Tetrahedra H3))
        (φ : Fin 2 → Point (Fin 4) ℝ 2 → H3), IsHyperbolicAtlas A ∧ IsCompleteAtlas A ∧ (∀ t, IsIdealTet (fun _ => Real.pi / 3) (φ t)) ∧
        ∀ e ∈ A, ∀ t x, Glue.pt _ t x ∈ e.source → ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt _ t y) = g (φ t y)) ∧
      ∃ q : ↥(upperHalf : Set (Fin 3 → ℝ)) → ↥((s '' Word.figureEight.drawnLink Ψ)ᶜ), IsQuotientMap q ∧
        ∀ x y, q x = q y ↔ ∃ γ ∈ rileyGroup₄₁, poincareExt (γ : SL2C) x.1 = y.1) ∧
    (∀ (A : Set (OpenPartialHomeomorph Tetrahedra H3)) (p : Fin 2 × Fin 3 → ℝ) (φ : Fin 2 → Point (Fin 4) ℝ 2 → H3),
      IsHyperbolicAtlas A → IsCompleteAtlas A → (∀ i c, 0 < p (i, c)) → (∀ i, ∑ c, p (i, c) = Real.pi) →
      (∀ t, IsIdealTet (fun c => p (t, c)) (φ t)) →
      (∀ e ∈ A, ∀ t x, Glue.pt _ t x ∈ e.source → ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt _ t y) = g (φ t y)) →
      (∀ x, p x = Real.pi / 3) ∧ (∀ x, shape p x = regularShape) ∧ shapeClass (fun t => shape p (t, 0)) = fig8Class regularShape) ∧
    regularShape ^ 2 - regularShape + 1 = 0 ∧ fig8Class regularShape ∈ BlochGroup ℂ ∧
    quotientVolume rileyGroup₄₁ = ENNReal.ofReal (regulator (fig8Class regularShape)) ∧
    regulator (fig8Class regularShape) = 2 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) := by
  have two : ∀ z : Fin 2 → ℂ, (∀ t, z t = regularShape) → shapeClass z = fig8Class regularShape := fun z hz => by
    rw [← shapeClass_fig8]
    exact congrArg shapeClass (funext fun t => by rw [hz]; fin_cases t <;> rfl)
  obtain ⟨s, ⟨f, A, φ, hA, ⟨q', hq', hqA, -⟩, hφ, hφA, -⟩, q, hq, orb, -⟩ := figureEight_complement hΨ
  obtain ⟨M, hΓ, hM, -⟩ := figureEight_exists_surgery
  refine ⟨fun x hx => ⟨complete_iff hx, fun he hc => ?_⟩, ⟨s, ⟨f, A, φ, hA, ⟨q', hq', hqA⟩, hφ, hφA⟩, q, hq, orb⟩, fun A p φ hA hc hp ht hφ hφA => ?_,
    zeta6_phi6, fig8Class_mem_blochGroup zeta6_phi6, ?_, regulator_fig8Class⟩
  · obtain ⟨a, -, b⟩ := shapeClass_figGluing hx he hc
    exact ⟨a, b⟩
  · obtain ⟨h1, h2⟩ := regular_of_complete hA hc hp ht hφ hφA
    exact ⟨h1, h2, two _ fun t => h2 (t, 0)⟩
  · have := M.countable
    rw [← two M.tiling.shape fun t => congrFun hM t, ← hΓ]
    exact regulator_shapeClass M.tiling

end QOU.Core.FigureEightComplement
