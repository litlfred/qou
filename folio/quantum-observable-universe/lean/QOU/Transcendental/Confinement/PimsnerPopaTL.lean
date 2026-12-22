import QOU.Transcendental.MathlibExt.PimsnerPopa.Inequality
import QOU.Confinement.PimsnerPopaGap

/-!
# The Pimsner–Popa inequality for `TL₆ ⊂ TL₉`

`QOU.Confinement.PimsnerPopaGap` computes the Pimsner–Popa constant of `TL₆ ⊂ TL₉` with the Jones
trace, `λ = δ⁻⁶`, and bounds the three-body gap from the inequality `E(Z) ⪰ λ Z`. The inequality is
proved here, for every real `q > 0`, from the general theorem
`MathlibExt.PimsnerPopa.condExp_ge_smul`.

* `PimsnerPopaGap.jonesWeight`: the weights `t_λ/s_μ = [λ₁−λ₂+1] / (δ³ [μ₁−μ₂+1])` of the
  conditional expectation. They average (`jonesWeight_unital`), so it fixes `TL₆`
  (`MathlibExt.PimsnerPopa.condExp_incl`).
* **`pimsnerPopaIneq_TL`**: `E(Z) ⪰ δ⁻⁶ Z` for `Z ⪰ 0` in `TL₉`.

-- Ref: [pimsner-popa-1986] Theorem 6.1

Archimedean step: T3 `pimsnerPopaIneq_TL`
-/

namespace QOU.Confinement.PimsnerPopaTL

open QOU.Confinement.PimsnerPopaGap MathlibExt.PimsnerPopa

/-- **`E(Z) ⪰ δ⁻⁶ Z` for every `Z ⪰ 0` in `TL₉`**, `E` the Jones-trace-preserving conditional
expectation onto `TL₆`, `q > 0`.

-- Ref: [pimsner-popa-1986] Theorem 6.1 -/
theorem pimsnerPopaIneq_TL {q : ℝ} (hq : 0 < q) :
    PimsnerPopaIneq (condExpL (jonesWeight q)) (bigAlgebra embed smallDim) (delta q ^ 6)⁻¹ := by
  refine pimsnerPopaIneq_of_forms fun Z hZ hsym hpos => ?_
  have hd : 0 < delta q := qInt_pos (by norm_num) hq
  have hsm : ∀ k, 0 < qInt (smallIdx k) q := fun k =>
    qInt_pos (by fin_cases k <;> decide) hq
  refine condExp_ge_smul (t := fun l => qInt (bigIdx l) q)
    (s := fun k => delta q ^ 3 * qInt (smallIdx k) q) (fun l => qInt_pos (bigIdx_pos l) hq)
    (fun k => mul_pos (pow_pos hd 3) (hsm k)) (by positivity) (fun l => ?_) hZ hsym hpos
  have h := ppColumn_le q hq l
  have e : ∑ k, ((min (embed k l) (smallDim k) : ℕ) : ℝ) * (delta q ^ 3 * qInt (smallIdx k) q)
      = delta q ^ 3 * ppColumn q l := by
    rw [ppColumn, Finset.mul_sum]
    exact Finset.sum_congr rfl fun k _ => by rw [bmin]; ring
  rw [e, inv_mul_le_iff₀ (by positivity)]
  calc delta q ^ 3 * ppColumn q l ≤ delta q ^ 3 * (delta q ^ 3 * qInt (bigIdx l) q) := by gcongr
    _ = _ := by ring

end QOU.Confinement.PimsnerPopaTL
