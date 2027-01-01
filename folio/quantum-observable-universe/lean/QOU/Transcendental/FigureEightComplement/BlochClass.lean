import QOU.Transcendental.FigureEightComplement.CompleteShapes
import QOU.Transcendental.FigureEightComplement.HyperbolicStructure
import QOU.Transcendental.FigureEightComplement.TilingClass
import QOU.Transcendental.MassTheory.NahmRegulator.RegulatorFig8Class

/-!
# The Bloch class of the figure-eight knot complement is `2[ζ]`

Let `ζ = e^{iπ/3}`, a root of `z ^ 2 - z + 1`. The complement of the figure-eight knot in the 3-sphere is the quotient of `ℍ³` by Riley's group, and it is
made of two ideal tetrahedra. The sum of the classes of their shapes in the pre-Bloch group of `ℂ` is `2[ζ]`. It is in the Bloch group, and its regulator is
the volume of the complement (`figureEight_blochClass`).

**Why.** By `figureEight_complement` the complement is `ℍ³` modulo Riley's group, and by `figureEight_exists_surgery` two ideal tetrahedra tile this quotient,
with the face pairings `figGluing`. By `shape_of_complete` the shapes of such tetrahedra are forced: both are `ζ`. So the class is `[ζ] + [ζ]`, and by
`regulator_shapeClass` its regulator is the volume.

Archimedean step: T3 figureEight_blochClass

-- Ref: [thurston1978] W. P. Thurston, The geometry and topology of three-manifolds, Section 3.1 and Chapter 4.
-- Ref: [neumann-yang1999] Neumann, Yang, Bloch invariants of hyperbolic 3-manifolds, Duke Math. J. 96 (1999) 29-59.
-/

set_option autoImplicit false

namespace QOU.Core.FigureEightComplement

open QOU.Core.SimplexGluing QOU.Core.OctahedralGluing QOU.FluidDynamics
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincareGlobalStep
open QOU.Archimedean.KnotComplementVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.HyperbolicVolume
open QOU.HyperbolicVolume.Neumann QOU.Archimedean.ThurstonVolumeAdditivity
open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass QOU.Archimedean.NahmRegulator

/-- **The Bloch class of the figure-eight knot complement is `2[ζ]`** for `ζ = e^{iπ/3}`, with `ζ ^ 2 - ζ + 1 = 0`.

The complement of the knot, drawn by its standard diagram, is the quotient of `ℍ³` by Riley's group (item 1). Two ideal tetrahedra with the face pairings of
the complement form this quotient as a complete hyperbolic manifold (item 2). The sum of the classes of the shapes of any such two tetrahedra is `2[ζ]` (item 3).
This class is in the Bloch group, and its regulator is the volume of the quotient, `2 Cl₂(π/3)` (item 4). -/
theorem figureEight_blochClass {Ψ : Bool → ℝ → Pillowcase ℝ ≃ Pillowcase ℝ} (hΨ : HalfTwists Ψ) :
    (∃ s : Bridge ℝ 0 1 Word.figureEight.cupSlope.1 Word.figureEight.cupSlope.2 ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1,
      ∃ q : ↥(upperHalf : Set (Fin 3 → ℝ)) → ↥((s '' Word.figureEight.drawnLink Ψ)ᶜ), IsQuotientMap q ∧
        ∀ x y, q x = q y ↔ ∃ γ ∈ rileyGroup₄₁, poincareExt (γ : SL2C) x.1 = y.1) ∧
    (∃ M : Surgery figCusps, M.Γ = rileyGroup₄₁ ∧ ∀ j, M.lam j = 0) ∧
    (∀ M : Surgery figCusps, (∀ j, M.lam j = 0) → shapeClass M.tiling.shape = fig8Class regularShape) ∧
    regularShape ^ 2 - regularShape + 1 = 0 ∧ fig8Class regularShape ∈ BlochGroup ℂ ∧
    quotientVolume rileyGroup₄₁ = ENNReal.ofReal (regulator (fig8Class regularShape)) ∧
    regulator (fig8Class regularShape) = 2 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) := by
  obtain ⟨s, -, q, hq, orb, -⟩ := figureEight_complement hΨ
  obtain ⟨M, hΓ, -, h0, -⟩ := figureEight_exists_surgery
  have key : ∀ M : Surgery figCusps, (∀ j, M.lam j = 0) → shapeClass M.tiling.shape = fig8Class regularShape := fun M h => by
    rw [shape_of_complete M h, ← shapeClass_fig8]
    exact congrArg shapeClass (funext fun i => by fin_cases i <;> rfl)
  refine ⟨⟨s, q, hq, orb⟩, ⟨M, hΓ, h0⟩, key, zeta6_phi6, fig8Class_mem_blochGroup zeta6_phi6, ?_, regulator_fig8Class⟩
  haveI := M.countable
  rw [← key M h0, ← hΓ]
  exact regulator_shapeClass M.tiling

end QOU.Core.FigureEightComplement
