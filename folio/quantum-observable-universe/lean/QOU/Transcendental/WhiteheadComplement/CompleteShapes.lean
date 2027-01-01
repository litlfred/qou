import QOU.Transcendental.HyperbolicVolume.Angled.EdgeProdOfComplete
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.CompleteAtlasSolves
import QOU.Transcendental.WhiteheadComplement.Tetrahedra

/-!
# In every complete structure the four tetrahedra of the Whitehead link complement have the shape `i`

Let the space glued from the four tetrahedra of `whGluing` have a complete hyperbolic structure, and let all four tetrahedra be ideal tetrahedra in its charts. Then the
shape of each is `i`, and its dihedral angles are `π/2`, `π/4` and `π/4` (`shape_of_complete`). Complete means that the space is a quotient of `ℍ³` by isometries.
Nothing is assumed about the angles around the edges.

**Why.** In a complete structure the isometry along a closed curve around a cusp is a translation, so the product of the parameters along the curve is `1`
(`completenessEquations_of_completeAtlas`). By `complete_iff` the four shapes are then one root of `z ^ 2 + 1`. Its imaginary part is positive, so it is `i`.

Archimedean step: T3 shape_of_complete

-- Ref: [thurston1978] W. P. Thurston, The geometry and topology of three-manifolds, Chapter 4.
-/

set_option autoImplicit false

namespace QOU.Core.WhiteheadComplement

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.SimplexGluing
open QOU.HyperbolicVolume.Angled QOU.Archimedean.IdealPoincareGlobalStep QOU.FluidDynamics Topology

/-- **In every complete hyperbolic structure all four tetrahedra have the shape `i`**, and the angles `π/2`, `π/4` and `π/4`. -/
theorem shape_of_complete {A : Set (OpenPartialHomeomorph Tetrahedra H3)} (hA : IsHyperbolicAtlas A) (hc : IsCompleteAtlas A)
    {p : Fin 4 × Fin 3 → ℝ} (hp : ∀ i c, 0 < p (i, c)) (ht : ∀ i, ∑ c, p (i, c) = Real.pi)
    {φ : Fin 4 → Point (Fin 4) ℝ 2 → H3} (hφ : ∀ t, IsIdealTet (fun c => p (t, c)) (φ t))
    (hφA : ∀ e ∈ A, ∀ t x, Glue.pt _ t x ∈ e.source → ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt _ t y) = g (φ t y)) :
    (∀ t, shape p (t, 0) = Complex.I) ∧ ∀ t c, p (t, c) = whAngle c := by
  have hH := completenessEquations_of_completeAtlas whGluing_wellFormed hp ht hA.cover hφ hφA hc
  have im : ∀ i c, 0 < (shape p (i, c)).im := fun i c => (arg_shape hp ht i c).1
  have hne : ∀ e, shape p e ≠ 0 := fun e h => by
    have := im e.1 e.2
    rw [show shape p (e.1, e.2) = 0 from h] at this
    exact this.ne rfl
  let x : Fin 4 × Fin 3 → ℂˣ := fun e => Units.mk0 (shape p e) (hne e)
  have hx : ∀ i c, (1 - (x (i, c) : ℂ)) * x (i, c + 1) = 1 := one_sub_shape_mul hp ht
  obtain ⟨h1, h2⟩ := (complete_iff hx).1 fun s N hs => by
    have e := hH s N hs
    have h2 : ∏ j ∈ Finset.range N, x (s j).corner ^ (s j).turn = 1 := Units.ext (by
      rw [Units.coe_prod, Units.val_one, ← e, holonomy, Complex.exp_sum]
      refine Finset.prod_congr rfl fun j _ => ?_
      rw [Units.val_zpow_eq_zpow_val, zsmul_eq_mul, Complex.exp_int_mul, Complex.exp_log (hne _)]
      rfl)
    exact h2
  change shape p (0, 0) ^ 2 + 1 = 0 at h2
  have hI : ∀ t, shape p (t, 0) = Complex.I := fun t => by
    have e : shape p (t, 0) = shape p (0, 0) := congrArg Units.val (h1 t)
    rw [e]
    have : (shape p (0, 0) - Complex.I) * (shape p (0, 0) + Complex.I) = 0 := by linear_combination h2 - Complex.I_sq
    refine sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_right fun e => ?_)
    have h4 := im 0 0
    rw [eq_neg_of_add_eq_zero_left e, Complex.neg_im, Complex.I_im] at h4
    linarith
  refine ⟨hI, fun t c => ?_⟩
  have a0 : p (t, 0) = Real.pi / 2 := by rw [← (arg_shape hp ht t 0).2, hI, Complex.arg_I]
  -- The other two parameters are `1 / (1 - i)` and `1 + i`. The second is twice the first, so they have the same argument.
  have a1 : p (t, 1) = p (t, 2) := by
    have e1 := hx t 0
    have e2 := hx t 1
    change (1 - shape p (t, 0)) * shape p (t, 1) = 1 at e1
    change (1 - shape p (t, 1)) * shape p (t, 2) = 1 at e2
    rw [hI] at e1
    have h3 : shape p (t, 1) * shape p (t, 2) = Complex.I := by
      linear_combination Complex.I * e2 + shape p (t, 1) * shape p (t, 2) * Complex.I_sq + Complex.I * shape p (t, 2) * e1
    have h4 : shape p (t, 2) = 1 + Complex.I := by linear_combination -shape p (t, 2) * e1 + (1 - Complex.I) * h3 - Complex.I_sq
    have e : shape p (t, 2) = ((2 : ℝ) : ℂ) * shape p (t, 1) := by
      push_cast
      linear_combination h4 - (1 + Complex.I) * e1 - shape p (t, 1) * Complex.I_sq
    rw [← (arg_shape hp ht t 1).2, ← (arg_shape hp ht t 2).2, e, Complex.arg_real_mul _ two_pos]
  have h := ht t
  rw [Fin.sum_univ_three, a0, ← a1] at h
  fin_cases c
  · exact a0
  · show p (t, 1) = Real.pi / 4; linarith
  · show p (t, 2) = Real.pi / 4; linarith

end QOU.Core.WhiteheadComplement
