/-
QOU.MassTheory.LinkingWeightWedderburn — `lw` is a Wedderburn object: its cusp pole is a
dimension SUM and its regular part a partition COUNT.

Bean `qou-brng`, residual (ii). Companion to
`computations/probes/lw_cusp_pole_is_classical_probe.py` (11/11 exact checks over ℚ(q)).

Proved over any generic `[CommRing R] [Invertible (2 : R)]` with unit `q : Rˣ` (§7c):
  `lw · ℏ_q⁻² = (10 · 4⁻¹) · ℏ_q⁻² + (3 · 4⁻¹) · (q + 1)²`.
-/
import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic
import QOU.Core.QStep

namespace QOU.Mass.LinkingWeightWedderburn

variable {R : Type*} [CommRing R] [Invertible (2 : R)]

/-- `h = q - q⁻¹`, the bar-odd deformation parameter. -/
def hDef (q : Rˣ) : R := QStep.stepTwo (q : R) (↑q⁻¹ : R)

/-- `ℏ_q = 1 - q⁻¹`. -/
def hbarQ (q : Rˣ) : R := QStep.stepBwd (↑q⁻¹ : R)

/-- Quantum dimensions of the five irreducibles of `H_4(q)`, SYMMETRIC convention. -/
def dimQ (q : Rˣ) : Fin 5 → R
  | 0 => 1
  | 1 => (q : R) ^ 2 + 1 + (↑q⁻¹ : R) ^ 2
  | 2 => (q : R) ^ 2 + (↑q⁻¹ : R) ^ 2
  | 3 => (q : R) ^ 2 + 1 + (↑q⁻¹ : R) ^ 2
  | 4 => 1

/-- Classical dimensions `dim V_λ`. -/
def dimClassical : Fin 5 → ℕ
  | 0 => 1 | 1 => 3 | 2 => 2 | 3 => 3 | 4 => 1

/-- Deformation multiplicity `m_λ` with `dim_q λ = dim V_λ + m_λ h²`. -/
def defMult : Fin 5 → ℕ
  | 0 => 0 | 1 => 1 | 2 => 1 | 3 => 1 | 4 => 0

omit [Invertible (2 : R)] in
theorem dimQ_eq_classical_add_defMult_mul_hSq (q : Rˣ) (i : Fin 5) :
    dimQ q i = (dimClassical i : R) + (defMult i : R) * hDef q ^ 2 := by
  have hqi : (q : R) * (↑q⁻¹ : R) = 1 := q.mul_inv
  fin_cases i <;> simp [dimQ, dimClassical, defMult, hDef, QStep.stepTwo] <;>
    first | ring1 | linear_combination 2 * hqi

theorem defMult_eq_zero_iff (i : Fin 5) : defMult i = 0 ↔ dimClassical i = 1 := by
  revert i; decide

theorem dimClassical_sum : (∑ i : Fin 5, dimClassical i) = 10 := by decide

theorem defMult_sum : (∑ i : Fin 5, defMult i) = 3 := by decide

theorem card_nontrivial :
    (Finset.univ.filter fun i : Fin 5 => 1 < dimClassical i).card = 3 := by decide

theorem defMult_sum_eq_card_nontrivial :
    (∑ i : Fin 5, defMult i)
      = (Finset.univ.filter fun i : Fin 5 => 1 < dimClassical i).card := by decide

/-- `lw = (1/4) Σ_λ dim_q λ` using `4⁻¹ = ⅟2²`. -/
def lw (q : Rˣ) : R := (∑ i : Fin 5, dimQ q i) * ⅟(2 : R) ^ 2

theorem lw_eq_closed (q : Rˣ) :
    lw q = (10 + 3 * hDef q ^ 2) * ⅟(2 : R) ^ 2 := by
  simp only [lw, Fin.sum_univ_five, dimQ, hDef, QStep.stepTwo]
  linear_combination (6 * ⅟(2 : R) ^ 2) * q.mul_inv

theorem lw_eq_dimSum_add_count (q : Rˣ) :
    lw q = ((((∑ i : Fin 5, dimClassical i : ℕ) : R)
            + (((Finset.univ.filter fun i : Fin 5 => 1 < dimClassical i).card : ℕ) : R)
              * hDef q ^ 2)) * ⅟(2 : R) ^ 2 := by
  rw [dimClassical_sum, card_nontrivial, lw_eq_closed q]
  norm_num

omit [Invertible (2 : R)] in
theorem hDef_factors (q : Rˣ) : hDef q = hbarQ q * ((q : R) + 1) := by
  simp only [hDef, hbarQ, QStep.stepTwo, QStep.stepBwd]
  linear_combination q.mul_inv

theorem mass_multiplier_split (q hb : Rˣ) (hhb : (hb : R) = hbarQ q) :
    lw q * (↑hb⁻¹ : R) ^ 2 =
      (10 * ⅟(2 : R) ^ 2) * (↑hb⁻¹ : R) ^ 2 + (3 * ⅟(2 : R) ^ 2) * ((q : R) + 1) ^ 2 := by
  rw [lw_eq_closed q, hDef_factors q, ← hhb]
  have hhb2 : (hb : R) ^ 2 * (↑hb⁻¹ : R) ^ 2 = 1 := by
    calc (hb : R) ^ 2 * (↑hb⁻¹ : R) ^ 2 = ((hb : R) * (↑hb⁻¹ : R)) ^ 2 := by ring
      _ = 1 := by rw [hb.mul_inv, one_pow]
  linear_combination (3 * ⅟(2 : R) ^ 2 * ((q : R) + 1) ^ 2) * hhb2

theorem lw_bar_even (q : Rˣ) : lw q = lw q⁻¹ := by
  rw [lw_eq_closed q, lw_eq_closed q⁻¹]
  simp [hDef, QStep.stepTwo]
  ring

end QOU.Mass.LinkingWeightWedderburn
