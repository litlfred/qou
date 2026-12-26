import BraidKnotOctonion.QPlancherelProcess
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow

/-!
# The mean of `b(λ)` under the q-Plancherel measure

The q-Plancherel measure has total mass one for every `q > 0`. Its derivative in `q` is therefore
zero, and that is an identity for the mean of `b(λ) = ∑ (i - 1) λᵢ`:

`∑_λ M_{n,q}(λ) b(λ) = ∑_λ M_{n,q}(λ) ∑_{□ ∈ λ} e(h(□))`, `e(h) = ∑_{i < h} i qⁱ / ∑_{i < h} qⁱ`.

Archimedean step: T3 sum_qPlancherel_mul_nPart

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2.
-/

set_option autoImplicit false

open Finset QOU.SchurWeyl QOU.Mathlib
open QOU.QBeta.WenzlWeight (nPart)

namespace QOU.QPlancherelProcess

/-- **The mean of `b(λ)`**, by differentiating the total mass in `q`. -/
-- Ref: [feray-meliot2012] Definition 1.1
theorem sum_qPlancherel_mul_nPart {q : ℝ} (hq : 0 < q) (n : ℕ) :
    ∑ μ : Level n, qPlancherel q μ.1 * (nPart μ.1 : ℝ) =
      ∑ μ : Level n, qPlancherel q μ.1 *
        ∑ c ∈ μ.1.cells,
          (∑ i ∈ range (hookLength μ.1 c), i * q ^ i) / qnum q (hookLength μ.1 c) := by
  have hu : ∀ x : ℝ, 0 < x → ∀ m, 0 < m → IsUnit (qnum x m) := fun x hx m hm =>
    (qnum_pos hx hm).ne'.isUnit
  have hform : ∀ x : ℝ, 0 < x → ∀ μ : YoungDiagram, qPlancherel x μ =
      x ^ nPart μ * (hookProd x μ)⁻¹ * (numStandardYoungTableaux μ : ℝ) := fun x hx μ => by
    rw [qPlancherel_eq (hu x hx), Ring.inverse_eq_inv']
  have hdq : ∀ m, HasDerivAt (fun x : ℝ => qnum x m) ((∑ i ∈ range m, i * q ^ i) / q) q :=
    fun m => by
    have h := HasDerivAt.fun_sum (u := range m) fun i _ => hasDerivAt_pow i q
    refine h.congr_deriv ?_
    rw [sum_div]
    refine sum_congr rfl fun i _ => ?_
    rcases i with _ | i
    · simp
    · field_simp
      simp [pow_succ]
  have hdh : ∀ μ : YoungDiagram, HasDerivAt (fun x : ℝ => hookProd x μ) (hookProd q μ *
      ((∑ c ∈ μ.cells, (∑ i ∈ range (hookLength μ c), i * q ^ i) / qnum q (hookLength μ c)) / q))
      q := fun μ => by
    have h := HasDerivAt.fun_finset_prod (u := μ.cells) fun c _ => hdq (hookLength μ c)
    refine h.congr_deriv ?_
    rw [sum_div, mul_sum]
    refine sum_congr rfl fun c hc => ?_
    have h0 := (qnum_pos hq (hookLength_pos hc)).ne'
    rw [hookProd, ← mul_prod_erase _ _ hc, smul_eq_mul]
    field_simp
  have hd : HasDerivAt (fun x : ℝ => ∑ μ : Level n, x ^ nPart μ.1 * (hookProd x μ.1)⁻¹ *
      (numStandardYoungTableaux μ.1 : ℝ)) (∑ μ : Level n, qPlancherel q μ.1 *
        ((nPart μ.1 : ℝ) - ∑ c ∈ μ.1.cells,
          (∑ i ∈ range (hookLength μ.1 c), i * q ^ i) / qnum q (hookLength μ.1 c)) / q) q := by
    refine HasDerivAt.fun_sum fun μ _ => ?_
    have h0 := (hookProd_pos hq μ.1).ne'
    refine (((hasDerivAt_pow (nPart μ.1) q).mul ((hdh μ.1).inv h0)).mul_const _).congr_deriv ?_
    have hp : (nPart μ.1 : ℝ) * q ^ (nPart μ.1 - 1) = nPart μ.1 * q ^ nPart μ.1 / q := by
      rcases Nat.eq_zero_or_pos (nPart μ.1) with h | h
      · simp [h]
      · obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero h.ne'
        rw [hk, Nat.succ_sub_one, pow_succ]; field_simp
    rw [hform q hq, hp]
    simp only [Pi.inv_apply]
    field_simp
    ring
  have hone : (fun x : ℝ => ∑ μ : Level n, x ^ nPart μ.1 * (hookProd x μ.1)⁻¹ *
      (numStandardYoungTableaux μ.1 : ℝ)) =ᶠ[nhds q] fun _ => 1 := by
    filter_upwards [lt_mem_nhds hq] with x hx
    rw [← (feray_meliot_proposition_2_1 (hu x hx) n).2.2]
    exact sum_congr rfl fun μ _ => (hform x hx μ.1).symm
  have h0 := hd.unique ((hasDerivAt_const q (1 : ℝ)).congr_of_eventuallyEq hone)
  rw [← sum_div, div_eq_zero_iff, or_iff_left hq.ne'] at h0
  simp only [mul_sub, sum_sub_distrib] at h0
  exact sub_eq_zero.mp h0

end QOU.QPlancherelProcess
