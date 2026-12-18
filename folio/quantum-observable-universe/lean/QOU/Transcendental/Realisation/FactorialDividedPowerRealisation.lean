import QOU.Core.BlochDefectJet
import QOU.Core.PolylogZetaNeg
import QOU.Core.QWalkBesselAlgebra
import Mathlib.Data.Real.Basic
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic

/-!
# QOU.Transcendental.Realisation.FactorialDividedPowerRealisation — `x^[k] ↦ x^k / k!` readings

The archimedean / rational factorial-division readings of three Core divided-power series
(`BlochDefectJet`, `PolylogZetaNeg`, `QWalkBesselAlgebra`), consolidated on the `Realisation/`
surface (tiny-Transcendental layout, owner card 2026-12-04; bean `qou-tnz0`). Pre-archimedean
`QOU/Core/` modules state divided powers without inverting `k!`; this module realises `x^[k]`
as `x^k / k!` over `ℚ` and `ℝ`, preserving the original namespaces and declaration names.
-/

set_option autoImplicit false

namespace QOU.Core.BlochDefectJet

open scoped Nat

/-- The Taylor jet coefficient `e_k = B_{k−2} / ((k−2)·k!)` of `x^k` in `ζ(3) − Li₃(e^{−x})`,
meaningful for `k ≥ 3`. -/
def jetCoeff (k : ℕ) : ℚ := bernoulli (k - 2) / (((k - 2 : ℕ) : ℚ) * (k ! : ℚ))

/-- The Taylor coefficient is the divided-power coefficient over `k!`. -/
theorem jetCoeff_eq_dpJetCoeff_div (k : ℕ) : jetCoeff k = dpJetCoeff k / (k ! : ℚ) := by
  unfold jetCoeff dpJetCoeff
  rw [div_div]

/-- **Third derivative.** For `k ≥ 3`, `k(k−1)(k−2)·e_k = B_{k−2}/(k−2)!`. -/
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

end QOU.Core.BlochDefectJet

namespace Polylog.BernoulliJet

/-- The `m`-th tail term `ζ(−m) (−x)^{m+s}/(m+s)!`. -/
noncomputable def tailTerm (s : ℕ) (x : ℝ) (m : ℕ) : ℝ :=
  (zetaNeg m : ℝ) * (-x) ^ (m + s) / ((m + s).factorial : ℝ)

/-- At `x = 0` every tail term of weight `s + 1 ≥ 1` vanishes. -/
theorem tailTerm_succ_zero (s m : ℕ) : tailTerm (s + 1) 0 m = 0 := by
  simp [tailTerm]

/-- The odd-index tail terms of `T₀`: `tailTerm 0 x (2i+1) = B_{2i+2} x^{2i+1}/(2i+2)!`. -/
theorem tailTerm_zero_odd (x : ℝ) (i : ℕ) :
    tailTerm 0 x (2 * i + 1) =
      (bernoulli (2 * i + 2) : ℝ) / ((2 * i + 2).factorial : ℝ) * x ^ (2 * i + 1) := by
  unfold tailTerm zetaNeg
  have ho : Odd (2 * i + 1) := ⟨i, rfl⟩
  rw [add_zero, show 2 * i + 1 + 1 = 2 * i + 2 by ring,
    show (2 * i + 2).factorial = (2 * i + 2) * (2 * i + 1).factorial from Nat.factorial_succ _]
  push_cast
  rw [ho.neg_pow]; simp only [one_pow]
  have : ((2 * i + 1).factorial : ℝ) ≠ 0 := by exact_mod_cast Nat.factorial_ne_zero _
  have he : (-1 : ℝ) ^ (2 * i) = 1 := Even.neg_one_pow ⟨i, by ring⟩
  field_simp
  linear_combination ((bernoulli (2 * i + 2) : ℝ) * x * x ^ (2 * i) * 2 * ((i : ℝ) + 1)) * he

end Polylog.BernoulliJet

namespace QOU.Transcendental.MassTheory.QWalkHeatKernel

open scoped Nat

/-- The `k`-th term of `I_n(2t)`: `t^{2k+n} / (k! (k+n)!)`. -/
noncomputable def besselTerm (n : ℕ) (t : ℝ) (k : ℕ) : ℝ :=
  t ^ (2 * k + n) / ((k ! : ℝ) * ((k + n) ! : ℝ))

/-- The fibre term equals `qⁿ zⁿ` times the Bessel term. -/
theorem fibre_term (q t z : ℝ) (hq : q ≠ 0) (hz : z ≠ 0) (n : ℤ) (m : ℕ) :
    (t * q * z) ^ (m + n.toNat) / ((m + n.toNat) ! : ℝ) *
        ((t * q⁻¹ * z⁻¹) ^ (m + (-n).toNat) / ((m + (-n).toNat) ! : ℝ)) =
      q ^ n * z ^ n * besselTerm n.natAbs t m := by
  unfold besselTerm
  have hm : ((m ! : ℝ)) ≠ 0 := by positivity
  cases n with
  | ofNat n =>
    have e1 : (Int.ofNat n).toNat = n := rfl
    have e2 : (-(Int.ofNat n)).toNat = 0 := by
      show (-(n : ℤ)).toNat = 0; simp
    have e3 : (Int.ofNat n).natAbs = n := rfl
    rw [e1, e2, e3, add_zero]
    simp only [Int.ofNat_eq_coe, zpow_natCast]
    have hk : (((m + n) ! : ℕ) : ℝ) ≠ 0 := by positivity
    simp only [mul_pow, inv_pow]
    field_simp
    ring
  | negSucc n =>
    have e1 : (Int.negSucc n).toNat = 0 := rfl
    have e2 : (-(Int.negSucc n)).toNat = n + 1 := by omega
    have e3 : (Int.negSucc n).natAbs = n + 1 := rfl
    rw [e1, e2, e3, add_zero, zpow_negSucc, zpow_negSucc]
    have hk : (((m + (n + 1)) ! : ℕ) : ℝ) ≠ 0 := by positivity
    simp only [mul_pow, inv_pow]
    field_simp
    ring

end QOU.Transcendental.MassTheory.QWalkHeatKernel
