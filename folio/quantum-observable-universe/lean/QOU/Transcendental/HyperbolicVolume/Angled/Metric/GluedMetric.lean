import QOU.Transcendental.HyperbolicVolume.Angled.Metric.CompletenessCriterion
import QOU.Transcendental.HyperbolicVolume.Angled.ShapeOfArg
import QOU.Transcendental.HyperbolicVolume.Angled.SimpleHolonomy
import QOU.Transcendental.HyperbolicVolume.Angled.SimplePair
import QOU.Transcendental.HyperbolicVolume.Angled.SpanEquations

/-!
# Futer–Guéritaud, Proposition 2.5

The proposition for arbitrary shape parameters with positive imaginary part, with the completeness equations as in
Definition 2.4: simple closed normal curves with holonomy zero that span the first homology of the boundary.

* Complete means that the space is the quotient of `ℍ³` by a group of isometries, compatibly with the charts
  (`IsCompleteAtlas`). That this is completeness of the distance is the theorem of Killing and Hopf, which is not proved here.
* A segment of a simple curve here is a straight segment in a triangle of a vertex link (`IsSimpleCurve`).
* There are two curves for each component of the vertex links (`Cusp G`), that is, for each torus.
* There is a statement for each choice of the curves too: if simple closed curves that are not zero in the homology span
  it, then the metric is complete exactly when all of them have holonomy zero. For the direction from holonomy zero to a
  complete metric the curves may cross themselves.

## Why

A complete metric makes each vertex link a flat torus. A simple closed curve that is not zero in the homology does
not turn in total, so its holonomy is zero (`holonomy_eq_zero_of_simple`). Straight lines in the flat torus are simple closed
curves, and two of them for each torus span the homology (`exists_simple_pairs`).

Archimedean step: T3 futer_gueritaud_proposition_2_5

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Definition 2.4, Proposition 2.5.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.SimplexGluing QOU.Core.CuspLinkCurve
open QOU.Core.CuspLinkCusp
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincareGlobalStep QOU.FluidDynamics Topology
open QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **Futer–Guéritaud, Proposition 2.5.** Let shape parameters `z` with positive imaginary part on a connected gluing `G` of
ideal tetrahedra solve the edge equations. Then the glued tetrahedra without their vertices have a hyperbolic structure `A`,
in whose charts each simplex is an ideal tetrahedron with the dihedral angles `arg z`; and `A` is complete if and only if
there are two simple closed normal curves in each component of the vertex links, all with holonomy zero, that together span
the first homology of the links. Moreover this can be
tested on any simple closed curves that are not zero in the homology and span it, and closed curves that span, with
holonomy zero, give a complete `A` also when they cross themselves.
Cited result: angled-survey#proposition:2.5 -/
theorem futer_gueritaud_proposition_2_5 {n : ℕ} [NeZero n] {G : Gluing n} (h : G.WellFormed)
    (hc : ∀ i j : Fin n, Relation.ReflTransGen (fun a b => ∃ k, (G.partner a k).1 = b) i j)
    (hr : NoReversedEdge G) {z : Fin n × Fin 3 → ℂ} (hz : IsShape z) (hE : EdgeEquations G z) :
    ∃ A : Set (OpenPartialHomeomorph (Glue.Space (Glue.ofGluing G) ℝ 2) H3), IsHyperbolicAtlas A ∧
      (∃ φ : Fin n → Point (Fin 4) ℝ 2 → H3, (∀ i, IsIdealTet (fun j => Complex.arg (z (i, j))) (φ i)) ∧
        ∀ e ∈ A, ∀ i x, Glue.pt _ i x ∈ e.source →
          ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt _ i y) = g (φ i y)) ∧
      (IsCompleteAtlas A ↔ ∃ σ : Cusp G → Fin 2 → (ℕ → Seg n) × ℕ,
        (∀ c b, IsClosedCurve G (σ c b).1 (σ c b).2 ∧ cuspOf G (((σ c b).1 0).tet, ((σ c b).1 0).v) = c ∧
          (∃ e w, IsSimpleCurve G (σ c b).1 (σ c b).2 e w) ∧
          holonomy (fun x => Complex.log (z x)) (σ c b).1 (σ c b).2 = 0) ∧ Spans G {x | ∃ c b, σ c b = x}) ∧
      (∀ S : Set ((ℕ → Seg n) × ℕ), Spans G S → (∀ c ∈ S, IsClosedCurve G c.1 c.2 ∧
          (∃ e w, IsSimpleCurve G c.1 c.2 e w) ∧ crossings c.1 c.2 ∉ boundaries G) →
        (IsCompleteAtlas A ↔ ∀ c ∈ S, holonomy (fun x => Complex.log (z x)) c.1 c.2 = 0)) ∧
      ∀ S : Set ((ℕ → Seg n) × ℕ), Spans G S → (∀ c ∈ S, IsClosedCurve G c.1 c.2 ∧
        holonomy (fun x => Complex.log (z x)) c.1 c.2 = 0) → IsCompleteAtlas A := by
  obtain ⟨hp, hzp⟩ := isAngled_arg hz hE
  have hE' : EdgeEquations G (shape fun x => Complex.arg (z x)) := hzp.symm ▸ hE
  obtain ⟨A, hA, hφ, hiff⟩ := exists_atlas_complete_iff h hc hr hp hE'
  -- holonomy zero on spanning curves gives a complete metric
  have back : ∀ S : Set ((ℕ → Seg n) × ℕ), Spans G S → (∀ c ∈ S, IsClosedCurve G c.1 c.2 ∧
      holonomy (fun x => Complex.log (z x)) c.1 c.2 = 0) → IsCompleteAtlas A := fun S hS hH => by
    obtain ⟨S', hS', hf, hs⟩ := hS.exists_finite
    refine hiff.2 ((completenessEquations_iff_exists_spans h hp hE').2 ⟨S', hf, fun c hc' => ?_, hs⟩)
    rw [hzp]
    exact hH c (hS' hc')
  -- a complete metric gives holonomy zero on simple curves
  have forth : IsCompleteAtlas A → ∀ (s : ℕ → Seg n) (N : ℕ), IsClosedCurve G s N → (∃ e w, IsSimpleCurve G s N e w) →
      crossings s N ∉ boundaries G → holonomy (fun x => Complex.log (z x)) s N = 0 := by
    rintro hA' s N hs ⟨e, w, hsimple⟩ hne
    have := holonomy_eq_zero_of_simple h hc hr hp (hiff.1 hA') hs hsimple hne
    rwa [hzp] at this
  refine ⟨A, hA, hφ, ⟨fun hA' => ?_, ?_⟩, fun S hS hH => ⟨fun hA' c hc' => ?_, fun h0 => ?_⟩, back⟩
  · obtain ⟨D, rfl, hDz, hC⟩ := (gluingEquations n G h hc hr _ hp hE').2 (hiff.1 hA')
    have hp' : IsAngled D.toGluing Real.pi D.angleOf := by
      rw [hDz]; exact hp
    have := exists_simple_pairs hC hp'
    rwa [hDz, hzp] at this
  · rintro ⟨σ, hσ, hs⟩
    refine back _ hs ?_
    rintro _ ⟨c, b, rfl⟩
    exact ⟨(hσ c b).1, (hσ c b).2.2.2⟩
  · exact forth hA' _ _ (hH c hc').1 (hH c hc').2.1 (hH c hc').2.2
  · exact back S hS fun c hc' => ⟨(hH c hc').1, h0 c hc'⟩

end QOU.HyperbolicVolume.Angled
