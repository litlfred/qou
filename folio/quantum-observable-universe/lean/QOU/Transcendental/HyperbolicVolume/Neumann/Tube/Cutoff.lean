import QOU.Transcendental.HyperbolicVolume.Neumann.Link.InvariantBump
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.SeparatedBall
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension
import Mathlib.Analysis.SpecialFunctions.SmoothTransition

/-!
# An invariant cut-off function

Archimedean step: T3 exists_invariant_cutoff
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set Filter Topology MeasureTheory Metric
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

/-- **An invariant cut-off function** that is `1` near a compact set `A` and vanishes near the points outside an invariant open set `O ⊇ A`. -/
theorem exists_invariant_cutoff {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) {A O : Set (Fin 3 → ℝ)} (hA : IsCompact A) (hAO : A ⊆ O) (hO : IsOpen O)
    (hOu : O ⊆ upperHalfSpace) (hΓ : ∀ γ : Γ, ∀ p ∈ O, γ • p ∈ O) :
    ∃ η : (Fin 3 → ℝ) → ℝ, ContDiffOn ℝ 2 η upperHalfSpace ∧ (∀ γ : Γ, ∀ p, η (γ • p) = η p) ∧ (∀ p ∈ A, ∀ᶠ q in 𝓝 p, η q = 1) ∧
      (∀ p ∈ upperHalfSpace, p ∉ O → ∀ᶠ q in 𝓝 p, η q = 0) ∧ ∃ K, IsCompact K ∧ A ⊆ K ∧ K ⊆ O ∧ ∀ p, η p ≠ 0 → ∃ γ : Γ, γ • p ∈ K := by
  have hloc : ∀ z : A, ∃ F : (Fin 3 → ℝ) → ℝ, ∃ K : Set (Fin 3 → ℝ), IsCompact K ∧ K ⊆ O ∧ ContDiffOn ℝ 2 F upperHalfSpace ∧ (∀ γ : Γ, ∀ p, F (γ • p) = F p) ∧
      (∀ p, 0 ≤ F p) ∧ 0 < F z ∧ ∀ p, F p ≠ 0 → ∃ γ : Γ, γ • p ∈ K := fun ⟨z, hz⟩ => by
    obtain ⟨ρ, hρ, hρO⟩ := Metric.isOpen_iff.1 hO z (hAO hz)
    obtain ⟨r, ⟨hr1, hr2⟩, hr, hrρ⟩ := ((eventually_ball_separated h hfree (hOu (hAO hz))).and (Ioo_mem_nhdsGT hρ)).exists
    let φ : ContDiffBump z := ⟨r / 4, r / 2, by positivity, by linarith⟩
    have hAb : closedBall z (r / 2) ⊆ ball z r := closedBall_subset_ball (by linarith)
    obtain ⟨F, F1, F2, F3, F4, F5⟩ := exists_invariant_extension (m := 2) h (isCompact_closedBall z (r / 2)) hAb isOpen_ball hr1
      (fun γ p hp hp' => hr2 γ p hp hp') (f := φ) φ.contDiff (fun p hp => ball_subset_closedBall (by rwa [← φ.support_eq])) fun p => φ.nonneg
    refine ⟨F, closedBall z (r / 2), isCompact_closedBall _ _, (hAb.trans (ball_subset_ball hrρ.le)).trans hρO, F1, F2, F3, ?_, F5⟩
    have h1 := F4 1 z (by rw [one_smul]; exact mem_ball_self hr)
    rw [one_smul] at h1
    show 0 < F z
    rw [h1]
    exact φ.pos_of_mem_ball (mem_ball_self (by show 0 < r / 2; positivity))
  choose F K hK hKO hF hFi hF0 hFz hFK using hloc
  obtain ⟨t, ht⟩ := hA.elim_finite_subcover (fun z : A => {p ∈ upperHalfSpace | 0 < F z p})
    (fun z => (hF z).continuousOn.isOpen_inter_preimage isOpen_upperHalfSpace isOpen_Ioi) fun z hz => mem_iUnion.2 ⟨⟨z, hz⟩, hOu (hAO hz), hFz ⟨z, hz⟩⟩
  let G : (Fin 3 → ℝ) → ℝ := fun p => ∑ z ∈ t, F z p
  have hG : ContDiffOn ℝ 2 G upperHalfSpace := ContDiffOn.sum fun z _ => hF z
  have hGpos : ∀ p ∈ A, 0 < G p := fun p hp => by
    obtain ⟨z, hz⟩ := mem_iUnion.1 (ht hp)
    obtain ⟨hz1, -, hz2⟩ := mem_iUnion.1 hz
    exact Finset.sum_pos' (fun z _ => hF0 z p) ⟨z, hz1, hz2⟩
  obtain ⟨ε, hε, hGε⟩ : ∃ ε > 0, ∀ p ∈ A, ε < G p := by
    rcases A.eq_empty_or_nonempty with rfl | hne
    · exact ⟨1, one_pos, fun p hp => hp.elim⟩
    · obtain ⟨p₀, hp₀, hmin⟩ := hA.exists_isMinOn hne (hG.continuousOn.mono (hAO.trans hOu))
      exact ⟨G p₀ / 2, half_pos (hGpos p₀ hp₀), fun p hp => (half_lt_self (hGpos p₀ hp₀)).trans_le (hmin hp)⟩
  have hsupp : ∀ p, Real.smoothTransition (G p / ε) ≠ 0 → ∃ γ : Γ, γ • p ∈ A ∪ ⋃ z ∈ t, K z := fun p hp => by
    have h1 : G p ≠ 0 := fun h => hp (by rw [h, zero_div]; exact Real.smoothTransition.zero)
    obtain ⟨z, hz, h2⟩ := Finset.exists_ne_zero_of_sum_ne_zero h1
    obtain ⟨γ, hγ⟩ := hFK z p h2
    exact ⟨γ, Or.inr (mem_iUnion₂.2 ⟨z, hz, hγ⟩)⟩
  have hKc : IsCompact (A ∪ ⋃ z ∈ t, K z) := hA.union (t.isCompact_biUnion fun z _ => hK z)
  have hKs : A ∪ ⋃ z ∈ t, K z ⊆ O := union_subset hAO (iUnion₂_subset fun z _ => hKO z)
  refine ⟨fun p => Real.smoothTransition (G p / ε), Real.smoothTransition.contDiff.comp_contDiffOn (hG.div_const ε), fun γ p => ?_, fun p hp => ?_,
    fun p hp hpO => ?_, _, hKc, subset_union_left, hKs, hsupp⟩
  · simp only [G, hFi]
  · filter_upwards [((hG.contDiffAt (isOpen_upperHalfSpace.mem_nhds (hOu (hAO hp)))).continuousAt).eventually (lt_mem_nhds (hGε p hp))] with q hq
    exact Real.smoothTransition.one_of_one_le ((one_le_div hε).2 (le_of_lt hq))
  · filter_upwards [eventually_smul_notMem h hKc (hKs.trans hOu) hp fun γ hγ => hpO (by simpa using hΓ γ⁻¹ _ (hKs hγ))] with q hq
    by_contra h2
    obtain ⟨γ, hγ⟩ := hsupp q h2
    exact hq γ hγ

end QOU.HyperbolicVolume.Neumann
