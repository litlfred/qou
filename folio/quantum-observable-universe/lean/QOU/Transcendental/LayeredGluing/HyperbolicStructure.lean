import QOU.Core.LayeredGluing.Shapes
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.GluingCriterion

/-!
# Periodic solutions of Ptolemy's relations are hyperbolic structures

Take a cyclic word and a solution of Ptolemy's relations over the complex numbers that is periodic along the word. If the shape parameters
`-b² / a²` of all layers lie in the upper half plane, then the space of the layered triangulation has a complete hyperbolic structure of finite
volume, in which every tetrahedron is ideal with these parameters.

**Why.** The gluing criterion asks for the product `1` around the edges and along the closed curves in the links of the vertices. Both hold for all
periodic solutions (`Labels.edgeProd_layered`, `Labels.curve_layered`). There are as many edges as tetrahedra
(`onDifferentEdges_topEdge`), so the angles around every edge add up to `2 π` and not to a larger multiple.

Archimedean step: T3 `layered_hyperbolic`

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic structures, Proposition 2.5.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.SimplexGluing QOU.HyperbolicVolume.Angled
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincareGlobalStep QOU.FluidDynamics Topology

/-- **A periodic solution of Ptolemy's relations with parameters in the upper half plane gives a complete hyperbolic structure** on
the layered triangulation, and the volume of every tetrahedron is the sum of Lobachevsky's function at its three angles. -/
theorem layered_hyperbolic {m : ℕ} [NeZero m] {σ : Equiv.Perm (Fin m)} {w : Fin m → Bool}
    (hσ : ∀ i j : Fin m, Relation.ReflTransGen (fun a b => σ a = b) i j) (p : Ptolemy σ w ℂ)
    (him : ∀ t, 0 < (p.shape (t, 0) : ℂ).im) :
    ∃ (A : Set (OpenPartialHomeomorph (Glue.Space (Glue.ofGluing (layered σ w)) ℝ 2) H3)) (φ : Fin (m * 2) → Point (Fin 4) ℝ 2 → H3),
      IsHyperbolicAtlas A ∧ IsCompleteAtlasOfFiniteVolume A ∧
      (∀ t, IsIdealTet (fun j => Complex.arg (p.shape (t, j))) (φ t)) ∧
      (∀ e ∈ A, ∀ t x, Glue.pt _ t x ∈ e.source →
        ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt _ t y) = g (φ t y)) ∧
      ∀ t, H3.vol (Set.range (φ t)) = ENNReal.ofReal (BlochWignerLobachevsky.Lob (Complex.arg (p.shape (t, 0))) +
        BlochWignerLobachevsky.Lob (Complex.arg (p.shape (t, 1))) + BlochWignerLobachevsky.Lob (Complex.arg (p.shape (t, 2)))) := by
  haveI : NeZero (m * 2) := ⟨mul_ne_zero (NeZero.ne m) two_ne_zero⟩
  let z : Fin (m * 2) × Fin 3 → ℂ := fun x => p.shape x
  have hz : IsShape z := by
    intro t
    obtain ⟨h1, h2⟩ := p.shape_relations t
    refine ⟨him t, eq_one_div_of_mul_eq_one_right h1, ?_⟩
    rw [eq_div_iff (Units.ne_zero _), mul_comm]
    exact h2
  have hE : ∀ φ : Flag (m * 2), φ.2.1 ≠ φ.2.2 → edgeProd (layered σ w) z φ = 1 := fun φ hφ => by
    have := congrArg ((↑) : ℂˣ → ℂ) (p.edgeProd_layered hφ)
    rw [edgeProd, Units.coe_prod] at this
    exact this
  obtain ⟨hE', A, hA, ⟨φ, hφ, hφA⟩, hiff, -, -, hvol⟩ := gluing_criterion layered_wellFormed (layered_connected hσ)
    (e := topEdge) (fun _ => show (0 : Fin 4) ≠ 1 by decide) onDifferentEdges_topEdge hz hE
  refine ⟨A, φ, hA, hvol ((hiff {c | IsClosedCurve (layered σ w) c.1 c.2} (fun s N hs => ?_) fun c hc => hc).2 fun c hcl => ?_), hφ, hφA, fun t => ?_⟩
  · exact AddSubgroup.mem_sup_left (AddSubgroup.subset_closure ⟨(s, N), hs, rfl⟩)
  · have := congrArg ((↑) : ℂˣ → ℂ) (p.curve_layered hcl)
    rw [Units.coe_prod] at this
    simp only [Units.val_zpow_eq_zpow_val] at this
    exact this
  · have hp := (isAngled_arg hz hE').1
    exact (vol_range_of_isIdealTet (fun j => hp.pos t j) ((Fin.sum_univ_three _).symm.trans (hp.tet t)) (hφ t)).2

end QOU.Core.LayeredGluing
