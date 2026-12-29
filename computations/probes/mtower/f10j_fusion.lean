import Mathlib.Tactic
import Mathlib.Combinatorics.Enumerative.Catalan.Basic

/-!
# M_tower front F10j: multi-strand fusion, decide-checks and the q-Clebsch–Gordan identities

Probe-side Lean for `computations/probes/mtower/f10j_fusion_probe.py` (epic `qou-mfx2`, bean `qou-splp` (B)).

* `tl6_dims`: the 2-row blocks of `TL₆` have dimensions `1, 5, 9, 5` (`C(6,j) − C(6,j−1)`), summing to
  `C(6,3) = 20`, and `1² + 5² + 9² + 5² = 132 = Catalan 6`.
* `lr_dims_42`, `lr_dims_33`: the 2-row LR restrictions `[4,2] ↓ = [3][3] + [3][21] + [21][3] + [21][21]`
  (`9 = 1 + 2 + 2 + 4`) and `[3,3] ↓ = [3][3] + [21][21]` (`5 = 1 + 4`).
* `qcg_44`, `qcg_42`, `qcg_22`: `[4]² = [7]+[5]+[3]+[1]`, `[4][2] = [5]+[3]`, `[2]² = [3]+[1]` — the
  identities `Σ_λ w_λ c^λ_{μν} = w_μ w_ν` that make the induced trace factorise (`τ₆(x ⊗ y) = τ₃(x) τ₃(y)`).
-/

namespace QOU.MTowerF10j

theorem tl6_dims :
    (Nat.choose 6 0, Nat.choose 6 1 - Nat.choose 6 0, Nat.choose 6 2 - Nat.choose 6 1,
      Nat.choose 6 3 - Nat.choose 6 2) = (1, 5, 9, 5) ∧
    1 + 5 + 9 + 5 = Nat.choose 6 3 ∧ 1 ^ 2 + 5 ^ 2 + 9 ^ 2 + 5 ^ 2 = 132 ∧ catalan 6 = 132 := by
  refine ⟨by decide, by decide, by norm_num, ?_⟩
  rw [catalan_eq_centralBinom_div]
  decide

theorem lr_dims_42 : (9 : ℕ) = 1 * 1 + 1 * 2 + 2 * 1 + 2 * 2 := by norm_num
theorem lr_dims_33 : (5 : ℕ) = 1 * 1 + 2 * 2 := by norm_num

/-- The symmetric q-integer. -/
noncomputable def qint (q : ℝ) (n : ℕ) : ℝ := (q ^ n - q⁻¹ ^ n) / (q - q⁻¹)

theorem qcg_44 {q : ℝ} (hq : 1 < q) :
    qint q 4 * qint q 4 = qint q 7 + qint q 5 + qint q 3 + qint q 1 := by
  have h0 : q ≠ 0 := by positivity
  have hd : q - q⁻¹ ≠ 0 := by
    have : q⁻¹ < q := lt_trans (inv_lt_one_of_one_lt₀ hq) hq
    linarith
  unfold qint
  rw [div_mul_div_comm, ← add_div, ← add_div, ← add_div,
    div_eq_div_iff (mul_ne_zero hd hd) hd]
  simp only [inv_pow]
  field_simp
  ring

theorem qcg_42 {q : ℝ} (hq : 1 < q) :
    qint q 4 * qint q 2 = qint q 5 + qint q 3 := by
  have h0 : q ≠ 0 := by positivity
  have hd : q - q⁻¹ ≠ 0 := by
    have : q⁻¹ < q := lt_trans (inv_lt_one_of_one_lt₀ hq) hq
    linarith
  unfold qint
  rw [div_mul_div_comm, ← add_div, div_eq_div_iff (mul_ne_zero hd hd) hd]
  simp only [inv_pow]
  field_simp
  ring

theorem qcg_22 {q : ℝ} (hq : 1 < q) :
    qint q 2 * qint q 2 = qint q 3 + qint q 1 := by
  have h0 : q ≠ 0 := by positivity
  have hd : q - q⁻¹ ≠ 0 := by
    have : q⁻¹ < q := lt_trans (inv_lt_one_of_one_lt₀ hq) hq
    linarith
  unfold qint
  rw [div_mul_div_comm, ← add_div, div_eq_div_iff (mul_ne_zero hd hd) hd]
  simp only [inv_pow]
  field_simp
  ring

end QOU.MTowerF10j
