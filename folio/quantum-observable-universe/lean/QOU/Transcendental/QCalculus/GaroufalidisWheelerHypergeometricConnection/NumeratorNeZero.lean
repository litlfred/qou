import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.ThetaDiv
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.ThetaShiftIff

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 57 of 61: `numerator_ne_zero`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 numerator_ne_zero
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

/-- what an invertible `V` gives for each `a_l` -/
theorem numerator_ne_zero (hτ : ‖e τ‖ < 1) (hV : IsUnit (V z p τ).det) (l : Fin (n + 1)) :
    jacobiTheta (a p l) (e τ) ≠ 0 ∧ jacobiTheta (a p l * e z) (e τ) ≠ 0 ∧
      (∀ i, i ≠ l → pochInf (e τ) (a p i / a p l) ≠ 0) ∧ (∀ i, pochInf (e τ) (a p i) ≠ 0) ∧
      (∀ i, pochInf (e τ) (b τ p i / a p l) ≠ 0) ∧ ∀ i, pochInf (e τ) (b τ p i) ≠ 0 := by
  have a_ne : ∀ (p : Param n) (i : Fin (n + 1)), a p i ≠ 0 := fun _ _ => e_ne_zero _
  have qPochInf_eq : ∀ x q : ℂ, qPochInf x q = pochInf q x := fun _ _ => rfl
  obtain ⟨i, hi⟩ : ∃ i, V z p τ i l ≠ 0 := by
    by_contra hc
    push_neg at hc
    refine hV.ne_zero ?_
    generalize V z p τ = W at hc ⊢
    rw [W.det_apply]
    exact sum_eq_zero fun σ _ =>
      by rw [prod_eq_zero (f := fun i => W (σ i) i) (mem_univ l) (hc (σ l)), smul_zero]
  change gSol l (z + (i : ℕ) * τ) p τ ≠ 0 at hi
  unfold gSol at hi
  simp only at hi
  have h1 := left_ne_zero_of_mul hi
  have h2 := div_ne_zero_iff.1 h1 |>.1
  have hA := left_ne_zero_of_mul h2
  have hT := right_ne_zero_of_mul h2
  unfold Aconst at hA
  simp only [qPochInf_eq] at hA
  have h3 := div_ne_zero_iff.1 (left_ne_zero_of_mul hA) |>.2
  have h4 := prod_ne_zero_iff.1 (right_ne_zero_of_mul h3)
  have h5 := prod_ne_zero_iff.1 (right_ne_zero_of_mul hA)
  have ha := a_ne p l
  refine ⟨?_, ?_, fun k hk => ?_, fun k => ?_, fun k => ?_, fun k => ?_⟩
  · have := left_ne_zero_of_mul h3
    rw [theta_div hτ ha] at this; exact right_ne_zero_of_mul this
  · have hy : a p l * e (z + (i : ℕ) * τ) = a p l * e z * e τ ^ (i : ℕ) := by
      rw [e_add, ← mul_assoc]; congr 1
      unfold QOU.QCalculus.GaroufalidisWheelerSlash.e
      rw [← Complex.exp_nat_mul]; congr 1; ring
    rw [mul_assoc, theta_div hτ (mul_ne_zero ha (e_ne_zero _)), hy] at hT
    exact fun h => right_ne_zero_of_mul hT ((theta_shift_iff (e_ne_zero τ) hτ (mul_ne_zero ha (e_ne_zero z)) i).2 h)
  · obtain ⟨k', rfl⟩ := Fin.exists_succAbove_eq hk
    exact h4 k' (mem_univ _)
  · exact left_ne_zero_of_mul (div_ne_zero_iff.1 (h5 k (mem_univ _))).1
  · exact right_ne_zero_of_mul (div_ne_zero_iff.1 (h5 k (mem_univ _))).1
  · exact (div_ne_zero_iff.1 (h5 k (mem_univ _))).2

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
