import QOU.Transcendental.MathlibExt.HelicityManifold.FluxWedgeEq

/-!
# The helicity of a field on a three-manifold, and its invariance: `hasHelicity_of_simplyConnected`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `hasHelicity_of_simplyConnected`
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

/-- `h` is **the helicity of `ξ`**: the integral of `i_ξ μ ∧ α`, for a potential `α` of `ξ`, that is
a one-form of class `C¹` with `i_ξ μ = dα`. By `fluxWedge_eq` the integrand is `α(ξ)`, with respect
to the measure `ν` of the volume form `μ`. -/
def IsHelicity (μ : ThreeForm I M) (ν : Measure M) (ξ : Field I M) (h : ℝ) : Prop :=
  ∃ α : OneForm I M, IsPotential μ ξ α ∧ Integrable (fun x => α x (ξ x)) ν ∧ ∫ x, α x (ξ x) ∂ν = h

/-- The conditions under which the helicity does not depend on the potential. Either `M` is compact
without boundary; or every closed one-form on `M` is exact, and the field has compact support and is
tangent to the boundary, if there is one. -/
def HasHelicity (ξ : Field I M) : Prop :=
  (CompactSpace M ∧ NoBoundary I M) ∨
    ((∀ β : OneForm I M, IsClosedForm β → IsExactForm β) ∧ (NoBoundary I M ∨ TangentToBoundary ξ) ∧
      ∃ K : Set M, IsCompact K ∧ ∀ x ∉ K, ξ x = 0)

omit [MeasurableSpace M] [BorelSpace M] in
/-- On a simply connected manifold a field with compact support that is tangent to the boundary has
a helicity that does not depend on the potential. -/
theorem hasHelicity_of_simplyConnected [IsManifold I ∞ M] [SimplyConnectedSpace M] {ξ : Field I M}
    (hI : NoBoundary I M ∨ TangentToBoundary ξ) {K : Set M} (hK : IsCompact K)
    (h0 : ∀ x ∉ K, ξ x = 0) : HasHelicity ξ :=
  Or.inr ⟨fun _ h => isExactForm_of_simplyConnected h, hI, K, hK, h0⟩

end

end MathlibExt.HelicityManifold
