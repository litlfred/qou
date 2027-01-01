import QOU.Core.FigureEightShapes
import QOU.Transcendental.FigureEightComplement.RegularRoot
import QOU.Transcendental.FigureEightComplement.Tetrahedra
import QOU.Transcendental.HyperbolicVolume.Angled.EdgeProdOfComplete
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.CompleteAtlasSolves
import QOU.Transcendental.HyperbolicVolume.Angled.ShapeRelation

/-!
# In every complete structure the two tetrahedra of the figure-eight complement are regular

Let the space glued from the two tetrahedra of `figGluing` have a complete hyperbolic structure, and let both tetrahedra be ideal tetrahedra in its charts.
Then all their dihedral angles are `π/3`, and their shape is `e^{iπ/3}` (`regular_of_complete`). Complete means that the space is a quotient of `ℍ³` by
isometries. Nothing is assumed about the angles around the edges.

**Why.** In a complete structure the isometry along a closed curve around the cusp is a translation, so the product of the parameters along the curve is `1`
(`completenessEquations_of_completeAtlas`). A small curve around an edge is such a curve, so the product around the edge is `1` too. These are the equations of
`complete_iff`: both shapes are one root of `z ^ 2 - z + 1`. Its imaginary part is positive, so it is `e^{iπ/3}`.

Archimedean step: T3 regular_of_complete

-- Ref: [thurston1978] W. P. Thurston, The geometry and topology of three-manifolds, Chapter 4.
-/

set_option autoImplicit false

namespace QOU.Core.FigureEightComplement

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.SimplexGluing QOU.Core.RileyIdealTriangulations
open QOU.HyperbolicVolume.Angled QOU.HyperbolicVolume.Neumann QOU.Archimedean.IdealPoincareGlobalStep QOU.FluidDynamics Topology
open QOU.Archimedean.ThurstonVolumeAdditivity

/-- **In every complete hyperbolic structure both tetrahedra are regular**: the angles are `π/3` and the shapes are `e^{iπ/3}`. -/
theorem regular_of_complete {A : Set (OpenPartialHomeomorph Tetrahedra H3)} (hA : IsHyperbolicAtlas A) (hc : IsCompleteAtlas A)
    {p : Fin 2 × Fin 3 → ℝ} (hp : ∀ i c, 0 < p (i, c)) (ht : ∀ i, ∑ c, p (i, c) = Real.pi)
    {φ : Fin 2 → Point (Fin 4) ℝ 2 → H3} (hφ : ∀ t, IsIdealTet (fun c => p (t, c)) (φ t))
    (hφA : ∀ e ∈ A, ∀ t x, Glue.pt _ t x ∈ e.source → ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt _ t y) = g (φ t y)) :
    (∀ x, p x = Real.pi / 3) ∧ ∀ x, shape p x = regularShape := by
  have hH := completenessEquations_of_completeAtlas figGluing_wellFormed hp ht hA.cover hφ hφA hc
  have hlt : ∀ i c, p (i, c) < Real.pi := fun i c => by
    have h := ht i
    rw [Fin.sum_univ_three] at h
    have h0 := hp i 0
    have h1 := hp i 1
    have h2 := hp i 2
    fin_cases c
    · show p (i, 0) < _; linarith
    · show p (i, 1) < _; linarith
    · show p (i, 2) < _; linarith
  have hr : ∀ i c, 0 < Real.sin (p (i, c + 1)) / Real.sin (p (i, c + 2)) := fun i c =>
    div_pos (Real.sin_pos_of_pos_of_lt_pi (hp _ _) (hlt _ _)) (Real.sin_pos_of_pos_of_lt_pi (hp _ _) (hlt _ _))
  have hne : ∀ x, shape p x ≠ 0 := fun x => mul_ne_zero (Complex.ofReal_ne_zero.2 (hr x.1 x.2).ne') (Complex.exp_ne_zero _)
  have him : ∀ i c, 0 < (shape p (i, c)).im := fun i c => by
    rw [shape, Complex.im_ofReal_mul, Complex.exp_ofReal_mul_I_im]
    exact mul_pos (hr i c) (Real.sin_pos_of_pos_of_lt_pi (hp _ _) (hlt _ _))
  have harg : ∀ i c, Complex.arg (shape p (i, c)) = p (i, c) := fun i c => by
    rw [shape, Complex.arg_real_mul _ (hr i c), Complex.arg_exp_mul_I, toIocMod_eq_self]
    have h0 := hp i c
    have h1 := hlt i c
    constructor <;> linarith
  let x : Fin 2 × Fin 3 → ℂˣ := fun e => Units.mk0 (shape p e) (hne e)
  have hx : ∀ i c, (1 - (x (i, c) : ℂ)) * x (i, c + 1) = 1 := one_sub_shape_mul hp ht
  have he : edgeProd figGluing x (0, 0, 1) = 1 := Units.ext <| by
    rw [edgeProd, Units.coe_prod]
    exact edgeProd_of_completenessEquations figGluing_wellFormed hne hH (φ := (0, 0, 1)) (by decide)
  obtain ⟨s, hs, hsx⟩ := exists_curveL
  have hl : cuspL.eval (linkCochain fun e => Additive.ofMul (x e)) = 0 := by
    have h1 := hH s 2 hs
    rw [hsx, Complex.exp_sub, Complex.exp_log (hne _), Complex.exp_log (hne _), div_eq_one_iff_eq (hne _)] at h1
    rw [eval_cuspL, sub_eq_zero]
    exact congrArg Additive.ofMul (Units.ext h1)
  obtain ⟨h1, h2⟩ := (complete_iff hx).1 ⟨he, hl⟩
  have root : ∀ i c, shape p (i, c) = regularShape := by
    have r0 : ∀ i, shape p (i, 0) = regularShape := fun i => by
      have e0 : shape p (0, 0) = regularShape := eq_regularShape (him 0 0) h2
      fin_cases i
      · exact e0
      · exact (congrArg Units.val h1).trans e0
    have hq : regularShape ^ 2 - regularShape + 1 = 0 := QOU.Archimedean.NahmRegulator.zeta6_phi6
    have next : ∀ i c, shape p (i, c) = regularShape → shape p (i, c + 1) = regularShape := fun i c h => by
      have := hx i c
      change (1 - shape p (i, c)) * shape p (i, c + 1) = 1 at this
      rw [h] at this
      linear_combination regularShape * this + shape p (i, c + 1) * hq
    intro i c
    fin_cases c
    · exact r0 i
    · exact next i 0 (r0 i)
    · exact next i 1 (next i 0 (r0 i))
  refine ⟨fun e => ?_, fun e => root e.1 e.2⟩
  have e3 : ∀ c, p (e.1, c) = Complex.arg regularShape := fun c => by rw [← harg, root]
  have h := ht e.1
  rw [Fin.sum_univ_three, e3, e3, e3] at h
  rw [show p e = p (e.1, e.2) from rfl, e3]
  linarith

end QOU.Core.FigureEightComplement
