import MathlibExt.IndecomposableRank
import QOU.MathlibExt.BorelRankFields
import QOU.Transcendental.HyperbolicVolume.FourVertex.BlochDNegOfImNeg
import QOU.Transcendental.HyperbolicVolume.FourVertex.BlochDPosPrime
import QOU.Transcendental.MassTheory.BlochRigidity.Instance.BlochDInv
import QOU.Transcendental.MassTheory.TendstoBlochD

/-!
# The limit of the `q`-dilogarithm at a non-real number is not zero

Archimedean step: T2 depth_two_regulator_ne_zero
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory

open Filter Topology KTheory QOU.Archimedean.FiveTermProof FigureEightTraceEvaluation QOU.HyperbolicVolume

/-- **The depth-two regulator of a non-real number.** Let `K` be a number field, `σ` an embedding and `z ∈ K` with `σ z` not real.

1. For `n ≥ 2` the indecomposable part of `K_{2n-1}(K) ⊗ ℚ` has a dimension `d ≥ 1`, for all products.
2. If `|σ z| ≤ 1`, the imaginary part of the `q`-dilogarithm of `σ z`, corrected by a product of a logarithm and an argument, converges to
   `D(σ z)` as `q → 1`.
3. If `|σ z| ≥ 1`, the same expression at `(σ z)⁻¹` converges to `-D(σ z)`.
4. `D(σ z) ≠ 0`. -/
theorem depth_two_regulator_ne_zero (R K : Type) [CommRing R] [IsNumberOrder R] [CommRing K] [Algebra R K] [IsFractionRing R K] (σ : K →+* ℂ)
    (z : K) (hz : (σ z).im ≠ 0) :
    (∀ n, 2 ≤ n → ∃ d, 1 ≤ d ∧ HasIndecomposableRank (QuillenK K) (2 * n - 1) d) ∧
    (‖σ z‖ ≤ 1 → Tendsto (fun q : ℝ => (Li2qC q (σ z)).im + Real.log ‖σ z‖ * Complex.arg (1 - σ z)) (𝓝 1) (𝓝 (blochD (σ z)))) ∧
    (1 ≤ ‖σ z‖ → Tendsto (fun q : ℝ => (Li2qC q (σ z)⁻¹).im + Real.log ‖(σ z)⁻¹‖ * Complex.arg (1 - (σ z)⁻¹)) (𝓝 1) (𝓝 (-blochD (σ z)))) ∧
    blochD (σ z) ≠ 0 := by
  letI := ComplexHoms.field R K
  haveI := ComplexHoms.numberField R K
  have h1 : σ z ≠ 1 := fun h => hz (by rw [h, Complex.one_im])
  have hpair : 1 ≤ ComplexHoms.pairCount K := by
    have h2 : (starRingEnd ℂ).comp σ ≠ σ := fun h => hz (Complex.conj_eq_iff_im.1 (RingHom.congr_fun h z))
    have h3 : ({σ, (starRingEnd ℂ).comp σ} : Set (K →+* ℂ)) ⊆ (ComplexHoms.realHoms K)ᶜ := by
      rintro φ (rfl | rfl)
      · exact h2
      · refine fun h => h2 (Eq.trans h.symm ?_)
        ext x
        simp
    have h4 := Set.ncard_le_ncard h3 (Set.toFinite _)
    rw [Set.ncard_pair h2.symm] at h4
    exact (Nat.one_le_div_iff two_pos).2 h4
  refine ⟨fun n hn => ⟨_, ?_, BorelRanks.hasIndecomposableRank (quillenRankTheorem_fraction R K) hn⟩,
    fun h => tendsto_im_Li2qC_add_blochD h h1, fun h => ?_, ?_⟩
  · rw [BorelRank.borelRankPredicted]
    split_ifs
    exacts [hpair, hpair.trans (Nat.le_add_left _ _)]
  · rw [← blochD_inv]
    exact tendsto_im_Li2qC_add_blochD (by rw [norm_inv]; exact inv_le_one_of_one_le₀ h) (inv_ne_one.2 h1)
  · rcases lt_or_gt_of_ne hz with h | h
    exacts [(blochD_neg_of_im_neg h).ne, (blochD_pos' h).ne']

end QOU.Transcendental.MassTheory
