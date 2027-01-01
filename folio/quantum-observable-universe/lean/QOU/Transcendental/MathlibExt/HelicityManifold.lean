import QOU.Transcendental.MathlibExt.HelicityManifold.IntegrableFormField

/-!
# The helicity of a field on a three-manifold, and its invariance

Let `M` be a three-manifold, possibly with boundary, with a volume form `μ`. A field `ξ` with
`i_ξ μ = dα` has the helicity `∫ i_ξ μ ∧ α`.

* `existsUnique_helicity`: the helicity does not depend on the potential `α`, if `M` is compact
  without boundary, or if every closed one-form on `M` is exact and `ξ` has compact support and is
  tangent to the boundary. The second condition on `M` holds if `M` is simply connected
  (`hasHelicity_of_simplyConnected`).
* `khesin_theorem_2_2`: a diffeomorphism of class `C²` that preserves the volume form preserves the
  helicity.

Two potentials differ by a closed one-form `β`, and `∫ β(ξ) = 0` is to be shown. If `β = df`, a
partition of unity writes `f` as a sum of functions with support in charts. There the integral is
that of a gradient against a curl, which is zero because the curl is tangent to the boundary. If `M`
is compact without boundary and `β` is only closed, integration by parts in the charts leaves the
terms `dρ ∧ β ∧ α` with the functions `ρ` of the partition, and these have the sum zero.

The condition on `M` is needed. In a solid torus with a field along the core, adding a multiple of
the closed form `dθ` to `α` changes the integral by the flux of the field times the period.

Source: B. Khesin, *Geometry of higher helicities*, Definition 2.1 and Theorem 2.2, after V. Arnold.

Archimedean step: T3 `existsUnique_helicity`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H H' : Type*} [TopologicalSpace H] [TopologicalSpace H']
  {I : ModelWithCorners ℝ E3 H} {J : ModelWithCorners ℝ E3 H'}
  {M N : Type*} [TopologicalSpace M] [ChartedSpace H M]
  [TopologicalSpace N] [ChartedSpace H' N]

variable [MeasurableSpace M] [BorelSpace M] [MeasurableSpace N] [BorelSpace N]

variable [IsManifold I ∞ M] [IsManifold J ∞ N]

variable [T2Space M] [SigmaCompactSpace M] {μ : ThreeForm I M} {ν : Measure M} {ξ : Field I M}

/-- **The helicity does not depend on the potential** (Khesin, Definition 2.1): a field that has a
potential has exactly one helicity.

Cited result: helicity03mmj#definition:2.1 -/
theorem existsUnique_helicity (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) (hξ : HasHelicity ξ)
    (hp : ∃ α, IsPotential μ ξ α) : ∃! h, IsHelicity μ ν ξ h := by
  obtain ⟨hI, K, hK, h0⟩ : (∀ x : M, extChartAt I x x ∈ interior (range I) ∨
      range I = {u | 0 ≤ u 0}) ∧ ∃ K : Set M, IsCompact K ∧ ∀ x ∉ K, ξ x = 0 := by
    rcases hξ with ⟨hc, hI⟩ | ⟨-, hI, h⟩
    · exact ⟨fun x => Or.inl (hI x), univ, isCompact_univ, fun x hx => absurd trivial hx⟩
    · exact ⟨fun x => hI.imp (fun h => h x) fun h => h.1, h⟩
  have hi : ∀ {α} (_ : IsPotential μ ξ α), Integrable (fun x => α x (ξ x)) ν := fun hα =>
    integrable_form_field hμ hν hα hα.1 hI hK h0
  have key : ∀ {α α'} (_ : IsPotential μ ξ α) (_ : IsPotential μ ξ α'),
      ∫ x, α x (ξ x) ∂ν = ∫ x, α' x (ξ x) ∂ν := fun {α α'} hα hα' => by
    have hβ := isClosedForm_sub hα hα'
    have h1 : ∫ x, (α x - α' x) (ξ x) ∂ν = 0 := by
      rcases hξ with ⟨hc, hI⟩ | ⟨he, hI, -⟩
      · exact (integral_closed_eq_zero hμ hν hα hI hβ).2
      · exact (integral_exact_eq_zero hμ hν hα hI hK h0 hβ.1 (he _ hβ)).2
    have h2 : ∫ x, (α x (ξ x) - α' x (ξ x)) ∂ν = 0 := h1
    rw [integral_sub (hi hα) (hi hα')] at h2
    exact sub_eq_zero.1 h2
  obtain ⟨α, hα⟩ := hp
  refine ⟨_, ⟨α, hα, hi hα, rfl⟩, ?_⟩
  rintro h ⟨α', hα', -, rfl⟩
  exact key hα' hα

end

end MathlibExt.HelicityManifold
