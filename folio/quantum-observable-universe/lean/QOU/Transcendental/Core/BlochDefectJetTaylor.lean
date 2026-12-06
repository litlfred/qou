import QOU.Core.BlochDefectJet
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith

/-!
# Taylor coefficients of the two-loop Bloch defect jet (ℚ-valued, algebraic)

Placed behind the Transcendental cut because `jetCoeff` inverts `k!` (divided-power ratchet; the
earlier move to Core stated the inversion over `ℚ`).

Bean `qou-l4t2`. Moved here from `QOU.Transcendental.Core.BlochDefectJet` (owner decision,
issue #11909, "Move algebra to Core"); names, namespace and statements are unchanged. Every
declaration is a statement about `ℚ`, Mathlib's `bernoulli` and `Nat.factorial`; none uses `ℝ`,
a limit or a transcendental function.

The divided-power file `QOU.Core.BlochDefectJet` states the jet
of `Δ_{B₃}(x) = ζ(3) − Li₃(e^{−x})` in divided powers, `Σ_{k ≥ 3} a_k x^[k]` with
`a_k = B_{k−2}/(k−2)`, and inverts no factorial. Reading `x^[k]` as `x^k/k!` gives the Taylor
coefficients

  `e_k = a_k / k! = B_{k−2} / ((k−2)·k!)`,

which the certified cut `QOU.Transcendental.MassTheory.BlochDefectExactJet` sums over `ℝ`.
Over `ℚ` the inversion of `k!` is a rational-field operation, so it is stated here in Core. The
archimedean step stays in the Transcendental layer: it is the reading of `x^[k]` as `x^k/k!`
over `ℝ` and the summation of the series there, which is
`QOU.Transcendental.MassTheory.BlochDefectExactJet` (owner, 2026-12-03: no factorial is
inverted before the archimedean layer; here the inverse stays inside `ℚ`).

* `jetCoeff_eq_dpJetCoeff_div`: `e_k = a_k / k!`.
* `jetCoeff_third_deriv`: `k(k−1)(k−2)·e_k = B_{k−2}/(k−2)!` for `k ≥ 3`.
* `jetCoeff_odd_eq_zero`: inversion parity, `e_k = 0` for odd `k ≥ 5`.
* `jetCoeff_three`, `_four`, `_six`: `−1/12, 1/288, −1/86400`; in `ħ = x/2` (`hbar_coeffs`):
  `−2/3, 1/18, −1/1350`.

-- Ref: [dlmf] NIST DLMF §25.12.12 (polylogarithm expansion about `z = 1`).
-- Ref: [lewin1981] L. Lewin, Polylogarithms and Associated Functions, North-Holland (1981), §7.
-/

set_option autoImplicit false

namespace QOU.Core.BlochDefectJet

open Nat

/-- The Taylor jet coefficient `e_k = B_{k−2} / ((k−2)·k!)` of `x^k` in `ζ(3) − Li₃(e^{−x})`,
meaningful for `k ≥ 3`. -/
def jetCoeff (k : ℕ) : ℚ := bernoulli (k - 2) / (((k - 2 : ℕ) : ℚ) * (k ! : ℚ))

/-- The Taylor coefficient is the divided-power coefficient over `k!`. -/
theorem jetCoeff_eq_dpJetCoeff_div (k : ℕ) : jetCoeff k = dpJetCoeff k / (k ! : ℚ) := by
  unfold jetCoeff dpJetCoeff
  rw [div_div]

/-- **Third derivative.** For `k ≥ 3`, `k(k−1)(k−2)·e_k = B_{k−2}/(k−2)!`: differentiating the
jet three times gives the Bernoulli series `Σ_j B_j x^{j−1}/j!` of `1/(eˣ − 1)`, `j ≥ 1`. -/
theorem jetCoeff_third_deriv (k : ℕ) (hk : 3 ≤ k) :
    (k : ℚ) * ((k - 1 : ℕ) : ℚ) * ((k - 2 : ℕ) : ℚ) * jetCoeff k =
      bernoulli (k - 2) / ((k - 2) ! : ℚ) := by
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 3 := ⟨k - 3, by omega⟩
  have e1 : j + 3 - 1 = j + 2 := by omega
  have e2 : j + 3 - 2 = j + 1 := by omega
  rw [e1, e2]
  unfold jetCoeff
  rw [e2]
  have hf : ((j + 3) ! : ℚ) = (j + 3) * (j + 2) * (j + 1 : ℕ) ! := by
    rw [Nat.factorial_succ, Nat.factorial_succ]; push_cast; ring
  rw [hf]
  have h1 : ((j + 1 : ℕ) : ℚ) ≠ 0 := by positivity
  have h2 : ((j + 1 : ℕ) ! : ℚ) ≠ 0 := by positivity
  have h3 : ((j + 3 : ℕ) : ℚ) ≠ 0 := by positivity
  have h4 : ((j + 2 : ℕ) : ℚ) ≠ 0 := by positivity
  push_cast at h1 h3 h4 ⊢
  field_simp

/-- **Inversion parity.** `e_k = 0` for every odd `k ≥ 5` (`dpJetCoeff_odd_eq_zero`). -/
theorem jetCoeff_odd_eq_zero (k : ℕ) (hodd : Odd k) (hk : 5 ≤ k) : jetCoeff k = 0 := by
  rw [jetCoeff_eq_dpJetCoeff_div, dpJetCoeff_odd_eq_zero k hodd hk, zero_div]

/-- The even coefficients, `e_{2m+4} = B_{2m+2}/((2m+2)·(2m+4)!)`. -/
theorem jetCoeff_even (m : ℕ) :
    jetCoeff (2 * m + 4) =
      bernoulli (2 * m + 2) / (((2 * m + 2 : ℕ) : ℚ) * ((2 * m + 4) ! : ℚ)) := by
  unfold jetCoeff
  have : 2 * m + 4 - 2 = 2 * m + 2 := by omega
  rw [this]

theorem jetCoeff_three : jetCoeff 3 = -1 / 12 := by
  rw [jetCoeff_eq_dpJetCoeff_div, dpJetCoeff_three]; simp [Nat.factorial]; norm_num

theorem jetCoeff_four : jetCoeff 4 = 1 / 288 := by
  rw [jetCoeff_eq_dpJetCoeff_div, dpJetCoeff_four]; simp [Nat.factorial]; norm_num

theorem jetCoeff_six : jetCoeff 6 = -1 / 86400 := by
  rw [jetCoeff_eq_dpJetCoeff_div, dpJetCoeff_six]; simp [Nat.factorial]; norm_num

/-- In `ħ = x/2`: the coefficients of `ħ^k` are `2^k e_k`. -/
theorem hbar_coeffs :
    (2 : ℚ) ^ 3 * jetCoeff 3 = -2 / 3 ∧ (2 : ℚ) ^ 4 * jetCoeff 4 = 1 / 18 ∧
      (2 : ℚ) ^ 6 * jetCoeff 6 = -1 / 1350 := by
  rw [jetCoeff_three, jetCoeff_four, jetCoeff_six]; norm_num

/-- The level-`i` coefficients `c i m = e_{2m+4}·(2m+4)⋯(2m+5−i)` of the `i`-fold derivative of the
jet, over `ℚ` (the real series of `BlochDefectJetAssembly` is their cast). -/
def lcQ : ℕ → ℕ → ℚ
  | 0, m => jetCoeff (2 * m + 4)
  | i + 1, m => lcQ i m * ((2 * m + (4 - i) : ℕ) : ℚ)

/-- Third level: `c₃ m = B_{2m+2}/(2m+2)!`. -/
theorem lcQ_three (m : ℕ) : lcQ 3 m = bernoulli (2 * m + 2) / ((2 * m + 2) ! : ℚ) := by
  have h := jetCoeff_third_deriv (2 * m + 4) (by omega)
  have e1 : 2 * m + 4 - 1 = 2 * m + 3 := by omega
  have e2 : 2 * m + 4 - 2 = 2 * m + 2 := by omega
  rw [e1, e2] at h
  simp only [lcQ]
  rw [show 4 - 0 = 4 by rfl, show 4 - 1 = 3 by rfl, show 4 - 2 = 2 by rfl, ← h]
  ring

/-- The levels grow in absolute value: `|c_i| ≤ |c₃|` for `i ≤ 3`. -/
theorem abs_lcQ_le (i m : ℕ) (hi : i ≤ 3) : |lcQ i m| ≤ |lcQ 3 m| := by
  have step : ∀ i, i < 3 → |lcQ i m| ≤ |lcQ (i + 1) m| := by
    intro i hi
    simp only [lcQ]
    rw [abs_mul, Nat.abs_cast]
    have : (1 : ℚ) ≤ ((2 * m + (4 - i) : ℕ) : ℚ) := by exact_mod_cast (by omega : 1 ≤ 2 * m + (4 - i))
    nlinarith [abs_nonneg (lcQ i m)]
  interval_cases i
  · exact (step 0 (by norm_num)).trans ((step 1 (by norm_num)).trans (step 2 (by norm_num)))
  · exact (step 1 (by norm_num)).trans (step 2 (by norm_num))
  · exact step 2 (by norm_num)
  · exact le_rfl

end QOU.Core.BlochDefectJet
