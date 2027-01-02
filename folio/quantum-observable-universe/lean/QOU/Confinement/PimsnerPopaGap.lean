import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Data.Real.StarOrdered
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import QOU.BraidsAndKnots.QSubstrate

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false


/-!
# Pimsner–Popa constant of `TL₆ ⊂ TL₉` and the three-body gap

The three-particle matrix test lives on the two-row blocks of `H₉(q)`, which under
convention D (the Jones trace, `z = q³/(q²+1)`) are the blocks of the Temperley–Lieb
quotient `TL₉`. The pair-chained relaxation replaces positivity of the full mixture
`X` by positivity of `E(X)`, where `E : TL₉ → TL₆` is the trace-preserving
conditional expectation.

* **(A) The constant.** Pimsner–Popa [pimsner-popa-1986, Thm. 6.1] give, for a
  finite-dimensional inclusion `N ⊂ M` with embedding matrix `a`, block dimensions
  `n` of `N`, and minimal-projection traces `s` (in `N`) and `t` (in `M`),
  `λ(M,N)⁻¹ = max_l Σ_k min(a_kl, n_k) s_k / t_l`.
  For `TL₆ ⊂ TL₉` with the Jones trace, `t_λ = [λ₁-λ₂+1]/δ⁹`, `s_μ = [μ₁-μ₂+1]/δ⁶`,
  `δ = [2] = q + q⁻¹`, the column sums reduce to the Laurent-polynomial inequalities
  `Σ_μ min(a_μλ, n_μ) [μ] ≤ δ³ [λ]`, proved below for every real `q > 0`, with
  equality exactly on the blocks `(6,3)` and `(5,4)`. Hence `λ = δ⁻⁶ = q⁶/(q²+1)⁶`.
* **(B) The repair bound.** If `E(X) ⪰ 0`, `X = X₊ - X₋` with `X₊, X₋ ⪰ 0`,
  `E(X₊) ⪯ κ'`, and the Pimsner–Popa inequality `E(Z) ⪰ λ Z` holds for `Z ⪰ 0`,
  then `X ⪰ -(κ'/λ)`. Mixing in a strictly confined state `S₀ ⪰ m₀ > 0` with weight
  `ε = κ/(κ+m₀)`, `κ = κ'/λ`, gives a fully confined mixture, so
  `g* - g_chain ≤ κ (c₀ - g_chain)/(κ + m₀)`.

The Pimsner–Popa inequality enters part (B) as the hypothesis `PimsnerPopaIneq`. It is proved
for `TL₆ ⊂ TL₉` with `λ = δ⁻⁶` in `QOU.Confinement.PimsnerPopaTL`.
-/

namespace QOU.Confinement.PimsnerPopaGap

open Matrix

/-! ## (A) The Pimsner–Popa constant of `TL₆ ⊂ TL₉` -/

section Constant

/-- Symmetric quantum integer `[n] = q^{n-1} + q^{n-3} + … + q^{1-n}`. -/
noncomputable def qInt (n : ℕ) (q : ℝ) : ℝ :=
  ∑ i ∈ Finset.range n, q ^ ((n : ℤ) - 1 - 2 * (i : ℤ))

/-- `δ = [2] = q + q⁻¹`, the loop value of the Jones trace. -/
noncomputable def delta (q : ℝ) : ℝ := qInt 2 q

lemma qInt_pos {n : ℕ} (hn : 0 < n) {q : ℝ} (hq : 0 < q) : 0 < qInt n q := by
  unfold qInt
  apply Finset.sum_pos (fun i _ => zpow_pos hq _)
  exact ⟨0, Finset.mem_range.mpr hn⟩

lemma delta_eq (q : ℝ) : delta q = q + q⁻¹ := by
  simp [delta, qInt, Finset.sum_range_succ]

/-- Two-row partitions of 9 (the live blocks of `H₉` under convention D), in the
order `(9), (8,1), (7,2), (6,3), (5,4)`. -/
abbrev Big := Fin 5
/-- Two-row partitions of 6, in the order `(6), (5,1), (4,2), (3,3)`. -/
abbrev Small := Fin 4

/-- `λ₁ - λ₂ + 1` for the two-row partitions of 9: the Jones-trace weight index. -/
def bigIdx : Big → ℕ := ![10, 8, 6, 4, 2]
/-- `μ₁ - μ₂ + 1` for the two-row partitions of 6. -/
def smallIdx : Small → ℕ := ![7, 5, 3, 1]
/-- Dimensions of the two-row blocks of `H₆`: `1, 5, 9, 5`. -/
def smallDim : Small → ℕ := ![1, 5, 9, 5]
/-- Dimensions of the two-row blocks of `H₉`: `1, 8, 27, 48, 42`. -/
def bigDim : Big → ℕ := ![1, 8, 27, 48, 42]

/-- Embedding matrix `a μ λ` of `TL₆ ⊂ TL₉`: the number of three-step paths from
`μ` to `λ` in the two-row Young graph. -/
def embed : Small → Big → ℕ :=
  ![![1, 3, 3, 1, 0],
    ![0, 1, 3, 3, 1],
    ![0, 0, 1, 3, 3],
    ![0, 0, 0, 1, 2]]

/-- The embedding matrix carries dimensions: `Σ_μ a μ λ · dim μ = dim λ`. -/
theorem embed_dim (l : Big) : ∑ k, embed k l * smallDim k = bigDim l := by
  fin_cases l <;> decide

/-- Pimsner–Popa's `b = min(a, n)`. -/
def bmin (k : Small) (l : Big) : ℕ := min (embed k l) (smallDim k)

/-- The Pimsner–Popa column sum for block `l`, with the common powers of `δ` removed:
`Σ_k min(a_kl, n_k) [μ_k]`. -/
noncomputable def ppColumn (q : ℝ) (l : Big) : ℝ :=
  ∑ k, (bmin k l : ℝ) * qInt (smallIdx k) q

/-- `δ³ [k]` expanded by three applications of `δ [k] = [k-1] + [k+1]`, for the five
live blocks of `H₉`. Away from the boundary these are the three-step path sums of the
two-row Young graph; at the boundary they exceed the path sums. -/
theorem cube_10 (q : ℝ) (hq : q ≠ 0) :
    delta q ^ 3 * qInt 10 q = qInt 7 q + 3 * qInt 9 q + 3 * qInt 11 q + qInt 13 q := by
  have e : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  simp only [delta, qInt, Finset.sum_range_succ, Finset.sum_range_zero]
  norm_num [_root_.zpow_neg, zpow_ofNat]
  try simp only [← _root_.inv_pow]
  · linear_combination (3*q^10 + 3*q^9*q⁻¹ + q^8*q⁻¹^2 + 6*q^8 + 4*q^7*q⁻¹ + q^6*q⁻¹^2 + 7*q^6
      + 4*q^5*q⁻¹ + q^4*q⁻¹^2 + 7*q^4 + 4*q^3*q⁻¹ + q^2*q⁻¹^8 + q^2*q⁻¹^6 + q^2*q⁻¹^4
      + 2*q^2*q⁻¹^2 + 8*q^2 + 3*q*q⁻¹^9 + 4*q*q⁻¹^7 + 4*q*q⁻¹^5 + 4*q*q⁻¹^3 + 8*q*q⁻¹ + 3*q⁻¹^10
      + 6*q⁻¹^8 + 7*q⁻¹^6 + 7*q⁻¹^4 + 8*q⁻¹^2 + 8) * e

theorem cube_8 (q : ℝ) (hq : q ≠ 0) :
    delta q ^ 3 * qInt 8 q = qInt 5 q + 3 * qInt 7 q + 3 * qInt 9 q + qInt 11 q := by
  have e : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  simp only [delta, qInt, Finset.sum_range_succ, Finset.sum_range_zero]
  norm_num [_root_.zpow_neg, zpow_ofNat]
  try simp only [← _root_.inv_pow]
  · linear_combination (3*q^8 + 3*q^7*q⁻¹ + q^6*q⁻¹^2 + 6*q^6 + 4*q^5*q⁻¹ + q^4*q⁻¹^2 + 7*q^4
      + 4*q^3*q⁻¹ + q^2*q⁻¹^6 + q^2*q⁻¹^4 + 2*q^2*q⁻¹^2 + 8*q^2 + 3*q*q⁻¹^7 + 4*q*q⁻¹^5
      + 4*q*q⁻¹^3 + 8*q*q⁻¹ + 3*q⁻¹^8 + 6*q⁻¹^6 + 7*q⁻¹^4 + 8*q⁻¹^2 + 8) * e

theorem cube_6 (q : ℝ) (hq : q ≠ 0) :
    delta q ^ 3 * qInt 6 q = qInt 3 q + 3 * qInt 5 q + 3 * qInt 7 q + qInt 9 q := by
  have e : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  simp only [delta, qInt, Finset.sum_range_succ, Finset.sum_range_zero]
  norm_num [_root_.zpow_neg, zpow_ofNat]
  try simp only [← _root_.inv_pow]
  · linear_combination (3*q^6 + 3*q^5*q⁻¹ + q^4*q⁻¹^2 + 6*q^4 + 4*q^3*q⁻¹ + q^2*q⁻¹^4
      + 2*q^2*q⁻¹^2 + 8*q^2 + 3*q*q⁻¹^5 + 4*q*q⁻¹^3 + 8*q*q⁻¹ + 3*q⁻¹^6 + 6*q⁻¹^4 + 8*q⁻¹^2 + 8) * e

theorem cube_4 (q : ℝ) (hq : q ≠ 0) :
    delta q ^ 3 * qInt 4 q = qInt 1 q + 3 * qInt 3 q + 3 * qInt 5 q + qInt 7 q := by
  have e : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  simp only [delta, qInt, Finset.sum_range_succ, Finset.sum_range_zero]
  norm_num [_root_.zpow_neg, zpow_ofNat]
  try simp only [← _root_.inv_pow]
  · linear_combination (3*q^4 + 3*q^3*q⁻¹ + 2*q^2*q⁻¹^2 + 7*q^2 + 3*q*q⁻¹^3 + 8*q*q⁻¹ + 3*q⁻¹^4
      + 7*q⁻¹^2 + 8) * e

theorem cube_2 (q : ℝ) (hq : q ≠ 0) :
    delta q ^ 3 * qInt 2 q = 2 * qInt 1 q + 3 * qInt 3 q + qInt 5 q := by
  have e : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  simp only [delta, qInt, Finset.sum_range_succ, Finset.sum_range_zero]
  norm_num [_root_.zpow_neg, zpow_ofNat]
  try simp only [← _root_.inv_pow]
  · linear_combination (2*(2*q^2 + 3*q*q⁻¹ + 2*q⁻¹^2 + 3)) * e

/-- **The Jones traces are compatible**: `Σ_l a_kl [λ_l] = δ³ [μ_k]`, that is
`s_k = Σ_l a_kl t_l`. -/
theorem embed_trace (q : ℝ) (hq : q ≠ 0) (k : Small) :
    ∑ l, (embed k l : ℝ) * qInt (bigIdx l) q = delta q ^ 3 * qInt (smallIdx k) q := by
  have e : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  fin_cases k <;>
    simp [embed, bigIdx, smallIdx, delta, qInt, Fin.sum_univ_succ, Finset.sum_range_succ] <;>
    norm_num [_root_.zpow_neg, zpow_ofNat] <;>
    try simp only [← _root_.inv_pow]
  · linear_combination (-3*q^7 - 3*q^6*q⁻¹ - q^5*q⁻¹^2 - 6*q^5 - 4*q^4*q⁻¹ - q^3*q⁻¹^2 - 7*q^3 -
      q^2*q⁻¹^5 - q^2*q⁻¹^3 - 5*q^2*q⁻¹ - 3*q*q⁻¹^6 - 4*q*q⁻¹^4 - 5*q*q⁻¹^2 - 8*q - 3*q⁻¹^7 -
      6*q⁻¹^5 - 7*q⁻¹^3 - 8*q⁻¹) * e
  · linear_combination (-3*q^5 - 3*q^4*q⁻¹ - q^3*q⁻¹^2 - 6*q^3 - q^2*q⁻¹^3 - 5*q^2*q⁻¹ - 3*q*q⁻¹^4
      - 5*q*q⁻¹^2 - 8*q - 3*q⁻¹^5 - 6*q⁻¹^3 - 8*q⁻¹) * e
  · linear_combination (-3*q^3 - 4*q^2*q⁻¹ - 4*q*q⁻¹^2 - 7*q - 3*q⁻¹^3 - 7*q⁻¹) * e
  · linear_combination (-3*q - 3*q⁻¹) * e

/-- The weights `t_λ/s_μ` of the trace-preserving conditional expectation `TL₉ → TL₆`. -/
noncomputable def jonesWeight (q : ℝ) (k : Small) (l : Big) : ℝ :=
  qInt (bigIdx l) q / (delta q ^ 3 * qInt (smallIdx k) q)

/-- The weights of each block of `TL₆` sum to `1`: the conditional expectation is unital. -/
theorem jonesWeight_unital {q : ℝ} (hq : 0 < q) (k : Small) :
    ∑ l, (embed k l : ℝ) * jonesWeight q k l = 1 := by
  have hd : 0 < delta q := qInt_pos (by norm_num) hq
  have hs : 0 < qInt (smallIdx k) q := qInt_pos (by fin_cases k <;> decide) hq
  have h := embed_trace q hq.ne' k
  simp only [jonesWeight, ← mul_div_assoc, ← Finset.sum_div, h]
  exact div_self (by positivity)

/-- `ppColumn` written out, block by block. -/
theorem ppColumn_explicit (q : ℝ) :
    ppColumn q 0 = qInt 7 q ∧
    ppColumn q 1 = qInt 7 q + qInt 5 q ∧
    ppColumn q 2 = qInt 7 q + 3 * qInt 5 q + qInt 3 q ∧
    ppColumn q 3 = qInt 7 q + 3 * qInt 5 q + 3 * qInt 3 q + qInt 1 q ∧
    ppColumn q 4 = qInt 5 q + 3 * qInt 3 q + 2 * qInt 1 q := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;>
    simp [ppColumn, bmin, embed, smallDim, smallIdx, Fin.sum_univ_succ] <;> norm_num <;> ring

/-- **Slack** `δ³[λ_l] - ppColumn q l`, as an explicit nonnegative combination of
quantum integers: `3[9]+3[11]+[13]`, `2[7]+3[9]+[11]`, `2[7]+[9]`, `0`, `0`. -/
noncomputable def slack (q : ℝ) : Big → ℝ :=
  ![3 * qInt 9 q + 3 * qInt 11 q + qInt 13 q,
    2 * qInt 7 q + 3 * qInt 9 q + qInt 11 q,
    2 * qInt 7 q + qInt 9 q, 0, 0]

theorem column_slack (q : ℝ) (hq : q ≠ 0) (l : Big) :
    delta q ^ 3 * qInt (bigIdx l) q = ppColumn q l + slack q l := by
  obtain ⟨h0, h1, h2, h3, h4⟩ := ppColumn_explicit q
  fin_cases l
  · simp only [bigIdx, slack]; simp [h0, cube_10 q hq]; ring
  · simp only [bigIdx, slack]; simp [h1, cube_8 q hq]; ring
  · simp only [bigIdx, slack]; simp [h2, cube_6 q hq]; ring
  · simp only [bigIdx, slack]; simp [h3, cube_4 q hq]; ring
  · simp only [bigIdx, slack]; simp [h4, cube_2 q hq]; ring

theorem slack_nonneg (q : ℝ) (hq : 0 < q) (l : Big) : 0 ≤ slack q l := by
  have h7 := (qInt_pos (n := 7) (by norm_num) hq).le
  have h9 := (qInt_pos (n := 9) (by norm_num) hq).le
  have h11 := (qInt_pos (n := 11) (by norm_num) hq).le
  have h13 := (qInt_pos (n := 13) (by norm_num) hq).le
  fin_cases l <;> simp [slack] <;> positivity

theorem slack_pos_boundary (q : ℝ) (hq : 0 < q) (l : Big) (hl : l.val < 3) :
    0 < slack q l := by
  have h7 := qInt_pos (n := 7) (by norm_num) hq
  have h9 := qInt_pos (n := 9) (by norm_num) hq
  have h11 := qInt_pos (n := 11) (by norm_num) hq
  have h13 := qInt_pos (n := 13) (by norm_num) hq
  fin_cases l <;> simp [slack] at hl ⊢ <;> positivity

/-- **The column inequality.** For every real `q > 0` and every live block of `H₉`,
`Σ_k min(a_kl, n_k)[μ_k] ≤ δ³ [λ_l]`. -/
theorem ppColumn_le (q : ℝ) (hq : 0 < q) (l : Big) :
    ppColumn q l ≤ delta q ^ 3 * qInt (bigIdx l) q := by
  rw [column_slack q hq.ne' l]; linarith [slack_nonneg q hq l]

/-- The Pimsner–Popa ratio for block `l`:
`(Σ_k b_kl s_k)/t_l = δ³ · ppColumn / [λ_l]` (with `s = [μ]/δ⁶`, `t = [λ]/δ⁹`). -/
noncomputable def ppRatio (q : ℝ) (l : Big) : ℝ :=
  delta q ^ 3 * ppColumn q l / qInt (bigIdx l) q

lemma bigIdx_pos (l : Big) : 0 < bigIdx l := by fin_cases l <;> decide

/-- `ppRatio = δ⁶ - δ³ · slack/[λ]`. -/
theorem ppRatio_eq (q : ℝ) (hq : 0 < q) (l : Big) :
    ppRatio q l = delta q ^ 6 - delta q ^ 3 * slack q l / qInt (bigIdx l) q := by
  have hl : 0 < qInt (bigIdx l) q := qInt_pos (bigIdx_pos l) hq
  have h := column_slack q hq.ne' l
  unfold ppRatio
  rw [eq_sub_iff_add_eq, ← add_div, div_eq_iff hl.ne']
  linear_combination (-(delta q ^ 3)) * h

/-- **The Pimsner–Popa index of `TL₆ ⊂ TL₉` is `δ⁶`.** Every block ratio is at most
`δ⁶`, the blocks `(6,3)` and `(5,4)` attain it, and the blocks `(9), (8,1), (7,2)` are
strictly below it. By Pimsner–Popa Thm 6.1 this is `λ(TL₉, TL₆)⁻¹`, so
`λ = δ⁻⁶ = q⁶/(q²+1)⁶`. -/
theorem ppRatio_le (q : ℝ) (hq : 0 < q) (l : Big) : ppRatio q l ≤ delta q ^ 6 := by
  have hl : 0 < qInt (bigIdx l) q := qInt_pos (bigIdx_pos l) hq
  have hd : 0 < delta q := qInt_pos (by norm_num) hq
  rw [ppRatio_eq q hq l]
  have : 0 ≤ delta q ^ 3 * slack q l / qInt (bigIdx l) q := by
    have := slack_nonneg q hq l; positivity
  linarith

theorem ppRatio_lt_boundary (q : ℝ) (hq : 0 < q) (l : Big) (hb : l.val < 3) :
    ppRatio q l < delta q ^ 6 := by
  have hl : 0 < qInt (bigIdx l) q := qInt_pos (bigIdx_pos l) hq
  have hd : 0 < delta q := qInt_pos (by norm_num) hq
  rw [ppRatio_eq q hq l]
  have : 0 < delta q ^ 3 * slack q l / qInt (bigIdx l) q := by
    have := slack_pos_boundary q hq l hb; positivity
  linarith

theorem ppRatio_63 (q : ℝ) (hq : 0 < q) : ppRatio q 3 = delta q ^ 6 := by
  rw [ppRatio_eq q hq 3]; simp [slack]

theorem ppRatio_54 (q : ℝ) (hq : 0 < q) : ppRatio q 4 = delta q ^ 6 := by
  rw [ppRatio_eq q hq 4]; simp [slack]

/-- The maximum in Pimsner–Popa's formula is `δ⁶`. -/
theorem ppIndex_eq (q : ℝ) (hq : 0 < q) :
    (Finset.univ.sup' Finset.univ_nonempty (ppRatio q)) = delta q ^ 6 := by
  apply le_antisymm
  · exact Finset.sup'_le _ _ fun l _ => ppRatio_le q hq l
  · rw [← ppRatio_63 q hq]; exact Finset.le_sup' _ (Finset.mem_univ _)

/-- The constant itself, `λ = δ⁻⁶`, in closed form `q⁶/(q²+1)⁶`. -/
theorem ppConst_closed (q : ℝ) (hq : 0 < q) :
    (delta q ^ 6)⁻¹ = q ^ 6 / (q ^ 2 + 1) ^ 6 := by
  rw [delta_eq q]
  have : q + q⁻¹ = (q ^ 2 + 1) / q := by
    rw [eq_div_iff hq.ne']; linear_combination mul_inv_cancel₀ hq.ne'
  rw [this, div_pow, inv_div]

end Constant

/-! ## (B) From the Pimsner–Popa inequality to a repair bound -/

section Repair

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- **Pimsner–Popa inequality.** `E(Z) - λ Z ⪰ 0` for every `Z ⪰ 0` in the large algebra `M`
(the block-diagonal matrices), on which the conditional expectation `E` is defined.

Cited result: pimsner-popa-1986 Theorem 6.1 (p. 93) together with Proposition 2.1 / the
definition of `λ(M,N)` (p. 63): for `N ⊂ M` finite dimensional with faithful trace,
the best constant is `λ(M,N) = (max_l Σ_k min(a_kl, n_k) s_k / t_l)⁻¹`. Instantiated at
`TL₆ ⊂ TL₉` with the Jones trace, `ppIndex_eq` evaluates it to `δ⁻⁶`.

Proved, with that constant, for every inclusion of finite-dimensional algebras with a trace
(`MathlibExt.PimsnerPopa.condExp_ge_smul`) and for `TL₆ ⊂ TL₉`
(`QOU.Confinement.PimsnerPopaTL.pimsnerPopaIneq_TL`). -/
def PimsnerPopaIneq (E : Matrix n n ℝ →ₗ[ℝ] Matrix n n ℝ)
    (M : Set (Matrix n n ℝ)) (lam : ℝ) : Prop :=
  ∀ Z ∈ M, Z.PosSemidef → (E Z - lam • Z).PosSemidef

/-- The Pimsner–Popa inequality from its form with quadratic forms written out. -/
theorem pimsnerPopaIneq_of_forms {E M} {lam : ℝ}
    (h : ∀ Z ∈ M, (∀ p q, Z q p = Z p q) → (∀ y : n → ℝ, 0 ≤ ∑ p, ∑ q, y p * y q * Z p q) →
      (∀ p q, E Z q p - lam * Z q p = E Z p q - lam * Z p q) ∧
      ∀ y : n → ℝ, 0 ≤ ∑ p, ∑ q, y p * y q * (E Z p q - lam * Z p q)) :
    PimsnerPopaIneq (n := n) E M lam := by
  intro Z hZ hpos
  have hform : ∀ y : n → ℝ, star y ⬝ᵥ Z *ᵥ y = ∑ p, ∑ q, y p * y q * Z p q := fun y => by
    simp only [dotProduct, mulVec, star_trivial, Finset.mul_sum]
    exact Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun q _ => by ring
  obtain ⟨h1, h2⟩ := h Z hZ (fun p q => by simpa using hpos.1.apply p q)
    fun y => (hform y).symm ▸ hpos.dotProduct_mulVec_nonneg y
  refine PosSemidef.of_dotProduct_mulVec_nonneg (by ext p q; simpa using h1 p q)
    fun y => (h2 y).trans (le_of_eq ?_)
  simp only [dotProduct, mulVec, star_trivial, Finset.mul_sum, sub_apply (A := _), smul_apply (r := _) (A := _), smul_eq_mul]
  exact Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun q _ => by ring

/-- The Pimsner–Popa inequality tested on a rank-one matrix `ξ ξᵀ` and a vector `y`. -/
theorem PimsnerPopaIneq.form_rankOne {E M} {lam : ℝ} (h : PimsnerPopaIneq (n := n) E M lam)
    (ξ y : n → ℝ) (hξ : (fun p q => ξ p * ξ q) ∈ M) :
    lam * (∑ p, ξ p * y p) ^ 2 ≤ ∑ p, ∑ q, y p * y q * E (fun p q => ξ p * ξ q) p q := by
  have hform : ∀ v : n → ℝ, v ⬝ᵥ (fun p q => ξ p * ξ q) *ᵥ v = (∑ p, ξ p * v p) ^ 2 := fun v => by
    rw [sq, Finset.sum_mul_sum]
    simp only [dotProduct, mulVec, Finset.mul_sum]
    exact Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun q _ => by ring
  have hpos : PosSemidef (fun p q => ξ p * ξ q) :=
    PosSemidef.of_dotProduct_mulVec_nonneg
      (by ext p q; simp only [conjTranspose_apply, star_trivial]; exact mul_comm _ _) fun v => by
      rw [star_trivial, hform]; positivity
  have h2 := (h _ hξ hpos).dotProduct_mulVec_nonneg y
  rw [star_trivial, sub_mulVec, dotProduct_sub, smul_mulVec, dotProduct_smul, hform,
    smul_eq_mul, sub_nonneg] at h2
  refine h2.trans (le_of_eq ?_)
  simp only [dotProduct, mulVec, Finset.mul_sum]
  exact Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun q _ => by ring

lemma posSemidef_smul_one {c : ℝ} (hc : 0 ≤ c) : (c • (1 : Matrix n n ℝ)).PosSemidef :=
  PosSemidef.one.smul hc

/-- **Negative part is controlled through the subalgebra.** If `E(X) ⪰ 0`,
`X = Xp - Xm` with `Xp, Xm ⪰ 0`, `Xm ∈ M`, `κ' - E(Xp) ⪰ 0`, and the Pimsner–Popa inequality
holds with constant `λ > 0`, then `X + (κ'/λ) ⪰ 0`. -/
theorem neg_part_bound (E : Matrix n n ℝ →ₗ[ℝ] Matrix n n ℝ) {lam κ' : ℝ}
    {M : Set _} (hlam : 0 < lam) (hPP : PimsnerPopaIneq E M lam)
    {X Xp Xm : Matrix n n ℝ} (hX : X = Xp - Xm) (hp : Xp.PosSemidef) (hm : Xm.PosSemidef)
    (hmM : Xm ∈ M)
    (hEX : (E X).PosSemidef) (hκ : (κ' • (1 : Matrix n n ℝ) - E Xp).PosSemidef) :
    (X + (κ' / lam) • (1 : Matrix n n ℝ)).PosSemidef := by
  have hinv : 0 ≤ lam⁻¹ := inv_nonneg.mpr hlam.le
  have h1 := hκ.smul hinv
  have h2 := hEX.smul hinv
  have h3 := (hPP Xm hmM hm).smul hinv
  have hsum := ((hp.add h1).add h2).add h3
  convert hsum using 1
  have hEp : E Xp = E X + E Xm := by rw [hX, map_sub]; abel
  rw [hEp, hX]
  have e : lam * lam⁻¹ = 1 := mul_inv_cancel₀ hlam.ne'
  have hsm : ∀ (c : ℝ) (A : type_of% Xm) (i j : n), (c • A) i j = c * A i j :=
    fun _ _ _ _ => rfl
  ext i j
  simp only [add_apply (A := _), sub_apply (A := _), hsm, div_eq_mul_inv]
  linear_combination (Xm i j) * e

/-- **Repair by mixing in a strictly confined state.** If `X + κ ⪰ 0` and
`S₀ - m₀ ⪰ 0` with `m₀ > 0`, `κ ≥ 0`, then with `ε = κ/(κ+m₀)` the mixture
`(1-ε) X + ε S₀` is PSD. -/
theorem repair_posSemidef {X S₀ : Matrix n n ℝ} {κ m₀ : ℝ} (hκ : 0 ≤ κ) (hm : 0 < m₀)
    (hX : (X + κ • (1 : Matrix n n ℝ)).PosSemidef)
    (hS : (S₀ - m₀ • (1 : Matrix n n ℝ)).PosSemidef) :
    ((1 - κ / (κ + m₀)) • X + (κ / (κ + m₀)) • S₀).PosSemidef := by
  have hpos : 0 < κ + m₀ := by linarith
  have ha : 0 ≤ m₀ / (κ + m₀) := div_nonneg hm.le hpos.le
  have hb : 0 ≤ κ / (κ + m₀) := div_nonneg hκ hpos.le
  have hsum := (hX.smul ha).add (hS.smul hb)
  convert hsum using 1
  set D := κ + m₀ with hD
  have e : D * D⁻¹ = 1 := mul_inv_cancel₀ hpos.ne'
  have hsm : ∀ (c : ℝ) (A : type_of% X) (i j : n), (c • A) i j = c * A i j :=
    fun _ _ _ _ => rfl
  ext i j
  simp only [add_apply (A := _), sub_apply (A := _), hsm, div_eq_mul_inv]
  linear_combination (-(X i j)) * e + (X i j * D⁻¹) * hD

/-- **The cost bound.** Mixing a chain-optimal mixture of cost `g_chain` with a state of
cost `c₀ ≥ g_chain` at weight `ε = κ/(κ+m₀)` costs
`g_chain + κ (c₀ - g_chain)/(κ + m₀)`; so if the repaired mixture is admissible for the
full test, `g* - g_chain ≤ κ (c₀ - g_chain)/(κ + m₀)`. -/
theorem gap_bound {gstar gchain c₀ κ m₀ : ℝ} (hκ : 0 ≤ κ) (hm : 0 < m₀)
    (hstar : gstar ≤ (1 - κ / (κ + m₀)) * gchain + (κ / (κ + m₀)) * c₀) :
    gstar - gchain ≤ κ * (c₀ - gchain) / (κ + m₀) := by
  have hpos : 0 < κ + m₀ := by linarith
  have : (1 - κ / (κ + m₀)) * gchain + (κ / (κ + m₀)) * c₀ - gchain
      = κ * (c₀ - gchain) / (κ + m₀) := by
    simp only [div_eq_mul_inv]; ring
  linarith

/-- The bound never exceeds the trivial bound `c₀ - g_chain` (use `s₀` alone). -/
theorem gap_bound_le_trivial {gchain c₀ κ m₀ : ℝ} (hκ : 0 ≤ κ) (hm : 0 < m₀)
    (hc : gchain ≤ c₀) : κ * (c₀ - gchain) / (κ + m₀) ≤ c₀ - gchain := by
  have hpos : 0 < κ + m₀ := by linarith
  rw [div_le_iff₀ hpos]; nlinarith

end Repair


/-! ## (C) The chained bound, assembled, and its value at the proton pin -/

section Assembled

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- **Pimsner–Popa repair bound, assembled.** Let `X` be the chain-optimal mixture's
full matrix (block-diagonal over the live `H₉` blocks), `E` the conditional expectation
onto one adjacent pair, with `E(X) ⪰ 0` (the chain constraint). Suppose the
Pimsner–Popa inequality holds with constant `λ` on `M`, `X = Xp - Xm` with `Xp, Xm ⪰ 0`,
`Xm ∈ M`,
`E(Xp) ⪯ κ'`, and the strictly confined state has `S₀ ⪰ m₀ > 0` and cost `c₀`.
If every PSD mixture `(1-ε)X + εS₀` with `ε ∈ [0,1]` has cost at least `g*`
(`hmin`: this is what `g*` being the minimum of the full test means), then
`g* - g_chain ≤ (κ'/λ)(c₀ - g_chain)/(κ'/λ + m₀)`. -/
theorem gap_bound_of_PP (E : Matrix n n ℝ →ₗ[ℝ] Matrix n n ℝ) {lam κ' m₀ gstar gchain c₀ : ℝ}
    {M : Set _} (hlam : 0 < lam) (hPP : PimsnerPopaIneq E M lam)
    {X Xp Xm S₀ : Matrix n n ℝ} (hX : X = Xp - Xm) (hp : Xp.PosSemidef) (hm : Xm.PosSemidef)
    (hmM : Xm ∈ M)
    (hEX : (E X).PosSemidef) (hκ' : 0 ≤ κ')
    (hκ : (κ' • (1 : Matrix n n ℝ) - E Xp).PosSemidef)
    (hm₀ : 0 < m₀) (hS : (S₀ - m₀ • (1 : Matrix n n ℝ)).PosSemidef)
    (hmin : ∀ ε : ℝ, 0 ≤ ε → ε ≤ 1 → ((1 - ε) • X + ε • S₀).PosSemidef →
      gstar ≤ (1 - ε) * gchain + ε * c₀) :
    gstar - gchain ≤ (κ' / lam) * (c₀ - gchain) / (κ' / lam + m₀) := by
  have hk : 0 ≤ κ' / lam := div_nonneg hκ' hlam.le
  have hXb := neg_part_bound E hlam hPP hX hp hm hmM hEX hκ
  have hrep := repair_posSemidef hk hm₀ hXb hS
  have hpos : 0 < κ' / lam + m₀ := by linarith
  have he0 : 0 ≤ κ' / lam / (κ' / lam + m₀) := div_nonneg hk hpos.le
  have he1 : κ' / lam / (κ' / lam + m₀) ≤ 1 := by
    rw [div_le_one hpos]; linarith
  exact gap_bound hk hm₀ (hmin _ he0 he1 hrep)

/-- The proton pin `q₀`. One home for the q₀ literal (Carl's card 2026-12-11, "One home, others reference it"): the value lives only in `QOU.HeckeAlgebra.QSubstrate.q_0`; this name points at it. -/
noncomputable def qPin : ℝ := QOU.HeckeAlgebra.QSubstrate.q_0

/-- `δ(q₀)⁶ < 66.121`, so `λ(q₀) = δ(q₀)⁻⁶ > 1/66.121`. (`δ(q₀)⁶ = 66.12090429…`.) -/
theorem delta_pin_pow6_lt : delta qPin ^ 6 < 66.121 := by
  rw [delta_eq]; unfold qPin QOU.HeckeAlgebra.QSubstrate.q_0; norm_num

theorem delta_pin_pow6_pos : 0 < delta qPin ^ 6 := by
  have := qInt_pos (n := 2) (by norm_num) (show (0 : ℝ) < qPin by unfold qPin QOU.HeckeAlgebra.QSubstrate.q_0; norm_num)
  unfold delta; positivity

/-- Monotonicity of the bound `κ (c - g)/(κ + m)` in `κ` (up), `m` (down) and `c - g` (up). -/
theorem bound_mono {κ κb m mb d db : ℝ} (hκ : 0 ≤ κ) (hκb : κ ≤ κb) (hmb : 0 < mb) (hm : mb ≤ m)
    (hd : 0 ≤ d) (hdb : d ≤ db) : κ * d / (κ + m) ≤ κb * db / (κb + mb) := by
  have h1 : 0 < κ + m := by linarith
  have h2 : 0 < κb + mb := by linarith
  rw [div_le_div_iff₀ h1 h2]
  have : κ * (κb + mb) ≤ κb * (κ + m) := by nlinarith
  have hA : κ * d * (κb + mb) ≤ κb * d * (κ + m) := by
    have := mul_le_mul_of_nonneg_right this hd; linarith
  have hB : κb * d * (κ + m) ≤ κb * db * (κ + m) := by
    have hk : 0 ≤ κb * (κ + m) := mul_nonneg (le_trans hκ hκb) h1.le
    have := mul_le_mul_of_nonneg_left hdb hk; linarith
  linarith

/-- **Numerical input** (named hypothesis, not proved here). The 60-digit MPFR data of
the collisions thread (`collision-height/pimsner-popa-inputs.json`, proton pin): on the
left pair, `‖E_L(X₊)‖ = 0.36337838…` (block `(6)`), so `κ' ≤ 0.36338`; for
`s₀ = (3,3,3;2,2)`, `λ_min Sym ρ(s₀) = 0.44390227…` (block `(5,4)`), so `m₀ ≥ 0.4439`;
`c₀ = 34`; and the interval-certified chained value `g_chain ≥ 18.919`. -/
structure PinData (κ' m₀ gchain : ℝ) : Prop where
  kappa_le : κ' ≤ 0.36338
  kappa_nonneg : 0 ≤ κ'
  m0_ge : 0.4439 ≤ m₀
  gchain_ge : 18.919 ≤ gchain
  gchain_le : gchain ≤ 34

/-- **The Pimsner–Popa gap bound at the proton pin is about 14.81, against the
observed gap 4.483.** From `gap_bound_of_PP` with `λ = δ(q₀)⁻⁶` and the pin data:
`g* - g_chain ≤ 14.81`. The trivial bound (`s₀` alone) is `34 - 18.919 = 15.081`. -/
theorem gap_le_at_pin {κ' m₀ gstar gchain : ℝ} (hd : PinData κ' m₀ gchain)
    (hgap : gstar - gchain ≤ (κ' / (delta qPin ^ 6)⁻¹) * (34 - gchain) /
      (κ' / (delta qPin ^ 6)⁻¹ + m₀)) :
    gstar - gchain ≤ 14.81 := by
  have hD := delta_pin_pow6_pos
  have hDlt := delta_pin_pow6_lt
  have e : κ' / (delta qPin ^ 6)⁻¹ = κ' * delta qPin ^ 6 := by
    rw [div_inv_eq_mul]
  rw [e] at hgap
  have hk0 : 0 ≤ κ' * delta qPin ^ 6 := mul_nonneg hd.kappa_nonneg hD.le
  have hkb : κ' * delta qPin ^ 6 ≤ 0.36338 * 66.121 := by
    have := mul_le_mul hd.kappa_le hDlt.le hD.le (by norm_num)
    linarith
  have hmono := bound_mono (d := 34 - gchain) (db := 34 - 18.919) hk0 hkb (by norm_num)
    hd.m0_ge (by linarith [hd.gchain_le]) (by linarith [hd.gchain_ge])
  have hnum : (0.36338 * 66.121 : ℝ) * (34 - 18.919) / (0.36338 * 66.121 + 0.4439) ≤ 14.81 := by
    norm_num
  linarith

/-- **Direct repair toward `s₀`, without Pimsner–Popa.** If the mixture
`(1-ε) X(w_chain) + ε S(s₀)` passes the full test at `ε = 0.4241`, then
`g* - g_chain ≤ 0.4241 (34 - g_chain) ≤ 6.396`.

Numerical input (named hypothesis `hpass`, not proved here): at the proton pin, with the
collisions thread's 60-digit orthogonal-form matrices
(`collision-height/sym-rho-pass27-and-X-chain.json`), the smallest eigenvalue of
`(1-ε)X + εS(s₀)` at `ε = 4241/10000` is `1, 0.0313, 0.00395, 4.17e-6, 0.0254` on
`(9), (8,1), (7,2), (6,3), (5,4)`; the smallest admissible `ε` is `0.424097…`. Mixing
`s₀` with any of the other seven confined states with every `k_i ≥ 1` only raises the
bound. -/
theorem gap_le_direct_repair {n : Type*} [Fintype n] [DecidableEq n]
    {X S₀ : Matrix n n ℝ} {gstar gchain : ℝ}
    (hpass : ((1 - (0.4241 : ℝ)) • X + (0.4241 : ℝ) • S₀).PosSemidef)
    (hmin : ∀ ε : ℝ, 0 ≤ ε → ε ≤ 1 → ((1 - ε) • X + ε • S₀).PosSemidef →
      gstar ≤ (1 - ε) * gchain + ε * 34)
    (hg : 18.919 ≤ gchain) :
    gstar - gchain ≤ 6.396 := by
  have := hmin 0.4241 (by norm_num) (by norm_num) hpass
  linarith

end Assembled

/-! ## (D) The full test as a minimum, so that `hmin` is a theorem

The full three-particle test is a linear program over mixtures of states: weights
`w : ι → ℝ`, nonnegative, summing to one, whose matrix `∑ w i • ρ i` is PSD. Its value
`gFull` is the infimum of the cost `∑ w i * c i` over that set. With nonnegative costs
the infimum is bounded below, and any feasible mixture costs at least `gFull`. This
discharges the hypothesis `hmin` used above: a PSD repair of the chain mixture by a state
`s₀` is itself a feasible mixture. -/

section FullTest

variable {ι n : Type*} [Fintype ι] [DecidableEq ι] [Fintype n] [DecidableEq n]

/-- A mixture `w` is feasible for the full test with state matrices `ρ`. -/
def Feasible (ρ : ι → Matrix n n ℝ) (w : ι → ℝ) : Prop :=
  (∀ i, 0 ≤ w i) ∧ ∑ i, w i = 1 ∧ (∑ i, w i • ρ i).PosSemidef

/-- The cost of a mixture. -/
def mixCost (c : ι → ℝ) (w : ι → ℝ) : ℝ := ∑ i, w i * c i

/-- The value of the full test: the infimum of the cost over feasible mixtures. -/
noncomputable def gFull (ρ : ι → Matrix n n ℝ) (c : ι → ℝ) : ℝ :=
  sInf (mixCost c '' {w | Feasible ρ w})

omit [DecidableEq ι] [DecidableEq n] in
theorem gFull_le {ρ : ι → Matrix n n ℝ} {c : ι → ℝ} (hc : ∀ i, 0 ≤ c i)
    {w : ι → ℝ} (hw : Feasible ρ w) : gFull ρ c ≤ mixCost c w := by
  refine csInf_le ⟨0, ?_⟩ ⟨w, hw, rfl⟩
  rintro _ ⟨v, hv, rfl⟩
  exact Finset.sum_nonneg fun i _ => mul_nonneg (hv.1 i) (hc i)

/-- **`hmin` holds for the full test.** If `w_ch` is a probability vector and the repair
`(1-ε) X + ε ρ(s₀)` of its matrix `X = ∑ w_ch i • ρ i` is PSD, then the full value is at
most `(1-ε) cost(w_ch) + ε c(s₀)`. -/
theorem gFull_le_repair {ρ : ι → Matrix n n ℝ} {c : ι → ℝ} (hc : ∀ i, 0 ≤ c i)
    {wch : ι → ℝ} (hnn : ∀ i, 0 ≤ wch i) (hsum : ∑ i, wch i = 1) (s₀ : ι)
    {ε : ℝ} (he0 : 0 ≤ ε) (he1 : ε ≤ 1)
    (hpsd : ((1 - ε) • (∑ i, wch i • ρ i) + ε • ρ s₀).PosSemidef) :
    gFull ρ c ≤ (1 - ε) * mixCost c wch + ε * c s₀ := by
  set w : ι → ℝ := fun i => (1 - ε) * wch i + ε * (Pi.single s₀ (1 : ℝ) : ι → ℝ) i with hw
  have hfeas : Feasible ρ w := by
    refine ⟨fun i => ?_, ?_, ?_⟩
    · have : 0 ≤ (Pi.single s₀ (1 : ℝ) : ι → ℝ) i := by
        by_cases h : i = s₀
        · subst h; simp
        · simp [h]
      have := mul_nonneg (sub_nonneg.mpr he1) (hnn i)
      have := mul_nonneg he0 ‹0 ≤ (Pi.single s₀ (1 : ℝ) : ι → ℝ) i›
      simp only [hw]; linarith
    · simp only [hw, Finset.sum_add_distrib, ← Finset.mul_sum, hsum,
        Finset.sum_pi_single', Finset.mem_univ, if_true]
      ring
    · convert hpsd using 1
      simp only [hw, add_smul, Finset.sum_add_distrib, SemigroupAction.mul_smul, ← Finset.smul_sum]
      congr 2
      rw [Finset.sum_eq_single s₀]
      · simp
      · intro b _ hb; simp [Pi.single_apply, hb]
      · simp
  have h := gFull_le hc hfeas
  have hcost : mixCost c w = (1 - ε) * mixCost c wch + ε * c s₀ := by
    simp only [mixCost, hw, add_mul, Finset.sum_add_distrib, mul_assoc, ← Finset.mul_sum]
    congr 2
    rw [Finset.sum_eq_single s₀]
    · simp
    · intro b _ hb; simp [Pi.single_apply, hb]
    · simp
  linarith

/-- **Direct repair bound, with `hmin` proved.** Same conclusion as
`gap_le_direct_repair`, where `g*` is now the value `gFull` of the full test, the chain
mixture `w_ch` has cost `g_chain ≥ 18.919`, and `s₀` has cost `34`. The only remaining
named input is the numerical PSD certificate `hpass`. -/
theorem gFull_gap_le_direct_repair {ρ : ι → Matrix n n ℝ} {c : ι → ℝ} (hc : ∀ i, 0 ≤ c i)
    {wch : ι → ℝ} (hnn : ∀ i, 0 ≤ wch i) (hsum : ∑ i, wch i = 1) (s₀ : ι)
    (hc₀ : c s₀ = 34) (hg : 18.919 ≤ mixCost c wch)
    (hpass : ((1 - (0.4241 : ℝ)) • (∑ i, wch i • ρ i) + (0.4241 : ℝ) • ρ s₀).PosSemidef) :
    gFull ρ c - mixCost c wch ≤ 6.396 := by
  have := gFull_le_repair hc hnn hsum s₀ (by norm_num) (by norm_num) hpass
  rw [hc₀] at this
  linarith

end FullTest

end QOU.Confinement.PimsnerPopaGap
