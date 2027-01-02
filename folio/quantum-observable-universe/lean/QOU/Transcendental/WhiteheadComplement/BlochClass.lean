import QOU.MassTheory.WhiteheadShapeClass
import QOU.Transcendental.MassTheory.WhiteheadRegulator.RegulatorWhiteheadClass
import QOU.Transcendental.WhiteheadComplement.CompleteShapes
import QOU.Transcendental.WhiteheadComplement.Complement

/-!
# The Bloch class of the Whitehead link complement is `4[i]`

The complement of the Whitehead link in the 3-sphere is glued from four tetrahedra. In every complete hyperbolic structure in which they are ideal tetrahedra, all four have
the shape `i`. So the sum of the classes of their shapes in the pre-Bloch group of `ℂ` is `4[i]`. It is in the Bloch group, and its regulator is the sum of the volumes of
the four tetrahedra, `4 Cl₂(π/2)` (`whitehead_blochClass`).

**Why.** By `whitehead_complement` the diagram gives the four tetrahedra, and by `tetrahedra_hyperbolic` they have a complete structure. By `shape_of_complete` the shapes are
forced: a complete metric has no holonomy along the closed curves around the cusps, and these equations have one solution with positive imaginary part.

Archimedean step: T3 whitehead_blochClass

-- Ref: [thurston1978] W. P. Thurston, The geometry and topology of three-manifolds, Section 3.3 and Chapter 4.
-- Ref: [neumann-yang1999] Neumann, Yang, Bloch invariants of hyperbolic 3-manifolds, Duke Math. J. 96 (1999) 29-59.
-/

set_option autoImplicit false

namespace QOU.Core.WhiteheadComplement

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.SimplexGluing QOU.Core.OctahedralGluing
open QOU.HyperbolicVolume.Angled QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincareGlobalStep QOU.FluidDynamics Topology
open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass QOU.Archimedean.WhiteheadBloch
open QOU.Archimedean.NahmRegulator QOU.Archimedean.WhiteheadRegulator

/-- **The Bloch class of the Whitehead link complement is `4[i]`.**

1. Over any commutative ring `R`, no closed normal curve has holonomy exactly when all four shapes are one root `z` of `z ^ 2 + 1`, and then the class is `4[z]`, in the
Bloch group.
2. The complement of the link, drawn by its standard diagram, is homeomorphic to the space `Tetrahedra` glued from four tetrahedra.
3. This space has a complete hyperbolic structure of finite volume with four ideal tetrahedra, and the regulator of `4[i]` is the sum of their volumes, `4 Cl₂(π/2)`.
4. In every complete hyperbolic structure on `Tetrahedra` whose four tetrahedra are ideal, with any angles `p`, the shapes are `i`, the angles are `π/2`, `π/4` and
`π/4`, and the sum of the classes of the shapes is `4[i]`. -/
theorem whitehead_blochClass {R : Type*} [CommRing R] [Nontrivial R] [DecidableEq R] {Ψ : Bool → ℝ → Pillowcase ℝ ≃ Pillowcase ℝ} (hΨ : HalfTwists Ψ) :
    (∀ x : Fin 4 × Fin 3 → Rˣ, (∀ i c, (1 - (x (i, c) : R)) * x (i, c + 1) = 1) →
      ((∀ s N, IsClosedCurve whGluing s N → holonomy (fun e => Additive.ofMul (x e)) s N = 0) ↔
        (∀ i, x (i, 0) = x (0, 0)) ∧ (x (0, 0) : R) ^ 2 + 1 = 0) ∧
      ((∀ s N, IsClosedCurve whGluing s N → holonomy (fun e => Additive.ofMul (x e)) s N = 0) →
        shapeClass (fun i => (x (i, 0) : R)) = whiteheadClass (x (0, 0) : R) ∧ shapeClass (fun i => (x (i, 0) : R)) ∈ BlochGroup R)) ∧
    (∃ s : Bridge ℝ 0 1 Word.whitehead.cupSlope.1 Word.whitehead.cupSlope.2 ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1,
      Nonempty (↥((s '' Word.whitehead.drawnLink Ψ)ᶜ) ≃ₜ Tetrahedra)) ∧
    (∃ (A : Set (OpenPartialHomeomorph Tetrahedra H3)) (φ : Fin 4 → Point (Fin 4) ℝ 2 → H3),
      IsHyperbolicAtlas A ∧ IsCompleteAtlasOfFiniteVolume A ∧ (∀ t, IsIdealTet whAngle (φ t)) ∧
      (∀ e ∈ A, ∀ t x, Glue.pt _ t x ∈ e.source → ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt _ t y) = g (φ t y)) ∧
      ∑ t, H3.vol (Set.range (φ t)) = ENNReal.ofReal (regulator (whiteheadClass Complex.I))) ∧
    (∀ (A : Set (OpenPartialHomeomorph Tetrahedra H3)) (p : Fin 4 × Fin 3 → ℝ) (φ : Fin 4 → Point (Fin 4) ℝ 2 → H3),
      IsHyperbolicAtlas A → IsCompleteAtlas A → (∀ i c, 0 < p (i, c)) → (∀ i, ∑ c, p (i, c) = Real.pi) →
      (∀ t, IsIdealTet (fun c => p (t, c)) (φ t)) →
      (∀ e ∈ A, ∀ t x, Glue.pt _ t x ∈ e.source → ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt _ t y) = g (φ t y)) →
      (∀ t, shape p (t, 0) = Complex.I) ∧ (∀ t c, p (t, c) = whAngle c) ∧ shapeClass (fun t => shape p (t, 0)) = whiteheadClass Complex.I) ∧
    whiteheadClass Complex.I ∈ BlochGroup ℂ ∧ regulator (whiteheadClass Complex.I) = 4 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 2) := by
  refine ⟨fun x hx => ⟨complete_iff hx, fun h => ?_⟩, whitehead_complement hΨ, ?_, fun A p φ hA hc hp ht hφ hφA => ?_,
    whiteheadClass_mem_blochGroup Complex.I_sq (isUnit_iff_ne_zero.2 two_ne_zero), regulator_whiteheadClass⟩
  · obtain ⟨a, -, b⟩ := shapeClass_whGluing hx h
    exact ⟨a, b⟩
  · obtain ⟨A, φ, h1, h2, h3, h4, -, h5⟩ := tetrahedra_hyperbolic
    exact ⟨A, φ, h1, h2, h3, h4, by rw [h5, regulator_whiteheadClass]⟩
  · obtain ⟨h1, h2⟩ := shape_of_complete hA hc hp ht hφ hφA
    exact ⟨h1, h2, shapeClass_of_eq h1⟩

end QOU.Core.WhiteheadComplement
