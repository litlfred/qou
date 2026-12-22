import MathlibExt.PimsnerPopa.BestConstant
import QOU.Confinement.PimsnerPopaGap

/-!
# The Pimsner–Popa inequality for `TL₆ ⊂ TL₉`

`QOU.Confinement.PimsnerPopaGap` computes the Pimsner–Popa constant of `TL₆ ⊂ TL₉` with the Jones
trace, `λ = δ⁻⁶`, and bounds the three-body gap from the inequality `E(Z) ⪰ λ Z`. The inequality is
proved here, for every real `q > 0`, from the general theorem
`MathlibExt.PimsnerPopa.condExp_ge_smul`, and `δ⁻⁶` is the best constant.

* `PimsnerPopaGap.jonesWeight`: the weights `t_λ/s_μ = [λ₁−λ₂+1] / (δ³ [μ₁−μ₂+1])` of the
  conditional expectation. They average (`jonesWeight_unital`), so it fixes `TL₆`
  (`MathlibExt.PimsnerPopa.condExp_incl`).
* **`pimsnerPopaIneq_TL`**: `E(Z) ⪰ δ⁻⁶ Z` for `Z ⪰ 0` in `TL₉`.
* **`pimsnerPopaIneq_TL_iff`**: `E(Z) ⪰ λ Z` for all those `Z` exactly when `λ ≤ δ⁻⁶`. The block
  `(6,3)` attains the maximum in the Pimsner–Popa formula.

-- Ref: [pimsner-popa-1986] Theorem 6.1
-/

namespace QOU.Confinement.PimsnerPopaTL

open QOU.Confinement.PimsnerPopaGap MathlibExt.PimsnerPopa

/-- `s_k w_kl = t_l` for the Jones trace. -/
theorem mul_jonesWeight {q : ℝ} (hq : 0 < q) (k : Small) (l : Big) :
    delta q ^ 3 * qInt (smallIdx k) q * jonesWeight q k l = qInt (bigIdx l) q := by
  have hd : 0 < delta q := qInt_pos (by norm_num) hq
  have hs : 0 < qInt (smallIdx k) q := qInt_pos (by fin_cases k <;> decide) hq
  exact mul_div_cancel₀ _ (by positivity)

/-- **`E(Z) ⪰ δ⁻⁶ Z` for every `Z ⪰ 0` in `TL₉`**, `E` the Jones-trace-preserving conditional
expectation onto `TL₆`, `q > 0`.

-- Ref: [pimsner-popa-1986] Theorem 6.1 -/
theorem pimsnerPopaIneq_TL {q : ℝ} (hq : 0 < q) :
    PimsnerPopaIneq (condExpL (jonesWeight q)) (bigAlgebra ℝ embed smallDim) (delta q ^ 6)⁻¹ := by
  refine pimsnerPopaIneq_of_forms fun Z hZ hsym hpos => ?_
  have hd : 0 < delta q := qInt_pos (by norm_num) hq
  have hsm : ∀ k, 0 < qInt (smallIdx k) q := fun k =>
    qInt_pos (by fin_cases k <;> decide) hq
  refine condExp_ge_smul (t := fun l => qInt (bigIdx l) q)
    (s := fun k => delta q ^ 3 * qInt (smallIdx k) q) (fun l => qInt_pos (bigIdx_pos l) hq)
    (fun k => mul_pos (pow_pos hd 3) (hsm k)) (mul_jonesWeight hq) (by positivity) (fun l => ?_)
    hZ hsym hpos
  have h := ppColumn_le q hq l
  have e : ∑ k, ((min (embed k l) (smallDim k) : ℕ) : ℝ) * (delta q ^ 3 * qInt (smallIdx k) q)
      = delta q ^ 3 * ppColumn q l := by
    rw [ppColumn, Finset.mul_sum]
    exact Finset.sum_congr rfl fun k _ => by rw [bmin]; ring
  rw [e, inv_mul_le_iff₀ (by positivity)]
  calc delta q ^ 3 * ppColumn q l ≤ delta q ^ 3 * (delta q ^ 3 * qInt (bigIdx l) q) := by gcongr
    _ = _ := by ring

/-- **`λ(TL₉, TL₆) = δ⁻⁶`** for every real `q > 0`: `E(Z) ⪰ λ Z` holds for all `Z ⪰ 0` in `TL₉`
exactly when `λ ≤ δ⁻⁶`.

-- Ref: [pimsner-popa-1986] Theorem 6.1 -/
theorem pimsnerPopaIneq_TL_iff {q : ℝ} (hq : 0 < q) (lam : ℝ) :
    PimsnerPopaIneq (condExpL (jonesWeight q)) (bigAlgebra ℝ embed smallDim) lam
      ↔ lam ≤ (delta q ^ 6)⁻¹ := by
  have hd : 0 < delta q := qInt_pos (by norm_num) hq
  have hsm : ∀ k, 0 < qInt (smallIdx k) q := fun k =>
    qInt_pos (by fin_cases k <;> decide) hq
  refine ⟨fun h => ?_, fun h Z hZ hpos => ?_⟩
  · have h1 := le_of_condExp_ge (t := fun l => qInt (bigIdx l) q)
      (s := fun k => delta q ^ 3 * qInt (smallIdx k) q) (fun l => qInt_pos (bigIdx_pos l) hq)
      (fun k => mul_pos (pow_pos hd 3) (hsm k)) (mul_jonesWeight hq)
      (fun ξ y hξ => h.form_rankOne ξ y hξ) 3
    have e : ∑ k, ((min (embed k 3) (smallDim k) : ℕ) : ℝ) * (delta q ^ 3 * qInt (smallIdx k) q)
        = delta q ^ 6 * qInt (bigIdx 3) q := by
      have h3 : slack q 3 = 0 := by simp [slack]
      have h2 := column_slack q hq.ne' 3
      rw [h3, add_zero] at h2
      rw [show delta q ^ 6 * qInt (bigIdx 3) q
        = delta q ^ 3 * (delta q ^ 3 * qInt (bigIdx 3) q) by ring, h2, ppColumn, Finset.mul_sum]
      exact Finset.sum_congr rfl fun k _ => by rw [bmin]; ring
    rw [e, ← mul_assoc] at h1
    have h4 : lam * delta q ^ 6 ≤ 1 :=
      le_of_mul_le_mul_right (by linarith) (qInt_pos (bigIdx_pos 3) hq)
    rwa [← one_div, le_div_iff₀ (by positivity)]
  · have h1 := pimsnerPopaIneq_TL hq Z hZ hpos
    have h2 := h1.add (hpos.smul (sub_nonneg.2 h))
    convert h2 using 1
    rw [sub_smul]; abel

end QOU.Confinement.PimsnerPopaTL
