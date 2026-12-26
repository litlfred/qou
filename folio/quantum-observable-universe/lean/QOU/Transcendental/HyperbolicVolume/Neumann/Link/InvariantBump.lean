import QOU.Transcendental.HyperbolicVolume.Neumann.Discrete
import QOU.Transcendental.HyperbolicVolume.Neumann.SmulCoordPt
import QOU.Transcendental.HyperbolicVolume.Neumann.StokesQuotient

/-!
# The invariant extension of a function with small support

Archimedean step: T3 exists_invariant_extension
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

theorem isOpen_upperHalfSpace : IsOpen upperHalfSpace := isOpen_lt continuous_const (continuous_apply 2)

theorem smul_mem_upperHalfSpace {Γ : Subgroup SL2C} (γ : Γ) {p : Fin 3 → ℝ} : γ • p ∈ upperHalfSpace ↔ p ∈ upperHalfSpace :=
  mobiusSMul_mem_iff (γ : SL2C) p

theorem contDiffAt_smul {Γ : Subgroup SL2C} (γ : Γ) {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) :
    ContDiffAt ℝ 2 (fun q : Fin 3 → ℝ => γ • q) p :=
  (((smoothAction Γ).contDiffOn γ).contDiffAt (isOpen_upperHalfSpace.mem_nhds hp)).of_le (by
    show ((2 : ℕ∞) : WithTop ℕ∞) ≤ _
    exact WithTop.coe_le_coe.2 le_top)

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

/-- **The invariant extension of `f`**, a function with support in a compact subset `A` of an open set `N` that is disjoint from its
translates. -/
theorem exists_invariant_extension {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    {A N : Set (Fin 3 → ℝ)} (hA : IsCompact A) (hAN : A ⊆ N) (hN : IsOpen N) (hNU : N ⊆ upperHalfSpace)
    (hdis : ∀ γ : Γ, ∀ p ∈ N, γ • p ∈ N → γ = 1) {f : (Fin 3 → ℝ) → ℝ} (hf : ContDiff ℝ 1 f) (hfA : ∀ p, f p ≠ 0 → p ∈ A) (hf0 : ∀ p, 0 ≤ f p) :
    ∃ F : (Fin 3 → ℝ) → ℝ, ContDiffOn ℝ 1 F upperHalfSpace ∧ (∀ γ : Γ, ∀ p, F (γ • p) = F p) ∧ (∀ p, 0 ≤ F p) ∧
      (∀ γ : Γ, ∀ p, γ • p ∈ N → F p = f (γ • p)) ∧ ∀ p, F p ≠ 0 → ∃ γ : Γ, γ • p ∈ A := by
  have huniq : ∀ (γ δ : Γ) (p : Fin 3 → ℝ), γ • p ∈ N → δ • p ∈ N → γ = δ := fun γ δ p h1 h2 => by
    have h3 := hdis (δ * γ⁻¹) (γ • p) h1 (by rwa [mul_smul, inv_smul_smul])
    exact (mul_inv_eq_one.1 h3).symm
  have hex : ∀ p : Fin 3 → ℝ, ∃ y : ℝ, (∀ γ : Γ, γ • p ∈ N → y = f (γ • p)) ∧ ((∀ γ : Γ, γ • p ∉ N) → y = 0) := fun p => by
    by_cases hp : ∃ γ : Γ, γ • p ∈ N
    · obtain ⟨γ, hγ⟩ := hp
      exact ⟨f (γ • p), fun δ hδ => by rw [huniq γ δ p hγ hδ], fun h1 => (h1 γ hγ).elim⟩
    · push_neg at hp
      exact ⟨0, fun δ hδ => (hp δ hδ).elim, fun _ => rfl⟩
  choose F hF hF0 using hex
  have hFA : ∀ p, F p ≠ 0 → ∃ γ : Γ, γ • p ∈ A := fun p hp => by
    by_contra hc
    push_neg at hc
    by_cases h1 : ∃ γ : Γ, γ • p ∈ N
    · obtain ⟨γ, hγ⟩ := h1
      exact hp ((hF p γ hγ).trans (by_contra fun h2 => hc γ (hfA _ h2)))
    · push_neg at h1; exact hp (hF0 p h1)
  refine ⟨F, fun p hp => ?_, fun γ p => ?_, fun p => ?_, fun γ p hp => hF p γ hp, hFA⟩
  · by_cases h1 : ∃ γ : Γ, γ • p ∈ N
    · obtain ⟨γ, hγ⟩ := h1
      refine ((hf.contDiffAt.comp p ((contDiffAt_smul γ hp).of_le (by norm_num))).congr_of_eventuallyEq ?_).contDiffWithinAt
      filter_upwards [(contDiffAt_smul γ hp).continuousAt.preimage_mem_nhds (hN.mem_nhds hγ)] with q hq using hF q γ hq
    · push_neg at h1
      refine ((contDiffAt_const (c := (0 : ℝ))).congr_of_eventuallyEq ?_).contDiffWithinAt
      filter_upwards [eventually_smul_notMem h hA (hAN.trans hNU) hp fun γ hγ => h1 γ (hAN hγ)] with q hq
      by_contra h2
      obtain ⟨γ, hγ⟩ := hFA q h2
      exact hq γ hγ
  · by_cases h1 : ∃ δ : Γ, δ • p ∈ N
    · obtain ⟨δ, hδ⟩ := h1
      have h2 : (δ * γ⁻¹) • γ • p = δ • p := by rw [mul_smul, inv_smul_smul]
      rw [hF p δ hδ, hF (γ • p) (δ * γ⁻¹) (by rwa [h2]), h2]
    · push_neg at h1
      rw [hF0 p h1, hF0 (γ • p) fun δ => by rw [← mul_smul]; exact h1 _]
  · by_cases h1 : ∃ γ : Γ, γ • p ∈ N
    · obtain ⟨γ, hγ⟩ := h1
      rw [hF p γ hγ]; exact hf0 _
    · push_neg at h1; rw [hF0 p h1]

end QOU.HyperbolicVolume.Neumann
