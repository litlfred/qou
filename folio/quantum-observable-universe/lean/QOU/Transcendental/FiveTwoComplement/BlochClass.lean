import QOU.MassTheory.FiveTwoShapeClass
import QOU.Transcendental.FiveTwoComplement.CompleteShapes
import QOU.Transcendental.MassTheory.FiveTwoShapeRegulator

/-!
# The Bloch class of the `5₂` complement is `3[y]`

The complement of the knot `5₂` in the 3-sphere is glued from three tetrahedra. In every complete hyperbolic structure in which they are ideal tetrahedra, all three have
the shape `y`, the root of `y ^ 3 - 2 y ^ 2 + 3 y - 1` with positive imaginary part. So the sum of the classes of their shapes in the pre-Bloch group of `ℂ` is `3[y]`. It
is in the Bloch group, and its regulator is the volume (`fiveTwo_blochClass`).

**Why.** By `fiveTwo_complement` the diagram gives the three tetrahedra and a complete structure on them. By `shape_of_complete` the shapes are forced: a complete metric
has no holonomy along the closed curves around the cusp, and these equations have one solution with positive imaginary part.

Archimedean step: T3 fiveTwo_blochClass

-- Ref: [thurston1978] W. P. Thurston, The geometry and topology of three-manifolds, Chapter 4.
-- Ref: [neumann-yang1999] Neumann, Yang, Bloch invariants of hyperbolic 3-manifolds, Duke Math. J. 96 (1999) 29-59.
-/

set_option autoImplicit false

namespace QOU.Core.FiveTwoComplement

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.SimplexGluing QOU.Core.OctahedralGluing QOU.Core.RileyIdealTriangulations
open QOU.HyperbolicVolume.Angled QOU.Archimedean.IdealPoincareGlobalStep QOU.FluidDynamics QOU.Knot.FiveTwoVolume Topology
open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass QOU.Archimedean.FiveTwoShapeBloch QOU.Archimedean.NahmRegulator

/-- **The Bloch class of the `5₂` complement is `3[y]`**, where `y = fiveTwoShape` is the root of `y ^ 3 - 2 y ^ 2 + 3 y - 1` with positive imaginary part.

1. Over any commutative ring `R`, no closed normal curve has holonomy exactly when all three shapes are one root `y` of the cubic, and then the class is `3[y]`, in the
Bloch group.
2. The complement of the knot, drawn by its standard diagram, is homeomorphic to the space `Tetrahedra` glued from three tetrahedra, which has a complete hyperbolic
structure of finite volume with three ideal tetrahedra, and the regulator of `3[y]` is the sum of their volumes.
3. In every complete hyperbolic structure on `Tetrahedra` whose three tetrahedra are ideal, with any angles `p`, the shapes are `y`, the angles are those of `y`, and the
sum of the classes of the shapes is `3[y]`. -/
theorem fiveTwo_blochClass {R : Type*} [CommRing R] [Nontrivial R] [DecidableEq R] {Ψ : Bool → ℝ → Pillowcase ℝ ≃ Pillowcase ℝ} (hΨ : HalfTwists Ψ) :
    (∀ x : Fin 3 × Fin 3 → Rˣ, (∀ i c, (1 - (x (i, c) : R)) * x (i, c + 1) = 1) →
      ((∀ s N, IsClosedCurve ftGluing s N → holonomy (fun e => Additive.ofMul (x e)) s N = 0) ↔
        (∀ i, x (i, 0) = x (0, 0)) ∧ (x (0, 0) : R) ^ 3 - 2 * (x (0, 0) : R) ^ 2 + 3 * x (0, 0) - 1 = 0) ∧
      ((∀ s N, IsClosedCurve ftGluing s N → holonomy (fun e => Additive.ofMul (x e)) s N = 0) →
        shapeClass (fun i => (x (i, 0) : R)) = fiveTwoClass (x (0, 0) : R) ∧ shapeClass (fun i => (x (i, 0) : R)) ∈ BlochGroup R)) ∧
    (∃ s : Bridge ℝ 0 1 Word.fiveTwo.cupSlope.1 Word.fiveTwo.cupSlope.2 ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1,
      ∃ (_ : ↥((s '' Word.fiveTwo.drawnLink Ψ)ᶜ) ≃ₜ Tetrahedra) (A : Set (OpenPartialHomeomorph Tetrahedra H3))
        (φ : Fin 3 → Point (Fin 4) ℝ 2 → H3), IsHyperbolicAtlas A ∧ IsCompleteAtlasOfFiniteVolume A ∧
        (∀ t, IsIdealTet (fun j => Complex.arg (sameShape 3 fiveTwoShape (t, j))) (φ t)) ∧
        (∀ e ∈ A, ∀ t x, Glue.pt _ t x ∈ e.source → ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt _ t y) = g (φ t y)) ∧
        ∑ t, H3.vol (Set.range (φ t)) = ENNReal.ofReal (regulator (fiveTwoClass fiveTwoShape))) ∧
    (∀ (A : Set (OpenPartialHomeomorph Tetrahedra H3)) (p : Fin 3 × Fin 3 → ℝ) (φ : Fin 3 → Point (Fin 4) ℝ 2 → H3),
      IsHyperbolicAtlas A → IsCompleteAtlas A → (∀ i c, 0 < p (i, c)) → (∀ i, ∑ c, p (i, c) = Real.pi) →
      (∀ t, IsIdealTet (fun c => p (t, c)) (φ t)) →
      (∀ e ∈ A, ∀ t x, Glue.pt _ t x ∈ e.source → ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt _ t y) = g (φ t y)) →
      (∀ t, shape p (t, 0) = fiveTwoShape) ∧ (∀ e, p e = Complex.arg (sameShape 3 fiveTwoShape e)) ∧
        shapeClass (fun t => shape p (t, 0)) = fiveTwoClass fiveTwoShape) ∧
    fiveTwoShape ^ 3 - 2 * fiveTwoShape ^ 2 + 3 * fiveTwoShape - 1 = 0 ∧ 0 < fiveTwoShape.im ∧ fiveTwoClass fiveTwoShape ∈ BlochGroup ℂ := by
  obtain ⟨s, ⟨f, A, φ, h1, h2, h3, h4, h5⟩, -⟩ := fiveTwo_complement hΨ
  refine ⟨fun x hx => ⟨complete_iff hx, shapeClass_ftGluing hx⟩,
    ⟨s, f, A, φ, h1, h2, h3, h4, h5.trans (congrArg ENNReal.ofReal QOU.Archimedean.FiveTwoShapeRegulator.regulator_fiveTwoClass.symm)⟩,
    fun A p φ hA hc hp ht hφ hφA => ?_, fiveTwoShape_cubic, fiveTwoShape_im_pos, fiveTwoClass_mem_blochGroup fiveTwoShape_cubic⟩
  obtain ⟨h1, h2⟩ := shape_of_complete hA hc hp ht hφ hφA
  exact ⟨h1, h2, shapeClass_of_eq h1⟩

end QOU.Core.FiveTwoComplement
