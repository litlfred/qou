import QOU.Core.CuspLinkClass
import QOU.Transcendental.HyperbolicVolume.Angled.EdgeOfComplete
import QOU.Transcendental.HyperbolicVolume.Angled.GluingEquations
import QOU.Transcendental.HyperbolicVolume.Angled.LabelTiling
import QOU.Transcendental.HyperbolicVolume.Angled.SimpleLift
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.VtxNeZero

/-!
# Simple closed curves have holonomy zero

Let the shapes of an angle structure solve the completeness equations: the holonomy `H` of each closed normal curve is a
multiple of `2 π i`. For a simple closed curve that is not zero in the homology of the links the multiple is zero.

## Why

The metric is complete, so the developed link of a cusp is tiled by the triangles. The class of the curve is not zero, hence
its lift is not closed: the class of a walk depends only on the tile where it ends (`label_eq`). A simple curve with a lift
that is not closed has holonomy zero (`holonomy_eq_zero_of_lift`).

Archimedean step: T3 holonomy_eq_zero_of_simple

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Definitions 2.3, 2.4.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.PlacedTetSides QOU.Core.CuspWalk QOU.Core.AngledGluing
open QOU.Core.QuaternionPoincare QOU.Core.EdgeCycleDevelop QOU.Core.CuspLinkTiles QOU.Core.CuspLinkOrient
open QOU.Core QOU.Core.CuspLinkCuspGroup QOU.Core.CuspLinkTriangle QOU.Core.CuspLinkLabel QOU.Core.CuspLinkCurve
open QOU.Core.CuspLinkCoord QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing QOU.Archimedean.IdealPoincareGlobalStep

/-- **Simple closed curves have holonomy zero**, if they are not zero in the homology of the links and the completeness
equations hold. -/
theorem holonomy_eq_zero_of_simple {n : ℕ} [NeZero n] {G : Gluing n} (h : G.WellFormed)
    (hconn : ∀ i j : Fin n, Relation.ReflTransGen (fun a b => ∃ k, (G.partner a k).1 = b) i j)
    (hr : NoReversedEdge G) {p : Fin n × Fin 3 → ℝ} (hp : IsAngled G Real.pi p) (hH : CompletenessEquations G (shape p))
    {s : ℕ → Seg n} {N : ℕ} (hs : IsClosedCurve G s N) {e w : ℕ → Fin 4 → ℝ} (hsimple : IsSimpleCurve G s N e w)
    (hne : crossings s N ∉ boundaries G) : holonomy (fun x => Complex.log (shape p x)) s N = 0 := by
  obtain ⟨D, rfl, rfl, hC⟩ := (gluingEquations n G h hconn hr p hp (edgeEquations_of_completenessEquations h hp hH)).2 hH
  refine holonomy_eq_zero_of_lift hC hp hs hsimple fun h0 => hne ?_
  obtain ⟨g₀, μ₀, hμ₀, hg₀⟩ : ∃ g : SL2C, ∃ μ : ℂ, μ ≠ 0 ∧ linSL g (D.vtx ((s 0).tet, (s 0).v)) = (μ, 0) :=
    CuspFrame.exists_linSL_inf (vtx_ne_zero D hC.toEdgeConditions _)
  obtain ⟨J, hJ0, hJc, hJ⟩ := exists_tiles (pair := D.pair) hs.follows
  have h1 := labelReach_tiles (a := sideClass D.toGluing) hJc hJ (b := 0) (by rw [hJc, hJ0]; exact .base) N
  rw [zero_add, sum_sideClass, hJc, hs.closed, tiles_segHol hJc hJ, hJ0, one_mul, h0] at h1
  exact (QuotientAddGroup.eq_zero_iff _).1 (label_eq hC (a := sideClass D.toGluing) (fun d hd => sideClass_cross hd)
    (sum_sideClass_turn h) hμ₀ hg₀ (placed_isTiledLink hC hμ₀ hg₀).1.oriented h1 .base)

end QOU.HyperbolicVolume.Angled
