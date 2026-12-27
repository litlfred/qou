import QOU.Transcendental.Confinement.HeatBathDecay
import QOU.Transcendental.Confinement.HeatBathGibbs
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.Compactness.Compact

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# A Gibbs state exists

For any positive plaquette weight on a compact group there is a Gibbs state on the infinite lattice
(`exists_gibbs`). No smallness is assumed, so this holds at every coupling. The finite-volume means
of an observable `K` lie in `[-‖K‖, ‖K‖]`, so they converge along an ultrafilter that contains
all large sets of plaquettes. Each of these means is balanced at a link once its set contains the
plaquettes around that link, and the limit inherits this.

Archimedean step: T3 `exists_gibbs`
-/

namespace QOU.Transcendental.Confinement.HeatBath

open Finset Filter Topology LocalWeightRatio
open QOU.Transcendental.Confinement.CompactGaugeHaarModel

variable {E P G : Type*} [DecidableEq E] [DecidableEq P] [Group G] [TopologicalSpace G]
  [IsTopologicalGroup G] [CompactSpace G]

/-- **A Gibbs state exists, for every positive plaquette weight.** -/
theorem exists_gibbs (M : LinkAverage E G) {edges : P → Finset E} {star : E → Finset P}
    (hstar : ∀ k p, k ∈ edges p → p ∈ star k) {w : P → C(E → G, ℝ)} (hw0 : ∀ p U, 0 < w p U)
    (hw : ∀ p U U', (∀ j ∈ edges p, U j = U' j) → w p U = w p U') :
    ∃ ν : State E G, ν.IsGibbs M star w := by
  have pos : ∀ (A : Finset P) U, 0 < (∏ p ∈ A, w p) U := fun A U => by
    rw [ContinuousMap.coe_prod, Finset.prod_apply]; exact prod_pos fun p _ => hw0 p U
  -- the finite-volume states
  let ν : Finset P → State E G := fun Λ => (tilted M (∏ p ∈ Λ, w p) 1 (pos Λ) fun _ => one_pos).1
  have bal : ∀ l Λ, star l ⊆ Λ → (ν Λ).Balanced M (∏ p ∈ star l, w p) l := by
    intro l Λ hΛ K K' hK
    obtain ⟨ν', h1, h2⟩ := tilted M (∏ p ∈ star l, w p) (∏ p ∈ Λ \ star l, w p) (pos _) (pos _)
    have e : ∀ X, (ν Λ).φ X = ν'.φ X := fun X => by
      rw [h1, mul_comm (∏ p ∈ star l, w p), prod_sdiff hΛ]
      exact ((tilted M (∏ p ∈ Λ, w p) 1 (pos Λ) fun _ => one_pos).2.1 X).trans (by rw [mul_one])
    rw [e, e]
    refine h2 l (fun U U' hU => ?_) K K' hK
    rw [ContinuousMap.coe_prod, Finset.prod_apply, Finset.prod_apply]
    refine prod_congr rfl fun p hp => hw p U U' fun j hj => hU j fun e => ?_
    subst e
    exact (mem_sdiff.1 hp).2 (hstar j p hj)
  have bound : ∀ Λ K, (ν Λ).φ K ∈ Set.Icc (-‖K‖) ‖K‖ := by
    intro Λ K
    have h1 := (ν Λ).nonneg (algebraMap ℝ C(E → G, ℝ) ‖K‖ * 1 - K) fun U => by
      change 0 ≤ ‖K‖ * 1 - K U
      have := K.norm_coe_le_norm U
      rw [Real.norm_eq_abs] at this
      linarith [(abs_le.1 this).2]
    have h2 := (ν Λ).nonneg (algebraMap ℝ C(E → G, ℝ) ‖K‖ * 1 + K) fun U => by
      change 0 ≤ ‖K‖ * 1 + K U
      have := K.norm_coe_le_norm U
      rw [Real.norm_eq_abs] at this
      linarith [(abs_le.1 this).1]
    rw [map_sub, (ν Λ).smul, (ν Λ).one] at h1
    rw [map_add, (ν Λ).smul, (ν Λ).one] at h2
    exact ⟨by linarith, by linarith⟩
  let 𝒰 : Ultrafilter (Finset P) := Ultrafilter.of atTop
  have lim : ∀ K : C(E → G, ℝ), ∃ x, Tendsto (fun Λ => (ν Λ).φ K) 𝒰 (𝓝 x) := fun K => by
    obtain ⟨x, -, hx⟩ := isCompact_Icc.ultrafilter_le_nhds (𝒰.map fun Λ => (ν Λ).φ K)
      (le_principal_iff.2 (Ultrafilter.mem_map.2 (Filter.univ_mem' fun Λ => bound Λ K)))
    exact ⟨x, hx⟩
  choose φ hφ using lim
  refine ⟨⟨⟨⟨φ, ?_⟩, fun K K' => ?_⟩, fun K hK => ?_, fun k K => ?_, ?_⟩, fun l K K' hK => ?_⟩
  · refine tendsto_nhds_unique (hφ 0) ?_
    simp only [map_zero]; exact tendsto_const_nhds
  · refine tendsto_nhds_unique (hφ (K + K')) ?_
    simp only [map_add]; exact (hφ K).add (hφ K')
  · exact ge_of_tendsto (hφ K) (Eventually.of_forall fun Λ => (ν Λ).nonneg K hK)
  · refine tendsto_nhds_unique (hφ _) ?_
    simp only [State.smul]; exact (hφ K).const_mul k
  · refine tendsto_nhds_unique (hφ 1) ?_
    simp only [State.one]; exact tendsto_const_nhds
  · refine tendsto_nhds_unique (hφ K') ((hφ K).congr' ?_)
    exact (Ultrafilter.of_le atTop) ((eventually_ge_atTop (star l)).mono fun Λ hΛ =>
      (bal l Λ hΛ K K' hK).symm)

end QOU.Transcendental.Confinement.HeatBath
