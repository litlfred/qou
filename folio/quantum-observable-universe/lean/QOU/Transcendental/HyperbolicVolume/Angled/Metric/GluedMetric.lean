import QOU.Transcendental.HyperbolicVolume.Angled.Metric.CompletenessCriterion
import QOU.Transcendental.HyperbolicVolume.Angled.ShapeOfArg
import QOU.Transcendental.HyperbolicVolume.Angled.SpanEquations

/-!
# Futer–Guéritaud, Proposition 2.5

The proposition for arbitrary shape parameters with positive imaginary part, with the completeness equations as in
Definition 2.4: closed normal curves with holonomy zero that span the first homology of the boundary.

* Complete means that the space is the quotient of `ℍ³` by a group of isometries, compatibly with the charts
  (`IsCompleteAtlas`). That this is completeness of the distance is the theorem of Killing and Hopf, which is not proved here.
* The source chooses simple curves. A closed normal curve here may cross itself. So the direction "the equations give a
  complete metric" is proved for more families of curves than in the source. In the other direction there are spanning
  curves with holonomy zero, but it is not proved that every simple closed curve which is not trivial has holonomy zero. For
  such a curve we know that the holonomy is a multiple of `2 π i` (`CompletenessEquations`). That the multiple is zero
  is the theorem on turning tangents for a flat torus.

Archimedean step: T3 futer_gueritaud_proposition_2_5

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Definition 2.4, Proposition 2.5.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.SimplexGluing
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincareGlobalStep QOU.FluidDynamics Topology
open QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **Futer–Guéritaud, Proposition 2.5.** Let shape parameters `z` with positive imaginary part on a connected gluing `G` of
ideal tetrahedra solve the edge equations. Then the glued tetrahedra without their vertices have a hyperbolic structure `A`,
in whose charts each simplex is an ideal tetrahedron with the dihedral angles `arg z`; and `A` is complete if and only if
there are closed normal curves with holonomy zero that span the first homology of the vertex links.
Cited result: angled-survey#proposition:2.5 (part; missing: holonomy zero, and not only a multiple of `2 π i`, on
the simple curves that the source chooses) -/
theorem futer_gueritaud_proposition_2_5 {n : ℕ} [NeZero n] {G : Gluing n} (h : G.WellFormed)
    (hc : ∀ i j : Fin n, Relation.ReflTransGen (fun a b => ∃ k, (G.partner a k).1 = b) i j)
    (hr : NoReversedEdge G) {z : Fin n × Fin 3 → ℂ} (hz : IsShape z) (hE : EdgeEquations G z) :
    ∃ A : Set (OpenPartialHomeomorph (Glue.Space (Glue.ofGluing G) ℝ 2) H3), IsHyperbolicAtlas A ∧
      (∃ φ : Fin n → Point (Fin 4) ℝ 2 → H3, (∀ i, IsIdealTet (fun j => Complex.arg (z (i, j))) (φ i)) ∧
        ∀ e ∈ A, ∀ i x, Glue.pt _ i x ∈ e.source →
          ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt _ i y) = g (φ i y)) ∧
      (IsCompleteAtlas A ↔ ∃ S : Set ((ℕ → Seg n) × ℕ), S.Finite ∧
        (∀ c ∈ S, IsClosedCurve G c.1 c.2 ∧ holonomy (fun x => Complex.log (z x)) c.1 c.2 = 0) ∧ Spans G S) := by
  obtain ⟨hp, hzp⟩ := isAngled_arg hz hE
  have hE' : EdgeEquations G (shape fun x => Complex.arg (z x)) := hzp.symm ▸ hE
  obtain ⟨A, hA, hφ, hiff⟩ := exists_atlas_complete_iff h hc hr hp hE'
  refine ⟨A, hA, hφ, hiff.trans ?_⟩
  rw [completenessEquations_iff_exists_spans h hp hE', hzp]

end QOU.HyperbolicVolume.Angled
