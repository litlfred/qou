import BraidKnotOctonion.QuantumSl2Fundamental
import MathlibExt.Electrical.LadderContinuedFraction

/-!
# `U_q(sl₂)` Clebsch–Gordan as a concrete matrix model: the irreducibles `V_k`

Owner ("Mark now, build later"), relayed by the M_tower lead 2026-12-01. Pre-registration
`computations/probes/mtower/mx0b/uqsl2_cg_preregistration.md`. Builds on the corpus representation
data `Rep q ι` and coproduct `Rep.tensor` (`QuantumSl2Fundamental.lean`), the module shared with the
R-TL front (F20).

**S1.** For every `k`, `irrep q k : Rep q (Fin (k+1))` on the basis `v_0, …, v_k`:
`K v_i = q^{k−2i} v_i` (written `q^{k−i} q⁻¹^{i}`), `E v_i = [k−i+1] v_{i−1}`,
`F v_i = [i+1] v_{i+1}`, with `[n]` the corpus `qIntBal`. The commutator relation rests on
`[a][r+1] − [r][a+1] = (qᵃq⁻ʳ − q⁻ᵃqʳ)/(q − q⁻¹)` (`qint_comm_identity`).

No `sorry`, no axiom.
-/

namespace QOU.Mass.QuantumSl2

open Matrix MathlibExt.Electrical.Ladder

variable {𝕜 : Type*} [Field 𝕜]

/-- `[a][r+1] − [r][a+1] = (qᵃq⁻ʳ − q⁻ᵃqʳ)/(q − q⁻¹)`. -/
theorem qint_comm_identity (q : 𝕜) (hq1 : q - q⁻¹ ≠ 0) (a r : ℕ) :
    qIntBal q a * qIntBal q (r + 1) - qIntBal q r * qIntBal q (a + 1) =
      (q ^ a * q⁻¹ ^ r - q⁻¹ ^ a * q ^ r) / (q - q⁻¹) := by
  have hq : q ≠ 0 := by
    rintro rfl; simp at hq1
  have h2 : q ^ 2 - 1 ≠ 0 := by
    intro h; apply hq1
    rw [show q - q⁻¹ = (q ^ 2 - 1) / q by field_simp, h, zero_div]
  have h3 : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  unfold qIntBal
  rw [pow_succ, pow_succ]
  field_simp
  linear_combination (q ^ r * q⁻¹ ^ a - q⁻¹ ^ a * q⁻¹ ^ r) * h3

/-- Sum over `Fin (k+1)` of a function of the value, as a sum over `range (k+1)`. -/
theorem sum_fin_ite (k n : ℕ) (a : 𝕜) :
    (∑ m : Fin (k + 1), if (m : ℕ) = n then a else 0) = if n < k + 1 then a else 0 := by
  rw [Fin.sum_univ_eq_sum_range (fun i => if i = n then a else 0), Finset.sum_ite_eq']
  simp [Finset.mem_range]

/-- `E` on `V_k`: `E v_c = [k − c + 1] v_{c−1}`. -/
noncomputable def irrepE (q : 𝕜) (k : ℕ) : Matrix (Fin (k + 1)) (Fin (k + 1)) 𝕜 :=
  fun r c => if (c : ℕ) = r + 1 then qIntBal q (k - r) else 0

/-- `F` on `V_k`: `F v_c = [c + 1] v_{c+1}`. -/
noncomputable def irrepF (q : 𝕜) (k : ℕ) : Matrix (Fin (k + 1)) (Fin (k + 1)) 𝕜 :=
  fun r c => if (r : ℕ) = c + 1 then qIntBal q (c + 1) else 0

/-- `K` on `V_k`: `q^{k−2i} = q^{k−i} q⁻¹^{i}`. -/
def irrepKp (q : 𝕜) (k : ℕ) : Matrix (Fin (k + 1)) (Fin (k + 1)) 𝕜 :=
  diagonal fun r => q ^ (k - r) * q⁻¹ ^ (r : ℕ)

/-- `K⁻¹` on `V_k`. -/
def irrepKm (q : 𝕜) (k : ℕ) : Matrix (Fin (k + 1)) (Fin (k + 1)) 𝕜 :=
  diagonal fun r => q⁻¹ ^ (k - r) * q ^ (r : ℕ)

theorem pow_inv_cancel (q : 𝕜) (hq : q ≠ 0) (n : ℕ) : q ^ n * q⁻¹ ^ n = 1 := by
  rw [← mul_pow, mul_inv_cancel₀ hq, one_pow]

theorem EF_apply (q : 𝕜) (k : ℕ) (r c : Fin (k + 1)) :
    (irrepE q k * irrepF q k) r c =
      if r = c then qIntBal q (k - r) * qIntBal q (r + 1) else 0 := by
  rw [mul_apply]
  simp only [irrepE, irrepF, ite_mul, zero_mul, mul_ite, mul_zero]
  by_cases hrc : r = c
  · subst hrc
    rw [if_pos rfl]
    have : ∀ m : Fin (k + 1), (if (m : ℕ) = r + 1 then
        (if (m : ℕ) = r + 1 then qIntBal q (k - r) * qIntBal q (r + 1) else 0) else 0) =
        if (m : ℕ) = r + 1 then qIntBal q (k - r) * qIntBal q (r + 1) else 0 := by
      intro m; split_ifs <;> rfl
    simp only [this, sum_fin_ite]
    split_ifs with h
    · rfl
    · have : k - r = 0 := by omega
      rw [this]; simp [qIntBal]
  · rw [if_neg hrc]
    apply Finset.sum_eq_zero
    intro m _
    split_ifs with h1 h2
    · exact absurd (Fin.ext (by omega)) hrc
    · rfl
    · rfl

theorem FE_apply (q : 𝕜) (k : ℕ) (r c : Fin (k + 1)) :
    (irrepF q k * irrepE q k) r c =
      if r = c then qIntBal q r * qIntBal q (k - r + 1) else 0 := by
  rw [mul_apply]
  simp only [irrepE, irrepF, ite_mul, zero_mul, mul_ite, mul_zero]
  by_cases hrc : r = c
  · subst hrc
    rw [if_pos rfl]
    rcases Nat.eq_zero_or_pos (r : ℕ) with h0 | hpos
    · rw [h0]; simp [qIntBal]
    · have : ∀ m : Fin (k + 1), (if (r : ℕ) = m + 1 then
          (if (r : ℕ) = (m : ℕ) + 1 then qIntBal q ((m : ℕ) + 1) * qIntBal q (k - m) else 0)
          else 0) =
          if (m : ℕ) = (r : ℕ) - 1 then qIntBal q r * qIntBal q (k - r + 1) else 0 := by
        intro m
        by_cases hm : (m : ℕ) = (r : ℕ) - 1
        · rw [if_pos (by omega), if_pos (by omega), if_pos hm]
          have e1 : (m : ℕ) + 1 = r := by omega
          have e2 : k - (m : ℕ) = k - r + 1 := by have := r.isLt; omega
          rw [e1, e2]
        · rw [if_neg (by omega), if_neg hm]
      simp only [this, sum_fin_ite]
      rw [if_pos (by omega)]
  · rw [if_neg hrc]
    apply Finset.sum_eq_zero
    intro m _
    split_ifs with h1 h2
    · exact absurd (Fin.ext (by omega)) hrc
    · rfl
    · rfl

/-- **S1.** The irreducible `V_k` as representation data. -/
noncomputable def irrep (q : 𝕜) (hq : q ≠ 0) (hq1 : q - q⁻¹ ≠ 0) (k : ℕ) :
    Rep q (Fin (k + 1)) where
  E := irrepE q k
  F := irrepF q k
  Kp := irrepKp q k
  Km := irrepKm q k
  Kp_Km := by
    rw [irrepKp, irrepKm, diagonal_mul_diagonal, ← diagonal_one]
    congr 1; funext r
    have h1 := pow_inv_cancel q hq (k - r)
    have h2 := pow_inv_cancel q hq r
    linear_combination (q⁻¹ ^ (r : ℕ) * q ^ (r : ℕ)) * h1 + h2
  Km_Kp := by
    rw [irrepKp, irrepKm, diagonal_mul_diagonal, ← diagonal_one]
    congr 1; funext r
    have h1 := pow_inv_cancel q hq (k - r)
    have h2 := pow_inv_cancel q hq r
    linear_combination (q⁻¹ ^ (r : ℕ) * q ^ (r : ℕ)) * h1 + h2
  KE := by
    ext r c
    rw [irrepKp, irrepKm, mul_diagonal, diagonal_mul]
    simp only [irrepE, smul_apply, smul_eq_mul]
    split_ifs with h
    · have hk : k - r = (k - c) + 1 := by have := c.isLt; omega
      have hc : (c : ℕ) = r + 1 := h
      rw [hk, hc, pow_succ, pow_succ]
      ring_nf
      have h1 := pow_inv_cancel q hq (k - (1 + (r : ℕ)))
      have h2 := pow_inv_cancel q hq (r : ℕ)
      linear_combination (q ^ 2 * qIntBal q (1 + (k - (1 + (r : ℕ)))) *
        (q ^ (k - (1 + (r : ℕ))) * q⁻¹ ^ (k - (1 + (r : ℕ))))) * h2 +
        q ^ 2 * qIntBal q (1 + (k - (1 + (r : ℕ)))) * h1
    · simp
  KF := by
    ext r c
    rw [irrepKp, irrepKm, mul_diagonal, diagonal_mul]
    simp only [irrepF, smul_apply, smul_eq_mul]
    split_ifs with h
    · have hk : k - c = (k - r) + 1 := by have := r.isLt; omega
      have hr : (r : ℕ) = c + 1 := h
      rw [hk, hr, pow_succ, pow_succ]
      ring_nf
      have h1 := pow_inv_cancel q hq (k - (1 + (c : ℕ)))
      have h2 := pow_inv_cancel q hq (c : ℕ)
      linear_combination (q⁻¹ ^ 2 * qIntBal q (1 + (c : ℕ)) *
        (q ^ (k - (1 + (c : ℕ))) * q⁻¹ ^ (k - (1 + (c : ℕ))))) * h2 +
        q⁻¹ ^ 2 * qIntBal q (1 + (c : ℕ)) * h1
    · simp
  EF := by
    ext r c
    rw [sub_apply, EF_apply, FE_apply, smul_apply, sub_apply, irrepKp, irrepKm, diagonal_apply,
      diagonal_apply, smul_eq_mul]
    split_ifs with h
    · subst h
      have hk : k = (k - r) + r := by have := r.isLt; omega
      have := qint_comm_identity q hq1 (k - r) r
      rw [this, div_eq_inv_mul]
    · simp

end QOU.Mass.QuantumSl2
