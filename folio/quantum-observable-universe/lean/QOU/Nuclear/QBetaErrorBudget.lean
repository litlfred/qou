import QOU.Nuclear.FlavourWeightSplit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Data.Real.Basic

/-!
# Error budget of the scored `Q_β`: the whole cell is `m_e · R(q)` with `R(1) = 3/4`

Thread "Find where the n–p mass error comes from", 2026-11-21. Audit:
`docs/audits/2026-11-21-qbeta-np-error-budget.md`. Probe:
`computations/probes/qbeta_error_budget/qbeta_error_budget_probe.py`.

## The cell being audited

Owner ruling 2026-11-20 (D1 = A, D2 = Q_β): the scored `Q_β` is
`E₀^full · |ε_flavour(V³)|`, with `ε_flavour` the `T³`-split of the convention-D quantum trace
(`FlavourWeightSplit`) and `E₀^full = m_e / (q(q−1)) / (1 − ℏ_q²)`, `ℏ_q = 1 − q⁻¹`
(`computations/qbeta/qbeta_e0.py`, `canonical`). Then `m_n − m_p = Q_β + m_e` is kinematics.
Here every quantity is divided by `m_e`, so no dimensionful number and no empirical value appears.

## What is proved

1. `e0_mul_h`: `(1/(q(q−1)))·(q − q⁻¹) = (q+1)/q²`. The `1/h`-size scale `E₀` and the `h`-size
   flavour split cancel. So the pin `q₀` and the form of `E₀` enter `Q_β` only through an `O(1)`
   rational function of `q`, not through a large lever.
2. `qbetaOverMe_eq`: the scored cell divided by `m_e` is the single rational function
   `R(q) = −(q+1)·P(q) / (q³ (2q−1) (q²+1)³)`, `P` the polynomial of `FlavourWeightSplit`.
3. `rClosed_one`: `R(1) = 3/4`. In the `q → 1` limit the cell is `2 · 3 · (1/8)`: the `2` is
   `lim (q−q⁻¹)/(q−1)`, the `3` is the trace of `V³|_{q=1} = id` on the 3-dim weight space
   (`tau_V3_one`), the `1/8` is the global `[2]³` normalisation.
4. `rClosed_le_three_quarters`: `R(q) ≤ 3/4` for **every** real `q ≥ 1`. The proof writes
   `3/4 − R(q) = (q−1)·N(q) / (4 q³ (2q−1)(q²+1)³)` and `N(1+t)` has only positive coefficients.

## What this means (scope (b), invariant: the inequality in item 4)

Within this functional — the `T³` split of the `[2]³`-normalised trace of `V³`, times the
tower-summed `E₀` — no value of the pin, no `E₀` tower truncation and no other `q` can give
`Q_β > (3/4)·m_e`. The missing factor is therefore not a `q`-correction: at least the factor
`(Q_β^target/m_e)/(3/4)` has to come from a link that survives `q → 1` (the counting `3/8`, the
`2`, or the identification of the cell with `Q_β`). The comparison number itself is in the audit,
not here.

## What is NOT claimed

* Nothing about which link is wrong. This file bounds the cell; it does not repair it.
* That `E₀` or the tower series are derived. `E₀`'s form is `rem:energy-scale-planck`; the tower
  factor `1/(1−ℏ_q²)` is canonical by ruling, its series open (bean `qou-y3bm`).
-/

noncomputable section

namespace QOU.QBeta.QBetaErrorBudget

open QOU.QBeta.FlavourWeightSplit
open QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm

/-! ## Interaction functionals over a ring: only first order in `q − 1` survives at `q = 1`

Over any commutative ring, with `q · q' = 1` and `q − 1`, `2q − 1` units. The field statements
`e0Tower_mul_sub_one`, `e0Tower_mul_order_two` (end of `Generic`) are the case `q' = q⁻¹`. -/

section Interaction

variable {R : Type*} [CommRing R]

/-- Ring form of `e0TowerOverMe`: `1 · (q(q−1))⁻¹ · (1 − (1 − q')²)⁻¹` with `Ring.inverse`. -/
noncomputable def e0TowerOverMeR (q qi : R) : R :=
  1 * Ring.inverse (q * (q - 1)) * Ring.inverse (1 - (1 - qi) ^ 2)

/-- **`E₀^full · (q − 1) = q · (2q − 1)⁻¹`**, ring form. -/
theorem e0Tower_mul_sub_oneR (q qi : R) (hq : q * qi = 1) (hq1 : IsUnit (q - 1))
    (h2 : IsUnit (2 * q - 1)) :
    e0TowerOverMeR q qi * (q - 1) = q * Ring.inverse (2 * q - 1) := by
  have hT : 1 - (1 - qi) ^ 2 = qi ^ 2 * (2 * q - 1) := by linear_combination (-2 * qi) * hq
  have hqi : IsUnit qi := IsUnit.of_mul_eq_one_right (b := qi) q hq
  have hqU : IsUnit q := IsUnit.of_mul_eq_one (a := q) qi hq
  have eA := Ring.mul_inverse_cancel _ (hqU.mul hq1)
  have eB := Ring.mul_inverse_cancel _ ((hqi.pow 2).mul h2)
  have eC := Ring.mul_inverse_cancel _ h2
  unfold e0TowerOverMeR
  rw [hT]
  have h1 : Ring.inverse (q * (q - 1)) * (q - 1) = qi := by
    linear_combination (-(Ring.inverse (q * (q - 1)) * (q - 1))) * hq + qi * eA
  have h3 : Ring.inverse (qi ^ 2 * (2 * q - 1)) = q ^ 2 * Ring.inverse (2 * q - 1) := by
    linear_combination (q ^ 2 * Ring.inverse (2 * q - 1)) * eB
      - Ring.inverse (qi ^ 2 * (2 * q - 1)) * eC
      - Ring.inverse (qi ^ 2 * (2 * q - 1)) * (2 * q - 1) * Ring.inverse (2 * q - 1)
        * (q * qi + 1) * hq
  rw [h3]
  linear_combination (q ^ 2 * Ring.inverse (2 * q - 1)) * h1
    + q * Ring.inverse (2 * q - 1) * hq

/-- **A functional of order `≥ 2` at `q = 1` has zero `q = 1` coefficient**, ring form. -/
theorem e0Tower_mul_order_twoR (q qi G : R) (hq : q * qi = 1) (hq1 : IsUnit (q - 1))
    (h2 : IsUnit (2 * q - 1)) :
    e0TowerOverMeR q qi * ((q - 1) ^ 2 * G) = (q - 1) * (q * G * Ring.inverse (2 * q - 1)) := by
  have := e0Tower_mul_sub_oneR q qi hq hq1 h2
  calc e0TowerOverMeR q qi * ((q - 1) ^ 2 * G)
      = (e0TowerOverMeR q qi * (q - 1)) * ((q - 1) * G) := by ring
    _ = (q - 1) * (q * G * Ring.inverse (2 * q - 1)) := by rw [this]; ring

end Interaction

section Generic

variable {R : Type*} [CommRing R]

/-- `E₀^full / m_e = 1/(q(q−1)) / (1 − ℏ_q²)`, `ℏ_q = 1 − q⁻¹` (`qbeta_e0.tower_summed`). -/
def e0TowerOverMe (q : R) : R := e0TowerOverMeR q (Ring.inverse q)

/-- The scored cell divided by `m_e`: `E₀^full/m_e · |ε_flavour(V³)|`, with the sign of
`ε_flavour(V³) < 0` on the physical range (`epsFlavour_V3_neg`) written out. -/
def qbetaOverMe (q : R) : R := e0TowerOverMe q * -(epsFlavourV3 q)

/-- The closed form `R(q)`. -/
def rClosed (q : R) : R :=
  -(q + 1) * polyP q * Ring.inverse (q ^ 3 * (2 * q - 1) * (q ^ 2 + 1) ^ 3)

/-- **The `1/h` of `E₀` cancels the `h` of the flavour split.** -/
theorem e0_mul_h (q : R) (hq : IsUnit q) (hq1 : IsUnit (q - 1)) :
    Ring.inverse (q * (q - 1)) * (q - Ring.inverse q) = (q + 1) * Ring.inverse (q ^ 2) := by
  rw [Ring.mul_inverse_rev, ← Ring.inverse_pow]
  have e0 := Ring.mul_inverse_cancel q hq
  have e1 := Ring.mul_inverse_cancel _ hq1
  generalize Ring.inverse (q - 1) = u1 at e1 ⊢
  generalize Ring.inverse q = iq at e0 ⊢
  linear_combination (-iq * (q ^ 3 * iq ^ 2 * u1 - q ^ 2 * iq ^ 2 + q ^ 2 * iq * u1 -
      q * iq ^ 2 * u1 - q * iq ^ 2 - q * iq + q * u1 - iq * u1 - iq)) * e0 +
    (q ^ 2 * iq ^ 4 * (q + 1)) * e1

/-- **The scored `Q_β / m_e` is one rational function of `q`.** -/
theorem qbetaOverMe_eq (q : R) (hq : IsUnit q) (hq1 : IsUnit (q - 1)) (h2 : IsUnit (2 * q - 1))
    (hq2 : IsUnit (q ^ 2 + 1)) : qbetaOverMe q = rClosed q := by
  unfold qbetaOverMe e0TowerOverMe rClosed epsFlavourV3 epsN epsP qd2 polyP
  rw [trace_borromeanV3A q hq, trace_borromeanV3B q hq]
  have hqi : IsUnit (Ring.inverse q) := hq.ringInverse
  have hqd2 : IsUnit (q + Ring.inverse q) := by
    have h : q + Ring.inverse q = (q ^ 2 + 1) * Ring.inverse q := by
      linear_combination (-q) * Ring.mul_inverse_cancel q hq
    rw [h]; exact hq2.mul hqi
  have hmul : e0TowerOverMeR q (Ring.inverse q) * (q - 1) = q * Ring.inverse (2 * q - 1) :=
    e0Tower_mul_sub_oneR q (Ring.inverse q) (Ring.mul_inverse_cancel q hq) hq1 h2
  have he0 : e0TowerOverMeR q (Ring.inverse q) = q * Ring.inverse (2 * q - 1) * Ring.inverse (q - 1) := by
    linear_combination Ring.inverse (q - 1) * hmul -
      e0TowerOverMeR q (Ring.inverse q) * Ring.mul_inverse_cancel _ hq1
  rw [he0]
  rw [Ring.mul_inverse_rev, Ring.mul_inverse_rev, ← Ring.inverse_pow, ← Ring.inverse_pow,
    ← Ring.inverse_pow]
  have e0 := Ring.mul_inverse_cancel q hq
  have e1 := Ring.mul_inverse_cancel _ hq1
  have e2 := Ring.mul_inverse_cancel _ hq2
  have es := Ring.mul_inverse_cancel _ hqd2
  generalize Ring.inverse (q + Ring.inverse q) = S at es ⊢
  generalize Ring.inverse (q ^ 2 + 1) = T at e2 ⊢
  generalize Ring.inverse (2 * q - 1) = u2 at *
  generalize Ring.inverse (q - 1) = u1 at e1 ⊢
  generalize Ring.inverse q = iq at e0 es ⊢
  have hST : S = q * T := by
    linear_combination (-S) * e2 + T * (q * es - S * e0)
  rw [hST]
  set P := q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1
  have hq2' : q ^ 2 * iq ^ 2 = 1 := by linear_combination (q * iq + 1) * e0
  have hq3 : q ^ 3 * iq ^ 3 = 1 := by linear_combination (q ^ 2 * iq ^ 2 + q * iq + 1) * e0
  have hfl : -(iq * (-P * iq ^ 6) * (q * T) ^ 3 - q * (-P * iq ^ 6) * (q * T) ^ 3) =
      -(q - 1) * (q + 1) * P * iq ^ 4 * T ^ 3 := by
    linear_combination (P * iq ^ 4 * T ^ 3) * hq3 - (P * q ^ 2 * iq ^ 4 * T ^ 3) * hq2'
  rw [hfl]
  linear_combination (-P * (q + 1) * u2 * T ^ 3 * iq ^ 3) * e0 -
    (P * (q + 1) * u2 * T ^ 3 * iq ^ 3 * (q * iq)) * e1

/-- **The weight-space trace of `V³` at `q = 1` is `3`** (`V³|_{q=1}` is the identity of `S₃`). -/
theorem tau_V3_one :
    -((1 : R) ^ 12 - 3 * 1 ^ 10 + 3 * 1 ^ 8 - 5 * 1 ^ 6 + 3 * 1 ^ 4 - 3 * 1 ^ 2 + 1) *
      Ring.inverse ((1 : R) ^ 6) = 3 := by
  simp only [one_pow, Ring.inverse_one, mul_one]
  ring

/-- **Classical limit: `R(1) = 3/4 = 2 · 3 · (1/8)`.** -/
theorem rClosed_one (h2 : IsUnit (2 : R)) : rClosed (1 : R) = 3 * Ring.inverse 4 := by
  unfold rClosed polyP
  have h4 : (4 : R) = 2 * 2 := by norm_num
  have h8 : (8 : R) = 2 * 4 := by norm_num
  have hu4 : IsUnit (4 : R) := by rw [h4]; exact h2.mul h2
  have hu8 : IsUnit (8 : R) := by rw [h8]; exact h2.mul hu4
  have hden : (1 : R) ^ 3 * (2 * 1 - 1) * (1 ^ 2 + 1) ^ 3 = 8 := by ring
  have hnum : -((1 : R) + 1) *
      ((1 : R) ^ 12 - 3 * 1 ^ 10 + 3 * 1 ^ 8 - 5 * 1 ^ 6 + 3 * 1 ^ 4 - 3 * 1 ^ 2 + 1) = 6 := by
    ring
  rw [hden, hnum]
  have e4 := Ring.mul_inverse_cancel _ hu4
  have e8 := Ring.mul_inverse_cancel _ hu8
  linear_combination 3 * Ring.inverse 4 * e8 - 6 * Ring.inverse 8 * e4

/-- `e0TowerOverMe` is `e0TowerOverMeR` at `Ring.inverse q`. -/
theorem e0TowerOverMe_eq_R (q : R) : e0TowerOverMe q = e0TowerOverMeR q (Ring.inverse q) := rfl

/-- **`E₀^full · (q − 1) = q/(2q − 1)`.** -/
theorem e0Tower_mul_sub_one (q : R) (hq : IsUnit q) (hq1 : IsUnit (q - 1)) (h2 : IsUnit (2 * q - 1)) :
    e0TowerOverMe q * (q - 1) = q * Ring.inverse (2 * q - 1) :=
  e0Tower_mul_sub_oneR q (Ring.inverse q) (Ring.mul_inverse_cancel q hq) hq1 h2

/-- **A functional of order `≥ 2` at `q = 1` has zero `q = 1` coefficient.** -/
theorem e0Tower_mul_order_two (q G : R) (hq : IsUnit q) (hq1 : IsUnit (q - 1))
    (h2 : IsUnit (2 * q - 1)) :
    e0TowerOverMe q * ((q - 1) ^ 2 * G) = (q - 1) * (q * G * Ring.inverse (2 * q - 1)) :=
  e0Tower_mul_order_twoR q (Ring.inverse q) G (Ring.mul_inverse_cancel q hq) hq1 h2

end Generic

/-! ## Archimedean: the bound holds for every pin -/

/-- **`R(q) ≤ 3/4` for every real `q ≥ 1`.** -/
theorem rClosed_le_three_quarters {q : ℝ} (hq : 1 ≤ q) : rClosed q ≤ 3 / 4 := by
  obtain ⟨t, ht, rfl⟩ : ∃ t : ℝ, 0 ≤ t ∧ q = 1 + t := ⟨q - 1, by linarith, by ring⟩
  have hden : 0 < (1 + t) ^ 3 * (2 * (1 + t) - 1) * ((1 + t) ^ 2 + 1) ^ 3 := by
    have : 0 < 2 * (1 + t) - 1 := by linarith
    positivity
  unfold rClosed polyP
  rw [Ring.inverse_eq_inv', ← div_eq_mul_inv, div_le_iff₀ hden]
  have key : 3 / 4 * ((1 + t) ^ 3 * (2 * (1 + t) - 1) * ((1 + t) ^ 2 + 1) ^ 3)
      - (-((1 + t) + 1) * ((1 + t) ^ 12 - 3 * (1 + t) ^ 10 + 3 * (1 + t) ^ 8
          - 5 * (1 + t) ^ 6 + 3 * (1 + t) ^ 4 - 3 * (1 + t) ^ 2 + 1))
      = t * (4 * t ^ 12 + 56 * t ^ 11 + 348 * t ^ 10 + 1270 * t ^ 9 + 3029 * t ^ 8
          + 4989 * t ^ 7 + 5887 * t ^ 6 + 5147 * t ^ 5 + 3456 * t ^ 4 + 1842 * t ^ 3
          + 792 * t ^ 2 + 252 * t + 36) / 4 := by
    ring
  have hpos : 0 ≤ t * (4 * t ^ 12 + 56 * t ^ 11 + 348 * t ^ 10 + 1270 * t ^ 9 + 3029 * t ^ 8
          + 4989 * t ^ 7 + 5887 * t ^ 6 + 5147 * t ^ 5 + 3456 * t ^ 4 + 1842 * t ^ 3
          + 792 * t ^ 2 + 252 * t + 36) / 4 := by positivity
  linarith

/-- **The scored `Q_β/m_e` is at most `3/4` for every pin `q > 1`.** -/
theorem qbetaOverMe_le_three_quarters {q : ℝ} (hq : 1 < q) : qbetaOverMe q ≤ 3 / 4 := by
  rw [qbetaOverMe_eq q (show (q : ℝ) ≠ 0 by positivity).isUnit
    (show q - 1 ≠ 0 by linarith).isUnit (show 2 * q - 1 ≠ 0 by linarith).isUnit
    (show q ^ 2 + 1 ≠ 0 by positivity).isUnit]
  exact rClosed_le_three_quarters hq.le


end QOU.QBeta.QBetaErrorBudget
