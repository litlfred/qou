import QOU.Transcendental.HyperbolicVolume.Angled.Metric.CompleteIffCurveProd

/-!
# Thurston's consistency and completeness equations give a complete hyperbolic manifold

Two closed curves are given in each vertex link, and together they span the homology of the links.
For tori these are the two generators in the source.

Archimedean step: T3 complete_of_completenessEquations

-- Ref: [martelli2016] B. Martelli, An introduction to geometric topology, arXiv:1610.02592v3,
--   Proposition 14.1.7.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.SimplexGluing
open QOU.Core.CuspLinkCusp
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincareGlobalStep QOU.FluidDynamics
open Topology
open QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **Proposition 14.1.7** of B. Martelli, *An introduction to geometric topology*. If shape
parameters with positive imaginary part solve the consistency equations, one for each edge, and the
completeness equations, two for each vertex link, then the glued space has a complete hyperbolic
structure of finite volume, in which the simplices are ideal tetrahedra with these shapes.

Cited result: arxiv-1610.02592v3#proposition:14.1.7 -/
theorem complete_of_completenessEquations {n : ℕ} [NeZero n] {G : Gluing n} (h : G.WellFormed)
    (hc : ∀ i j : Fin n, Relation.ReflTransGen (fun a b => ∃ k, (G.partner a k).1 = b) i j)
    {z : Fin n × Fin 3 → ℂ} (hz : IsShape z) (hE : EdgeEquations G z)
    (σ : Cusp G → Fin 2 → (ℕ → Seg n) × ℕ)
    (hσ : ∀ c b, IsClosedCurve G (σ c b).1 (σ c b).2) (hs : Spans G {x | ∃ c b, σ c b = x})
    (h1 : ∀ c b, curveProd z (σ c b).1 (σ c b).2 = 1) :
    ∃ A : Set (OpenPartialHomeomorph (Glue.Space (Glue.ofGluing G) ℝ 2) H3), IsHyperbolicAtlas A ∧
      IsCompleteAtlasOfFiniteVolume A ∧
      ∃ φ : Fin n → Point (Fin 4) ℝ 2 → H3,
        (∀ i, IsIdealTet (fun j => Complex.arg (z (i, j))) (φ i)) ∧
        ∀ e ∈ A, ∀ i x, Glue.pt _ i x ∈ e.source →
          ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt _ i y) = g (φ i y) := by
  obtain ⟨A, hA, hφ, -, hS, hv⟩ := complete_iff_curveProd h hc hz hE
  refine ⟨A, hA, hv ((hS _ hs ?_).2 ?_), hφ⟩
  · rintro _ ⟨c, b, rfl⟩; exact hσ c b
  · rintro _ ⟨c, b, rfl⟩; exact h1 c b

end QOU.HyperbolicVolume.Angled
