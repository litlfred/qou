import Mathlib.Tactic

/-!
# Photon clasps on the Borromean core: the charge-weighted quadratic form

Formalize-first scaffold for the "Compton subtraction" proposal assessed in
`computations/probes/compton_clasp/RESULT.md`. The proposal adjoins a fourth
strand to the three-strand Borromean core `B = (σ₀σ₁⁻¹)³ ∈ H₃(q)`, lets it clasp
quark strand `i` (or strands `i` and `j`), closes it with the convention-D
Markov conditional expectation `E₄ : H₄(q) → H₃(q)`, and weights the resulting
traces `D_ij = tr_D(B · E₄(L_ij))` by quark charges.

## What is proved here (unconditional, generic commutative ring with `2, 3` invertible)

* `chargeForm_symCore` — on a strand-symmetric pairing (`D_ii = a`, `D_ij = b`)
  the charge form is `b·Q_tot² + (a − b)·ΣQᵢ²` (the "Thomson + subtraction"
  split of the proposal).
* `pMinusN_general` — for ANY symmetric 3×3 pairing and the odd strand in
  position 2, `F(uud) − F(ddu) = (a₀ + a₁ − a₂)·3⁻¹ + 2·b₀₁·3⁻¹`. Only the pair
  of like-flavour strands enters the off-diagonal part.
* `pMinusN_symCore` — on a strand-symmetric pairing, `p − n = a·3⁻¹ + 2b·3⁻¹`
  (agrees with `ChargeQuadraticSumRule.pn_energy_gap` at `A = a`, `B = 2b`).
* `merScalar_eq` — the single-strand clasp scalar `1 + (q − q⁻¹)·z_D`
  equals `(q⁴ + 1)·(q² + 1)⁻¹`, and `merScalar_one` — it is `1` at `q = 1`.
* `pMinusN_factorised` / `pMinusN_connected` — if the diagonal entries equal
  `m·t` and the like-flavour pair entry equals `m²·t + c`, then
  `p − n = t·(m·3⁻¹ + 2m²·3⁻¹) + 2c·3⁻¹`, and the connected part (with the
  disconnected `m·t`, `m²·t` removed) is `2c·3⁻¹`.
* `pMinusN_at_classical_point` — at `t = m = 1`, `c = 0` the split is `1`,
  i.e. `Q_p² − Q_n²`: only the total-charge (Thomson) piece survives.

-- Ref: [leitner2026] computations/probes/compton_clasp/RESULT.md
-/

namespace QOU.MassTheory.PhotonClaspChargeForm

variable {R : Type*} [CommRing R] [Invertible (2 : R)] [Invertible (3 : R)]

/-- The charge-weighted quadratic form `Σ_{i,j} Qᵢ Qⱼ D_ij` of a symmetric
3×3 pairing with diagonal `a₀ a₁ a₂` and off-diagonal `b₀₁ b₀₂ b₁₂`. -/
def chargeForm (Q0 Q1 Q2 a0 a1 a2 b01 b02 b12 : R) : R :=
  Q0 ^ 2 * a0 + Q1 ^ 2 * a1 + Q2 ^ 2 * a2
    + 2 * (Q0 * Q1 * b01 + Q0 * Q2 * b02 + Q1 * Q2 * b12)

omit [Invertible (2 : R)] [Invertible (3 : R)] in
/-- **Thomson + subtraction split.** On a strand-symmetric pairing the charge form
is `b·Q_tot² + (a − b)·ΣQᵢ²`. -/
theorem chargeForm_symCore (Q0 Q1 Q2 a b : R) :
    chargeForm Q0 Q1 Q2 a a a b b b
      = b * (Q0 + Q1 + Q2) ^ 2 + (a - b) * (Q0 ^ 2 + Q1 ^ 2 + Q2 ^ 2) := by
  unfold chargeForm; ring

omit [Invertible (2 : R)] in
/-- **Proton minus neutron, any symmetric pairing** (odd strand in position 2).
Only the like-flavour pair `b₀₁` enters off the diagonal. -/
theorem pMinusN_general (a0 a1 a2 b01 b02 b12 : R) :
    chargeForm (2 * ⅟(3 : R)) (2 * ⅟(3 : R)) (-⅟(3 : R)) a0 a1 a2 b01 b02 b12
      - chargeForm (-⅟(3 : R)) (-⅟(3 : R)) (2 * ⅟(3 : R)) a0 a1 a2 b01 b02 b12
      = (a0 + a1 - a2) * ⅟(3 : R) + 2 * b01 * ⅟(3 : R) := by
  calc chargeForm (2 * ⅟(3 : R)) (2 * ⅟(3 : R)) (-⅟(3 : R)) a0 a1 a2 b01 b02 b12
        - chargeForm (-⅟(3 : R)) (-⅟(3 : R)) (2 * ⅟(3 : R)) a0 a1 a2 b01 b02 b12
      = ((3 : R) * ⅟(3 : R)) * ((a0 + a1 - a2) * ⅟(3 : R) + 2 * b01 * ⅟(3 : R)) := by
          unfold chargeForm; ring
    _ = (a0 + a1 - a2) * ⅟(3 : R) + 2 * b01 * ⅟(3 : R) := by
          rw [mul_invOf_self, one_mul]

omit [Invertible (2 : R)] in
/-- **Proton minus neutron, strand-symmetric pairing:** `a·3⁻¹ + 2b·3⁻¹`. -/
theorem pMinusN_symCore (a b : R) :
    chargeForm (2 * ⅟(3 : R)) (2 * ⅟(3 : R)) (-⅟(3 : R)) a a a b b b
      - chargeForm (-⅟(3 : R)) (-⅟(3 : R)) (2 * ⅟(3 : R)) a a a b b b
      = a * ⅟(3 : R) + 2 * b * ⅟(3 : R) := by
  rw [pMinusN_general]; ring

omit [Invertible (2 : R)] in
/-- Total charges: proton `1`, neutron `0`. -/
theorem totalCharge_proton : (2 * ⅟(3 : R) + 2 * ⅟(3 : R) + -⅟(3 : R)) = 1 := by
  linear_combination mul_invOf_self (3 : R)

omit [Invertible (2 : R)] in
theorem totalCharge_neutron : (-⅟(3 : R) + -⅟(3 : R) + 2 * ⅟(3 : R)) = 0 := by ring

/-- The convention-D Markov parameter `z_D = q³·u⁻¹` for `u = q² + 1`. -/
def zD (q u : Rˣ) : R := (q : R) ^ 3 * (↑u⁻¹ : R)

/-- The single-strand clasp scalar `E₄(σ₃²) = 1 + (q − q⁻¹)·z_D`. -/
def merScalar (q u : Rˣ) : R := 1 + ((q : R) - (↑q⁻¹ : R)) * zD q u

omit [Invertible (2 : R)] [Invertible (3 : R)] in
theorem merScalar_eq (q u : Rˣ) (hu : (u : R) = (q : R) ^ 2 + 1) :
    merScalar q u = ((q : R) ^ 4 + 1) * (↑u⁻¹ : R) := by
  unfold merScalar zD
  have hq3 : ((q : R) - (↑q⁻¹ : R)) * (q : R) ^ 3 = (q : R) ^ 4 - (q : R) ^ 2 := by
    linear_combination (-(q : R) ^ 2) * q.mul_inv
  calc 1 + ((q : R) - (↑q⁻¹ : R)) * ((q : R) ^ 3 * (↑u⁻¹ : R))
      = (u : R) * (↑u⁻¹ : R) + (((q : R) - (↑q⁻¹ : R)) * (q : R) ^ 3) * (↑u⁻¹ : R) := by
          rw [u.mul_inv]; ring
    _ = ((q : R) ^ 4 + 1) * (↑u⁻¹ : R) := by rw [hq3, hu]; ring

omit [Invertible (3 : R)] in
theorem merScalar_one : merScalar (1 : Rˣ) (unitOfInvertible (2 : R)) = 1 := by
  unfold merScalar; simp

omit [Invertible (2 : R)] in
/-- **Factorised clasps.** Diagonal `m·t`, like-flavour pair `m²·t + c`. -/
theorem pMinusN_factorised (t m c b02 b12 : R) :
    chargeForm (2 * ⅟(3 : R)) (2 * ⅟(3 : R)) (-⅟(3 : R))
        (m * t) (m * t) (m * t) (m ^ 2 * t + c) b02 b12
      - chargeForm (-⅟(3 : R)) (-⅟(3 : R)) (2 * ⅟(3 : R))
          (m * t) (m * t) (m * t) (m ^ 2 * t + c) b02 b12
      = t * (m * ⅟(3 : R) + 2 * m ^ 2 * ⅟(3 : R)) + 2 * c * ⅟(3 : R) := by
  rw [pMinusN_general]; ring

omit [Invertible (2 : R)] in
/-- **Connected part.** With the disconnected pieces removed (diagonal `0`), only
`2c·3⁻¹` survives: the Thomson piece is what the subtraction removes. -/
theorem pMinusN_connected (c b02 b12 : R) :
    chargeForm (2 * ⅟(3 : R)) (2 * ⅟(3 : R)) (-⅟(3 : R)) 0 0 0 c b02 b12
      - chargeForm (-⅟(3 : R)) (-⅟(3 : R)) (2 * ⅟(3 : R)) 0 0 0 c b02 b12
      = 2 * c * ⅟(3 : R) := by
  rw [pMinusN_general]; ring

omit [Invertible (2 : R)] in
/-- **Classical point.** At `t = m = 1`, `c = 0` the split is `1 = Q_p² − Q_n²`. -/
theorem pMinusN_at_classical_point (b02 b12 : R) :
    chargeForm (2 * ⅟(3 : R)) (2 * ⅟(3 : R)) (-⅟(3 : R))
        (1 * 1) (1 * 1) (1 * 1) (1 ^ 2 * 1 + 0) b02 b12
      - chargeForm (-⅟(3 : R)) (-⅟(3 : R)) (2 * ⅟(3 : R))
          (1 * 1) (1 * 1) (1 * 1) (1 ^ 2 * 1 + 0) b02 b12
      = 1 := by
  rw [pMinusN_factorised]
  linear_combination mul_invOf_self (3 : R)

/-- Probe-measured closed form of `tr_D((σ₀σ₁⁻¹)³)` (not derived here), for `u = q² + 1`. -/
def trBor (q u : Rˣ) : R :=
  1 - ((q : R) ^ 2 - 1) ^ 4 * ((q : R) ^ 4 + (q : R) ^ 2 + 1) * (↑q⁻¹ : R) ^ 4 * (↑u⁻¹ : R) ^ 2

omit [Invertible (3 : R)] in
theorem trBor_one : trBor (1 : Rˣ) (unitOfInvertible (2 : R)) = 1 := by
  unfold trBor; simp

/-- Probe-measured numerator scale of the connected pair term (not derived here). -/
def connK (q u : Rˣ) : R :=
  ((q : R) ^ 2 - 1) ^ 5 * ((q : R) ^ 4 + 1) ^ 2 * ((q : R) ^ 4 + (q : R) ^ 2 + 1)
    * ⅟(2 : R) * (↑u⁻¹ : R) ^ 4

omit [Invertible (3 : R)] in
theorem connK_one : connK (1 : Rˣ) (unitOfInvertible (2 : R)) = 0 := by
  unfold connK; simp

end QOU.MassTheory.PhotonClaspChargeForm
