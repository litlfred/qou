import Mathlib.NumberTheory.Bernoulli
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Exact jet coefficients of the two-loop Bloch defect `ζ(3) − Li₃(e^{−x})`

Bean `qou-l4t2`. Form C of `α_EM` (`conj:alpha-em-two-loop-bloch-schwinger`, Carl's tap
2026-12-04: Form C is the conjecture, Form B its one-loop truncation) has the two-loop
coefficient `c₂ = [2]_q · Δ_{B₃}(q) / (π b₁)²` with the weight-three defect

  `Δ_{B₃}(q) = ζ(3) − Li₃(q⁻²) = Σ_{n ≥ 1} (1 − q^{−2n}) / n³`.

This file applies the method of the 4₁ tetrahedron jet (`QOU.Core.FourOneShapeDilogJet`,
PR #11408): write the defect as a jet in `x = 2 log q = 2ħ`, show every coefficient past the
logarithmic one is an **exact rational**, and show that half of them vanish by an inversion
parity. The analytic expansion (cited; see the `Transcendental` companion
`QOU.Transcendental.MassTheory.BlochDefectExactJet`) is

  `Δ(x) = ζ(2)·x + (x²/2)·(log x − 3/2) + Σ_{k ≥ 3} e_k x^k`,   `e_k = B_{k−2} / ((k−2)·k!)`,

for `0 < x < 2π`. It comes from `Δ'''(x) = 1/(eˣ − 1) = Σ_j B_j x^{j−1}/j!`, integrated three
times (`Δ(0) = 0`, `Δ'(0) = ζ(2)`, `Δ''(x) = log(1 − e^{−x})`).

## Results (no `ℝ`, no limit)

* `jetCoeff k = B_{k−2}/((k−2)·k!)` (Mathlib's `bernoulli`, `B₁ = −1/2`).
* `jetCoeff_third_deriv`: `k(k−1)(k−2)·e_k = B_{k−2}/(k−2)!` for `k ≥ 3`, i.e. the third
  derivative of the jet is the Bernoulli series of `1/(eˣ − 1)` with the pole removed.
* `jetCoeff_odd_eq_zero`: **inversion parity.** `e_k = 0` for odd `k ≥ 5`. The mechanism is
  that `x/(eˣ − 1) + x/2 = (x/2)·coth(x/2)` is even under the inversion `x ↦ −x`
  (`q ↦ q⁻¹`), the same mechanism as Faddeev's inversion relation for the 4₁ jet.
* `jetCoeff_three`, `_four`, `_six`: the explicit values `−1/12, 1/288, −1/86400`. In `ħ`
  (multiply by `2^k`, `hbar_coeffs`): `−2/3, 1/18, −1/1350`. The next ones (from the same
  formula, checked in the probe) are `1/39690` and `−1/850500` in `ħ`.

So the only non-rational inputs of `Δ_{B₃}` near `q = 1` are `ζ(2) = π²/6` and `log(2ħ)`.
`ζ(3)` cancels identically. No measured value enters this file.

-- Ref: [dlmf] NIST DLMF §25.12.12 (polylogarithm expansion about `z = 1`).
-- Ref: [lewin1981] L. Lewin, Polylogarithms and Associated Functions, North-Holland (1981), §7.
-- Ref: [zagier2007] D. Zagier, The dilogarithm function, in Frontiers in Number Theory, Physics and Geometry II (2007).
-/

set_option autoImplicit false

namespace QOU.Core.BlochDefectJet

open Nat

/-- The jet coefficient `e_k = B_{k−2} / ((k−2)·k!)` of `x^k` in `ζ(3) − Li₃(e^{−x})`,
meaningful for `k ≥ 3`. -/
def jetCoeff (k : ℕ) : ℚ := bernoulli (k - 2) / (((k - 2 : ℕ) : ℚ) * (k ! : ℚ))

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

/-- **Inversion parity.** `e_k = 0` for every odd `k ≥ 5`, because `B_n = 0` for odd `n ≥ 3`. -/
theorem jetCoeff_odd_eq_zero (k : ℕ) (hodd : Odd k) (hk : 5 ≤ k) : jetCoeff k = 0 := by
  unfold jetCoeff
  have hn : Odd (k - 2) := by
    obtain ⟨m, rfl⟩ := hodd
    exact ⟨m - 1, by omega⟩
  have h1 : k - 2 ≠ 1 := by omega
  rw [bernoulli_eq_bernoulli'_of_ne_one h1, bernoulli'_odd_eq_zero hn (by omega), zero_div]

/-- The even coefficients, `e_{2m+4} = B_{2m+2}/((2m+2)·(2m+4)!)`. -/
theorem jetCoeff_even (m : ℕ) :
    jetCoeff (2 * m + 4) =
      bernoulli (2 * m + 2) / (((2 * m + 2 : ℕ) : ℚ) * ((2 * m + 4) ! : ℚ)) := by
  unfold jetCoeff
  have : 2 * m + 4 - 2 = 2 * m + 2 := by omega
  rw [this]

theorem jetCoeff_three : jetCoeff 3 = -1 / 12 := by
  simp [jetCoeff, Nat.factorial]; norm_num

theorem jetCoeff_four : jetCoeff 4 = 1 / 288 := by
  have hB : bernoulli 2 = 1 / 6 := by
    rw [bernoulli_eq_bernoulli'_of_ne_one (by norm_num), bernoulli'_two]
  simp [jetCoeff, Nat.factorial, hB]; norm_num

theorem jetCoeff_six : jetCoeff 6 = -1 / 86400 := by
  have hB : bernoulli 4 = -1 / 30 := by
    rw [bernoulli_eq_bernoulli'_of_ne_one (by norm_num), bernoulli'_four]
  simp [jetCoeff, Nat.factorial, hB]; norm_num

/-- In `ħ = x/2`: the coefficients of `ħ^k` are `2^k e_k`. -/
theorem hbar_coeffs :
    (2 : ℚ) ^ 3 * jetCoeff 3 = -2 / 3 ∧ (2 : ℚ) ^ 4 * jetCoeff 4 = 1 / 18 ∧
      (2 : ℚ) ^ 6 * jetCoeff 6 = -1 / 1350 := by
  rw [jetCoeff_three, jetCoeff_four, jetCoeff_six]; norm_num

end QOU.Core.BlochDefectJet
