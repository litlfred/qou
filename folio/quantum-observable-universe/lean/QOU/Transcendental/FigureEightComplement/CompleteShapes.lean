import QOU.Core.FigureEightShapes
import QOU.Transcendental.HyperbolicVolume.Neumann.FigureEight.ExistsSurgery
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.VertexCross.ExpLogParam
import QOU.Transcendental.MassTheory.NahmRegulator.Zeta6Phi6

/-!
# The complete structure of the figure-eight knot complement has two regular tetrahedra

Glue two ideal tetrahedra of `ℍ³` with the face pairings of the figure-eight knot complement. If the result is a complete hyperbolic manifold, then both
tetrahedra are regular: their shape is `e^{iπ/3}` (`shape_of_complete`).

**Why.** Take the exponentials of the logarithmic gluing equations. They are the equations of `complete_iff`, so the two shapes are one root of
`z ^ 2 - z + 1`. A tetrahedron in `ℍ³` has a shape with positive imaginary part, and `e^{iπ/3}` is the only such root.

Archimedean step: T3 shape_of_complete

-- Ref: [thurston1978] W. P. Thurston, The geometry and topology of three-manifolds, Chapter 4.
-/

set_option autoImplicit false

namespace QOU.Core.FigureEightComplement

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.RileyIdealTriangulations
open QOU.HyperbolicVolume.Neumann QOU.Archimedean.ThurstonVolumeAdditivity

/-- **The complete structure is unique**: two ideal tetrahedra with the gluing of the figure-eight knot complement form a complete hyperbolic manifold only
if both have the shape `e^{iπ/3}`. -/
theorem shape_of_complete (M : Surgery figCusps) (h : ∀ j, M.lam j = 0) : M.tiling.shape = fun _ => regularShape := by
  obtain ⟨him, hE⟩ := M.mem
  set z := M.tiling.shape with hz
  have n0 : ∀ i, z i ≠ 0 := fun i e => by have := him i; rw [e] at this; simp at this
  have n1 : ∀ i, 1 - z i ≠ 0 := fun i e => by have := him i; rw [← sub_eq_zero.1 e] at this; simp at this
  let x : Fin 2 × Fin 3 → ℂˣ := fun p => Units.mk0 (exp (logParam z p)) (exp_ne_zero _)
  have hx : ∀ i c, (x (i, c) : ℂ) = ![z i, 1 / (1 - z i), (z i - 1) / z i] c := fun i c => exp_logParam him (i, c)
  have hxs : ∀ i c, (1 - (x (i, c) : ℂ)) * x (i, c + 1) = 1 := fun i c => by
    have a := n0 i
    have b := n1 i
    have b' : z i - 1 ≠ 0 := fun e => b (by linear_combination -e)
    rw [hx, hx]
    fin_cases c
    · show (1 - z i) * (1 / (1 - z i)) = 1
      field_simp
    · show (1 - 1 / (1 - z i)) * ((z i - 1) / z i) = 1
      field_simp; ring
    · show (1 - (z i - 1) / z i) * z i = 1
      field_simp; ring
  have he : edgeProd figGluing x (0, 0, 1) = 1 := Units.ext <| by
    have := congrArg exp (hE (0, 0, 1) (by decide))
    rw [show (2 : ℂ) * (Real.pi * I) = 2 * Real.pi * I by ring, exp_two_pi_mul_I, edgeSum, cycleSum_eq_sum_range, exp_sum] at this
    rw [edgeProd, Units.coe_prod]
    exact this
  have hc : cuspL.eval (linkCochain fun e => Additive.ofMul (x e)) = 0 := by
    have h1 : cuspL.eval (linkCochain (logParam z)) = 0 := by
      obtain ⟨-, ⟨-, h1, -⟩ | h1⟩ := M.filling ()
      · exact h1
      · rw [h ()] at h1; simp at h1
    rw [eval_cuspL, sub_eq_zero] at h1 ⊢
    exact congrArg Additive.ofMul (Units.ext (congrArg exp h1))
  obtain ⟨h1, h2⟩ := (complete_iff hxs).1 ⟨he, hc⟩
  have e0 : (x (0, 0) : ℂ) = z 0 := hx 0 0
  have e1 : z 1 = z 0 := (hx 1 0).symm.trans ((congrArg Units.val h1).trans e0)
  rw [e0] at h2
  have hr : z 0 = regularShape := by
    have hr2 : regularShape ^ 2 - regularShape + 1 = 0 := QOU.Archimedean.NahmRegulator.zeta6_phi6
    have : (z 0 - regularShape) * (z 0 - (1 - regularShape)) = 0 := by linear_combination h2 - hr2
    refine sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_right fun e => ?_)
    have h3 := him 0
    have h4 := regularShape_im_pos
    rw [sub_eq_zero.1 e] at h3
    simp only [sub_im, one_im] at h3
    linarith
  funext i
  fin_cases i
  · exact hr
  · exact e1.trans hr

end QOU.Core.FigureEightComplement
