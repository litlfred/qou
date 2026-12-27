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

theorem isShape_sameShape (n : ℕ) {y : ℂ} (hy : 0 < y.im) : IsShape (sameShape n y) := fun _ => ⟨hy, rfl, rfl⟩

/-- One flag on each of the three edges. -/
def ftEdges : Fin 3 → Flag 3 := ![(0, 0, 1), (0, 0, 2), (0, 1, 3)]

theorem onDifferentEdges_ftEdges : OnDifferentEdges ftGluing ftEdges := by
  have hp : ∀ a, ftGluing.next^[![7, 6, 5] a] (ftEdges a) = ftEdges a := by decide
  have h7 : ∀ a, 0 < (![7, 6, 5] : Fin 3 → ℕ) a ∧ (![7, 6, 5] : Fin 3 → ℕ) a ≤ 7 := by decide
  have key : ∀ a b, a ≠ b → ∀ m : Fin 7, ftGluing.next^[m] (ftEdges a) ≠ ftEdges b ∧
      ftGluing.next^[m] (ftEdges a) ≠ flip (ftEdges b) := by decide
  have red : ∀ a m, ∃ k : Fin 7, ftGluing.next^[m] (ftEdges a) = ftGluing.next^[k] (ftEdges a) := fun a m =>
    ⟨⟨m % (![7, 6, 5] : Fin 3 → ℕ) a, (Nat.mod_lt _ (h7 a).1).trans_le (h7 a).2⟩,
      ((show Function.IsPeriodicPt ftGluing.next _ (ftEdges a) from hp a).iterate_mod_apply m).symm⟩
  intro a b hab
  constructor <;> intro hm <;> obtain ⟨m, hm⟩ := (mem_cycleFlags ftGluing_wellFormed).1 hm <;>
    obtain ⟨k, hk⟩ := red a m
  · exact (key a b hab k).1 (hk.symm.trans hm)
  · exact (key a b hab k).2 (hk.symm.trans hm)

/-- **The products around the edges** are `1` at every root of the cubic that is not `0` or `1`. -/
theorem edgeProd_fiveTwo {y : ℂ} (h0 : y ≠ 0) (h1 : 1 - y ≠ 0) (hy : y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0) (φ : Flag 3)
    (hφ : φ.2.1 ≠ φ.2.2) : edgeProd ftGluing (sameShape 3 y) φ = 1 := by
  have h2 : y - 1 ≠ 0 := fun h => h1 (by linear_combination -h)
  have hne : ∀ x, sameShape 3 y x ≠ 0 := by
    rintro ⟨i, c⟩
    fin_cases c
    · exact h0
    · exact one_div_ne_zero h1
    · exact div_ne_zero h2 h0
  -- the shape parameters as elements of the additive group of units
  let u : Fin 3 × Fin 3 → Additive ℂˣ := fun x => Additive.ofMul (Units.mk0 _ (hne x))
  have ht : ∀ i, ∑ c, u (i, c) = Additive.ofMul (-1) := fun i => by
    rw [Fin.sum_univ_three]
    apply Additive.toMul.injective
    ext
    change y * (1 / (1 - y)) * ((y - 1) / y) = -1
    rw [show y - 1 = -(1 - y) by ring]
    field_simp
  have hs := (edge_equations_iff ht).2 ⟨rfl, by
    apply Additive.toMul.injective
    ext
    change 1 / (1 - y) = (y - 1) / y * ((y - 1) / y)
    rw [div_mul_div_comm, div_eq_div_iff h1 (mul_ne_zero h0 h0)]
    linear_combination hy⟩ φ hφ
  have h3 := congrArg (fun a : Additive ℂˣ => ((Additive.toMul a : ℂˣ) : ℂ)) hs
  rw [edgeSum, cycleSum_eq_sum_range] at h3
  simp only [toMul_sum, Units.coe_prod] at h3
  rw [edgeProd]
  refine Eq.trans ?_ (h3.trans ?_)
  · rfl
  · change (-1 : ℂ) * -1 = 1
    ring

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
  have hz := isShape_sameShape 3 him
  have hE := edgeProd_fiveTwo h0 h1 fiveTwoShape_cubic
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
