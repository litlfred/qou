import QOU.Transcendental.HyperbolicVolume.Angled.CriticalIsHyperbolic
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.GluedMetric
import QOU.Transcendental.HyperbolicVolume.Angled.ProductEquations

/-!
# The gluing criterion

Let the faces of `n` ideal tetrahedra be glued in pairs, and let the glued space have `n` different edges. Let the shape
parameters have positive imaginary part, and let their product around every edge be `1`. Then the glued space without the vertices has
a hyperbolic structure in which the simplices are ideal tetrahedra with these shapes. It is complete if and only if the
product along every curve of a set of closed curves is `1`, for one set that spans the homology of the vertex links or for all.
The edge equations then hold for the logarithms too, and for simple closed curves the sums of the logarithms are `0`.

This is the form in which the equations are checked by exact arithmetic: only products of the shape parameters and their
inverses occur.

Archimedean step: T3 gluing_criterion

-- Ref: [martelli2016] B. Martelli, An introduction to geometric topology, Proposition 14.1.7.
-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Proposition 2.5.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.SimplexGluing QOU.Core.CuspLinkCurve
open QOU.Core.CuspLinkCusp
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincareGlobalStep QOU.FluidDynamics Topology
open QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **The gluing criterion.** Let shape parameters with positive imaginary part have the product `1` around every edge. Then the
sums of their logarithms are `2 π i`, and the glued space has a hyperbolic structure `A` of ideal tetrahedra with these shapes.
`A` is complete if and only if the products along closed curves that span the homology of the vertex links are `1`; and if and only
if each component of the links has two simple closed curves whose sums of logarithms are `0`, that together span the homology. For
spanning simple closed curves that are not zero in the homology, the sums are `0` if and only if `A` is complete. If `A` is
complete, its volume is finite. -/
theorem gluing_criterion {n : ℕ} [NeZero n] {G : Gluing n} (h : G.WellFormed)
    (hc : ∀ i j : Fin n, Relation.ReflTransGen (fun a b => ∃ k, (G.partner a k).1 = b) i j)
    (hr : NoReversedEdge G) {e : Fin n → Flag n} (he : ∀ a, (e a).2.1 ≠ (e a).2.2) (hd : OnDifferentEdges G e)
    {z : Fin n × Fin 3 → ℂ} (hz : IsShape z) (hE : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeProd G z φ = 1) :
    EdgeEquations G z ∧
    ∃ A : Set (OpenPartialHomeomorph (Glue.Space (Glue.ofGluing G) ℝ 2) H3), IsHyperbolicAtlas A ∧
      (∃ φ : Fin n → Point (Fin 4) ℝ 2 → H3, (∀ i, IsIdealTet (fun j => Complex.arg (z (i, j))) (φ i)) ∧
        ∀ e ∈ A, ∀ i x, Glue.pt _ i x ∈ e.source →
          ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt _ i y) = g (φ i y)) ∧
      (∀ S : Set ((ℕ → Seg n) × ℕ), Spans G S → (∀ c ∈ S, IsClosedCurve G c.1 c.2) →
        (IsCompleteAtlas A ↔ ∀ c ∈ S, curveProd z c.1 c.2 = 1)) ∧
      (IsCompleteAtlas A ↔ ∃ σ : Cusp G → Fin 2 → (ℕ → Seg n) × ℕ,
        (∀ c b, IsClosedCurve G (σ c b).1 (σ c b).2 ∧ cuspOf G (((σ c b).1 0).tet, ((σ c b).1 0).v) = c ∧
          (∃ e w, IsSimpleCurve G (σ c b).1 (σ c b).2 e w) ∧
          holonomy (fun x => Complex.log (z x)) (σ c b).1 (σ c b).2 = 0) ∧ Spans G {x | ∃ c b, σ c b = x}) ∧
      (∀ S : Set ((ℕ → Seg n) × ℕ), Spans G S → (∀ c ∈ S, IsClosedCurve G c.1 c.2 ∧
          (∃ e w, IsSimpleCurve G c.1 c.2 e w) ∧ crossings c.1 c.2 ∉ boundaries G) →
        (IsCompleteAtlas A ↔ ∀ c ∈ S, holonomy (fun x => Complex.log (z x)) c.1 c.2 = 0)) ∧
      (IsCompleteAtlas A → IsHyperbolicOfFiniteVolume (Glue.Space (Glue.ofGluing G) ℝ 2)) := by
  have hE' := edgeEquations_of_prod h hr hz he hd hE
  obtain ⟨hp, hzp⟩ := isAngled_arg hz hE'
  obtain ⟨A, hA, hφ, hiff, hsimple, hback⟩ := futer_gueritaud_proposition_2_5 h hc hr hz hE'
  have hcomplete : IsCompleteAtlas A ↔ CompletenessEquations G z := by
    constructor
    · intro hA'
      obtain ⟨σ, hσ, hs⟩ := hiff.1 hA'
      refine (completenessEquations_iff_prod h hz hE' hs ?_).2 ?_
      · rintro _ ⟨c, b, rfl⟩
        exact (hσ c b).1
      · rintro _ ⟨c, b, rfl⟩
        rw [← exp_holonomy_log hz, (hσ c b).2.2.2, Complex.exp_zero]
    · intro hC
      obtain ⟨T, -, hT, hs⟩ := (completenessEquations_iff_exists_spans h hp (hzp.symm ▸ hE')).1 (hzp.symm ▸ hC)
      rw [hzp] at hT
      exact hback T hs hT
  refine ⟨hE', A, hA, hφ, fun S hS hcl => hcomplete.trans (completenessEquations_iff_prod h hz hE' hS hcl), hiff, hsimple,
    fun hA' => ?_⟩
  have hC : CompletenessEquations G (shape fun x => Complex.arg (z x)) := hzp.symm ▸ hcomplete.1 hA'
  obtain ⟨D, rfl, hD, hcond⟩ := (gluingEquations n G h hc hr _ hp (hzp.symm ▸ hE')).2 hC
  exact gluedSimplices_isHyperbolic D hcond

end QOU.HyperbolicVolume.Angled
