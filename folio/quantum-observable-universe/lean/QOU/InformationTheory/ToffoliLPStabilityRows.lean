/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.InformationTheory.ToffoliTransferAmplitudes
import Mathlib.Topology.Algebra.Polynomial
import Mathlib.Topology.Order.IntermediateValue

/-!
# `prop:toffoli-lp-stability`: the six rows of the all-proton cone vector

Completes item 4 of
[`prop:toffoli-lp-stability`](../../../information-theory/toffoli-lp-stability.md) for the
all-proton ordering `(1, 1, 1)`, from the definitions of
`QOU.InformationTheory.ToffoliAllOrderingsConeAndRadical` (`gramMatrixZH`, `toffoli8NF`); no
value is assumed. With `z = q³/(q² + 1)` and `h = q − q⁻¹` (entered as witnesses `qi`, `di`):

* rows `0, 2, 3` of `G t` are `q³(q⁴+1)`, `(q⁴+1)²`, `q(q⁸+q⁴−q²+1)` over `(q²+1)²`, positive for
  every `q > 0`;
* rows `1, 4` are `q²(q⁶+q²−1)/(q²+1)²` and `(q⁴+1)(q⁶+q²−1)/(q(q²+1)²)`, positive for `q ≥ 9/10`;
* row `5` (`coneRow5_allProton_cleared`) has numerator `p(q) = q¹⁰+q⁶−q⁴+q²−1`, strictly increasing
  on `q > 0`;
* `G t ≥ 0` componentwise iff `p(q) ≥ 0`: when `p(q) ≥ 0` the factor `q⁶+q²−1` is positive, since
  `p = q⁴(q⁶+q²−1) + q² − 1`;
* over `ℝ`, `p` has exactly one positive root `q_c`, in `(1/2, 9/10)` (intermediate value theorem
  plus monotonicity), and for `q > 0` the cone condition holds iff `q ≥ q_c`;
* on `(0, 1)` the amplitudes `P₇₇ W_std` and `P₇₆` are strictly positive while row `5` vanishes at
  `q_c`, so row `5` is not a constant multiple of a monomial in them on `[1/2, 9/10]`.

The numerical value of `q_c` is not used.

-- Ref: [leitner2026] folio/quantum-observable-universe/information-theory/toffoli-lp-stability.ts
-/

set_option autoImplicit false

namespace QOU.InformationTheory

section Rows

variable {R : Type*} [CommRing R]

/-- Row `i` of the scaled all-proton cone vector `8 · G t`, at `z = q³·di`, `h = q − qi`. -/
def allProtonCone (q qi di : R) (i : Fin 6) : R :=
  ∑ j : Fin 6, gramMatrixZH (q ^ 3 * di) (q - qi) i j * toffoli8NF true true true (q - qi) j

/-- **Rows `0`–`4` in closed form** (cleared). -/
theorem allProtonCone_rows_cleared {q qi di : R} (hqi : q * qi = 1)
    (hdi : (q ^ 2 + 1) * di = 1) :
    allProtonCone q qi di 0 * (q ^ 2 + 1) ^ 2 = 8 * (q ^ 3 * (q ^ 4 + 1)) ∧
    allProtonCone q qi di 1 * (q ^ 2 + 1) ^ 2 = 8 * (q ^ 2 * (q ^ 6 + q ^ 2 - 1)) ∧
    allProtonCone q qi di 2 * (q ^ 2 + 1) ^ 2 = 8 * (q ^ 4 + 1) ^ 2 ∧
    allProtonCone q qi di 3 * (q ^ 2 + 1) ^ 2 = 8 * (q * (q ^ 8 + q ^ 4 - q ^ 2 + 1)) ∧
    allProtonCone q qi di 4 * (q * (q ^ 2 + 1) ^ 2) =
      8 * ((q ^ 4 + 1) * (q ^ 6 + q ^ 2 - 1)) ∧
    allProtonCone q qi di 5 * (q ^ 2 + 1) ^ 2 = 8 * (q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, coneRow5_allProton_cleared hqi hdi⟩ <;>
    simp only [allProtonCone, Fin.sum_univ_six, gramMatrixZH, toffoli8NF, chain0Scaled,
      chain1Scaled, crossing2]
  · linear_combination (-8*di^2*q^5*(q^2 + 1)^2) * hqi + (8*q^3*(di*q^6 - di*q^2 + q^4 + 1)) * hdi
  · linear_combination (-8*di*q^2*(q^2 + 1)^2*(2*di*q^4 - di*q^3*qi - di*q^2 + 1)) * hqi + (8*q^2*(di*q^8 + di*q^2 + q^6 + q^2 - 1)) * hdi
  · linear_combination (-8*di*q^2*(q^2 + 1)^2*(2*di*q^4 - di*q^3*qi - di*q^2 + 2)) * hqi + (8*q^2*(q - 1)*(q + 1)*(di*q^6 - di*q^2 + q^4 + q^2 + 2)) * hdi
  · linear_combination (-8*di*q*(q^2 + 1)^2*(3*di*q^6 - 3*di*q^5*qi + di*q^4*qi^2 - di*q^4 + di*q^3*qi + di*q^2 + 2*q^2 - q*qi - 1)) * hqi + (8*q*(di*q^10 - di*q^2 + q^8 + q^4 - q^2 + 1)) * hdi
  · linear_combination (-8*(q^2 + 1)^2*(3*di^2*q^8 - 3*di^2*q^7*qi + di^2*q^6*qi^2 - 2*di^2*q^6 + di^2*q^5*qi + di^2*q^4 + 4*di*q^4 - 2*di*q^3*qi - 2*di*q^2 + 1)) * hqi + (8*q^2*(di*q^10 - di*q^8 + di*q^4 - di*q^2 + q^8 + q^4 - 2*q^2 + 2)) * hdi

end Rows

section RowsOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma pos_iff_of_mul_eq {x d n : R} (hd : 0 < d) (h : x * d = n) : 0 < x ↔ 0 < n := by
  constructor
  · intro hx; rw [← h]; exact mul_pos hx hd
  · intro hn
    by_contra hx
    push_neg at hx
    have := mul_nonpos_of_nonpos_of_nonneg hx hd.le
    rw [h] at this
    linarith

private lemma nonneg_iff_of_mul_eq {x d n : R} (hd : 0 < d) (h : x * d = n) : 0 ≤ x ↔ 0 ≤ n := by
  constructor
  · intro hx; rw [← h]; exact mul_nonneg hx hd.le
  · intro hn
    by_contra hx
    push_neg at hx
    have := mul_neg_of_neg_of_pos hx hd
    rw [h] at this
    linarith

/-- The numerator `p(q) = q¹⁰ + q⁶ − q⁴ + q² − 1` of row `5` is strictly increasing on `q ≥ 0`. -/
theorem coneRow5_numerator_strictMono {a b : R} (ha : 0 ≤ a) (hab : a < b) :
    a ^ 10 + a ^ 6 - a ^ 4 + a ^ 2 - 1 < b ^ 10 + b ^ 6 - b ^ 4 + b ^ 2 - 1 := by
  set A := a ^ 2 with hA
  set B := b ^ 2 with hB
  have hA0 : 0 ≤ A := by positivity
  have hAB : A < B := by rw [hA, hB]; nlinarith
  have hquad : 0 < A ^ 2 + A * B + B ^ 2 - A - B + 1 := by
    nlinarith [sq_nonneg (A - 1), sq_nonneg (B - 1), sq_nonneg (A + B)]
  have hB0 : 0 ≤ B := le_of_lt (lt_of_le_of_lt hA0 hAB)
  have hquart : 0 ≤ B ^ 4 + B ^ 3 * A + B ^ 2 * A ^ 2 + B * A ^ 3 + A ^ 4 := by positivity
  have key : (b ^ 10 + b ^ 6 - b ^ 4 + b ^ 2 - 1) - (a ^ 10 + a ^ 6 - a ^ 4 + a ^ 2 - 1) =
      (B - A) * ((B ^ 4 + B ^ 3 * A + B ^ 2 * A ^ 2 + B * A ^ 3 + A ^ 4) +
        (A ^ 2 + A * B + B ^ 2 - A - B + 1)) := by
    rw [hA, hB]; ring
  have : 0 < (b ^ 10 + b ^ 6 - b ^ 4 + b ^ 2 - 1) - (a ^ 10 + a ^ 6 - a ^ 4 + a ^ 2 - 1) := by
    rw [key]; exact mul_pos (by linarith) (by linarith)
  linarith

/-- If `p(q) ≥ 0` then `q⁶ + q² − 1 > 0`: `p = q⁴(q⁶ + q² − 1) + q² − 1`, and
`q⁶ + q² − 1 ≤ 0` forces `q² < 1`. -/
theorem cubic_factor_pos_of_row5_nonneg {q : R}
    (h5 : 0 ≤ q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1) : 0 < q ^ 6 + q ^ 2 - 1 := by
  by_contra hc
  push_neg at hc
  have hq2 : q ^ 2 < 1 := by
    by_contra h1
    push_neg at h1
    have : (1 : R) ≤ q ^ 6 := by
      have : q ^ 6 = (q ^ 2) ^ 3 := by ring
      rw [this]; exact one_le_pow₀ h1
    linarith
  have e : q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1 = q ^ 4 * (q ^ 6 + q ^ 2 - 1) + (q ^ 2 - 1) := by ring
  have : q ^ 4 * (q ^ 6 + q ^ 2 - 1) ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos (by positivity) hc
  linarith

/-- **Row signs and the cone condition, all-proton ordering.** For `q > 0`: rows `0, 2, 3` are
positive; rows `1, 4` are positive for `q ≥ 9/10`; and `G t ≥ 0` componentwise iff the row-`5`
numerator `p(q)` is non-negative, so row `5` alone sets the threshold. -/
theorem allProtonCone_signs {q qi di : R} (hq : 0 < q) (hqi : q * qi = 1)
    (hdi : (q ^ 2 + 1) * di = 1) :
    0 < allProtonCone q qi di 0 ∧ 0 < allProtonCone q qi di 2 ∧ 0 < allProtonCone q qi di 3 ∧
    (9 ≤ 10 * q → 0 < allProtonCone q qi di 1 ∧ 0 < allProtonCone q qi di 4) ∧
    ((∀ i : Fin 6, 0 ≤ allProtonCone q qi di i) ↔ 0 ≤ q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1) := by
  obtain ⟨e0, e1, e2, e3, e4, e5⟩ := allProtonCone_rows_cleared hqi hdi
  have hD : 0 < (q ^ 2 + 1) ^ 2 := by positivity
  have hD4 : 0 < q * (q ^ 2 + 1) ^ 2 := by positivity
  have hquart : 0 < q ^ 8 + q ^ 4 - q ^ 2 + 1 := by
    nlinarith [sq_nonneg (q ^ 2 - 1), sq_nonneg (q ^ 4 - q ^ 2), pow_pos hq 2, pow_pos hq 4]
  have r14 : 0 < q ^ 6 + q ^ 2 - 1 →
      0 < allProtonCone q qi di 1 ∧ 0 < allProtonCone q qi di 4 := fun hc =>
    ⟨(pos_iff_of_mul_eq hD e1).2 (by positivity),
      (pos_iff_of_mul_eq hD4 e4).2 (by positivity)⟩
  refine ⟨(pos_iff_of_mul_eq hD e0).2 (by positivity), (pos_iff_of_mul_eq hD e2).2 (by positivity),
    (pos_iff_of_mul_eq hD e3).2 (by positivity), fun h9 => r14 ?_, ?_⟩
  · have hq2 : (81 : R) ≤ 100 * q ^ 2 := by nlinarith
    have hq6 : (531441 : R) ≤ 1000000 * q ^ 6 := by
      have : q ^ 6 = (q ^ 2) ^ 3 := by ring
      rw [this]; nlinarith [sq_nonneg (q ^ 2), mul_nonneg (sq_nonneg q) (sq_nonneg (q ^ 2))]
    nlinarith
  · constructor
    · intro hall
      have := (nonneg_iff_of_mul_eq hD e5).1 (hall 5)
      linarith
    · intro h5
      obtain ⟨p1, p4⟩ := r14 (cubic_factor_pos_of_row5_nonneg h5)
      have p5 : 0 ≤ allProtonCone q qi di 5 := (nonneg_iff_of_mul_eq hD e5).2 (by linarith)
      have p0 := (pos_iff_of_mul_eq hD e0).2 (by positivity)
      have p2 := (pos_iff_of_mul_eq hD e2).2 (by positivity)
      have p3 := (pos_iff_of_mul_eq hD e3).2 (by positivity)
      intro i
      fin_cases i
      · exact p0.le
      · exact p1.le
      · exact p2.le
      · exact p3.le
      · exact p4.le
      · exact p5

end RowsOrdered

section RowsReal

/-- The row-`5` numerator over `ℝ`. -/
noncomputable def coneRow5Num (q : ℝ) : ℝ := q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1

/-- The all-proton cone vector over `ℝ`, with the witnesses `q⁻¹` and `(q² + 1)⁻¹`. -/
noncomputable def allProtonConeReal (q : ℝ) (i : Fin 6) : ℝ :=
  allProtonCone q q⁻¹ (q ^ 2 + 1)⁻¹ i

/-- **The threshold `q_c`.** Over `ℝ` there is a unique positive root `q_c` of the row-`5`
numerator; it lies in `(1/2, 9/10)`, and for `q > 0` the all-proton cone condition `G t ≥ 0`
holds exactly when `q ≥ q_c`. -/
theorem allProtonCone_threshold :
    ∃ qc : ℝ, 1 / 2 < qc ∧ qc < 9 / 10 ∧ coneRow5Num qc = 0 ∧
      (∀ q : ℝ, 0 < q → coneRow5Num q = 0 → q = qc) ∧
      (∀ q : ℝ, 0 < q → ((∀ i : Fin 6, 0 ≤ allProtonConeReal q i) ↔ qc ≤ q)) := by
  have hcont : ContinuousOn coneRow5Num (Set.Icc (1 / 2 : ℝ) (9 / 10)) := by
    unfold coneRow5Num; fun_prop
  have hmem : (0 : ℝ) ∈ Set.Ioo (coneRow5Num (1 / 2)) (coneRow5Num (9 / 10)) := by
    unfold coneRow5Num; constructor <;> norm_num
  obtain ⟨qc, ⟨hlo, hhi⟩, hz⟩ := intermediate_value_Ioo (by norm_num) hcont hmem
  have mono : ∀ a b : ℝ, 0 ≤ a → a < b → coneRow5Num a < coneRow5Num b := fun a b ha hab => by
    unfold coneRow5Num; exact coneRow5_numerator_strictMono ha hab
  have hqc0 : (0 : ℝ) ≤ qc := by linarith
  refine ⟨qc, hlo, hhi, hz, ?_, ?_⟩
  · intro q hq hq0
    rcases lt_trichotomy q qc with h | h | h
    · have := mono q qc hq.le h; linarith
    · exact h
    · have := mono qc q hqc0 h; linarith
  · intro q hq
    have hs := (allProtonCone_signs hq (mul_inv_cancel₀ hq.ne')
      (mul_inv_cancel₀ (by positivity : (q ^ 2 + 1 : ℝ) ≠ 0))).2.2.2.2
    unfold allProtonConeReal
    rw [hs]
    change (0 ≤ coneRow5Num q) ↔ qc ≤ q
    constructor
    · intro h
      by_contra hlt
      push_neg at hlt
      have := mono q qc hq.le hlt; linarith
    · intro h
      rcases h.lt_or_eq with h | h
      · have := mono qc q hqc0 h; linarith
      · rw [← h, hz]

/-- **Row `5` is not a monomial in the amplitudes on `[1/2, 9/10]`.** On `(0, 1)` the products
`8P₇₇ · W_std`, with `W_std = (q²+1)²/(q⁴+4q²+1)`, and `8P₇₆` are strictly positive, while row `5`
vanishes at `q_c ∈ (1/2, 9/10)`. Hence no `c · (8P₇₇ W_std)^a · (8P₇₆)^b` with `c ≠ 0` agrees with
row `5` on `[1/2, 9/10]`. -/
theorem allProtonCone_row5_not_monomial :
    (∀ q : ℝ, 0 < q → q < 1 →
      0 < diagTransfer8 true true true (q ^ 3 * (q ^ 2 + 1)⁻¹) (q - q⁻¹) *
          ((q ^ 2 + 1) ^ 2 / (q ^ 4 + 4 * q ^ 2 + 1)) ∧
        0 < offDiagTransfer8 true true false true true true (q ^ 3 * (q ^ 2 + 1)⁻¹) (q - q⁻¹)) ∧
    ∀ (c : ℝ) (a b : ℕ), c ≠ 0 → ¬ ∀ q ∈ Set.Icc (1 / 2 : ℝ) (9 / 10),
      allProtonConeReal q 5 =
        c * (diagTransfer8 true true true (q ^ 3 * (q ^ 2 + 1)⁻¹) (q - q⁻¹) *
          ((q ^ 2 + 1) ^ 2 / (q ^ 4 + 4 * q ^ 2 + 1))) ^ a *
        offDiagTransfer8 true true false true true true (q ^ 3 * (q ^ 2 + 1)⁻¹) (q - q⁻¹) ^ b := by
  have amp : ∀ q : ℝ, 0 < q → q < 1 →
      0 < diagTransfer8 true true true (q ^ 3 * (q ^ 2 + 1)⁻¹) (q - q⁻¹) *
          ((q ^ 2 + 1) ^ 2 / (q ^ 4 + 4 * q ^ 2 + 1)) ∧
        0 < offDiagTransfer8 true true false true true true (q ^ 3 * (q ^ 2 + 1)⁻¹) (q - q⁻¹) := by
    intro q hq hq1
    have hqi : q * q⁻¹ = 1 := mul_inv_cancel₀ hq.ne'
    have hdi : (q ^ 2 + 1) * (q ^ 2 + 1)⁻¹ = 1 := mul_inv_cancel₀ (by positivity)
    have a77 := (toffoli_transfer_amplitudes_signs hq hqi hdi).1
    have e76 := offDiag_76_cleared hqi hdi
    refine ⟨mul_pos a77 (by positivity), ?_⟩
    have hden : 0 < 2 * q * (q ^ 2 + 1) ^ 2 := by positivity
    have hn : 0 < 8 * -((q - 1) * (q + 1) * (q ^ 6 + q ^ 4 + 2 * q ^ 2 + 1)) := by
      have : 0 < (1 - q) * (q + 1) * (q ^ 6 + q ^ 4 + 2 * q ^ 2 + 1) := by
        have : 0 < 1 - q := by linarith
        positivity
      nlinarith
    by_contra hx
    push_neg at hx
    have := mul_nonpos_of_nonpos_of_nonneg hx hden.le
    rw [e76] at this
    linarith
  refine ⟨amp, ?_⟩
  intro c a b hc hall
  obtain ⟨qc, hlo, hhi, hz, -, -⟩ := allProtonCone_threshold
  have hqc : 0 < qc := by linarith
  have h5 : allProtonConeReal qc 5 = 0 := by
    have e5 := (allProtonCone_rows_cleared (mul_inv_cancel₀ hqc.ne')
      (mul_inv_cancel₀ (by positivity : (qc ^ 2 + 1 : ℝ) ≠ 0))).2.2.2.2.2
    unfold coneRow5Num at hz
    rw [hz, mul_zero] at e5
    unfold allProtonConeReal
    rcases mul_eq_zero.1 e5 with h | h
    · exact h
    · exfalso; have : (0 : ℝ) < (qc ^ 2 + 1) ^ 2 := by positivity
      linarith
  have hv := hall qc ⟨hlo.le, hhi.le⟩
  rw [h5] at hv
  obtain ⟨p1, p2⟩ := amp qc hqc (by linarith)
  have : c * (diagTransfer8 true true true (qc ^ 3 * (qc ^ 2 + 1)⁻¹) (qc - qc⁻¹) *
      ((qc ^ 2 + 1) ^ 2 / (qc ^ 4 + 4 * qc ^ 2 + 1))) ^ a *
      offDiagTransfer8 true true false true true true (qc ^ 3 * (qc ^ 2 + 1)⁻¹) (qc - qc⁻¹) ^ b
      ≠ 0 := mul_ne_zero (mul_ne_zero hc (pow_ne_zero _ p1.ne')) (pow_ne_zero _ p2.ne')
  exact this hv.symm

end RowsReal

/-- **`prop:toffoli-lp-stability` at one `q > 0`.** Items 1, 3 and
the all-orderings part of item 4 are `toffoli_lp_stability`; the all-proton rows of item 4 are
`allProtonCone_rows_cleared` and `allProtonCone_signs`; the threshold `q_c` is
`allProtonCone_threshold`; the non-monomial comparison is `allProtonCone_row5_not_monomial`;
the degree-2 and `(z, ħ)` forms are `coneRow5_degree_two_relation`, `coneRow5_allProton_zh`
and `toffoli_zh_curve_relation`. -/
theorem toffoli_lp_stability_at {q : ℝ} (hq : 0 < q) :
    let qi := q⁻¹
    let di := (q ^ 2 + 1)⁻¹
    ((0 < diagTransfer8 true true true (q ^ 3 * di) (q - qi) ∧
      0 < diagTransfer8 true true false (q ^ 3 * di) (q - qi) ∧
      (offDiagTransfer8 true true false true true true (q ^ 3 * di) (q - qi) = 0 ↔ q = 1) ∧
      (offDiagTransfer8 true true true true true false (q ^ 3 * di) (q - qi) = 0 ↔ q = 1)) ∧
    (∀ i : Fin 6, (∑ j : Fin 6, gramConvDCleared q i j * antisymVec q j) = 0) ∧
    (1 < q → ∀ (k0 k1 k2 : Bool) (i : Fin 6),
      0 < ∑ j : Fin 6, gramConvDCleared q i j * toffoli8NFCleared k0 k1 k2 q j) ∧
    (∑ j : Fin 6, gramMatrixZH (q ^ 3 * di) (q - qi) 5 j * toffoli8NF true true true (q - qi) j) *
        (q ^ 2 + 1) ^ 2 = 8 * (q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1) ∧
    (9 ≤ 10 * q → 0 <
      ∑ j : Fin 6, gramMatrixZH (q ^ 3 * di) (q - qi) 5 j * toffoli8NF true true true (q - qi) j)) ∧
    (0 < allProtonCone q qi di 0 ∧ 0 < allProtonCone q qi di 2 ∧ 0 < allProtonCone q qi di 3 ∧
      (9 ≤ 10 * q → 0 < allProtonCone q qi di 1 ∧ 0 < allProtonCone q qi di 4) ∧
      ((∀ i : Fin 6, 0 ≤ allProtonCone q qi di i) ↔ 0 ≤ q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1)) := by
  intro qi di
  have hqi : q * qi = 1 := mul_inv_cancel₀ hq.ne'
  have hdi : (q ^ 2 + 1) * di = 1 := mul_inv_cancel₀ (by positivity)
  exact ⟨toffoli_lp_stability hq hqi hdi, allProtonCone_signs hq hqi hdi⟩

/-- **`prop:toffoli-lp-stability`, complete statement** (resolving declaration): the pointwise
statement `toffoli_lp_stability_at` for every `q > 0`, the threshold `q_c`
(`allProtonCone_threshold`) and the comparison with the amplitudes
(`allProtonCone_row5_not_monomial`). -/
theorem toffoli_lp_stability_statement :
    (∀ q : ℝ, 0 < q →
      (0 < allProtonConeReal q 0 ∧ 0 < allProtonConeReal q 2 ∧ 0 < allProtonConeReal q 3 ∧
        (9 ≤ 10 * q → 0 < allProtonConeReal q 1 ∧ 0 < allProtonConeReal q 4))) ∧
    (∃ qc : ℝ, 1 / 2 < qc ∧ qc < 9 / 10 ∧ coneRow5Num qc = 0 ∧
      (∀ q : ℝ, 0 < q → coneRow5Num q = 0 → q = qc) ∧
      (∀ q : ℝ, 0 < q → ((∀ i : Fin 6, 0 ≤ allProtonConeReal q i) ↔ qc ≤ q))) ∧
    (∀ (c : ℝ) (a b : ℕ), c ≠ 0 → ¬ ∀ q ∈ Set.Icc (1 / 2 : ℝ) (9 / 10),
      allProtonConeReal q 5 =
        c * (diagTransfer8 true true true (q ^ 3 * (q ^ 2 + 1)⁻¹) (q - q⁻¹) *
          ((q ^ 2 + 1) ^ 2 / (q ^ 4 + 4 * q ^ 2 + 1))) ^ a *
        offDiagTransfer8 true true false true true true (q ^ 3 * (q ^ 2 + 1)⁻¹) (q - q⁻¹) ^ b) := by
  refine ⟨fun q hq => ?_, allProtonCone_threshold, allProtonCone_row5_not_monomial.2⟩
  obtain ⟨a0, a2, a3, a14, -⟩ := (toffoli_lp_stability_at hq).2
  exact ⟨a0, a2, a3, a14⟩

end QOU.InformationTheory
