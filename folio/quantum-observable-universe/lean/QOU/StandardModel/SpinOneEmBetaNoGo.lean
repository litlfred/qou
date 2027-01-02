import Mathlib.Algebra.Ring.Parity
import Mathlib.Tactic.Ring

/-!
# Parity No-Go for Spin-1/2 + Spin-1 Electromagnetic Vacuum Polarization Cancellation

Formalizes Lead D1 of `docs/audits/2027-01-02-fsc-derivation-all-leads-synthesis.md`
(`docs/audits/scripts/fsc_lead_c_d_spectral_monopole_running.py`).

For a generic QOU matter spectrum with colour rank `r_V`, `N_g` fermion generations
(`∑_{Dirac, 1 gen} N_c Q² = (r_V + 1)² / (2 r_V)`), `n_W` charged spin-1 bosons (`W^±`),
and `n_H` charged scalars, the 1-loop electromagnetic beta-function coefficient satisfies

    π · β₀^EM(r_V, N_g, n_W, n_H) = N_g (r_V + 1)² / (3 r_V) - (7/2) n_W + (1/6) n_H.

Clearing the denominator `6 r_V` gives the exact integer numerator

    emBetaNum r_V N_g n_W n_H = 2 N_g (r_V + 1)² - 21 n_W r_V + n_H r_V.

## Main results

* `eight_dvd_two_mul_sq_of_odd` (`ℤ` and `ℕ`): for every odd colour rank `r_V`,
  `8 ∣ 2 N_g (r_V + 1)²`.
* `spin_one_em_beta_ne_zero_of_odd` (`ℕ` and `ℤ`): for every odd `r_V` and every `N_g`,
  `2 N_g (r_V + 1)² ≠ 21 r_V` (LHS is divisible by 8, RHS is odd), so `emBetaNum r_V N_g 1 0 ≠ 0`.
* `spin_one_em_beta_ne_zero_of_odd_nW`: the same parity obstruction holds for any odd `n_W`.
* `sm_em_beta_num_eq` and `sm_em_beta_num_pos`: in the Standard Model (`r_V = 3, N_g = 3, n_W = 1`),
  `emBetaNum 3 3 1 0 = 96 - 63 = 33 > 0` (`π · β₀^EM = 11/6 > 0`), and adding `n_H ≥ 0` charged
  scalars yields `33 + 3 n_H > 0` (strictly screening even with `W^±`).
* `sm_em_beta_screening_of_two_le_gen`: for `r_V = 3, n_W = 1, n_H ≥ 0`, `emBetaNum 3 N_g 1 n_H > 0`
  for every `N_g ≥ 2`, while at `N_g = 1, n_H = 0` it equals `-31` (anti-screening).

## Base ring (§7c)

Pure `ℕ` and `ℤ` arithmetic; no `ℝ`, `ℚ`, or empirical input values.

-- Ref: [peskin1995] Ch. 16; `docs/audits/2027-01-02-fsc-derivation-all-leads-synthesis.md` §4.1
-/

namespace QOU.StandardModel.SpinOneEmBetaNoGo

/-- Cleared integer numerator `6 r_V · (π · β₀^EM)` for `r_V` colours, `N_g` generations,
`n_W` charged spin-1 bosons (`W^±`), and `n_H` charged scalars. -/
def emBetaNum (rV N_g nW nH : ℤ) : ℤ :=
  2 * N_g * (rV + 1) ^ 2 - 21 * nW * rV + nH * rV

/-- For every odd integer `r_V`, `8` divides `2 N_g (r_V + 1)²`. -/
theorem eight_dvd_two_mul_sq_of_odd_int {rV : ℤ} (hr : Odd rV) (N_g : ℤ) :
    (8 : ℤ) ∣ 2 * N_g * (rV + 1) ^ 2 := by
  rcases hr with ⟨k, rfl⟩
  refine ⟨N_g * (k + 1) ^ 2, ?_⟩
  ring

/-- Natural-number form: for every odd `r_V : ℕ` and every `N_g : ℕ`,
`8 ∣ 2 * N_g * (r_V + 1) ^ 2`. -/
theorem eight_dvd_two_mul_sq_of_odd_nat {rV : ℕ} (hr : Odd rV) (N_g : ℕ) :
    8 ∣ 2 * N_g * (rV + 1) ^ 2 := by
  rcases hr with ⟨k, rfl⟩
  refine ⟨N_g * (k + 1) ^ 2, ?_⟩
  ring

/-- **Parity No-Go (general odd `r_V`, odd `n_W`, over `ℤ`).**
No odd colour rank `r_V` and odd spin-1 multiplicity `n_W` can cancel the fermion EM
vacuum-polarization logarithm: `2 N_g (r_V + 1)²` is divisible by `8`, whereas `21 n_W r_V`
is odd. -/
theorem spin_one_em_beta_ne_zero_of_odd_nW {rV nW : ℤ} (hr : Odd rV) (hnW : Odd nW) (N_g : ℤ) :
    2 * N_g * (rV + 1) ^ 2 ≠ 21 * nW * rV := by
  intro h
  have heven : Even (2 * N_g * (rV + 1) ^ 2) := by
    obtain ⟨m, hm⟩ := eight_dvd_two_mul_sq_of_odd_int hr N_g
    exact ⟨4 * m, by omega⟩
  have hodd : Odd (21 * nW * rV) :=
    ((by decide : Odd (21 : ℤ)).mul hnW).mul hr
  rw [h] at heven
  exact (Int.not_even_iff_odd.mpr hodd) heven

/-- **Parity No-Go (`n_W = 1`, over `ℤ`).** For every odd `r_V : ℤ` and every `N_g : ℤ`,
`2 N_g (r_V + 1)² ≠ 21 r_V`. -/
theorem spin_one_em_beta_ne_zero_of_odd_int {rV : ℤ} (hr : Odd rV) (N_g : ℤ) :
    2 * N_g * (rV + 1) ^ 2 ≠ 21 * rV := by
  simpa using spin_one_em_beta_ne_zero_of_odd_nW hr odd_one N_g

/-- **Parity No-Go (`n_W = 1`, over `ℕ`).** For every odd colour rank `r_V : ℕ` and every
generation count `N_g : ℕ`, `2 * N_g * (r_V + 1) ^ 2 ≠ 21 * r_V`. -/
theorem spin_one_em_beta_ne_zero_of_odd {rV : ℕ} (hr : Odd rV) (N_g : ℕ) :
    2 * N_g * (rV + 1) ^ 2 ≠ 21 * rV := by
  intro h
  have h8 := eight_dvd_two_mul_sq_of_odd_nat hr N_g
  rw [h] at h8
  have h2 : 2 ∣ 21 * rV := dvd_trans (by decide : 2 ∣ 8) h8
  have hodd : Odd (21 * rV) := (by decide : Odd (21 : ℕ)).mul hr
  exact (Nat.not_even_iff_odd.mpr hodd) (even_iff_two_dvd.mpr h2)

/-- Equivalent cleared-numerator form: `emBetaNum r_V N_g 1 0 ≠ 0` for all odd `r_V` and all `N_g`. -/
theorem em_beta_num_ne_zero_of_odd {rV : ℤ} (hr : Odd rV) (N_g : ℤ) :
    emBetaNum rV N_g 1 0 ≠ 0 := by
  unfold emBetaNum
  intro h
  exact spin_one_em_beta_ne_zero_of_odd_int hr N_g (by omega)

/-- **Standard Model specialization (`r_V = 3, N_g = 3, n_W = 1, n_H = 0`).**
`emBetaNum 3 3 1 0 = 96 - 63 = 33`, corresponding to `π · β₀^EM = 33 / 18 = 11 / 6 > 0`. -/
theorem sm_em_beta_num_eq : emBetaNum 3 3 1 0 = 33 := by
  decide

/-- Natural-number form of the Standard Model specialization: `2 * 3 * (3 + 1)^2 - 21 * 3 = 33 > 0`. -/
theorem sm_em_beta_num_nat_pos : 21 * 3 < 2 * 3 * (3 + 1) ^ 2 ∧
    2 * 3 * (3 + 1) ^ 2 - 21 * 3 = 33 := by
  decide

/-- Adding `n_H ≥ 0` charged scalars to the Standard Model keeps the EM beta numerator
strictly positive (`33 + 3 n_H > 0`, strictly screening even with `W^±`). -/
theorem sm_em_beta_num_with_scalars_pos {nH : ℤ} (hnH : 0 ≤ nH) :
    emBetaNum 3 3 1 nH = 33 + 3 * nH ∧ 0 < emBetaNum 3 3 1 nH := by
  unfold emBetaNum
  omega

/-- For `r_V = 3`, `n_W = 1`, `n_H ≥ 0`, the EM beta numerator is strictly screening (`> 0`)
for every `N_g ≥ 2`, while at `N_g = 1, n_H = 0` it is anti-screening (`-31 < 0`). -/
theorem sm_em_beta_screening_of_two_le_gen {N_g nH : ℤ} (hNg : 2 ≤ N_g) (hnH : 0 ≤ nH) :
    0 < emBetaNum 3 N_g 1 nH := by
  unfold emBetaNum
  omega

theorem sm_em_beta_one_gen_antiscreening : emBetaNum 3 1 1 0 = -31 := by
  decide

end QOU.StandardModel.SpinOneEmBetaNoGo
