import QOU.Core.FiveTwoEdgeProduct
import QOU.Transcendental.HyperbolicVolume.Angled.FiveTwoVolumeMax
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.GluingCriterion

/-!
# The gluing criterion at the knot `5₂`

The complement of `5₂` is glued from three ideal tetrahedra. Give all three the shape `y` with `y ^ 3 - 2 y ^ 2 + 3 y - 1 = 0` and
positive imaginary part. The products around the edges are `1` by this equation, so the glued space has a hyperbolic
structure, and it is complete, with finite volume.

Archimedean step: T3 fiveTwo_complete

-- Ref: [martelli2016] B. Martelli, An introduction to geometric topology, Proposition 14.1.7.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.SimplexGluing QOU.Core.FiveTwoAngleStructure
open QOU.Core.RileyIdealTriangulations QOU.Archimedean.KnotComplementPoincare
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincareGlobalStep QOU.FluidDynamics Topology
open QOU.Archimedean.IdealPoincare.PlacedIdealGluing QOU.Knot.FiveTwoVolume

/-- The shape parameters of `n` tetrahedra of the same shape `y`. -/
noncomputable def sameShape (n : ℕ) (y : ℂ) (x : Fin n × Fin 3) : ℂ := ![y, 1 / (1 - y), (y - 1) / y] x.2

/-- **The glued space of the triangulation `ftGluing` has a complete hyperbolic structure of finite volume** in which the three simplices are ideal tetrahedra of the
shape `y`. -/
theorem fiveTwo_complete :
    ∃ A : Set (OpenPartialHomeomorph (Glue.Space (Glue.ofGluing ftGluing) ℝ 2) H3), IsHyperbolicAtlas A ∧
      IsCompleteAtlasOfFiniteVolume A ∧ ∃ φ : Fin 3 → Point (Fin 4) ℝ 2 → H3,
        (∀ i, IsIdealTet (fun j => Complex.arg (sameShape 3 fiveTwoShape (i, j))) (φ i)) ∧
        ∀ e ∈ A, ∀ i x, Glue.pt _ i x ∈ e.source →
          ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt _ i y) = g (φ i y) := by
  have him := fiveTwoShape_im_pos
  have h0 : fiveTwoShape ≠ 0 := fun h => by rw [h] at him; exact him.ne rfl
  have h1 : 1 - fiveTwoShape ≠ 0 := fun h => by
    rw [← sub_eq_zero.1 h] at him
    exact him.ne rfl
  have hz : IsShape (sameShape 3 fiveTwoShape) := fun _ => ⟨him, rfl, rfl⟩
  have h2 : fiveTwoShape - 1 ≠ 0 := fun h => h1 (by linear_combination -h)
  have hE : ∀ φ : Flag 3, φ.2.1 ≠ φ.2.2 → edgeProd ftGluing (sameShape 3 fiveTwoShape) φ = 1 := fun φ hφ => by
    have hne : ∀ c, ![fiveTwoShape, 1 / (1 - fiveTwoShape), (fiveTwoShape - 1) / fiveTwoShape] c ≠ 0 := by
      intro c
      fin_cases c
      exacts [h0, one_div_ne_zero h1, div_ne_zero h2 h0]
    have := congrArg ((↑) : ℂˣ → ℂ) (edgeProd_fiveTwo (u := fun x : Fin 3 × Fin 3 => Units.mk0 _ (hne x.2)) (fun _ => rfl)
      (fun _ => one_div_mul_cancel h1) (fun _ => div_mul_cancel₀ _ h0) fiveTwoShape_cubic φ hφ)
    rw [edgeProd, Units.coe_prod] at this
    exact this
  have hc : ∀ i j : Fin 3, Relation.ReflTransGen (fun a b => ∃ k, (ftGluing.partner a k).1 = b) i j := by
    have : ∀ i j : Fin 3, i = j ∨ (∃ k, (ftGluing.partner i k).1 = j) ∨
        ∃ m, (∃ k, (ftGluing.partner i k).1 = m) ∧ ∃ k, (ftGluing.partner m k).1 = j := by decide
    intro i j
    obtain rfl | h | ⟨m, h, h'⟩ := this i j
    · exact .refl
    · exact .single h
    · exact .tail (.single h) h'
  have he : ∀ a, (ftEdges a).2.1 ≠ (ftEdges a).2.2 := by decide
  obtain ⟨hE', A, hA, hφ, hiff, -, -, hvol⟩ := gluing_criterion ftGluing_wellFormed hc he onDifferentEdges_ftEdges hz hE
  refine ⟨A, hA, hvol ((hiff {c | IsClosedCurve ftGluing c.1 c.2} (fun s N hs => ?_) fun c hc => hc).2 ?_), hφ⟩
  · exact AddSubgroup.mem_sup_left (AddSubgroup.subset_closure ⟨(s, N), hs, rfl⟩)
  · intro c hcl
    have hang : D52.angleOf = fun x => Complex.arg (sameShape 3 fiveTwoShape x) := by
      funext ⟨i, c⟩
      fin_cases c
      · rfl
      · rfl
      · change (1 - 1 / fiveTwoShape).arg = ((fiveTwoShape - 1) / fiveTwoShape).arg
        rw [sub_div, div_self h0]
    have hC := completenessEquations_of_conditions D52 D52_conditions c.1 c.2 hcl
    rw [hang, (isAngled_arg hz hE').2, exp_holonomy_log hz] at hC
    exact hC

end QOU.HyperbolicVolume.Angled
