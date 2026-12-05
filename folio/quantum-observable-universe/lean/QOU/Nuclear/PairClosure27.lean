import Mathlib.Tactic

/-!
# QOU.Nuclear.PairClosure27 — the 27-channel pair-closure strength as a hypothesis class

Beans `qou-r6r0` (pairing). Reading, not derived. Generic field, no measured value.

In flavour SU(3) the NN spin-singlet channel lies in the `27` of `8 ⊗ 8`. Its quantum dimension
(Weyl formula, `[n] = (qⁿ − q⁻ⁿ)/(q − q⁻¹)`) is `[3]²[6]/[2]`, classically `27`.

* `dimq27_eq` (proved): `[3]²[6]/[2] = (q² + 1 + q⁻²)²·(q⁴ + 1 + q⁻⁴)` for `q² ≠ 1`, `q ≠ 0`, `q² + 1 ≠ 0`
  (the last makes `[2] = (q² + 1)/q` nonzero, so the division by `[2]` is genuine).
* `dimq27_one` (proved): at `q = 1` the closed form is `27`.
* `PairClosure27` (hypothesis class, **no instance**): the pair strength `G` over `A` nucleons equals
  `dimq27 · ε / A` (stated as `G·A = dimq27·ε`, with `A ≠ 0` supplied to the consequence). This is the conjectural content; nothing in the corpus proves it, and the
  probe (`computations/probes/pairing_strand_scale/`) shows it matches the needed level only,
  not the A-dependence.
* `pair_gap_of_closure` (proved, conditional; needs `A ≠ 0` and `CharZero R` for `2 ≠ 0`): seniority gap
  `G·Ω/2 = dimq27·ε·Ω/(2A)`.
The class carries the hypothesis `G·A = dimq27·ε`, not the gap; the gap is derived from it.
-/

namespace QOU.Nuclear.PairClosure27

variable {R : Type*} [Field R]

/-- quantum integer `[n]_q = (qⁿ − q⁻ⁿ)/(q − q⁻¹)`. -/
noncomputable def qInt (q : R) (n : ℕ) : R := (q ^ n - (q⁻¹) ^ n) / (q - q⁻¹)

/-- quantum dimension of the `27` of `SU(3)`: `[3]²[6]/[2]`. -/
noncomputable def dimq27 (q : R) : R := qInt q 3 ^ 2 * qInt q 6 / qInt q 2

/-- closed Laurent form of `dimq27`. -/
def dimq27Closed (q : R) : R := (q ^ 2 + 1 + (q⁻¹) ^ 2) ^ 2 * (q ^ 4 + 1 + (q⁻¹) ^ 4)

theorem dimq27_eq (q : R) (hq : q ≠ 0) (h : q ^ 2 ≠ 1) (hq2 : q ^ 2 + 1 ≠ 0) : dimq27 q = dimq27Closed q := by
  have hd : q - q⁻¹ ≠ 0 := by
    intro h0
    apply h
    have h1 : q * (q - q⁻¹) = 0 := by rw [h0]; ring
    field_simp at h1
    linear_combination h1
  have h2 : qInt q 2 ≠ 0 := by
    unfold qInt
    have e : q ^ 2 - (q⁻¹) ^ 2 = (q - q⁻¹) * ((q ^ 2 + 1) / q) := by
      field_simp
      ring
    rw [e]
    exact div_ne_zero (mul_ne_zero hd (div_ne_zero hq2 hq)) hd
  have e2 : qInt q 2 = q + q⁻¹ := by
    unfold qInt
    rw [div_eq_iff hd]
    ring
  have e3 : qInt q 3 = q ^ 2 + 1 + (q⁻¹) ^ 2 := by
    unfold qInt
    rw [div_eq_iff hd]
    field_simp
    ring
  have e6 : qInt q 6 = (q ^ 2 + 1 + (q⁻¹) ^ 2) * (q + q⁻¹) * (q ^ 2 - 1 + (q⁻¹) ^ 2) := by
    unfold qInt
    rw [div_eq_iff hd]
    field_simp
    ring
  have hs : q + q⁻¹ ≠ 0 := by rw [← e2]; exact h2
  unfold dimq27 dimq27Closed
  rw [e2, e3, e6]
  field_simp
  ring

theorem dimq27Closed_one : dimq27Closed (1 : R) = 27 := by
  unfold dimq27Closed; norm_num

/-- Hypothesis class (the Reading), no instance: the pair strength `G` times `A` equals
`dimq27 · ε`. (`A ≠ 0` is not carried by the class; it is a hypothesis of the consequence.) -/
class PairClosure27 (q ε G A : R) : Prop where
  strength : G * A = dimq27 q * ε

/-- seniority gap derived from the hypothesis (not assumed). -/
theorem pair_gap_of_closure [CharZero R] {q ε G A Ω : R} (hA : A ≠ 0)
    [PairClosure27 q ε G A] :
    G * Ω / 2 = dimq27 q * ε * Ω / (2 * A) := by
  have h := PairClosure27.strength (q := q) (ε := ε) (G := G) (A := A)
  have h2 : (2 : R) ≠ 0 := two_ne_zero
  field_simp
  linear_combination Ω * h

end QOU.Nuclear.PairClosure27
