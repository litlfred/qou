import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# Where can the q⁻² of the β cell come from? (pass 9B, scope a)

Pure algebra over a generic commutative ring, no measured value. `qi` is the inverse of `q`
(`q * qi = 1`), `h = q − qi`. The 2-dimensional representation of H₃(q) is
`T0 = [[q, 1], [0, −qi]]`, `T1 = [[−qi, 0], [1, q]]`, so `T1⁻¹ = T1 − h = [[−q, 0], [1, qi]]` and
the vertex word `V = σ₀σ₁⁻¹ = T0·T1⁻¹ = [[1 − q², qi], [−qi, −qi²]]`. Entries are written out.

* `T0_hecke_11`, `T0_hecke_12`, `T0_hecke_22`: the entries of `T0² = h·T0 + 1`.
* `T1_mul_T1inv_*`: `T1·(T1 − h) = 1`, entrywise.
* `V_entry_*`: the entries of `T0·T1⁻¹`.
* `trace_V`: `tr V = −1 − h²`. `det_V`: `det V = 1`.
* `trace_V_bar`: the trace is unchanged by `q ↔ qi` (the spectral data of V carry no handedness).
* `qtr_V`: `[4]·1 + [2]·tr V = [2]` (quantum trace on V^{⊗3}, unknot closure).
* `hecke_ratio`: `λ₋ = −qi²·λ₊` for the Hecke eigenvalues `λ₊ = q`, `λ₋ = −qi`.
* `oneSidedL_sq`, `oneSidedR_sq`, `oneSided_mul`: with `J² = 1`, `(qi·J)² = qi²`, `(q·J)² = q²`,
  `(qi·J)(q·J) = 1`.
* `dirac_split_mismatch`: no single scalar maps V's split `(1, −h)` onto 𝒟's split `(qi, 1 − qi)`
  unless `(q − 1)(2q + 1) = 0`.

-- Ref: [leitner2026] docs/audits/2026-12-07-neutron-static-reading.md §pass 9B
-/

namespace QOU.Nuclear.NeutronQInvTwo

variable {R : Type*} [CommRing R]

theorem T0_hecke_11 (q qi : R) (hqi : q * qi = 1) : q * q + 1 * 0 = (q - qi) * q + 1 := by
  linear_combination hqi

theorem T0_hecke_12 (q qi : R) : q * 1 + 1 * (-qi) = (q - qi) * 1 := by ring

theorem T0_hecke_22 (q qi : R) (hqi : q * qi = 1) :
    0 * 1 + (-qi) * (-qi) = (q - qi) * (-qi) + 1 := by
  linear_combination hqi

theorem T1_mul_T1inv_11 (q qi : R) (hqi : q * qi = 1) : (-qi) * (-q) + 0 * 1 = 1 := by
  linear_combination hqi

theorem T1_mul_T1inv_21 (q : R) : 1 * (-q) + q * 1 = 0 := by ring

theorem T1_mul_T1inv_22 (q qi : R) (hqi : q * qi = 1) : 1 * 0 + q * qi = 1 := by
  linear_combination hqi

theorem T1inv_eq_sub (q qi : R) : (-qi) - (q - qi) = -q ∧ q - (q - qi) = qi := by
  constructor <;> ring

theorem V_entry_11 (q : R) : q * (-q) + 1 * 1 = 1 - q ^ 2 := by ring
theorem V_entry_12 (q qi : R) : q * 0 + 1 * qi = qi := by ring
theorem V_entry_21 (q qi : R) : 0 * (-q) + (-qi) * 1 = -qi := by ring
theorem V_entry_22 (qi : R) : 0 * 0 + (-qi) * qi = -qi ^ 2 := by ring

theorem trace_V (q qi : R) (hqi : q * qi = 1) :
    (1 - q ^ 2) + (-qi ^ 2) = -1 - (q - qi) ^ 2 := by
  linear_combination -2 * hqi

theorem det_V (q qi : R) (hqi : q * qi = 1) : (1 - q ^ 2) * (-qi ^ 2) - qi * (-qi) = 1 := by
  linear_combination (q * qi + 1) * hqi

theorem trace_V_bar (q qi : R) : (1 - q ^ 2) + (-qi ^ 2) = (1 - qi ^ 2) + (-q ^ 2) := by ring

theorem qtr_V (q qi : R) (hqi : q * qi = 1) :
    (q ^ 3 + q + qi + qi ^ 3) * 1 + (q + qi) * ((1 - q ^ 2) + (-qi ^ 2)) = q + qi := by
  linear_combination (-qi - q) * hqi

theorem hecke_ratio (q qi : R) (hqi : q * qi = 1) : -qi = -qi ^ 2 * q := by
  linear_combination qi * hqi

theorem oneSidedL_sq (qi J : R) (hJ : J * J = 1) : (qi * J) * (qi * J) = qi ^ 2 := by
  linear_combination qi ^ 2 * hJ

theorem oneSidedR_sq (q J : R) (hJ : J * J = 1) : (q * J) * (q * J) = q ^ 2 := by
  linear_combination q ^ 2 * hJ

theorem oneSided_mul (q qi J : R) (hqi : q * qi = 1) (hJ : J * J = 1) :
    (qi * J) * (q * J) = 1 := by
  linear_combination q * qi * hJ + hqi

theorem dirac_split_mismatch (q qi c : R) (hqi : q * qi = 1) (hc : c = qi)
    (hs : c * (-(q - qi)) = 1 - qi) : (q - 1) * (2 * q + 1) = 0 := by
  rw [hc] at hs
  linear_combination (-q ^ 2) * hs + (q * qi + 1 - q ^ 2 + q) * hqi

end QOU.Nuclear.NeutronQInvTwo
