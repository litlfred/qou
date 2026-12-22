import QOU.Transcendental.BraidKnotOctonion.MultiTetVolumeConcave.TotalVolSymmetricMaximizerUnique
import QOU.Transcendental.BraidKnotOctonion.MultiTetVolumeConcave
import Mathlib.Data.Fin.VecNotation
import QOU.Transcendental.BraidKnotOctonion.AngleStructureUniquenessTetVol

/-!
# `MultiTetVolumeConcave`, step 4 of 6: `convex_m004Polytope`

Split from `QOU.Transcendental.BraidKnotOctonion.MultiTetVolumeConcave` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 convex_m004Polytope
-/


namespace QOU.Knot.MultiTetVolumeConcave

open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open QOU.Knot.AngleStructureUniqueness
set_option linter.unusedVariables false


/-! ## Concrete instantiation: the m004 (figure-eight) coupled polytope

Two ideal tetrahedra, indexed by `Fin 2`.  The m004 gluing data
(`M004AngleStructure.GA`, SnapPy, π-units) has two edge equations on the six
angles `(α₁,β₁,γ₁,α₂,β₂,γ₂)`.  Eliminating `γⱼ = π − αⱼ − βⱼ` (the per-tet sum),
`edge₁ : 2α₁+β₁+α₂+2γ₂ = 2` becomes `2α₁+β₁−α₂−2β₂ = 0`, and `edge₂` becomes its
negation — a single independent constraint, matching the rank-3 feasible set.  The
constraint is homogeneous, hence identical in π-units and radians, so it reads off
directly on the radian coordinates `x : Fin 2 → ℝ × ℝ`. -/


/-- **The m004 coupled polytope is convex** — the intersection of the two block
simplices (each convex, `convex_tetSimplex`) with a hyperplane. -/
theorem convex_m004Polytope : Convex ℝ m004Polytope := by
  intro x hx y hy a b ha hb hab
  obtain ⟨hxs, hxe⟩ := hx
  obtain ⟨hys, hye⟩ := hy
  have e0 : (a • x + b • y) 0 = a • x 0 + b • y 0 := by
    simp only [Pi.add_apply, Pi.smul_apply]
  have e1 : (a • x + b • y) 1 = a • x 1 + b • y 1 := by
    simp only [Pi.add_apply, Pi.smul_apply]
  refine ⟨fun i => ?_, ?_⟩
  · have hpt : (a • x + b • y) i = a • x i + b • y i := by
      simp only [Pi.add_apply, Pi.smul_apply]
    rw [hpt]
    exact convex_tetSimplex (hxs i) (hys i) ha hb hab
  · rw [e0, e1]
    simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    linear_combination a * hxe + b * hye


end QOU.Knot.MultiTetVolumeConcave
