import Mathlib.NumberTheory.Bernoulli
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Exact jet of the two-loop Bloch defect `ζ(3) − Li₃(e^{−x})`, in divided powers

Bean `qou-l4t2`. Form C of `α_EM` (`conj:alpha-em-two-loop-bloch-schwinger`, Carl's tap
2026-12-04: Form C is the conjecture, Form B its one-loop truncation) has the two-loop
coefficient `c₂ = [2]_q · Δ_{B₃}(q) / (π b₁)²` with the weight-three defect

  `Δ_{B₃}(q) = ζ(3) − Li₃(q⁻²) = Σ_{n ≥ 1} (1 − q^{−2n}) / n³`.

This file applies the method of the 4₁ tetrahedron jet (`QOU.Core.FourOneShapeDilogJet`,
PR #11408): write the defect as a jet in `x = 2 log q = 2ħ`, show every coefficient past the
logarithmic one is an **exact rational**, and show that half of them vanish by an inversion
parity. The analytic expansion (cited; see the `Transcendental` companion
`QOU.Transcendental.MassTheory.BlochDefectExactJet`) is

  `Δ(x) = ζ(2)·x + (x²/2)·(log x − 3/2) + Σ_{k ≥ 3} a_k x^[k]`,   `a_k = B_{k−2} / (k−2)`,

for `0 < x < 2π`, with the divided powers `x^[k]` (`x^[k] = x^k/k!` over a `ℚ`-algebra). It
comes from `Δ'''(x) = 1/(eˣ − 1) = 1/x + Σ_{j ≥ 1} (B_j/j) x^[j−1]`, integrated three times
(`Δ(0) = 0`, `Δ'(0) = ζ(2)`, `Δ''(x) = log(1 − e^{−x})`). Divided powers are the derivative
shift `(x^[k])' = x^[k−1]`, so the third derivative is read off without a factorial.

**Divided-power form (owner, 2026-12-03).** No factorial is inverted in this file. The
Taylor coefficients `e_k = a_k / k!` are the archimedean step and live behind the boundary,
in `QOU.Transcendental.Core.BlochDefectJet`.

## Results (no `ℝ`, no limit, no factorial in a denominator)

* `dpJetCoeff k = B_{k−2}/(k−2)` (Mathlib's `bernoulli`, `B₁ = −1/2`), the coefficient of
  `x^[k]`.
* `dpJetCoeff_third_deriv`: `(k−2)·a_k = B_{k−2}` for `k ≥ 3`, i.e. the third divided-power
  derivative of the jet is the Bernoulli series of `1/(eˣ − 1)` with the pole removed.
* `dpJetCoeff_odd_eq_zero`: **inversion parity.** `a_k = 0` for odd `k ≥ 5`. The mechanism
  is that `x/(eˣ − 1) + x/2 = (x/2)·coth(x/2)` is even under the inversion `x ↦ −x`
  (`q ↦ q⁻¹`), the same mechanism as Faddeev's inversion relation for the 4₁ jet.
* `dpJetCoeff_three`, `_four`, `_six`: `−1/2, 1/12, −1/120`.

So the only non-rational inputs of `Δ_{B₃}` near `q = 1` are `ζ(2) = π²/6` and `log(2ħ)`.
`ζ(3)` cancels identically. No measured value enters this file.

-- Ref: [dlmf] NIST DLMF §25.12.12 (polylogarithm expansion about `z = 1`).
-- Ref: [lewin1981] L. Lewin, Polylogarithms and Associated Functions, North-Holland (1981), §7.
-- Ref: [zagier2007] D. Zagier, The dilogarithm function, in Frontiers in Number Theory, Physics and Geometry II (2007).
-/

set_option autoImplicit false

namespace QOU.Core.BlochDefectJet

/-- The divided-power jet coefficient `a_k = B_{k−2} / (k−2)`: the coefficient of `x^[k]` in
`ζ(3) − Li₃(e^{−x})`, meaningful for `k ≥ 3`. -/
def dpJetCoeff (k : ℕ) : ℚ := bernoulli (k - 2) / ((k - 2 : ℕ) : ℚ)

/-- **Third derivative.** For `k ≥ 3`, `(k−2)·a_k = B_{k−2}`: the third divided-power
derivative of the jet is the Bernoulli series `Σ_{j ≥ 1} (B_j/j) x^[j−1]` of `1/(eˣ − 1)`
(pole removed), `j = k − 2`. -/
theorem dpJetCoeff_third_deriv (k : ℕ) (hk : 3 ≤ k) :
    ((k - 2 : ℕ) : ℚ) * dpJetCoeff k = bernoulli (k - 2) := by
  have h : ((k - 2 : ℕ) : ℚ) ≠ 0 := by
    have : k - 2 ≠ 0 := by omega
    exact_mod_cast this
  unfold dpJetCoeff
  exact mul_div_cancel₀ _ h

/-- **Inversion parity.** `a_k = 0` for every odd `k ≥ 5`, because `B_n = 0` for odd `n ≥ 3`. -/
theorem dpJetCoeff_odd_eq_zero (k : ℕ) (hodd : Odd k) (hk : 5 ≤ k) : dpJetCoeff k = 0 := by
  unfold dpJetCoeff
  have hn : Odd (k - 2) := by
    obtain ⟨m, rfl⟩ := hodd
    exact ⟨m - 1, by omega⟩
  have h1 : k - 2 ≠ 1 := by omega
  rw [bernoulli_eq_bernoulli'_of_ne_one h1, bernoulli'_eq_zero_of_odd hn (by omega), zero_div]

/-- The even coefficients, `a_{2m+4} = B_{2m+2}/(2m+2)`. -/
theorem dpJetCoeff_even (m : ℕ) :
    dpJetCoeff (2 * m + 4) = bernoulli (2 * m + 2) / ((2 * m + 2 : ℕ) : ℚ) := by
  unfold dpJetCoeff
  have : 2 * m + 4 - 2 = 2 * m + 2 := by omega
  rw [this]

theorem dpJetCoeff_three : dpJetCoeff 3 = -1 / 2 := by
  simp [dpJetCoeff]

theorem dpJetCoeff_four : dpJetCoeff 4 = 1 / 12 := by
  have hB : bernoulli 2 = 1 / 6 := by
    rw [bernoulli_eq_bernoulli'_of_ne_one (by norm_num), bernoulli'_two]
  simp [dpJetCoeff, hB]; norm_num

theorem dpJetCoeff_six : dpJetCoeff 6 = -1 / 120 := by
  have hB : bernoulli 4 = -1 / 30 := by
    rw [bernoulli_eq_bernoulli'_of_ne_one (by norm_num), bernoulli'_four]
  simp [dpJetCoeff, hB]; norm_num

end QOU.Core.BlochDefectJet
