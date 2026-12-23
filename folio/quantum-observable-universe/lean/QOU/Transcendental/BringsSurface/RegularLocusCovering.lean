import QOU.Transcendental.BringsSurface.IsolatedFixedPoints
import QOU.Transcendental.MathlibExt.FreeQuotientCovering
import Mathlib.Tactic.Group

/-!
# The regular locus of a finite holomorphic action is a covering of its quotient

Let a finite group `G` act faithfully on a connected Hausdorff Riemann surface `M` by
holomorphic maps. Its *singular set* `S` is the set of points fixed by some `g ≠ 1`. Then
(`regularLocus_covering`):

* `S` is closed, and finite when `M` is compact: it is the union over the finitely many `g ≠ 1`
  of their fixed-point sets, each closed and, by `IsolatedFixedPoints.fixedPoints_isolated_finite`
  (faithfulness makes `g ≠ 1` act by a map other than the identity), finite on a compact `M`;
* the complement `M \ S`, the *regular locus*, is invariant: `h • x ∈ S` puts `x` in `S`,
  fixed by the conjugate `h⁻¹ g h ≠ 1`;
* `G` acts freely on the regular locus by definition, so its orbit map onto `(M \ S)/G` is a
  covering map (`MathlibExt.FreeQuotientCovering.isCoveringMap_quotient_of_free`).
-/

set_option autoImplicit false

noncomputable section

namespace QOU.BringsSurface.RegularLocusCovering

open Set Function
open scoped Manifold

universe u v

variable (G : Type v) (M : Type u) [Group G] [MulAction G M]

/-- The singular set: the points fixed by some non-identity element. -/
def singularSet : Set M := {x | ∃ g : G, g ≠ 1 ∧ g • x = x}

/-- The regular locus is invariant. -/
theorem smul_mem_singularSet_iff (h : G) (x : M) :
    h • x ∈ singularSet G M ↔ x ∈ singularSet G M := by
  constructor
  · rintro ⟨g, hg, hgx⟩
    refine ⟨h⁻¹ * g * h, fun h1 => hg ?_, ?_⟩
    · have e : g = h * (h⁻¹ * g * h) * h⁻¹ := by group
      rw [e, h1]; group
    · rw [mul_smul, mul_smul, hgx, inv_smul_smul]
  · rintro ⟨g, hg, hgx⟩
    refine ⟨h * g * h⁻¹, fun h1 => hg ?_, ?_⟩
    · have e : g = h⁻¹ * (h * g * h⁻¹) * h := by group
      rw [e, h1]; group
    · rw [mul_smul, mul_smul, inv_smul_smul, hgx]

/-- The action of `G` on the regular locus `M \ S`. -/
def regularAction : MulAction G ↥(singularSet G M)ᶜ where
  smul g x := ⟨g • x.1, fun h => x.2 ((smul_mem_singularSet_iff G M g x.1).1 h)⟩
  one_smul x := Subtype.ext (one_smul G x.1)
  mul_smul g h x := Subtype.ext (mul_smul g h x.1)

variable [TopologicalSpace M] [ChartedSpace ℂ M] [IsManifold 𝓘(ℂ) 1 M]

/-- **The regular locus of a finite faithful holomorphic action.** The singular set is closed,
finite on a compact surface, and the orbit map of the regular locus onto its quotient is a
covering map. -/
theorem regularLocus_covering [Finite G] [T2Space M] [ConnectedSpace M] [FaithfulSMul G M]
    (hhol : ∀ g : G, MDifferentiable 𝓘(ℂ) 𝓘(ℂ) (fun x : M => g • x)) :
    IsClosed (singularSet G M) ∧ (CompactSpace M → (singularSet G M).Finite) ∧
      letI := regularAction G M
      IsCoveringMap (Quotient.mk (MulAction.orbitRel G ↥(singularSet G M)ᶜ)) := by
  have hS : singularSet G M = ⋃ g ∈ ({1}ᶜ : Set G), fixedPoints (fun x : M => g • x) := by
    ext x; simp [singularSet, fixedPoints, IsFixedPt]
  have hne : ∀ g : G, g ≠ 1 → (fun x : M => g • x) ≠ id := fun g hg h =>
    hg (eq_of_smul_eq_smul fun x => by rw [one_smul]; exact congrFun h x)
  refine ⟨?_, fun _ => ?_, ?_⟩
  · rw [hS]
    exact (Set.toFinite _).isClosed_biUnion fun g _ =>
      isClosed_eq (hhol g).continuous continuous_id
  · rw [hS]
    exact (Set.toFinite _).biUnion fun g hg =>
      ((IsolatedFixedPoints.fixedPoints_isolated_finite (hhol g) (hne g hg)).2 inferInstance)
  · letI := regularAction G M
    haveI : ContinuousConstSMul G ↥(singularSet G M)ᶜ :=
      ⟨fun g => ((hhol g).continuous.comp continuous_subtype_val).subtype_mk _⟩
    exact MathlibExt.FreeQuotientCovering.isCoveringMap_quotient_of_free fun g x hgx => by
      by_contra hg
      exact x.2 ⟨g, hg, congrArg Subtype.val hgx⟩

end QOU.BringsSurface.RegularLocusCovering
