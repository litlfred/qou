import Mathlib.Tactic
import Mathlib.Combinatorics.Enumerative.Catalan.Basic

/-!
# M_tower front F10j(b): identities behind the 3-cable coupler probe

Probe-side Lean for `computations/probes/mtower/f10j_cable_probe.py` (epic `qou-mfx2`, bean `qou-splp` (B)).

* `qint_restriction`: `[2][k] = [k+1] + [k−1]`. With the per-character Markov weights
  `w_[n−j,j] = [n−2j+1]/[2]ⁿ` this is the restriction identity `w_μ(n−1) = Σ_{λ = μ + box} w_λ(n)` of the
  convention-D trace on the 2-row (Temperley–Lieb) quotient.
* `tl_dims`: link-state dimensions `C(n,j) − C(n,j−1)` for `n = 6` (`1, 5, 9, 5`) and `n = 12`
  (`1, 11, 54, 154, 275, 297, 132`), with `Σ d² = Catalan n` (`132` and `208012`).
* `twist_contents`: content sums used for the full-twist eigenvalue `q^{2c(λ)}` on `S^λ`:
  `c[3] = 3`, `c[2,1] = 0`, `c[n−j, j] = (n−j)(n−j−1)/2 + j(j−1)/2 − j` at the values used.
-/

namespace QOU.MTowerF10jCable

/-- The symmetric q-integer, cleared of the denominator: `qn q k = q^k − q⁻¹^k`. -/
noncomputable def qn (q : ℝ) (k : ℕ) : ℝ := q ^ k - q⁻¹ ^ k

theorem qint_restriction {q : ℝ} (hq : q ≠ 0) (k : ℕ) :
    qn q 2 * qn q (k + 1) = (q - q⁻¹) * (qn q (k + 2) + qn q k) := by
  unfold qn
  have hqq : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  linear_combination (q ^ (k + 1) + q⁻¹ ^ (k + 1) - q * q⁻¹ ^ k - q⁻¹ * q ^ k) * hqq

theorem tl_dims :
    (List.range 4).map (fun j => Nat.choose 6 j - (if j = 0 then 0 else Nat.choose 6 (j - 1)))
      = [1, 5, 9, 5] ∧
    (List.range 7).map (fun j => Nat.choose 12 j - (if j = 0 then 0 else Nat.choose 12 (j - 1)))
      = [1, 11, 54, 154, 275, 297, 132] ∧
    1 ^ 2 + 5 ^ 2 + 9 ^ 2 + 5 ^ 2 = catalan 6 ∧
    1 ^ 2 + 11 ^ 2 + 54 ^ 2 + 154 ^ 2 + 275 ^ 2 + 297 ^ 2 + 132 ^ 2 = catalan 12 := by
  refine ⟨by decide, by decide, ?_, ?_⟩ <;> rw [catalan_eq_centralBinom_div] <;> decide

/-- Content sum of a two-row diagram `[a, b]` (rows of lengths `a ≥ b`): `Σ (col − row)`. -/
def content2 (a b : ℕ) : ℤ := (a * (a - 1) / 2 : ℕ) + ((b * (b - 1) / 2 : ℕ) : ℤ) - b

theorem twist_contents :
    content2 3 0 = 3 ∧ content2 2 1 = 0 ∧ content2 6 0 = 15 ∧ content2 5 1 = 9 ∧
      content2 4 2 = 5 ∧ content2 3 3 = 3 := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩

end QOU.MTowerF10jCable
