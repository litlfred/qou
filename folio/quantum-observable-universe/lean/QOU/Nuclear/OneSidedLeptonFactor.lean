import QOU.Nuclear.FlavourWeightSplit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Data.Real.Basic

/-!
# One-sided lepton factor under the nucleon rule: closed form, `q = 1` value, sign

Thread "Find where the n–p mass error comes from", 2026-11-21. Audit
`docs/audits/2026-11-21-qbeta-np-error-budget.md` §11. **Exploration requested by the owner
("explore both of the options"); NOT adopted** — the 2026-11-21 ruling is "not one-sided yet".

## Setting

* K-weight conservation for `n → p e⁻ ν̄`: `K(n) = q⁻¹`, `K(p) = q`, `K(e⁻) = q^{3−2b}` on the
  electron's three strands with `b` of them `d`, `K(ν̄) = q^{s}`. `kConservation_no_nubar`: there
  is no `b` without a `ν̄`; `kConservation_nubar_minus`: with `s = −1`, `b = 2` is forced.
* Nucleon rule (the rule already ruled for `ε`: `K`-weight × plain sector trace / `[2]ⁿ`): the
  electron `Δ = σ₀σ₁σ₀` on the `b = 2` sector has plain trace `q³` (probe), so its factor is
  `q⁻¹ q³ / [2]³`; the `ν̄` strand gives `q⁻¹/[2]`. Product `f = q/[2]⁴`.
* One-sided placement: the factor multiplies the final state only,
  `F = ε_n(V³) − ε_p(V³)·f`.

## What is proved

1. `fOneSided_eq`: `F = −(q²+q+1)·S(q)·P(q) / (q⁴ (q²+1)⁷)`,
   `S = q⁶ − 2q⁵ + 5q⁴ − 3q³ + 4q² − q + 1`.
2. `fOneSided_one`: `F(1) = 45/128` (order 0 at `q = 1`).
3. `fOneSided_pos`: `F > 0` on `1 < q ≤ 23/20`: the neutron side is the larger one, the sign the
   scored cell lacks under "mass ∝ trace".

## Not claimed

That `E₀·F` is `Q_β` or `m_n − m_p`: that is the reading the owner rules. No numerical value.
-/

noncomputable section

namespace QOU.QBeta.OneSidedLeptonFactor

open QOU.QBeta.FlavourWeightSplit
open QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm

/-- No electron sector conserves `K` without a `ν̄` strand. -/
theorem kConservation_no_nubar (b : ℤ) : (-1 : ℤ) ≠ 1 + (3 - 2 * b) := by omega

/-- With a `ν̄` of weight `q⁻¹`, `K` conservation forces `b = 2`. -/
theorem kConservation_nubar_minus (b : ℤ) : (-1 : ℤ) = 1 + (3 - 2 * b) + (-1) ↔ b = 2 := by
  omega

/-- With a `ν̄` of weight `q⁺¹`, `K` conservation forces `b = 3`. -/
theorem kConservation_nubar_plus (b : ℤ) : (-1 : ℤ) = 1 + (3 - 2 * b) + 1 ↔ b = 3 := by
  omega

section Generic

variable {R : Type*} [CommRing R]

/-- The nucleon-rule lepton factor `f = q/[2]⁴`. -/
def leptonFactor (q : R) : R := q * Ring.inverse (qd2 q ^ 4)

/-- The one-sided functional `F = ε_n(V³) − ε_p(V³)·f`. -/
def fOneSided (q : R) : R :=
  epsN q (borromeanV3B q) - epsP q (borromeanV3A q) * leptonFactor q

/-- `S(q)`. -/
def polyS (q : R) : R := q ^ 6 - 2 * q ^ 5 + 5 * q ^ 4 - 3 * q ^ 3 + 4 * q ^ 2 - q + 1

/-- The closed form. -/
def fClosed (q : R) : R :=
  -(q ^ 2 + q + 1) * polyS q * polyP q * Ring.inverse (q ^ 4 * (q ^ 2 + 1) ^ 7)

theorem fOneSided_eq (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    fOneSided q = fClosed q := by
  unfold fOneSided leptonFactor fClosed polyS polyP epsN epsP qd2
  rw [trace_borromeanV3A q hq, trace_borromeanV3B q hq]
  have hqi : IsUnit (Ring.inverse q) := hq.ringInverse
  have hqd2 : IsUnit (q + Ring.inverse q) := by
    have h : q + Ring.inverse q = (q ^ 2 + 1) * Ring.inverse q := by
      linear_combination (-q) * Ring.mul_inverse_cancel q hq
    rw [h]; exact hq2.mul hqi
  have e0 := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  have es := Ring.mul_inverse_cancel _ hqd2
  rw [Ring.mul_inverse_rev, ← Ring.inverse_pow, ← Ring.inverse_pow, ← Ring.inverse_pow,
    ← Ring.inverse_pow]
  generalize Ring.inverse (q + Ring.inverse q) = S at es ⊢
  generalize Ring.inverse (q ^ 2 + 1) = T at e2 ⊢
  generalize Ring.inverse q = iq at e0 es ⊢
  have hST : S = q * T := by
    linear_combination (-S) * e2 + T * (q * es - S * e0)
  rw [hST]
  set P := q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1
  have hq3 : q ^ 3 * iq ^ 3 = 1 := by linear_combination (q ^ 2 * iq ^ 2 + q * iq + 1) * e0
  have hq4 : q ^ 4 * iq ^ 4 = 1 := by linear_combination (q ^ 3 * iq ^ 3 + q ^ 2 * iq ^ 2 + q * iq + 1) * e0
  have hq6 : q ^ 6 * iq ^ 6 = 1 := by linear_combination (q ^ 3 * iq ^ 3 + 1) * hq3
  have hT4 : (q ^ 2 + 1) ^ 4 * T ^ 4 = 1 := by
    linear_combination ((q ^ 2 + 1) ^ 3 * T ^ 3 + (q ^ 2 + 1) ^ 2 * T ^ 2 + (q ^ 2 + 1) * T + 1) * e2
  have hstep1 :
      iq * (-P * iq ^ 6) * (q * T) ^ 3 - q * (-P * iq ^ 6) * (q * T) ^ 3 * (q * (q * T) ^ 4) =
        -P * iq ^ 4 * T ^ 3 + P * q ^ 3 * T ^ 7 := by
    linear_combination (-P * iq ^ 4 * T ^ 3) * hq3 + (P * q ^ 3 * T ^ 7) * hq6
  have hstep2 :
      -P * iq ^ 4 * T ^ 3 + P * q ^ 3 * T ^ 7 =
        -P * iq ^ 4 * T ^ 7 * ((q ^ 2 + 1) ^ 4 - q ^ 7) := by
    linear_combination (P * iq ^ 4 * T ^ 3) * hT4 - (P * q ^ 3 * T ^ 7) * hq4
  rw [hstep1, hstep2]
  ring

end Generic

/-- `F(1) = 45/128`. -/
theorem fClosed_one : fClosed (1 : ℝ) = 45 / 128 := by
  unfold fClosed polyS polyP
  simp only [Ring.inverse_eq_inv']
  norm_num

/-- `S(q) > 0` for `q ≥ 1`. -/
theorem polyS_pos {q : ℝ} (hq : 1 ≤ q) : 0 < polyS q := by
  obtain ⟨t, ht, rfl⟩ : ∃ t : ℝ, 0 ≤ t ∧ q = 1 + t := ⟨q - 1, by linarith, by ring⟩
  unfold polyS
  have key : (1 + t) ^ 6 - 2 * (1 + t) ^ 5 + 5 * (1 + t) ^ 4 - 3 * (1 + t) ^ 3
      + 4 * (1 + t) ^ 2 - (1 + t) + 1
      = t ^ 6 + 4 * t ^ 5 + 10 * t ^ 4 + 17 * t ^ 3 + 20 * t ^ 2 + 14 * t + 5 := by ring
  rw [key]
  positivity

/-- **The one-sided functional is positive on the selection range: neutron side larger.** -/
theorem fOneSided_pos {q : ℝ} (hq1 : 1 < q) (hq2 : q ≤ 23 / 20) : 0 < fOneSided q := by
  rw [fOneSided_eq q (show (q : ℝ) ≠ 0 by positivity).isUnit (show q ^ 2 + 1 ≠ 0 by positivity).isUnit]
  unfold fClosed
  rw [Ring.inverse_eq_inv', ← div_eq_mul_inv]
  have hP := polyP_neg hq1 hq2
  have hS := polyS_pos hq1.le
  have hA : 0 < q ^ 2 + q + 1 := by positivity
  apply div_pos
  · have : 0 < (q ^ 2 + q + 1) * polyS q * -polyP q := by
      apply mul_pos (mul_pos hA hS); linarith
    linarith [show -(q ^ 2 + q + 1) * polyS q * polyP q
      = (q ^ 2 + q + 1) * polyS q * -polyP q by ring]
  · positivity

end QOU.QBeta.OneSidedLeptonFactor
