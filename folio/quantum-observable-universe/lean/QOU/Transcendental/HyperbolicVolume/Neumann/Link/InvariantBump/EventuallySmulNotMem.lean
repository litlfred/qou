import QOU.Transcendental.HyperbolicVolume.Neumann.Discrete
import QOU.Transcendental.HyperbolicVolume.Neumann.SmulCoordPt
import QOU.Transcendental.HyperbolicVolume.Neumann.StokesQuotient
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.InvariantBump.ContDiffAtSmul

/-!
# `eventually_smul_notMem`

The translates of a compact set are closed in `ℍ³`.

Archimedean step: T1 eventually_smul_notMem
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- The translates of a compact set are closed in `ℍ³`. -/
theorem eventually_smul_notMem {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    {A : Set (Fin 3 → ℝ)} (hA : IsCompact A) (hAU : A ⊆ upperHalfSpace) {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace)
    (hpA : ∀ γ : Γ, γ • p ∉ A) : ∀ᶠ q in 𝓝 p, ∀ γ : Γ, γ • q ∉ A := by
  obtain ⟨V, hV, hpV, hVU⟩ := exists_compact_between isCompact_singleton isOpen_upperHalfSpace (singleton_subset_iff.2 hp)
  have hfin := finite_smul_mem h (hV.union hA) (union_subset hVU hAU)
  have h1 : ∀ᶠ q in 𝓝 p, ∀ γ ∈ {γ : Γ | ∃ p ∈ V ∪ A, γ • p ∈ V ∪ A}, γ • q ∉ A := (eventually_all_finite hfin).2 fun γ _ =>
    (contDiffAt_smul γ hp).continuousAt.preimage_mem_nhds (hA.isClosed.isOpen_compl.mem_nhds (hpA γ))
  filter_upwards [h1, isOpen_interior.mem_nhds (hpV rfl)] with q h2 h3 γ h4
  exact h2 γ ⟨q, .inl (interior_subset h3), .inr h4⟩ h4

end QOU.HyperbolicVolume.Neumann
