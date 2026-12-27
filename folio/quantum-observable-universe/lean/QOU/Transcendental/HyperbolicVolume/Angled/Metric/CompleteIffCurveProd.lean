import QOU.Transcendental.HyperbolicVolume.Angled.Metric.CompleteAtlasVolume
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.GluedMetric
import QOU.Transcendental.HyperbolicVolume.Angled.ProductEquations

/-!
# A glued hyperbolic manifold is complete if and only if the holonomy of its cusps is trivial

Let shape parameters `z` solve the consistency equations of an oriented ideal triangulation: around
every edge their product is `1` and their arguments have the sum `2 π`. In one equation,
`EdgeEquations`: their logarithms have the sum `2 π i`.

* The source defines `μ(γ)` by a path along the edges of a vertex link, with a sign for each edge
  and the parameters on the right of the path. Here `γ` is a closed normal curve, which crosses the
  edges, and `μ(γ)` is `curveProd`: the parameters of the corners on the left, and the inverses of
  those on the right. No sign occurs.
* The vertex links are not assumed to be tori; this follows from the equations.
* Complete means that the space is a quotient of `ℍ³` by a group of isometries (`IsCompleteAtlas`).

Archimedean step: T3 complete_iff_curveProd

-- Ref: [martelli2016] B. Martelli, An introduction to geometric topology, arXiv:1610.02592v3,
--   Corollary 14.1.6.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.SimplexGluing
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincareGlobalStep QOU.FluidDynamics
open Topology
open QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **Corollary 14.1.6** of B. Martelli, *An introduction to geometric topology*. The hyperbolic
structure `A` of an oriented ideal triangulation with shape parameters `z` is complete if and only
if the holonomy `μ` is trivial on every closed curve in every vertex link. It is enough to know
this for closed curves that span the homology. If `A` is complete, its volume is finite.

Cited result: arxiv-1610.02592v3#corollary:14.1.6 -/
theorem complete_iff_curveProd {n : ℕ} [NeZero n] {G : Gluing n} (h : G.WellFormed)
    (hc : ∀ i j : Fin n, Relation.ReflTransGen (fun a b => ∃ k, (G.partner a k).1 = b) i j)
    {z : Fin n × Fin 3 → ℂ} (hz : IsShape z) (hE : EdgeEquations G z) :
    ∃ A : Set (OpenPartialHomeomorph (Glue.Space (Glue.ofGluing G) ℝ 2) H3), IsHyperbolicAtlas A ∧
      (∃ φ : Fin n → Point (Fin 4) ℝ 2 → H3,
        (∀ i, IsIdealTet (fun j => Complex.arg (z (i, j))) (φ i)) ∧
        ∀ e ∈ A, ∀ i x, Glue.pt _ i x ∈ e.source →
          ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt _ i y) = g (φ i y)) ∧
      (IsCompleteAtlas A ↔ ∀ (s : ℕ → Seg n) (N : ℕ), IsClosedCurve G s N → curveProd z s N = 1) ∧
      (∀ S : Set ((ℕ → Seg n) × ℕ), Spans G S → (∀ c ∈ S, IsClosedCurve G c.1 c.2) →
        (IsCompleteAtlas A ↔ ∀ c ∈ S, curveProd z c.1 c.2 = 1)) ∧
      (IsCompleteAtlas A → IsCompleteAtlasOfFiniteVolume A) := by
  have hr := noReversedEdge_of_wellFormed h
  obtain ⟨hp, hzp⟩ := isAngled_arg hz hE
  obtain ⟨A, hA, ⟨φ, hφ, hφA⟩, hiff, -, hback⟩ := futer_gueritaud_proposition_2_5 h hc hr hz hE
  have key : ∀ S : Set ((ℕ → Seg n) × ℕ), Spans G S → (∀ c ∈ S, IsClosedCurve G c.1 c.2) →
      (IsCompleteAtlas A ↔ ∀ c ∈ S, curveProd z c.1 c.2 = 1) := fun S hS hcl => by
    rw [← completenessEquations_iff_prod h hz hE hS hcl]
    constructor
    · intro hA'
      obtain ⟨σ, hσ, hs⟩ := hiff.1 hA'
      refine (completenessEquations_iff_prod h hz hE hs ?_).2 ?_
      · rintro _ ⟨c, b, rfl⟩
        exact (hσ c b).1
      · rintro _ ⟨c, b, rfl⟩
        rw [← exp_holonomy_log hz, (hσ c b).2.2.2, Complex.exp_zero]
    · intro hC
      obtain ⟨T, -, hT, hs⟩ :=
        (completenessEquations_iff_exists_spans h hp (hzp.symm ▸ hE)).1 (hzp.symm ▸ hC)
      rw [hzp] at hT
      exact hback T hs hT
  refine ⟨A, hA, ⟨φ, hφ, hφA⟩, ?_, key, fun hA' => ?_⟩
  · refine (key {c | IsClosedCurve G c.1 c.2} (fun s N hs => ?_) fun c hc => hc).trans
      ⟨fun H s N hs => H (s, N) hs, fun H c hc => H c.1 c.2 hc⟩
    exact AddSubgroup.mem_sup_left (AddSubgroup.subset_closure ⟨(s, N), hs, rfl⟩)
  · exact finiteVolume_of_completeAtlas (fun i j => hp.pos i j)
      (fun i => (Fin.sum_univ_three _).symm.trans (hp.tet i)) hA.cover hφ hφA hA'

end QOU.HyperbolicVolume.Angled
