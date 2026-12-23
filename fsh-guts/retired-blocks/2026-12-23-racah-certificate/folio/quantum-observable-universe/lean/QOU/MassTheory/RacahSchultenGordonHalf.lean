/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.MassTheory.RacahSchultenGordonProof

/-!
# The q-Schulten–Gordon recursion in Racah data, and half-integer spins

Human statement (see `docs/audits/2026-12-04-racah-schulten-gordon.md`, §Half-integer spins):

The Racah sum depends on the spins only through the four face sums `aᵢ` and three
opposite-pair sums `bₖ`, with `a₁+a₂+a₃+a₄ = b₁+b₂+b₃`. These are integers for half-integer
spins whose faces have integer perimeter. Working directly with `(aᵢ, bₖ)`:

* `racahTermAB_mul_denominators`: each term is `[z+1]` times a balanced `q`-multinomial
  (integrality over `ℤ[q, q⁻¹]`), whenever `Σaᵢ = Σbₖ`.
* `qSchultenGordon_AB`: the recursion `cupAB · S⁺ + pAB · S + cdnAB · S⁻ = 0`, proved by a
  q-Zeilberger certificate in the atoms `q, q^z, q^{a₁}, …, q^{a₄}, q^{b₁}, q^{b₂}` (the
  integer-spin certificate rewritten with `x² = q^{a₁+a₂-b₃}`, `y₂² = q^{a₁+a₃-b₂}`, …; it
  only has even powers of `x, yᵢ`, so no square root of `q` is needed). No triangle
  hypotheses.
* Half-integer spins: `racahSumHalf` (doubled labels `Jᵢ = 2jᵢ`), `racahSumHalf_even`
  (even labels give the integer-spin sum), `racahHalf_term_mul_denominators` and
  `qSchultenGordon_half`.

Taylor–Woodward Prop. 4.1.1 (Cited result: arxiv-math-0305113v3#proposition:4.1.1).
No `sorry`, no axiom, no `ℝ`/`ℂ`, no empirical value.
-/

set_option autoImplicit false

namespace QOU.MassTheory.RacahSchultenGordon

open Finset

section CertificateAB

variable {K : Type*} [Field K]

/-- Part of the Racah-data certificate (generated, exact). -/
def dm2_0 (q a₁ a₂ a₃ a₄ b₁ b₂ : K) : K := (-(a₁^2*a₂^2*a₃^4*a₄^4*q^4)) + (a₁^2*a₂^2*a₃^4*a₄^2*q^2) + (a₁^2*a₂^2*a₃^2*a₄^4*q^2) + (a₁^2*a₂^2*a₃^2*a₄^2*b₁^2*b₂^2*q^8)

/-- Part of the Racah-data certificate (generated, exact). -/
def dm2_1 (q a₁ a₂ a₃ a₄ b₁ b₂ : K) : K := (-(a₁^2*a₂^2*a₃^2*a₄^2*b₁^2*q^4)) + (-(a₁^2*a₂^2*a₃^2*a₄^2*b₂^2*q^4)) + (-(a₁^2*a₂^2*a₃^2*b₁^2*b₂^2*q^2)) + (-(a₁^2*a₂^2*a₄^2*b₁^2*b₂^2*q^2))

/-- Part of the Racah-data certificate (generated, exact). -/
def dm2_2 (q a₁ a₂ a₃ a₄ b₁ b₂ : K) : K := (a₁^2*a₂^2*b₁^4*b₂^2*q^4) + (a₁^2*a₂^2*b₁^2*b₂^4*q^4) + (a₁^2*a₃^2*a₄^2*b₁^2*b₂^2*q^2) + (-(a₁^2*b₁^4*b₂^4*q^6))

/-- Part of the Racah-data certificate (generated, exact). -/
def dm2_3 (q a₁ a₂ a₃ a₄ b₁ b₂ : K) : K := (a₂^2*a₃^2*a₄^2*b₁^2*b₂^2*q^2) + (-(a₂^2*b₁^4*b₂^4*q^6)) + (-(a₃^2*a₄^2*b₁^2*b₂^2)) + (b₁^4*b₂^4*q^4)

/-- Racah-data certificate coefficient (generated, exact). -/
def dm2 (q a₁ a₂ a₃ a₄ b₁ b₂ : K) : K :=
  -(dm2_0 q a₁ a₂ a₃ a₄ b₁ b₂ + dm2_1 q a₁ a₂ a₃ a₄ b₁ b₂ + dm2_2 q a₁ a₂ a₃ a₄ b₁ b₂ + dm2_3 q a₁ a₂ a₃ a₄ b₁ b₂) * (a₁*a₂*a₃^2*a₄^2*b₁*b₂*q^2)⁻¹

/-- Part of the Racah-data certificate (generated, exact). -/
def d0_0 (q a₁ a₂ a₃ a₄ b₁ b₂ : K) : K := (-(a₁^2*a₂^2*a₃^4*a₄^4*b₁^2*q^4)) + (-(a₁^2*a₂^2*a₃^4*a₄^4*b₂^2*q^4)) + (a₁^2*a₂^2*a₃^4*a₄^4) + (a₁^2*a₂^2*a₃^2*a₄^2*b₁^4*b₂^2*q^8)

/-- Part of the Racah-data certificate (generated, exact). -/
def d0_1 (q a₁ a₂ a₃ a₄ b₁ b₂ : K) : K := (a₁^2*a₂^2*a₃^2*a₄^2*b₁^2*b₂^4*q^8) + (-(a₁^2*a₂^2*a₃^2*a₄^2*b₁^2*b₂^2*q^4)) + (-(a₁^2*a₂^2*a₃^2*a₄^2*b₁^2*b₂^2)) + (a₁^2*a₂^2*b₁^4*b₂^4*q^4)

/-- Part of the Racah-data certificate (generated, exact). -/
def d0_2 (q a₁ a₂ a₃ a₄ b₁ b₂ : K) : K := (a₁^2*a₃^4*a₄^2*b₁^2*b₂^2*q^4) + (a₁^2*a₃^2*a₄^4*b₁^2*b₂^2*q^4) + (-(a₁^2*a₃^2*a₄^2*b₁^4*b₂^2*q^6)) + (a₁^2*a₃^2*a₄^2*b₁^4*b₂^2*q^2)

/-- Part of the Racah-data certificate (generated, exact). -/
def d0_3 (q a₁ a₂ a₃ a₄ b₁ b₂ : K) : K := (-(a₁^2*a₃^2*a₄^2*b₁^2*b₂^4*q^6)) + (a₁^2*a₃^2*a₄^2*b₁^2*b₂^4*q^2) + (-(a₁^2*a₃^2*b₁^4*b₂^4*q^4)) + (-(a₁^2*a₄^2*b₁^4*b₂^4*q^4))

/-- Part of the Racah-data certificate (generated, exact). -/
def d0_4 (q a₁ a₂ a₃ a₄ b₁ b₂ : K) : K := (a₂^2*a₃^4*a₄^2*b₁^2*b₂^2*q^4) + (a₂^2*a₃^2*a₄^4*b₁^2*b₂^2*q^4) + (-(a₂^2*a₃^2*a₄^2*b₁^4*b₂^2*q^6)) + (a₂^2*a₃^2*a₄^2*b₁^4*b₂^2*q^2)

/-- Part of the Racah-data certificate (generated, exact). -/
def d0_5 (q a₁ a₂ a₃ a₄ b₁ b₂ : K) : K := (-(a₂^2*a₃^2*a₄^2*b₁^2*b₂^4*q^6)) + (a₂^2*a₃^2*a₄^2*b₁^2*b₂^4*q^2) + (-(a₂^2*a₃^2*b₁^4*b₂^4*q^4)) + (-(a₂^2*a₄^2*b₁^4*b₂^4*q^4))

/-- Part of the Racah-data certificate (generated, exact). -/
def d0_6 (q a₁ a₂ a₃ a₄ b₁ b₂ : K) : K := (-(a₃^4*a₄^4*b₁^2*b₂^2*q^4)) + (a₃^2*a₄^2*b₁^4*b₂^4*q^8) + (a₃^2*a₄^2*b₁^4*b₂^4*q^4) + (-(a₃^2*a₄^2*b₁^4*b₂^2))

/-- Part of the Racah-data certificate (generated, exact). -/
def d0_7 (q a₁ a₂ a₃ a₄ b₁ b₂ : K) : K := (-(a₃^2*a₄^2*b₁^2*b₂^4)) + (-(b₁^6*b₂^6*q^8)) + (b₁^6*b₂^4*q^4) + (b₁^4*b₂^6*q^4)

/-- Racah-data certificate coefficient (generated, exact). -/
def d0 (q a₁ a₂ a₃ a₄ b₁ b₂ : K) : K :=
  (d0_0 q a₁ a₂ a₃ a₄ b₁ b₂ + d0_1 q a₁ a₂ a₃ a₄ b₁ b₂ + d0_2 q a₁ a₂ a₃ a₄ b₁ b₂ + d0_3 q a₁ a₂ a₃ a₄ b₁ b₂ + d0_4 q a₁ a₂ a₃ a₄ b₁ b₂ + d0_5 q a₁ a₂ a₃ a₄ b₁ b₂ + d0_6 q a₁ a₂ a₃ a₄ b₁ b₂ + d0_7 q a₁ a₂ a₃ a₄ b₁ b₂) * (a₁*a₂*a₃^2*a₄^2*b₁^3*b₂^3*q^4)⁻¹

/-- Part of the Racah-data certificate (generated, exact). -/
def d2_0 (q a₁ a₂ a₃ a₄ b₁ b₂ : K) : K := (-(a₁^2*a₂^2*a₃^4*a₄^4*q^4)) + (a₁^2*a₂^2*a₃^2*a₄^2*b₁^2*b₂^2*q^8) + (a₁^2*a₃^4*a₄^4*q^2) + (-(a₁^2*a₃^2*a₄^2*b₁^2*b₂^2*q^6))

/-- Part of the Racah-data certificate (generated, exact). -/
def d2_1 (q a₁ a₂ a₃ a₄ b₁ b₂ : K) : K := (a₂^2*a₃^4*a₄^4*q^2) + (-(a₂^2*a₃^2*a₄^2*b₁^2*b₂^2*q^6)) + (-(a₃^4*a₄^4*b₁^2*q^4)) + (-(a₃^4*a₄^4*b₂^2*q^4))

/-- Part of the Racah-data certificate (generated, exact). -/
def d2_2 (q a₁ a₂ a₃ a₄ b₁ b₂ : K) : K := (a₃^4*a₄^2*b₁^2*b₂^2*q^6) + (a₃^2*a₄^4*b₁^2*b₂^2*q^6) + (a₃^2*a₄^2*b₁^4*b₂^2*q^4) + (a₃^2*a₄^2*b₁^2*b₂^4*q^4)

/-- Part of the Racah-data certificate (generated, exact). -/
def d2_3 (q a₁ a₂ a₃ a₄ b₁ b₂ : K) : K := (-(a₃^2*a₄^2*b₁^2*b₂^2)) + (-(a₃^2*b₁^4*b₂^4*q^6)) + (-(a₄^2*b₁^4*b₂^4*q^6)) + (b₁^4*b₂^4*q^4)

/-- Racah-data certificate coefficient (generated, exact). -/
def d2 (q a₁ a₂ a₃ a₄ b₁ b₂ : K) : K :=
  -(d2_0 q a₁ a₂ a₃ a₄ b₁ b₂ + d2_1 q a₁ a₂ a₃ a₄ b₁ b₂ + d2_2 q a₁ a₂ a₃ a₄ b₁ b₂ + d2_3 q a₁ a₂ a₃ a₄ b₁ b₂) * (a₁*a₂*a₃^2*a₄^2*b₁^3*b₂^3*q^6)⁻¹

/-- The Racah-data certificate `R(v) = c₋₂ v⁻² + c₀ + c₂ v²` (times `(q - q⁻¹)⁵`). -/
def certAB (q a₁ a₂ a₃ a₄ b₁ b₂ v : K) : K :=
  dm2 q a₁ a₂ a₃ a₄ b₁ b₂ * v⁻¹ ^ 2 + d0 q a₁ a₂ a₃ a₄ b₁ b₂ + d2 q a₁ a₂ a₃ a₄ b₁ b₂ * v ^ 2

set_option maxHeartbeats 4000000 in
/-- **The q-Zeilberger identity in Racah data** (atoms `q`, `u = q^z`, `aᵢ = q^{aᵢ}`,
`bₖ = q^{bₖ}`, with `q^{b₃} = a₁a₂a₃a₄/(b₁b₂)`). -/
theorem wz_identityAB (q u a₁ a₂ a₃ a₄ b₁ b₂ : K) (hq : q ≠ 0) (hu : u ≠ 0) (h1 : a₁ ≠ 0)
    (h2 : a₂ ≠ 0) (h3 : a₃ ≠ 0) (h4 : a₄ ≠ 0) (h5 : b₁ ≠ 0) (h6 : b₂ ≠ 0) :
    -(nn (q ^ 2 * u) * nn (q * b₁ * u⁻¹) * nn (q * b₂ * u⁻¹) * nn ((a₁ * a₂ * a₃ * a₄ * (b₁ * b₂)⁻¹) * u⁻¹)) * certAB q a₁ a₂ a₃ a₄ b₁ b₂ (q * u)
      - nn (q * u * a₁⁻¹) * nn (q * u * a₂⁻¹) * nn (u * a₃⁻¹) * nn (u * a₄⁻¹) * certAB q a₁ a₂ a₃ a₄ b₁ b₂ u
    = nn ((a₁ * a₂ * (a₁ * a₂ * a₃ * a₄ * (b₁ * b₂)⁻¹)⁻¹)) * nn (q * b₁ * a₄⁻¹) * nn (q * b₂ * a₃⁻¹) * nn (q * b₁ * a₃⁻¹) * nn (q * b₂ * a₄⁻¹) * (nn (u * a₁⁻¹) * nn (q * u * a₁⁻¹) * nn (u * a₂⁻¹) * nn (q * u * a₂⁻¹))
      + (nn ((a₁ * a₂ * (a₁ * a₂ * a₃ * a₄ * (b₁ * b₂)⁻¹)⁻¹)) * nn (q * (a₁ * a₂ * (a₁ * a₂ * a₃ * a₄ * (b₁ * b₂)⁻¹)⁻¹)) * nn (q ^ 2 * (a₁ * a₂ * (a₁ * a₂ * a₃ * a₄ * (b₁ * b₂)⁻¹)⁻¹)) * nn (q * a₄) * nn ((a₁ * a₂ * a₃ * a₄ * (b₁ * b₂)⁻¹) * a₃⁻¹) - nn ((a₁ * a₂ * (a₁ * a₂ * a₃ * a₄ * (b₁ * b₂)⁻¹)⁻¹)) * nn ((a₁ * a₂ * a₃ * a₄ * (b₁ * b₂)⁻¹) * a₂⁻¹) * nn (q * b₁ * a₄⁻¹) * nn ((a₁ * a₂ * a₃ * a₄ * (b₁ * b₂)⁻¹) * a₁⁻¹) * nn (q * b₂ * a₄⁻¹) - nn (q ^ 2 * (a₁ * a₂ * (a₁ * a₂ * a₃ * a₄ * (b₁ * b₂)⁻¹)⁻¹)) * nn (q * a₁) * nn (b₂ * a₃⁻¹) * nn (q * a₂) * nn (b₁ * a₃⁻¹)) * (nn (q * u * a₁⁻¹) * nn (q * u * a₂⁻¹) * nn (q * b₁ * u⁻¹) * nn (q * b₂ * u⁻¹))
      + nn (q ^ 2 * (a₁ * a₂ * (a₁ * a₂ * a₃ * a₄ * (b₁ * b₂)⁻¹)⁻¹)) * nn (q * (a₁ * a₂ * a₃ * a₄ * (b₁ * b₂)⁻¹) * a₂⁻¹) * nn (q * a₁) * nn (q * (a₁ * a₂ * a₃ * a₄ * (b₁ * b₂)⁻¹) * a₁⁻¹) * nn (q * a₂) * (nn (b₁ * u⁻¹) * nn (q * b₁ * u⁻¹) * nn (b₂ * u⁻¹) * nn (q * b₂ * u⁻¹)) := by
  unfold nn certAB dm2 dm2_0 dm2_1 dm2_2 dm2_3 d0 d0_0 d0_1 d0_2 d0_3 d0_4 d0_5 d0_6 d0_7 d2 d2_0 d2_1 d2_2 d2_3
  field_simp
  ring

end CertificateAB

section RacahData

variable {K : Type*} [Field K] (q : Kˣ)

/-- Leading coefficient in Racah data: `[J][b₁-a₄+1][b₂-a₃+1][b₁-a₃+1][b₂-a₄+1]`,
`J = a₁ + a₂ - b₃ = 2j`. -/
def cupAB (a₁ a₂ a₃ a₄ b₁ b₂ b₃ : ℤ) : K := qZ q (a₁ + a₂ - b₃) * qZ q (b₁ - a₄ + 1) * qZ q (b₂ - a₃ + 1) * qZ q (b₁ - a₃ + 1) * qZ q (b₂ - a₄ + 1)

/-- Trailing coefficient in Racah data: `[J+2][b₃-a₂+1][a₁+1][b₃-a₁+1][a₂+1]`. -/
def cdnAB (a₁ a₂ a₃ a₄ b₁ b₂ b₃ : ℤ) : K := qZ q (a₁ + a₂ - b₃ + 2) * qZ q (b₃ - a₂ + 1) * qZ q (a₁ + 1) * qZ q (b₃ - a₁ + 1) * qZ q (a₂ + 1)

/-- Middle coefficient in Racah data (Taylor–Woodward's `P`). -/
def pAB (a₁ a₂ a₃ a₄ b₁ b₂ b₃ : ℤ) : K :=
  (qZ q (a₁ + a₂ - b₃) * qZ q (a₁ + a₂ - b₃ + 1) * qZ q (a₁ + a₂ - b₃ + 2) * qZ q (a₄ + 1) * qZ q (b₃ - a₃) - qZ q (a₁ + a₂ - b₃) * qZ q (b₃ - a₂) * qZ q (b₁ - a₄ + 1) * qZ q (b₃ - a₁) * qZ q (b₂ - a₄ + 1) - qZ q (a₁ + a₂ - b₃ + 2) * qZ q (a₁ + 1) * qZ q (b₂ - a₃) * qZ q (a₂ + 1) * qZ q (b₁ - a₃))

/-- The certificate at index `z` in Racah data, divided by `(q - q⁻¹)⁵`. -/
def certZAB (a₁ a₂ a₃ a₄ b₁ b₂ z : ℤ) : K :=
  certAB (q : K) ((q : K) ^ a₁) ((q : K) ^ a₂) ((q : K) ^ a₃) ((q : K) ^ a₄) ((q : K) ^ b₁)
    ((q : K) ^ b₂) ((q : K) ^ z) / ((q : K) - (q : K)⁻¹) ^ 5

/-- The Racah term at integer index `z` in Racah data (four face sums `aᵢ`, three pair sums
`bₖ`), with `1/[n]! = 0` for `n < 0`. -/
def tAB (a₁ a₂ a₃ a₄ b₁ b₂ b₃ z : ℤ) : K :=
  (-1 : K) ^ z * nf q z * rf q (z - a₁) * rf q (z - a₂) * rf q (z - a₃) * rf q (z - a₄) *
    rf q (b₁ - z) * rf q (b₂ - z) * rf q (b₃ - z)

/-- Certificate base term. -/
def wAB (a₁ a₂ a₃ a₄ b₁ b₂ b₃ z : ℤ) : K :=
  (-1 : K) ^ z * nf q z * rf q (z - a₁) * rf q (z - a₂) * rf q (z - a₃ - 1) * rf q (z - a₄ - 1) *
    rf q (b₁ + 1 - z) * rf q (b₂ + 1 - z) * rf q (b₃ - z)

/-- `G(z)` in Racah data. -/
def gAB (a₁ a₂ a₃ a₄ b₁ b₂ b₃ z : ℤ) : K :=
  wAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ z * certZAB q a₁ a₂ a₃ a₄ b₁ b₂ z

set_option linter.unusedSimpArgs false in
set_option maxHeartbeats 4000000 in
/-- The Racah-data q-Zeilberger identity in quantum-integer form. -/
theorem wz_qZ_AB (z a₁ a₂ a₃ a₄ b₁ b₂ b₃ : ℤ) (hb₃ : b₃ = a₁ + a₂ + a₃ + a₄ - b₁ - b₂) :
    -(qZ q (z + 2) * qZ q (b₁ + 1 - z) * qZ q (b₂ + 1 - z) * qZ q (b₃ - z)) * certZAB q a₁ a₂ a₃ a₄ b₁ b₂ (z + 1)
      - qZ q (z - a₁ + 1) * qZ q (z - a₂ + 1) * qZ q (z - a₃) * qZ q (z - a₄) * certZAB q a₁ a₂ a₃ a₄ b₁ b₂ z
    = cupAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ * (qZ q (z - a₁) * qZ q (z - a₁ + 1) * qZ q (z - a₂) * qZ q (z - a₂ + 1))
      + pAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ * (qZ q (z - a₁ + 1) * qZ q (z - a₂ + 1) * qZ q (b₁ + 1 - z) * qZ q (b₂ + 1 - z))
      + cdnAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ * (qZ q (b₁ - z) * qZ q (b₁ + 1 - z) * qZ q (b₂ - z) * qZ q (b₂ + 1 - z)) := by
  have hq0 : (q : K) ≠ 0 := q.ne_zero
  have key := wz_identityAB (q : K) ((q : K) ^ z) ((q : K) ^ a₁) ((q : K) ^ a₂) ((q : K) ^ a₃)
    ((q : K) ^ a₄) ((q : K) ^ b₁) ((q : K) ^ b₂) hq0 (zpow_ne_zero _ hq0) (zpow_ne_zero _ hq0)
    (zpow_ne_zero _ hq0) (zpow_ne_zero _ hq0) (zpow_ne_zero _ hq0) (zpow_ne_zero _ hq0)
    (zpow_ne_zero _ hq0)
  have E : ∀ (n : ℤ) (m : K), (q : K) ^ n = m → qZ q n = nn m * ((q : K) - (q : K)⁻¹)⁻¹ :=
    qZ_nn q
  have zs : ∀ a b : ℤ, (q : K) ^ (a + b) = (q : K) ^ a * (q : K) ^ b := fun a b => zpow_add₀ hq0 a b
  have zd : ∀ a b : ℤ, (q : K) ^ (a - b) = (q : K) ^ a * ((q : K) ^ b)⁻¹ := fun a b => by
    rw [zpow_sub₀ hq0, div_eq_mul_inv]
  have z1 : (q : K) ^ (1 : ℤ) = (q : K) := zpow_one (q : K)
  have z2 : (q : K) ^ (2 : ℤ) = (q : K) ^ 2 := zpow_ofNat (q : K) 2
  unfold cupAB pAB cdnAB
  rw [
    E (z + 2) ((q : K) ^ 2 * ((q : K) ^ z)) (by simp only [hb₃, zs, zd, z1, z2] <;> field_simp <;> ring),
    E (b₁ + 1 - z) ((q : K) * ((q : K) ^ b₁) * ((q : K) ^ z)⁻¹) (by simp only [hb₃, zs, zd, z1, z2] <;> field_simp <;> ring),
    E (b₂ + 1 - z) ((q : K) * ((q : K) ^ b₂) * ((q : K) ^ z)⁻¹) (by simp only [hb₃, zs, zd, z1, z2] <;> field_simp <;> ring),
    E (b₃ - z) ((((q : K) ^ a₁) * ((q : K) ^ a₂) * ((q : K) ^ a₃) * ((q : K) ^ a₄) * (((q : K) ^ b₁) * ((q : K) ^ b₂))⁻¹) * ((q : K) ^ z)⁻¹) (by simp only [hb₃, zs, zd, z1, z2] <;> field_simp <;> ring),
    E (z - a₁ + 1) ((q : K) * ((q : K) ^ z) * ((q : K) ^ a₁)⁻¹) (by simp only [hb₃, zs, zd, z1, z2] <;> field_simp <;> ring),
    E (z - a₂ + 1) ((q : K) * ((q : K) ^ z) * ((q : K) ^ a₂)⁻¹) (by simp only [hb₃, zs, zd, z1, z2] <;> field_simp <;> ring),
    E (z - a₃) (((q : K) ^ z) * ((q : K) ^ a₃)⁻¹) (by simp only [hb₃, zs, zd, z1, z2] <;> field_simp <;> ring),
    E (z - a₄) (((q : K) ^ z) * ((q : K) ^ a₄)⁻¹) (by simp only [hb₃, zs, zd, z1, z2] <;> field_simp <;> ring),
    E (z - a₁) (((q : K) ^ z) * ((q : K) ^ a₁)⁻¹) (by simp only [hb₃, zs, zd, z1, z2] <;> field_simp <;> ring),
    E (z - a₂) (((q : K) ^ z) * ((q : K) ^ a₂)⁻¹) (by simp only [hb₃, zs, zd, z1, z2] <;> field_simp <;> ring),
    E (b₁ - z) (((q : K) ^ b₁) * ((q : K) ^ z)⁻¹) (by simp only [hb₃, zs, zd, z1, z2] <;> field_simp <;> ring),
    E (b₂ - z) (((q : K) ^ b₂) * ((q : K) ^ z)⁻¹) (by simp only [hb₃, zs, zd, z1, z2] <;> field_simp <;> ring),
    E (a₁ + a₂ - b₃) ((((q : K) ^ a₁) * ((q : K) ^ a₂) * (((q : K) ^ a₁) * ((q : K) ^ a₂) * ((q : K) ^ a₃) * ((q : K) ^ a₄) * (((q : K) ^ b₁) * ((q : K) ^ b₂))⁻¹)⁻¹)) (by simp only [hb₃, zs, zd, z1, z2] <;> field_simp <;> ring),
    E (a₁ + a₂ - b₃ + 1) ((q : K) * (((q : K) ^ a₁) * ((q : K) ^ a₂) * (((q : K) ^ a₁) * ((q : K) ^ a₂) * ((q : K) ^ a₃) * ((q : K) ^ a₄) * (((q : K) ^ b₁) * ((q : K) ^ b₂))⁻¹)⁻¹)) (by simp only [hb₃, zs, zd, z1, z2] <;> field_simp <;> ring),
    E (a₁ + a₂ - b₃ + 2) ((q : K) ^ 2 * (((q : K) ^ a₁) * ((q : K) ^ a₂) * (((q : K) ^ a₁) * ((q : K) ^ a₂) * ((q : K) ^ a₃) * ((q : K) ^ a₄) * (((q : K) ^ b₁) * ((q : K) ^ b₂))⁻¹)⁻¹)) (by simp only [hb₃, zs, zd, z1, z2] <;> field_simp <;> ring),
    E (b₁ - a₄ + 1) ((q : K) * ((q : K) ^ b₁) * ((q : K) ^ a₄)⁻¹) (by simp only [hb₃, zs, zd, z1, z2] <;> field_simp <;> ring),
    E (b₂ - a₃ + 1) ((q : K) * ((q : K) ^ b₂) * ((q : K) ^ a₃)⁻¹) (by simp only [hb₃, zs, zd, z1, z2] <;> field_simp <;> ring),
    E (b₁ - a₃ + 1) ((q : K) * ((q : K) ^ b₁) * ((q : K) ^ a₃)⁻¹) (by simp only [hb₃, zs, zd, z1, z2] <;> field_simp <;> ring),
    E (b₂ - a₄ + 1) ((q : K) * ((q : K) ^ b₂) * ((q : K) ^ a₄)⁻¹) (by simp only [hb₃, zs, zd, z1, z2] <;> field_simp <;> ring),
    E (b₃ - a₂ + 1) ((q : K) * (((q : K) ^ a₁) * ((q : K) ^ a₂) * ((q : K) ^ a₃) * ((q : K) ^ a₄) * (((q : K) ^ b₁) * ((q : K) ^ b₂))⁻¹) * ((q : K) ^ a₂)⁻¹) (by simp only [hb₃, zs, zd, z1, z2] <;> field_simp <;> ring),
    E (a₁ + 1) ((q : K) * ((q : K) ^ a₁)) (by simp only [hb₃, zs, zd, z1, z2] <;> field_simp <;> ring),
    E (b₃ - a₁ + 1) ((q : K) * (((q : K) ^ a₁) * ((q : K) ^ a₂) * ((q : K) ^ a₃) * ((q : K) ^ a₄) * (((q : K) ^ b₁) * ((q : K) ^ b₂))⁻¹) * ((q : K) ^ a₁)⁻¹) (by simp only [hb₃, zs, zd, z1, z2] <;> field_simp <;> ring),
    E (a₂ + 1) ((q : K) * ((q : K) ^ a₂)) (by simp only [hb₃, zs, zd, z1, z2] <;> field_simp <;> ring),
    E (a₄ + 1) ((q : K) * ((q : K) ^ a₄)) (by simp only [hb₃, zs, zd, z1, z2] <;> field_simp <;> ring),
    E (b₃ - a₃) ((((q : K) ^ a₁) * ((q : K) ^ a₂) * ((q : K) ^ a₃) * ((q : K) ^ a₄) * (((q : K) ^ b₁) * ((q : K) ^ b₂))⁻¹) * ((q : K) ^ a₃)⁻¹) (by simp only [hb₃, zs, zd, z1, z2] <;> field_simp <;> ring),
    E (b₃ - a₂) ((((q : K) ^ a₁) * ((q : K) ^ a₂) * ((q : K) ^ a₃) * ((q : K) ^ a₄) * (((q : K) ^ b₁) * ((q : K) ^ b₂))⁻¹) * ((q : K) ^ a₂)⁻¹) (by simp only [hb₃, zs, zd, z1, z2] <;> field_simp <;> ring),
    E (b₃ - a₁) ((((q : K) ^ a₁) * ((q : K) ^ a₂) * ((q : K) ^ a₃) * ((q : K) ^ a₄) * (((q : K) ^ b₁) * ((q : K) ^ b₂))⁻¹) * ((q : K) ^ a₁)⁻¹) (by simp only [hb₃, zs, zd, z1, z2] <;> field_simp <;> ring),
    E (b₂ - a₃) (((q : K) ^ b₂) * ((q : K) ^ a₃)⁻¹) (by simp only [hb₃, zs, zd, z1, z2] <;> field_simp <;> ring),
    E (b₁ - a₃) (((q : K) ^ b₁) * ((q : K) ^ a₃)⁻¹) (by simp only [hb₃, zs, zd, z1, z2] <;> field_simp <;> ring)]
  have c1 : certZAB q a₁ a₂ a₃ a₄ b₁ b₂ (z + 1) = certAB (q : K) ((q : K) ^ a₁) ((q : K) ^ a₂)
      ((q : K) ^ a₃) ((q : K) ^ a₄) ((q : K) ^ b₁) ((q : K) ^ b₂) ((q : K) * ((q : K) ^ z))
      * ((q : K) - (q : K)⁻¹)⁻¹ ^ 5 := by
    unfold certZAB; rw [zs, z1, mul_comm ((q : K) ^ z) (q : K), div_eq_mul_inv, inv_pow]
  have c0 : certZAB q a₁ a₂ a₃ a₄ b₁ b₂ z = certAB (q : K) ((q : K) ^ a₁) ((q : K) ^ a₂)
      ((q : K) ^ a₃) ((q : K) ^ a₄) ((q : K) ^ b₁) ((q : K) ^ b₂) ((q : K) ^ z)
      * ((q : K) - (q : K)⁻¹)⁻¹ ^ 5 := by
    unfold certZAB; rw [div_eq_mul_inv, inv_pow]
  rw [c1, c0]
  generalize ((q : K) - (q : K)⁻¹)⁻¹ = D
  generalize certAB (q : K) ((q : K) ^ a₁) ((q : K) ^ a₂) ((q : K) ^ a₃) ((q : K) ^ a₄)
    ((q : K) ^ b₁) ((q : K) ^ b₂) ((q : K) * ((q : K) ^ z)) = C₁ at key ⊢
  generalize certAB (q : K) ((q : K) ^ a₁) ((q : K) ^ a₂) ((q : K) ^ a₃) ((q : K) ^ a₄)
    ((q : K) ^ b₁) ((q : K) ^ b₂) ((q : K) ^ z) = C₀ at key ⊢
  linear_combination D ^ 9 * key


/-- The step `L(z) = G(z+1) - G(z)` in Racah data, `z ≥ -1`. -/
theorem wz_step_AB (hd : (q : K) - (q : K)⁻¹ ≠ 0) (hq : ∀ n : ℕ, 0 < n → qintB q n ≠ 0)
    (a₁ a₂ a₃ a₄ b₁ b₂ b₃ z : ℤ) (hb₃ : b₃ = a₁ + a₂ + a₃ + a₄ - b₁ - b₂) (hz : -1 ≤ z) :
    cupAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ * tAB q (a₁ + 1) (a₂ + 1) a₃ a₄ (b₁ + 1) (b₂ + 1) b₃ z
      + pAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ * tAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ z
      + cdnAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ * tAB q (a₁ - 1) (a₂ - 1) a₃ a₄ (b₁ - 1) (b₂ - 1) b₃ z
    = gAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ (z + 1) - gAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ z := by
  have rp := rf_pred q hd hq
  set R₁ := rf q (z - a₁ + 1)
  set R₂ := rf q (z - a₂ + 1)
  set R₃ := rf q (z - a₃)
  set R₄ := rf q (z - a₄)
  set R₅ := rf q (b₁ + 1 - z)
  set R₆ := rf q (b₂ + 1 - z)
  set R₇ := rf q (b₃ - z)
  set F := nf q z
  set s := (-1 : K) ^ z
  have x1 : rf q (z - a₁) = qZ q (z - a₁ + 1) * R₁ := rp _ _ (by ring)
  have x2 : rf q (z - a₂) = qZ q (z - a₂ + 1) * R₂ := rp _ _ (by ring)
  have x1u : rf q (z - (a₁ + 1)) = qZ q (z - a₁) * (qZ q (z - a₁ + 1) * R₁) := by
    rw [← x1]; exact rp _ _ (by ring)
  have x2u : rf q (z - (a₂ + 1)) = qZ q (z - a₂) * (qZ q (z - a₂ + 1) * R₂) := by
    rw [← x2]; exact rp _ _ (by ring)
  have x1d : rf q (z - (a₁ - 1)) = R₁ := rf_congr q (by ring)
  have x2d : rf q (z - (a₂ - 1)) = R₂ := rf_congr q (by ring)
  have y1 : rf q (b₁ - z) = qZ q (b₁ + 1 - z) * R₅ := rp _ _ (by ring)
  have y2 : rf q (b₂ - z) = qZ q (b₂ + 1 - z) * R₆ := rp _ _ (by ring)
  have y1u : rf q (b₁ + 1 - z) = R₅ := rfl
  have y1d : rf q (b₁ - 1 - z) = qZ q (b₁ - z) * (qZ q (b₁ + 1 - z) * R₅) := by
    rw [← y1]; exact rp _ _ (by ring)
  have y2d : rf q (b₂ - 1 - z) = qZ q (b₂ - z) * (qZ q (b₂ + 1 - z) * R₆) := by
    rw [← y2]; exact rp _ _ (by ring)
  have c3 : rf q (z - a₃ - 1) = qZ q (z - a₃) * R₃ := rp _ _ (by ring)
  have c4 : rf q (z - a₄ - 1) = qZ q (z - a₄) * R₄ := rp _ _ (by ring)
  have w1 : rf q (z + 1 - a₁) = R₁ := rf_congr q (by ring)
  have w2 : rf q (z + 1 - a₂) = R₂ := rf_congr q (by ring)
  have w3 : rf q (z + 1 - a₃ - 1) = R₃ := rf_congr q (by ring)
  have w4 : rf q (z + 1 - a₄ - 1) = R₄ := rf_congr q (by ring)
  have w5 : rf q (b₁ + 1 - (z + 1)) = qZ q (b₁ + 1 - z) * R₅ := rp _ _ (by ring)
  have w6 : rf q (b₂ + 1 - (z + 1)) = qZ q (b₂ + 1 - z) * R₆ := rp _ _ (by ring)
  have w7 : rf q (b₃ - (z + 1)) = qZ q (b₃ - z) * R₇ := rp _ _ (by ring)
  have wn : nf q (z + 1) = qZ q (z + 2) * F := nf_succ q hd hz
  have ws : (-1 : K) ^ (z + 1) = -s := by
    rw [zpow_add_one₀ (by norm_num : (-1 : K) ≠ 0)]; ring
  have key := wz_qZ_AB q z a₁ a₂ a₃ a₄ b₁ b₂ b₃ hb₃
  unfold gAB wAB tAB
  rw [x1u, x2u, x1d, x2d, y1d, y2d, x1, x2, y1, y2, c3, c4, w1, w2, w3, w4, w5, w6, w7, wn, ws]
  linear_combination (-(s * F * R₁ * R₂ * R₃ * R₄ * R₅ * R₆ * R₇)) * key

/-- Telescoping in Racah data. -/
theorem wz_telescope_AB (hd : (q : K) - (q : K)⁻¹ ≠ 0) (hq : ∀ n : ℕ, 0 < n → qintB q n ≠ 0)
    (a₁ a₂ a₃ a₄ b₁ b₂ b₃ : ℤ) (hb₃ : b₃ = a₁ + a₂ + a₃ + a₄ - b₁ - b₂) (ha₁ : 0 ≤ a₁)
    (n : ℕ) (hn : b₃ + 2 ≤ n) :
    cupAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ *
        ∑ k ∈ range n, tAB q (a₁ + 1) (a₂ + 1) a₃ a₄ (b₁ + 1) (b₂ + 1) b₃ ((k : ℤ) - 1)
      + pAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ * ∑ k ∈ range n, tAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ ((k : ℤ) - 1)
      + cdnAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ *
        ∑ k ∈ range n, tAB q (a₁ - 1) (a₂ - 1) a₃ a₄ (b₁ - 1) (b₂ - 1) b₃ ((k : ℤ) - 1) = 0 := by
  rw [mul_sum, mul_sum, mul_sum, ← sum_add_distrib, ← sum_add_distrib]
  have hstep : ∀ k ∈ range n,
      cupAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ * tAB q (a₁ + 1) (a₂ + 1) a₃ a₄ (b₁ + 1) (b₂ + 1) b₃ ((k : ℤ) - 1)
        + pAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ * tAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ ((k : ℤ) - 1)
        + cdnAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ * tAB q (a₁ - 1) (a₂ - 1) a₃ a₄ (b₁ - 1) (b₂ - 1) b₃ ((k : ℤ) - 1)
      = gAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ (((k + 1 : ℕ) : ℤ) - 1) - gAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ ((k : ℤ) - 1) := by
    intro k _
    rw [wz_step_AB q hd hq a₁ a₂ a₃ a₄ b₁ b₂ b₃ _ hb₃ (by omega)]
    congr 2; push_cast; ring
  rw [sum_congr rfl hstep,
    sum_range_sub (fun k : ℕ => gAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ ((k : ℤ) - 1)) n]
  have g0 : gAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ (((0 : ℕ) : ℤ) - 1) = 0 := by
    unfold gAB wAB; rw [rf_neg q (by push_cast; omega : ((0 : ℕ) : ℤ) - 1 - a₁ < 0)]
    ring
  have gn : gAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ ((n : ℤ) - 1) = 0 := by
    unfold gAB wAB; rw [rf_neg q (by omega : b₃ - ((n : ℤ) - 1) < 0)]
    ring
  simp only [g0, gn, sub_zero]

/-! ### The Racah sum in Racah data -/

/-- The seven factorial arguments in Racah data. -/
def partsAB (a₁ a₂ a₃ a₄ b₁ b₂ b₃ z : ℕ) : List ℕ :=
  [z - a₁, z - a₂, z - a₃, z - a₄, b₁ - z, b₂ - z, b₃ - z]

/-- Lower end of the range. -/
def loAB (a₁ a₂ a₃ a₄ : ℕ) : ℕ := max (max a₁ a₂) (max a₃ a₄)

/-- Upper end of the range. -/
def hiAB (b₁ b₂ b₃ : ℕ) : ℕ := min (min b₁ b₂) b₃

/-- The balanced Racah sum in Racah data (any face sums `aᵢ`, pair sums `bₖ`). -/
def racahSumAB (a₁ a₂ a₃ a₄ b₁ b₂ b₃ : ℕ) : K :=
  ∑ z ∈ Icc (loAB a₁ a₂ a₃ a₄) (hiAB b₁ b₂ b₃),
    (-1 : K) ^ z * (qintB q (z + 1) * qmultB q (partsAB a₁ a₂ a₃ a₄ b₁ b₂ b₃ z))

/-- The integer-spin Racah sum is the Racah-data sum at its face and pair sums. -/
theorem racahSumB_eq_AB (j₁ j₂ j₃ j₄ j₅ j₆ : ℕ) :
    racahSumB q j₁ j₂ j₃ j₄ j₅ j₆ = racahSumAB q (j₁ + j₂ + j₃) (j₁ + j₅ + j₆) (j₂ + j₄ + j₆)
      (j₃ + j₄ + j₅) (j₁ + j₂ + j₄ + j₅) (j₁ + j₃ + j₄ + j₆) (j₂ + j₃ + j₅ + j₆) := rfl

/-- **Integrality in Racah data.** If `a₁+a₂+a₃+a₄ = b₁+b₂+b₃`, each term
`[z+1] · qmultB(parts)` clears the seven factorials: it equals `[z+1]! / Π [part]!`. -/
theorem racahTermAB_mul_denominators (a₁ a₂ a₃ a₄ b₁ b₂ b₃ z : ℕ)
    (hsum : a₁ + a₂ + a₃ + a₄ = b₁ + b₂ + b₃)
    (hz : z ∈ Icc (loAB a₁ a₂ a₃ a₄) (hiAB b₁ b₂ b₃)) :
    qintB q (z + 1) * qmultB q (partsAB a₁ a₂ a₃ a₄ b₁ b₂ b₃ z)
        * ((partsAB a₁ a₂ a₃ a₄ b₁ b₂ b₃ z).map (qfactB q)).prod = qfactB q (z + 1) := by
  have hs : (partsAB a₁ a₂ a₃ a₄ b₁ b₂ b₃ z).sum = z := by
    simp only [loAB, hiAB, mem_Icc, max_le_iff, le_min_iff] at hz
    simp only [partsAB, List.sum_cons, List.sum_nil]
    omega
  rw [mul_assoc, qmultB_mul_prod, hs, qfactB_succ]

/-- The integer-indexed sum is the Racah-data sum. -/
theorem sum_tAB_eq (hd : (q : K) - (q : K)⁻¹ ≠ 0) (hq : ∀ n : ℕ, 0 < n → qintB q n ≠ 0)
    (a₁ a₂ a₃ a₄ b₁ b₂ b₃ n : ℕ) (hsum : a₁ + a₂ + a₃ + a₄ = b₁ + b₂ + b₃)
    (hn : b₃ + 2 ≤ n) :
    ∑ k ∈ range n, tAB q (a₁ : ℤ) a₂ a₃ a₄ b₁ b₂ b₃ ((k : ℤ) - 1)
      = racahSumAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ := by
  have hfact : ∀ m, qfactB q m ≠ 0 := by
    intro m; induction m with
    | zero => simp [qfactB]
    | succ m ih => rw [qfactB_succ]; exact mul_ne_zero (hq _ (by omega)) ih
  obtain ⟨N, rfl⟩ : ∃ N, n = N + 1 := ⟨n - 1, by omega⟩
  rw [sum_range_succ']
  have t0 : tAB q (a₁ : ℤ) a₂ a₃ a₄ b₁ b₂ b₃ (((0 : ℕ) : ℤ) - 1) = 0 := by
    unfold tAB
    rw [rf_neg q (by push_cast; omega : ((0 : ℕ) : ℤ) - 1 - (a₁ : ℤ) < 0)]
    ring
  rw [t0, add_zero]
  simp only [Nat.cast_add, Nat.cast_one, add_sub_cancel_right]
  have teq : ∀ m ∈ Icc (loAB a₁ a₂ a₃ a₄) (hiAB b₁ b₂ b₃),
      (-1 : K) ^ m * (qintB q (m + 1) * qmultB q (partsAB a₁ a₂ a₃ a₄ b₁ b₂ b₃ m))
        = tAB q (a₁ : ℤ) a₂ a₃ a₄ b₁ b₂ b₃ (m : ℤ) := by
    intro m hm
    have hc := racahTermAB_mul_denominators q a₁ a₂ a₃ a₄ b₁ b₂ b₃ m hsum hm
    have hne : ((partsAB a₁ a₂ a₃ a₄ b₁ b₂ b₃ m).map (qfactB q)).prod ≠ 0 := by
      refine List.prod_ne_zero ?_
      simp only [List.mem_map, not_exists, not_and]
      intro n _ h
      exact hfact n h
    rw [show qintB q (m + 1) * qmultB q (partsAB a₁ a₂ a₃ a₄ b₁ b₂ b₃ m)
        = qfactB q (m + 1) / ((partsAB a₁ a₂ a₃ a₄ b₁ b₂ b₃ m).map (qfactB q)).prod
        from (eq_div_iff hne).mpr hc]
    simp only [loAB, hiAB, mem_Icc, max_le_iff, le_min_iff] at hm
    unfold tAB
    rw [show (m : ℤ) - (a₁ : ℤ) = ((m - a₁ : ℕ) : ℤ) by omega,
      show (m : ℤ) - (a₂ : ℤ) = ((m - a₂ : ℕ) : ℤ) by omega,
      show (m : ℤ) - (a₃ : ℤ) = ((m - a₃ : ℕ) : ℤ) by omega,
      show (m : ℤ) - (a₄ : ℤ) = ((m - a₄ : ℕ) : ℤ) by omega,
      show (b₁ : ℤ) - m = ((b₁ - m : ℕ) : ℤ) by omega,
      show (b₂ : ℤ) - m = ((b₂ - m : ℕ) : ℤ) by omega,
      show (b₃ : ℤ) - m = ((b₃ - m : ℕ) : ℤ) by omega]
    simp only [rf_natCast, nf_natCast, zpow_natCast, partsAB, List.map_cons, List.map_nil,
      List.prod_cons, List.prod_nil, div_eq_mul_inv, mul_inv, mul_one]
    ring
  rw [racahSumAB, sum_congr rfl teq]
  symm
  apply sum_subset
  · intro m hm
    simp only [loAB, hiAB, mem_Icc, max_le_iff, le_min_iff] at hm
    simp only [mem_range]; omega
  · intro m _ hm
    simp only [loAB, hiAB, mem_Icc, max_le_iff, le_min_iff, not_and_or, not_le] at hm
    unfold tAB
    rcases hm with ((h | h) | h | h) | ((h | h) | h)
    · rw [rf_neg q (by omega : (m : ℤ) - (a₁ : ℤ) < 0)]; ring
    · rw [rf_neg q (by omega : (m : ℤ) - (a₂ : ℤ) < 0)]; ring
    · rw [rf_neg q (by omega : (m : ℤ) - (a₃ : ℤ) < 0)]; ring
    · rw [rf_neg q (by omega : (m : ℤ) - (a₄ : ℤ) < 0)]; ring
    · rw [rf_neg q (by omega : (b₁ : ℤ) - m < 0)]; ring
    · rw [rf_neg q (by omega : (b₂ : ℤ) - m < 0)]; ring
    · rw [rf_neg q (by omega : (b₃ : ℤ) - m < 0)]; ring

/-- **The q-Schulten–Gordon recursion in Racah data** (no triangle hypotheses). For natural
face sums `aᵢ` and pair sums `bₖ` with `a₁+a₂+a₃+a₄ = b₁+b₂+b₃` and `a₁, a₂, b₁, b₂ ≥ 1`,
moving the edge `j` by `±1` (which moves `a₁, a₂, b₁, b₂` together) gives
`cupAB · S⁺ + pAB · S + cdnAB · S⁻ = 0`.

Cited result: arxiv-math-0305113v3#proposition:4.1.1 -/
theorem qSchultenGordon_AB (hd : (q : K) - (q : K)⁻¹ ≠ 0)
    (hq : ∀ n : ℕ, 0 < n → qintB q n ≠ 0) (a₁ a₂ a₃ a₄ b₁ b₂ b₃ : ℕ)
    (hsum : a₁ + a₂ + a₃ + a₄ = b₁ + b₂ + b₃) (h₁ : 1 ≤ a₁) (h₂ : 1 ≤ a₂) (h₃ : 1 ≤ b₁)
    (h₄ : 1 ≤ b₂) :
    cupAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ * racahSumAB q (a₁ + 1) (a₂ + 1) a₃ a₄ (b₁ + 1) (b₂ + 1) b₃
      + pAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ * racahSumAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃
      + cdnAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ * racahSumAB q (a₁ - 1) (a₂ - 1) a₃ a₄ (b₁ - 1) (b₂ - 1) b₃
    = 0 := by
  have T := wz_telescope_AB q hd hq a₁ a₂ a₃ a₄ b₁ b₂ b₃ (by omega) (by omega) (b₃ + 2)
    (by push_cast; omega)
  rw [show (a₁ : ℤ) + 1 = ((a₁ + 1 : ℕ) : ℤ) by push_cast; ring,
    show (a₂ : ℤ) + 1 = ((a₂ + 1 : ℕ) : ℤ) by push_cast; ring,
    show (b₁ : ℤ) + 1 = ((b₁ + 1 : ℕ) : ℤ) by push_cast; ring,
    show (b₂ : ℤ) + 1 = ((b₂ + 1 : ℕ) : ℤ) by push_cast; ring,
    show (a₁ : ℤ) - 1 = ((a₁ - 1 : ℕ) : ℤ) by omega,
    show (a₂ : ℤ) - 1 = ((a₂ - 1 : ℕ) : ℤ) by omega,
    show (b₁ : ℤ) - 1 = ((b₁ - 1 : ℕ) : ℤ) by omega,
    show (b₂ : ℤ) - 1 = ((b₂ - 1 : ℕ) : ℤ) by omega,
    sum_tAB_eq q hd hq (a₁ + 1) (a₂ + 1) a₃ a₄ (b₁ + 1) (b₂ + 1) b₃ _ (by omega) le_rfl,
    sum_tAB_eq q hd hq a₁ a₂ a₃ a₄ b₁ b₂ b₃ _ hsum le_rfl,
    sum_tAB_eq q hd hq (a₁ - 1) (a₂ - 1) a₃ a₄ (b₁ - 1) (b₂ - 1) b₃ _ (by omega) le_rfl] at T
  exact T

/-! ### Half-integer spins (doubled labels) -/

/-- The Racah sum for half-integer spins `jᵢ = Jᵢ/2`, from doubled labels `Jᵢ ∈ ℕ`.
Meaningful when each face sum `J + J₂ + J₃`, … is even. -/
def racahSumHalf (J J₂ J₃ J₄ J₅ J₆ : ℕ) : K :=
  racahSumAB q ((J + J₂ + J₃) / 2) ((J + J₅ + J₆) / 2) ((J₂ + J₄ + J₆) / 2) ((J₃ + J₄ + J₅) / 2)
    ((J + J₂ + J₄ + J₅) / 2) ((J + J₃ + J₄ + J₆) / 2) ((J₂ + J₃ + J₅ + J₆) / 2)

/-- Even doubled labels recover the integer-spin Racah sum. -/
theorem racahSumHalf_even (j₁ j₂ j₃ j₄ j₅ j₆ : ℕ) :
    racahSumHalf q (2 * j₁) (2 * j₂) (2 * j₃) (2 * j₄) (2 * j₅) (2 * j₆)
      = racahSumB q j₁ j₂ j₃ j₄ j₅ j₆ := by
  rw [racahSumB_eq_AB, racahSumHalf]
  congr 1 <;> omega

/-- **Half-integer integrality.** With every face sum even, each term of the half-integer
Racah sum is `[z+1]` times a balanced `q`-multinomial, clearing the seven factorials. -/
theorem racahHalf_term_mul_denominators (J J₂ J₃ J₄ J₅ J₆ z : ℕ)
    (p₁ : (J + J₂ + J₃) % 2 = 0) (p₂ : (J + J₅ + J₆) % 2 = 0) (p₃ : (J₂ + J₄ + J₆) % 2 = 0)
    (p₄ : (J₃ + J₄ + J₅) % 2 = 0)
    (hz : z ∈ Icc (loAB ((J + J₂ + J₃) / 2) ((J + J₅ + J₆) / 2) ((J₂ + J₄ + J₆) / 2)
      ((J₃ + J₄ + J₅) / 2)) (hiAB ((J + J₂ + J₄ + J₅) / 2) ((J + J₃ + J₄ + J₆) / 2)
      ((J₂ + J₃ + J₅ + J₆) / 2))) :
    qintB q (z + 1) * qmultB q (partsAB ((J + J₂ + J₃) / 2) ((J + J₅ + J₆) / 2)
        ((J₂ + J₄ + J₆) / 2) ((J₃ + J₄ + J₅) / 2) ((J + J₂ + J₄ + J₅) / 2) ((J + J₃ + J₄ + J₆) / 2)
        ((J₂ + J₃ + J₅ + J₆) / 2) z)
      * ((partsAB ((J + J₂ + J₃) / 2) ((J + J₅ + J₆) / 2) ((J₂ + J₄ + J₆) / 2)
        ((J₃ + J₄ + J₅) / 2) ((J + J₂ + J₄ + J₅) / 2) ((J + J₃ + J₄ + J₆) / 2)
        ((J₂ + J₃ + J₅ + J₆) / 2) z).map (qfactB q)).prod = qfactB q (z + 1) :=
  racahTermAB_mul_denominators q _ _ _ _ _ _ _ z (by omega) hz

/-- **The q-Schulten–Gordon recursion for half-integer spins.** Doubled labels `J, J₂, …, J₆`
with every face sum even and `J ≥ 2` (edge `j = J/2 ≥ 1`); moving `j` by `±1` moves `J` by
`±2`. The coefficients are `cupAB`, `pAB`, `cdnAB` at the face sums `aᵢ` and pair sums `bₖ`
(halves of the doubled sums); in spin form they are Taylor–Woodward's `[2j]·…`, `P`,
`[2j+2]·…`. No triangle hypotheses are needed for the plain sums.

Cited result: arxiv-math-0305113v3#proposition:4.1.1 -/
theorem qSchultenGordon_half (hd : (q : K) - (q : K)⁻¹ ≠ 0)
    (hq : ∀ n : ℕ, 0 < n → qintB q n ≠ 0) (J J₂ J₃ J₄ J₅ J₆ : ℕ) (hJ : 2 ≤ J)
    (p₁ : (J + J₂ + J₃) % 2 = 0) (p₂ : (J + J₅ + J₆) % 2 = 0) (p₃ : (J₂ + J₄ + J₆) % 2 = 0)
    (p₄ : (J₃ + J₄ + J₅) % 2 = 0) :
    cupAB q (((J + J₂ + J₃) / 2 : ℕ) : ℤ) ((J + J₅ + J₆) / 2 : ℕ) ((J₂ + J₄ + J₆) / 2 : ℕ)
        ((J₃ + J₄ + J₅) / 2 : ℕ) ((J + J₂ + J₄ + J₅) / 2 : ℕ) ((J + J₃ + J₄ + J₆) / 2 : ℕ)
        ((J₂ + J₃ + J₅ + J₆) / 2 : ℕ) * racahSumHalf q (J + 2) J₂ J₃ J₄ J₅ J₆
      + pAB q (((J + J₂ + J₃) / 2 : ℕ) : ℤ) ((J + J₅ + J₆) / 2 : ℕ) ((J₂ + J₄ + J₆) / 2 : ℕ)
        ((J₃ + J₄ + J₅) / 2 : ℕ) ((J + J₂ + J₄ + J₅) / 2 : ℕ) ((J + J₃ + J₄ + J₆) / 2 : ℕ)
        ((J₂ + J₃ + J₅ + J₆) / 2 : ℕ) * racahSumHalf q J J₂ J₃ J₄ J₅ J₆
      + cdnAB q (((J + J₂ + J₃) / 2 : ℕ) : ℤ) ((J + J₅ + J₆) / 2 : ℕ) ((J₂ + J₄ + J₆) / 2 : ℕ)
        ((J₃ + J₄ + J₅) / 2 : ℕ) ((J + J₂ + J₄ + J₅) / 2 : ℕ) ((J + J₃ + J₄ + J₆) / 2 : ℕ)
        ((J₂ + J₃ + J₅ + J₆) / 2 : ℕ) * racahSumHalf q (J - 2) J₂ J₃ J₄ J₅ J₆ = 0 := by
  have R := qSchultenGordon_AB q hd hq ((J + J₂ + J₃) / 2) ((J + J₅ + J₆) / 2)
    ((J₂ + J₄ + J₆) / 2) ((J₃ + J₄ + J₅) / 2) ((J + J₂ + J₄ + J₅) / 2) ((J + J₃ + J₄ + J₆) / 2)
    ((J₂ + J₃ + J₅ + J₆) / 2) (by omega) (by omega) (by omega) (by omega) (by omega)
  have e1 : racahSumHalf q (J + 2) J₂ J₃ J₄ J₅ J₆ = racahSumAB q ((J + J₂ + J₃) / 2 + 1)
      ((J + J₅ + J₆) / 2 + 1) ((J₂ + J₄ + J₆) / 2) ((J₃ + J₄ + J₅) / 2)
      ((J + J₂ + J₄ + J₅) / 2 + 1) ((J + J₃ + J₄ + J₆) / 2 + 1) ((J₂ + J₃ + J₅ + J₆) / 2) := by
    unfold racahSumHalf; congr 1 <;> omega
  have e2 : racahSumHalf q (J - 2) J₂ J₃ J₄ J₅ J₆ = racahSumAB q ((J + J₂ + J₃) / 2 - 1)
      ((J + J₅ + J₆) / 2 - 1) ((J₂ + J₄ + J₆) / 2) ((J₃ + J₄ + J₅) / 2)
      ((J + J₂ + J₄ + J₅) / 2 - 1) ((J + J₃ + J₄ + J₆) / 2 - 1) ((J₂ + J₃ + J₅ + J₆) / 2) := by
    unfold racahSumHalf; congr 1 <;> omega
  rw [e1, e2]
  exact R

end RacahData

end QOU.MassTheory.RacahSchultenGordon
