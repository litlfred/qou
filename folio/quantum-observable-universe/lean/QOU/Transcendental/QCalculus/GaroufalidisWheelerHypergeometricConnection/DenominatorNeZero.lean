import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.ThetaDiv

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 58 of 61: `denominator_ne_zero`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 denominator_ne_zero
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection

open Finset Filter Topology
open MathlibExt.QEulerSeries QOU.QCalculus.QPartialFractions
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_one qPochInf)
open QOU.Core.QGammaTower (cPoch)
open QOU.Core.QPochhammerThetaTerm (tri tri_sub_one)
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_ne_zero)
open QOU.QCalculus.GaroufalidisWheelerConnection (differentiable_e pochInf_eq_zero theta_diff
  theta_product theta_shift)
open QOU.QCalculus.GaroufalidisWheelerHypergeometric

variable {n : ℕ} {z : ℂ} {p : Param n} {τ : ℂ}

/-- What an invertible `U` gives for each `b_j`, `j ≠ 0`. -/
theorem denominator_ne_zero (hU : IsUnit (U z p τ).det) (hτ : ‖e τ‖ < 1) {j : Fin (n + 1)} (hj : j ≠ 0) :
    jacobiTheta (b τ p j) (e τ) ≠ 0 ∧ (∀ i, pochInf (e τ) (e τ * b τ p i / b τ p j) ≠ 0) ∧
      ∀ i, pochInf (e τ) (e τ * a p i / b τ p j) ≠ 0 := by
  have b_ne : ∀ (p : Param n) (τ : ℂ) (i : Fin (n + 1)), b τ p i ≠ 0 := fun _ τ i =>
    Fin.cases (e_ne_zero τ) (fun _ => e_ne_zero _) i
  have qPochInf_eq : ∀ x q : ℂ, qPochInf x q = pochInf q x := fun _ _ => rfl
  obtain ⟨i, hi⟩ : ∃ i, U z p τ i j ≠ 0 := by
    by_contra hc
    push_neg at hc
    refine hU.ne_zero ?_
    generalize U z p τ = W at hc ⊢
    rw [W.det_apply]
    exact sum_eq_zero fun σ _ =>
      by rw [prod_eq_zero (f := fun i => W (σ i) i) (mem_univ j) (hc (σ j)), smul_zero]
  change fSol j (z + (i : ℕ) * τ) p τ ≠ 0 at hi
  unfold fSol at hi
  simp only at hi
  have hB := left_ne_zero_of_mul (div_ne_zero_iff.1 (left_ne_zero_of_mul hi)).1
  unfold Bconst at hB
  simp only [hj, if_false, qPochInf_eq] at hB
  obtain ⟨h1, h2⟩ := div_ne_zero_iff.1 hB
  have h3 := prod_ne_zero_iff.1 (left_ne_zero_of_mul h1)
  refine ⟨?_, fun k => ?_, fun k => ?_⟩
  · rw [theta_div hτ (b_ne p τ j)] at h2; exact right_ne_zero_of_mul h2
  · exact right_ne_zero_of_mul (div_ne_zero_iff.1 (h3 k (mem_univ _))).1
  · exact left_ne_zero_of_mul (div_ne_zero_iff.1 (h3 k (mem_univ _))).2

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
