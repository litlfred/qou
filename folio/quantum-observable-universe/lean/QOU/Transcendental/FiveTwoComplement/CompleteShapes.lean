import QOU.Core.FiveTwoShapes
import QOU.Transcendental.FiveTwoComplement
import QOU.Transcendental.HyperbolicVolume.Angled.ArgShape
import QOU.Transcendental.HyperbolicVolume.Angled.EdgeProdOfComplete
import QOU.Transcendental.HyperbolicVolume.Angled.ShapeRelation
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.CompleteAtlasSolves

/-!
# In every complete structure the three tetrahedra of the `5₂` complement have the same known shape

Let the space glued from the three tetrahedra of `ftGluing` have a complete hyperbolic structure, and let all three tetrahedra be ideal tetrahedra in its charts. Then the
shape of each is `fiveTwoShape`, the root of `y ^ 3 - 2 y ^ 2 + 3 y - 1` with positive imaginary part (`shape_of_complete`). Complete means that the space is a quotient of
`ℍ³` by isometries. Nothing is assumed about the angles around the edges.

**Why.** In a complete structure the product of the parameters along every closed curve around the cusp is `1` (`completenessEquations_of_completeAtlas`). By `complete_iff`
the three shapes are then one root of the cubic. The cubic has real coefficients, so its roots are `fiveTwoShape`, the conjugate, and a real number. Only the first has a
positive imaginary part (`eq_fiveTwoShape`).

Archimedean step: T3 shape_of_complete

-- Ref: [thurston1978] W. P. Thurston, The geometry and topology of three-manifolds, Chapter 4.
-/

set_option autoImplicit false

namespace QOU.Core.FiveTwoComplement

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.SimplexGluing QOU.Core.RileyIdealTriangulations
open QOU.HyperbolicVolume.Angled QOU.Archimedean.IdealPoincareGlobalStep QOU.FluidDynamics QOU.Knot.FiveTwoVolume Topology

/-- The root of the cubic with positive imaginary part is unique. -/
theorem eq_fiveTwoShape {z : ℂ} (hz : z ^ 3 - 2 * z ^ 2 + 3 * z - 1 = 0) (him : 0 < z.im) : z = fiveTwoShape := by
  have hy := fiveTwoShape_cubic
  have hyi := fiveTwoShape_im_pos
  generalize fiveTwoShape = y at *
  have hw : (starRingEnd ℂ y) ^ 3 - 2 * (starRingEnd ℂ y) ^ 2 + 3 * starRingEnd ℂ y - 1 = 0 := by
    have := congrArg (starRingEnd ℂ) hy
    simpa only [map_sub, map_add, map_mul, map_pow, map_one, map_zero, map_ofNat] using this
  by_contra hne
  have q : ∀ {w : ℂ}, w ≠ y → w ^ 3 - 2 * w ^ 2 + 3 * w - 1 = 0 → w ^ 2 + (y - 2) * w + (y ^ 2 - 2 * y + 3) = 0 := fun hwy h =>
    mul_left_cancel₀ (sub_ne_zero.2 hwy) (by linear_combination h - hy)
  have hcy : starRingEnd ℂ y ≠ y := fun e => by
    have := congrArg Complex.im e
    rw [Complex.conj_im] at this
    linarith
  have e : (z - starRingEnd ℂ y) * (z + starRingEnd ℂ y + y - 2) = 0 := by linear_combination q hne hz - q hcy hw
  rcases mul_eq_zero.1 e with e | e
  · have := congrArg Complex.im (sub_eq_zero.1 e)
    rw [Complex.conj_im] at this
    linarith
  · have := congrArg Complex.im e
    simp at this
    linarith

/-- **In every complete hyperbolic structure all three tetrahedra have the shape `fiveTwoShape`**, and the angles of an ideal tetrahedron of this shape. -/
theorem shape_of_complete {A : Set (OpenPartialHomeomorph Tetrahedra H3)} (hA : IsHyperbolicAtlas A) (hc : IsCompleteAtlas A)
    {p : Fin 3 × Fin 3 → ℝ} (hp : ∀ i c, 0 < p (i, c)) (ht : ∀ i, ∑ c, p (i, c) = Real.pi)
    {φ : Fin 3 → Point (Fin 4) ℝ 2 → H3} (hφ : ∀ t, IsIdealTet (fun c => p (t, c)) (φ t))
    (hφA : ∀ e ∈ A, ∀ t x, Glue.pt _ t x ∈ e.source → ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt _ t y) = g (φ t y)) :
    (∀ t, shape p (t, 0) = fiveTwoShape) ∧ ∀ e, p e = Complex.arg (sameShape 3 fiveTwoShape e) := by
  have hH := completenessEquations_of_completeAtlas ftGluing_wellFormed hp ht hA.cover hφ hφA hc
  have im : ∀ i c, 0 < (shape p (i, c)).im := fun i c => (arg_shape hp ht i c).1
  have hne : ∀ e, shape p e ≠ 0 := fun e h => by
    have := im e.1 e.2
    rw [show shape p (e.1, e.2) = 0 from h] at this
    exact this.ne rfl
  let x : Fin 3 × Fin 3 → ℂˣ := fun e => Units.mk0 (shape p e) (hne e)
  have hx : ∀ i c, (1 - (x (i, c) : ℂ)) * x (i, c + 1) = 1 := one_sub_shape_mul hp ht
  obtain ⟨h1, h2⟩ := (complete_iff hx).1 fun s N hs => by
    have e := hH s N hs
    have h2 : ∏ j ∈ Finset.range N, x (s j).corner ^ (s j).turn = 1 := Units.ext (by
      rw [Units.coe_prod, Units.val_one, ← e, holonomy, Complex.exp_sum]
      refine Finset.prod_congr rfl fun j _ => ?_
      rw [Units.val_zpow_eq_zpow_val, zsmul_eq_mul, Complex.exp_int_mul, Complex.exp_log (hne _)]
      rfl)
    exact h2
  have hI : ∀ t, shape p (t, 0) = fiveTwoShape := fun t => by
    have e : shape p (t, 0) = shape p (0, 0) := congrArg Units.val (h1 t)
    rw [e]
    exact eq_fiveTwoShape h2 (im 0 0)
  refine ⟨hI, fun e => ?_⟩
  obtain ⟨t, c⟩ := e
  have e1 := hx t 0
  have e3 := hx t 2
  change (1 - shape p (t, 0)) * shape p (t, 1) = 1 at e1
  change (1 - shape p (t, 2)) * shape p (t, 0) = 1 at e3
  have n0 := hne (t, 0)
  rw [hI] at e1 e3 n0
  have n1 : 1 - fiveTwoShape ≠ 0 := left_ne_zero_of_mul_eq_one e1
  rw [← (arg_shape hp ht t c).2]
  congr 1
  fin_cases c
  · exact hI t
  · refine eq_div_of_mul_eq n1 ?_
    change shape p (t, 1) * _ = 1
    linear_combination e1
  · refine eq_div_of_mul_eq n0 ?_
    change shape p (t, 2) * _ = _
    linear_combination -e3

end QOU.Core.FiveTwoComplement
