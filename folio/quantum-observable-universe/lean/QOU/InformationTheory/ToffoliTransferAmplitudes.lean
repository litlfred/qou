/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.InformationTheory.ToffoliAllOrderingsConeAndRadical
import Mathlib.Tactic.LinearCombination

/-!
# The Toffoli transfer amplitudes, derived from the crossing-coefficient chain

Backs [`prop:toffoli-transfer-matrix`](../../../quantum-observable-universe/information-theory/toffoli-transfer-matrix.md)
and item 1 of [`prop:toffoli-lp-stability`](../../../quantum-observable-universe/information-theory/toffoli-lp-stability.md).

Everything here is computed from the definitions of
`QOU.InformationTheory.ToffoliAllOrderingsConeAndRadical`: the doubled crossing coefficients
`crossing2`, the generator chains `chain0Scaled`, `chain1Scaled`, the traced volumes
`tracedVol0_4 = 4 V̂₀`, `tracedVol1_2 = 2 V̂₁`, the diagonal entry `diagTransfer8 = 8 M_{k,k}` and
the target-flip entry `offDiagTransfer8 k m = 8 M_{m,k}`, i.e.
`P_flip = V̂₁ᵖᵃʳ (V̂₀ᵖᵃʳ − V̂₀ᵈᵃᵘ) + V̂₀ᵖᵃʳ (V̂₁ᵖᵃʳ − V̂₁ᵈᵃᵘ)`. No amplitude is assumed.

Orderings are `(k₀, k₁, k₂) : Bool³` with `true` a proton; `7 = (true, true, true)` and
`6 = (true, true, false)`. With `z = q³/(q² + 1)` and `h = q − q⁻¹`:

* item 1: `V̂₁ = z·c + d` with `c = 1` and `d ∈ {0, −h/2, −h}` for `𝔭𝔭`, mixed, `𝔫𝔫`
  (`tracedVol1_2_control_types`), pairwise distinct when `h ≠ 0` (`tracedVol1_2_control_types_distinct`);
* items 3, 4: `P_{7,6}`, `P_{6,7}` in closed form (`offDiag_76_closed_form`, `offDiag_67_closed_form`),
  and `P_{6,7} + P_{7,6} = q(q−1)²(q+1)²/(2(q²+1)) ≠ −0` away from `q = 1`;
* item 5: at `h = 0` (that is `q = 1`) every target-flip entry vanishes (`offDiagTransfer8_h_zero`);
* item 6: `P_{7,7}`, `P_{6,6}` in closed form and strictly positive for every `q > 0`.

Everything is stated over a commutative ring. The quotients `1/q` and `1/(q² + 1)` enter as
witnesses `qi`, `di` with `q · qi = 1` and `(q² + 1) · di = 1`, so `z = q³·di` and `h = q − qi`; a
closed form `X = N/D` is stated cleared, `X · D = N`. Over a field the witnesses are `q⁻¹` and
`(q² + 1)⁻¹` and the statements are the familiar ones. The sign statements hold in every ordered
commutative ring in which the witnesses exist.

-- Ref: [leitner2026] folio/quantum-observable-universe/information-theory/toffoli-transfer-matrix.ts
-/

set_option autoImplicit false

namespace QOU.InformationTheory

section CommRingCore

variable {R : Type*} [CommRing R]

/-- **Item 1 (type-dependence of the control crossing).** `2 V̂₁ = z·(2c) + (2d)` with `c = 1` and
`d = 0`, `−h/2`, `−h` for the `𝔭𝔭`, mixed and `𝔫𝔫` control pairs. -/
theorem tracedVol1_2_control_types (z h : R) :
    tracedVol1_2 true true z h = 2 * z ∧
    tracedVol1_2 true false z h = 2 * z - h ∧
    tracedVol1_2 false true z h = 2 * z - h ∧
    tracedVol1_2 false false z h = 2 * z - 2 * h := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
  · simp only [tracedVol1_2, chain1Scaled, crossing2]; ring

/-- **Item 5 (classical limit).** At `h = q − q⁻¹ = 0` all crossing types coincide, so every
target-flip entry `8 M_{m,k}` vanishes, for every pair of orderings. -/
theorem offDiagTransfer8_h_zero (k0 k1 k2 m0 m1 m2 : Bool) (z : R) :
    offDiagTransfer8 k0 k1 k2 m0 m1 m2 z 0 = 0 := by
  cases k0 <;> cases k1 <;> cases k2 <;> cases m0 <;> cases m1 <;> cases m2 <;>
  · simp only [offDiagTransfer8, tracedVol0_4, tracedVol1_2, chain0Scaled, chain1Scaled, crossing2]
    ring

end CommRingCore

section DomainDistinct

variable {R : Type*} [CommRing R] [NoZeroDivisors R]

/-- **Item 1, distinctness.** In a commutative ring without zero divisors in which `2 ≠ 0`, the
three control-crossing volumes `2 V̂₁(𝔭𝔭) = 2z`, `2 V̂₁(mixed) = 2z − h`, `2 V̂₁(𝔫𝔫) = 2z − 2h` are
pairwise distinct as soon as `h ≠ 0`. -/
theorem tracedVol1_2_control_types_distinct (z h : R) (h2 : (2 : R) ≠ 0) (hh : h ≠ 0) :
    tracedVol1_2 true true z h ≠ tracedVol1_2 true false z h ∧
    tracedVol1_2 true false z h ≠ tracedVol1_2 false false z h ∧
    tracedVol1_2 true true z h ≠ tracedVol1_2 false false z h := by
  obtain ⟨e1, e2, -, e4⟩ := tracedVol1_2_control_types z h
  rw [e1, e2, e4]
  refine ⟨?_, ?_, ?_⟩ <;> intro heq
  · exact hh (by linear_combination heq)
  · exact hh (by linear_combination heq)
  · exact (mul_ne_zero h2 hh) (by linear_combination heq)

end DomainDistinct

section ClearedClosedForms

variable {R : Type*} [CommRing R]

/-- The relation among the witnesses: `qi · di = qi − q · di`, i.e.
`1/(q(q²+1)) = 1/q − q/(q²+1)`. -/
theorem witness_partial_fraction {q qi di : R} (hqi : q * qi = 1) (hdi : (q ^ 2 + 1) * di = 1) :
    qi * di - qi + q * di = 0 := by
  linear_combination qi * hdi - (q * di) * hqi

/-- **Item 6, `P_(7, 7)`.** With `z = q³·di`, `h = q − qi`: `8 P_(7, 7) · (q²+1)² = 8 q³(q⁴+1)`. -/
theorem diag_77_cleared {q qi di : R} (hqi : q * qi = 1) (hdi : (q ^ 2 + 1) * di = 1) :
    diagTransfer8 true true true (q ^ 3 * di) (q - qi) * (q ^ 2 + 1) ^ 2 =
      8 * (q ^ 3 * (q ^ 4 + 1)) := by
  have h3 := witness_partial_fraction hqi hdi
  simp only [diagTransfer8, tracedVol0_4, tracedVol1_2, chain0Scaled, chain1Scaled, crossing2]
  linear_combination (-8*di^2*q^5*(q^2 + 1)^2) * hqi + (8*q^3*(di*q^6 - di*q^2 + q^4 + 1)) * hdi

/-- **Item 6, `P_(6, 6)`.** `8 P_(6, 6) · 4q(q²+1)² = 8 (q⁴+1)(q⁴+q²+2)`. -/
theorem diag_66_cleared {q qi di : R} (hqi : q * qi = 1) (hdi : (q ^ 2 + 1) * di = 1) :
    diagTransfer8 true true false (q ^ 3 * di) (q - qi) * (4 * q * (q ^ 2 + 1) ^ 2) =
      8 * ((q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 2)) := by
  have h3 := witness_partial_fraction hqi hdi
  simp only [diagTransfer8, tracedVol0_4, tracedVol1_2, chain0Scaled, chain1Scaled, crossing2]
  linear_combination (-8*(q^2 + 1)^2*(2*di^2*q^6 - 2*di*q^4 + di*q^3*qi + di*q^2 - 2)) * hqi + (8*q^2*(2*di*q^8 - 2*di*q^4 + q^6 + 3*q^4 + 5*q^2 - 1)) * hdi

/-- **Item 3, the `q`-AND `P_(7, 6)`** (input column `6`, output `7`):
`8 P_(7, 6) · 2q(q²+1)² = −8 (q−1)(q+1)(q⁶+q⁴+2q²+1)`. -/
theorem offDiag_76_cleared {q qi di : R} (hqi : q * qi = 1) (hdi : (q ^ 2 + 1) * di = 1) :
    offDiagTransfer8 true true false true true true (q ^ 3 * di) (q - qi) *
        (2 * q * (q ^ 2 + 1) ^ 2) =
      8 * -((q - 1) * (q + 1) * (q ^ 6 + q ^ 4 + 2 * q ^ 2 + 1)) := by
  have h3 := witness_partial_fraction hqi hdi
  simp only [offDiagTransfer8, tracedVol0_4, tracedVol1_2, chain0Scaled, chain1Scaled, crossing2]
  linear_combination (8*(q^2 + 1)^2*(di^2*q^6 + 1)) * hqi + (-8*q^6*(q - 1)*(q + 1)*(di*q^2 + di + 1)) * hdi

/-- **Item 4, the reverse flip `P_(6, 7)`** (input column `7`, output `6`):
`8 P_(6, 7) · 2q(q²+1)² = 8 (q−1)(q+1)(2q⁶+q⁴+q²+1)`. -/
theorem offDiag_67_cleared {q qi di : R} (hqi : q * qi = 1) (hdi : (q ^ 2 + 1) * di = 1) :
    offDiagTransfer8 true true true true true false (q ^ 3 * di) (q - qi) *
        (2 * q * (q ^ 2 + 1) ^ 2) =
      8 * ((q - 1) * (q + 1) * (2 * q ^ 6 + q ^ 4 + q ^ 2 + 1)) := by
  have h3 := witness_partial_fraction hqi hdi
  simp only [offDiagTransfer8, tracedVol0_4, tracedVol1_2, chain0Scaled, chain1Scaled, crossing2]
  linear_combination (-8*(q^2 + 1)^2*(di^2*q^6 + 2*di*q^4 - di*q^3*qi - di*q^2 + 1)) * hqi + (8*q^2*(q - 1)*(q + 1)*(di*q^6 + di*q^4 + 2*q^4 - 1)) * hdi

/-- **Antisymmetry defect.** `8 (P_(6, 7) + P_(7, 6)) · 2(q²+1) = 8 q(q−1)²(q+1)²`. -/
theorem offDiag_antisymmetry_defect_cleared {q qi di : R} (hqi : q * qi = 1)
    (hdi : (q ^ 2 + 1) * di = 1) :
    (offDiagTransfer8 true true true true true false (q ^ 3 * di) (q - qi) +
        offDiagTransfer8 true true false true true true (q ^ 3 * di) (q - qi)) *
        (2 * (q ^ 2 + 1)) =
      8 * (q * (q - 1) ^ 2 * (q + 1) ^ 2) := by
  have h3 := witness_partial_fraction hqi hdi
  simp only [offDiagTransfer8, tracedVol0_4, tracedVol1_2, chain0Scaled, chain1Scaled, crossing2]
  linear_combination (-8*di*q*(q^2 + 1)*(2*q^2 - q*qi - 1)) * hqi + (8*q*(q - 1)^2*(q + 1)^2) * hdi

end ClearedClosedForms

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma pos_of_mul_eq_pos {x d n : R} (hd : 0 < d) (h : x * d = n) (hn : 0 < n) : 0 < x := by
  by_contra hx
  push_neg at hx
  have := mul_nonpos_of_nonpos_of_nonneg hx hd.le
  rw [h] at this
  linarith

private lemma neg_of_mul_eq_neg {x d n : R} (hd : 0 < d) (h : x * d = n) (hn : n < 0) : x < 0 := by
  by_contra hx
  push_neg at hx
  have := mul_nonneg hx hd.le
  rw [h] at this
  linarith

private lemma eq_zero_iff_of_mul_eq {x d n : R} (hd : 0 < d) (h : x * d = n) : x = 0 ↔ n = 0 := by
  constructor
  · intro hx; rw [← h, hx, zero_mul]
  · intro hn
    rw [hn] at h
    rcases mul_eq_zero.1 h with h' | h'
    · exact h'
    · exact absurd h' hd.ne'

/-- **Toffoli transfer amplitudes: signs and zeros** (`prop:toffoli-transfer-matrix` items 3–6,
`prop:toffoli-lp-stability` item 1). In every ordered commutative ring, for every `q > 0` with
witnesses `q · qi = 1`, `(q² + 1) · di = 1`, and `z = q³·di`, `h = q − qi`: both diagonal amplitudes
are strictly positive; each off-diagonal amplitude is zero exactly at `q = 1`; for `q > 1`,
`P_(7, 6) < 0 < P_(6, 7)`; and the antisymmetry defect `P_(6, 7) + P_(7, 6)` is strictly positive away
from `q = 1`, so `P_(6, 7) ≠ −P_(7, 6)` there. -/
theorem toffoli_transfer_amplitudes_signs {q qi di : R} (hq : 0 < q) (hqi : q * qi = 1)
    (hdi : (q ^ 2 + 1) * di = 1) :
    let z := q ^ 3 * di
    let h := q - qi
    0 < diagTransfer8 true true true z h ∧
    0 < diagTransfer8 true true false z h ∧
    (offDiagTransfer8 true true false true true true z h = 0 ↔ q = 1) ∧
    (offDiagTransfer8 true true true true true false z h = 0 ↔ q = 1) ∧
    (1 < q → offDiagTransfer8 true true false true true true z h < 0 ∧
      0 < offDiagTransfer8 true true true true true false z h) ∧
    (q ≠ 1 → 0 < offDiagTransfer8 true true true true true false z h +
      offDiagTransfer8 true true false true true true z h) := by
  intro z h
  have e77 := diag_77_cleared hqi hdi
  have e66 := diag_66_cleared hqi hdi
  have e76 := offDiag_76_cleared hqi hdi
  have e67 := offDiag_67_cleared hqi hdi
  have eD := offDiag_antisymmetry_defect_cleared hqi hdi
  have hden : 0 < 2 * q * (q ^ 2 + 1) ^ 2 := by positivity
  have hs1 : 0 < q ^ 6 + q ^ 4 + 2 * q ^ 2 + 1 := by positivity
  have hs2 : 0 < 2 * q ^ 6 + q ^ 4 + q ^ 2 + 1 := by positivity
  have hq1 : 0 < q + 1 := by linarith
  have key : ∀ s : R, 0 < s → ((q - 1) * (q + 1) * s = 0 ↔ q = 1) := by
    intro s hs
    constructor
    · intro h0
      rcases mul_eq_zero.1 h0 with h1 | h1
      · rcases mul_eq_zero.1 h1 with h3 | h3
        · linarith
        · linarith
      · linarith
    · intro h1; rw [h1]; ring
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact pos_of_mul_eq_pos (by positivity) e77 (by positivity)
  · exact pos_of_mul_eq_pos (by positivity) e66 (by positivity)
  · rw [eq_zero_iff_of_mul_eq hden e76, mul_eq_zero, neg_eq_zero]
    constructor
    · rintro (h0 | h0)
      · norm_num at h0
      · exact (key _ hs1).1 h0
    · intro h1; exact Or.inr ((key _ hs1).2 h1)
  · rw [eq_zero_iff_of_mul_eq hden e67, mul_eq_zero]
    constructor
    · rintro (h0 | h0)
      · norm_num at h0
      · exact (key _ hs2).1 h0
    · intro h1; exact Or.inr ((key _ hs2).2 h1)
  · intro hgt
    have hp : 0 < q - 1 := by linarith
    refine ⟨neg_of_mul_eq_neg hden e76 ?_, pos_of_mul_eq_pos hden e67 (by positivity)⟩
    have : 0 < (q - 1) * (q + 1) * (q ^ 6 + q ^ 4 + 2 * q ^ 2 + 1) := by positivity
    linarith
  · intro hne
    have hsq : 0 < (q - 1) ^ 2 := by
      have : q - 1 ≠ 0 := sub_ne_zero.mpr hne
      positivity
    exact pos_of_mul_eq_pos (by positivity) eD (by positivity)

end Ordered

/-! ## `prop:toffoli-lp-stability` -/

section LPStability

variable {R : Type*} [CommRing R]

/-- **Longest-word channel in intrinsic coordinates.** For the all-proton ordering,
`8 (G t)₅ = 8 (z² + 2hz + 3h²z² + h³z + h⁴z²)` over any commutative ring. -/
theorem coneRow5_allProton_zh (z h : R) :
    (∑ j : Fin 6, gramMatrixZH z h 5 j * toffoli8NF true true true h j) =
      8 * (z ^ 2 + 2 * h * z + 3 * h ^ 2 * z ^ 2 + h ^ 3 * z + h ^ 4 * z ^ 2) := by
  rw [Fin.sum_univ_six]
  simp only [gramMatrixZH, toffoli8NF, chain0Scaled, chain1Scaled, crossing2]
  ring

/-- **The longest-word channel in `q`.** At `z = q³·di`, `h = q − qi`, for the all-proton ordering
`8 (G t)₅ · (q² + 1)² = 8 (q¹⁰ + q⁶ − q⁴ + q² − 1)`, i.e. `(G t)₅ = (q¹⁰ + q⁶ − q⁴ + q² − 1)/(q² + 1)²`. -/
theorem coneRow5_allProton_cleared {q qi di : R} (hqi : q * qi = 1)
    (hdi : (q ^ 2 + 1) * di = 1) :
    (∑ j : Fin 6, gramMatrixZH (q ^ 3 * di) (q - qi) 5 j * toffoli8NF true true true (q - qi) j) *
        (q ^ 2 + 1) ^ 2 =
      8 * (q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1) := by
  have h3 := witness_partial_fraction hqi hdi
  rw [coneRow5_allProton_zh]
  linear_combination (-8*di*(q^2 + 1)^2*(4*di*q^8 - 6*di*q^7*qi + 4*di*q^6*qi^2 - di*q^5*qi^3 + di*q^5*qi - di*q^4*qi^2 + di*q^4 - di*q^3*qi - di*q^2 + 3*q^4 - 3*q^3*qi + q^2*qi^2 - q^2 + q*qi + 1)) * hqi + (8*(di*q^12 + di*q^2 + q^10 + q^6 - q^4 + q^2 - 1)) * hdi

/-- **The curve relation.** At `z = q³·di`, `h = q − qi`:
`h³z − h²z² + 4hz − 4z² + 1 = 0`, equivalently `(q + q⁻¹)² z (z − h) = 1`. -/
theorem toffoli_zh_curve_relation {q qi di : R} (hqi : q * qi = 1)
    (hdi : (q ^ 2 + 1) * di = 1) :
    let z := q ^ 3 * di
    let h := q - qi
    h ^ 3 * z - h ^ 2 * z ^ 2 + 4 * h * z - 4 * z ^ 2 + 1 = 0 ∧
      (q + qi) ^ 2 * z * (z - h) = 1 := by
  intro z h
  have h3 := witness_partial_fraction hqi hdi
  refine ⟨?_, ?_⟩
  · simp only [z, h]
    linear_combination (di*(2*di*q^6 - di*q^5*qi - di*q^4 - 3*q^4 + 3*q^3*qi - q^2*qi^2 - q^2 - q*qi - 1)) * hqi + (-di*q^6 - di*q^4 - 1) * hdi
  · simp only [z, h]
    linear_combination (di*(2*di*q^6 + di*q^5*qi + di*q^4 - q^4 + q^3*qi + q^2*qi^2 + q^2 + q*qi + 1)) * hqi + (di*q^6 + di*q^4 + 1) * hdi

/-- **Degree-2 amplitude relation.** `(G t)₅` of the all-proton ordering lies in the degree-2
subring generated by `M₀₀ = (q⁴+1)/(q³(q²+1)²)`, `M₃₃ = q(q²+1)/4`, `M₄₄ = (q²+1)/(4q³)` and
`P_(7, 7) = q³(q⁴+1)/(q²+1)²`: with `f4` a witness of `4 · f4 = 1` and `8 (G t)₅` the sum below,
`36 (G t)₅ = −16 + 5M₀₀² − 240M₀₀M₃₃ − 40M₀₀M₄₄ + 10M₀₀P₇₇ − 112M₃₃² + 240M₃₃M₄₄ + 152M₃₃P₇₇
+ 80M₄₄² + 5P₇₇²`, i.e. `(G t)₅ = −4/9 + 5/36 M₀₀² − 20/3 M₀₀M₃₃ − …`, stated cleared as
`9 · 8(G t)₅ = 2 · (…)`. -/
theorem coneRow5_degree_two_relation {q qi di f4 : R} (hqi : q * qi = 1)
    (hdi : (q ^ 2 + 1) * di = 1) (hf4 : 4 * f4 = 1) :
    let M00 := (q ^ 4 + 1) * qi ^ 3 * di ^ 2
    let M33 := q * (q ^ 2 + 1) * f4
    let M44 := (q ^ 2 + 1) * f4 * qi ^ 3
    let P77 := q ^ 3 * (q ^ 4 + 1) * di ^ 2
    9 * (∑ j : Fin 6, gramMatrixZH (q ^ 3 * di) (q - qi) 5 j * toffoli8NF true true true (q - qi) j) =
      2 * (-16 + 5 * M00 ^ 2 - 240 * M00 * M33 - 40 * M00 * M44 + 10 * M00 * P77
        - 112 * M33 ^ 2 + 240 * M33 * M44 + 152 * M33 * P77 + 80 * M44 ^ 2 + 5 * P77 ^ 2) := by
  intro M00 M33 M44 P77
  have h3 := witness_partial_fraction hqi hdi
  rw [coneRow5_allProton_zh]
  simp only [M00, M33, M44, P77]
  linear_combination (-2*(10*di^4*q^10*qi^2 + 10*di^4*q^9*qi + 10*di^4*q^8 + 5*di^4*q^7*qi^5 + 5*di^4*q^6*qi^4 + 20*di^4*q^6*qi^2 + 5*di^4*q^5*qi^3 + 20*di^4*q^5*qi + 5*di^4*q^4*qi^2 + 20*di^4*q^4 + 10*di^4*q^3*qi^5 + 5*di^4*q^3*qi + 10*di^4*q^2*qi^4 + 10*di^4*q^2*qi^2 + 5*di^4*q^2 + 10*di^4*q*qi^3 + 10*di^4*q*qi - 5*di^4*qi^4 + 15*di^4*qi^2 - 5*di^4 - 5*di^3*qi^4 + 10*di^3*qi^2 - 25*di^3 - 240*di^2*f4*q^6*qi^2 - 40*di^2*f4*q^5*qi^5 - 240*di^2*f4*q^5*qi - 40*di^2*f4*q^4*qi^4 - 240*di^2*f4*q^4*qi^2 - 240*di^2*f4*q^4 - 40*di^2*f4*q^3*qi^5 - 40*di^2*f4*q^3*qi^3 - 240*di^2*f4*q^3*qi - 40*di^2*f4*q^2*qi^4 - 280*di^2*f4*q^2*qi^2 - 240*di^2*f4*q^2 - 40*di^2*f4*q*qi^5 - 40*di^2*f4*q*qi^3 - 280*di^2*f4*q*qi - 280*di^2*f4*qi^2 + 144*di^2*q^8 - 216*di^2*q^7*qi + 144*di^2*q^6*qi^2 - 36*di^2*q^5*qi^3 + 36*di^2*q^5*qi - 36*di^2*q^4*qi^2 + 36*di^2*q^4 - 36*di^2*q^3*qi - 36*di^2*q^2 - 5*di^2*qi^4 + 15*di^2*qi^2 - 40*di^2 + 40*di*f4*qi^4 - 40*di*f4*qi^2 + 320*di*f4 + 108*di*q^4 - 108*di*q^3*qi + 36*di*q^2*qi^2 - 36*di*q^2 + 36*di*q*qi - 5*di*qi^4 + 20*di*qi^2 - 24*di + 240*f4^2*q^4*qi^2 + 80*f4^2*q^3*qi^5 + 240*f4^2*q^3*qi + 80*f4^2*q^2*qi^4 + 480*f4^2*q^2*qi^2 + 240*f4^2*q^2 + 160*f4^2*q*qi^5 + 80*f4^2*q*qi^3 + 480*f4^2*q*qi + 160*f4^2*qi^4 + 320*f4^2*qi^2 + 480*f4^2)) * hqi + (-2*(5*di^3*q^12 - 5*di^3*q^10 + 15*di^3*q^8 - 5*di^3*q^6 + 10*di^3*q^4 + 10*di^3*q^2 - 5*di^3 + 5*di^2*q^10 - 10*di^2*q^8 + 25*di^2*q^6 - 30*di^2*q^4 + 40*di^2*q^2 - 30*di^2 + 152*di*f4*q^8 + 152*di*f4*q^4 - 240*di*f4*q^2 - 31*di*q^8 + 57*di*q^6 - 68*di*q^4 + 74*di*q^2 - 70*di + 152*f4*q^6 - 152*f4*q^4 + 304*f4*q^2 - 544*f4 - 31*q^6 + 52*q^4 - 84*q^2 + 122)) * hdi + (10*qi*(-di^3*qi^4 + di^3*qi^2 - 3*di^3 - di^2*qi^4 + 2*di^2*qi^2 - 5*di^2 + 8*di*f4*qi^4 + 56*di*f4 - di*qi^4 + 3*di*qi^2 - 8*di + 8*f4*qi^4 - 8*f4*qi^2 + 64*f4 - qi^4 + 4*qi^2 - 12)) * h3 + (2*(-216*di + 28*f4*q^6 + 56*f4*q^4 - 32*f4*q^2 - 20*f4*qi^6 - 40*f4*qi^4 - 80*f4*qi^2 - 120*f4 - 31*q^6 + 52*q^4 - 84*q^2 + 5*qi^6 - 20*qi^4 + 60*qi^2 + 106)) * hf4

/-- The quintic `q¹⁰ + q⁶ − q⁴ + q² − 1` is positive for `q ≥ 9/10` (stated `9 ≤ 10q`), in every
ordered commutative ring. -/
theorem coneRow5_numerator_pos [LinearOrder R] [IsStrictOrderedRing R] {q : R}
    (hq : 9 ≤ 10 * q) : 0 < q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1 := by
  have hq0 : 0 ≤ q := by nlinarith
  have hw : 0 ≤ 100 * q ^ 2 - 81 := by nlinarith
  set w := 100 * q ^ 2 - 81 with hwdef
  have key : (10 : R) ^ 10 * (q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1) =
      (w + 81) ^ 5 + 10 ^ 4 * (w + 81) ^ 3 - 10 ^ 6 * (w + 81) ^ 2 + 10 ^ 8 * (w + 81) - 10 ^ 10 := by
    rw [hwdef]; ring
  have hpos : 0 < (10 : R) ^ 10 * (q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1) := by
    rw [key]
    nlinarith [pow_nonneg hw 2, pow_nonneg hw 3, pow_nonneg hw 4, pow_nonneg hw 5]
  exact pos_of_mul_pos_right hpos (by positivity)

/-- **`prop:toffoli-lp-stability`, collected** (items 1, 3 and 4). In every ordered commutative
ring, with `q > 0`, witnesses `q · qi = 1`, `(q² + 1) · di = 1`, and `z = q³·di`, `h = q − qi`:

* item 1: the Toffoli amplitude signs and zeros (`toffoli_transfer_amplitudes_signs`);
* item 3: the cleared Gram matrix `(q²+1)² G_D(q)` annihilates the `(1³)` vector
  `(q³, −q², −q², q, q, −1)`, a multiple of `(1, −q⁻¹, −q⁻¹, q⁻², q⁻², −q⁻³)`, for every `q`;
* item 4: for every `q > 1`, every component of the cleared cone vector
  `(q²+1)² G_D(q) · 8q³ t(k₀, k₁, k₂, q)` is strictly positive for all eight strand-type orderings
  (the cleared factors are positive, so this is positivity of `G_D(q) · t`); and for the
  all-proton ordering the longest-word channel is `(q¹⁰ + q⁶ − q⁴ + q² − 1)/(q² + 1)²` (cleared),
  positive for `q ≥ 9/10`.

Not covered: the numerical eigenvalue and condition number of item 3, and the location of the root
`q_c` of the quintic beyond `q_c < 9/10`. -/
theorem toffoli_lp_stability [LinearOrder R] [IsStrictOrderedRing R] {q qi di : R} (hq : 0 < q)
    (hqi : q * qi = 1) (hdi : (q ^ 2 + 1) * di = 1) :
    (0 < diagTransfer8 true true true (q ^ 3 * di) (q - qi) ∧
      0 < diagTransfer8 true true false (q ^ 3 * di) (q - qi) ∧
      (offDiagTransfer8 true true false true true true (q ^ 3 * di) (q - qi) = 0 ↔ q = 1) ∧
      (offDiagTransfer8 true true true true true false (q ^ 3 * di) (q - qi) = 0 ↔ q = 1)) ∧
    (∀ i : Fin 6, (∑ j : Fin 6, gramConvDCleared q i j * antisymVec q j) = 0) ∧
    (1 < q → ∀ (k0 k1 k2 : Bool) (i : Fin 6),
      0 < ∑ j : Fin 6, gramConvDCleared q i j * toffoli8NFCleared k0 k1 k2 q j) ∧
    (∑ j : Fin 6, gramMatrixZH (q ^ 3 * di) (q - qi) 5 j * toffoli8NF true true true (q - qi) j) *
        (q ^ 2 + 1) ^ 2 = 8 * (q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1) ∧
    (9 ≤ 10 * q → 0 <
      ∑ j : Fin 6, gramMatrixZH (q ^ 3 * di) (q - qi) 5 j * toffoli8NF true true true (q - qi) j) := by
  obtain ⟨a1, a2, a3, a4, -, -⟩ := toffoli_transfer_amplitudes_signs hq hqi hdi
  have e5 := coneRow5_allProton_cleared hqi hdi
  refine ⟨⟨a1, a2, a3, a4⟩, gramConvDCleared_mul_antisymVec_eq_zero q,
    fun h1 k0 k1 k2 i => coneConvDCleared_pos_of_one_lt h1 k0 k1 k2 i, e5, ?_⟩
  intro h9
  have hN := coneRow5_numerator_pos h9
  by_contra hS
  push_neg at hS
  have := mul_nonpos_of_nonpos_of_nonneg hS (by positivity : (0 : R) ≤ (q ^ 2 + 1) ^ 2)
  rw [e5] at this
  linarith

end LPStability

/-! ## `prop:toffoli-transfer-matrix` item 2: no universal core -/

section NoUniversalCore

variable {R : Type*} [CommRing R]

/-- **Item 2, the three target flips in closed form.** The flip of the target strand from a
neutron to a proton, `8 P_flip = offDiagTransfer8 k₀ k₁ false k₀ k₁ true`, for the `𝔭𝔭`, both
mixed and the `𝔫𝔫` control pairs, over any commutative ring:
`8 P(𝔭𝔭) = −4h(z²+1)`, `8 P(mixed) = −h(3h² − 6hz + 4z² + 4)`, `8 P(𝔫𝔫) = −4h(2h² − 3hz + z² + 1)`. -/
theorem toffoli_flip_closed_forms (z h : R) :
    offDiagTransfer8 true true false true true true z h = -(4 * h * (z ^ 2 + 1)) ∧
    offDiagTransfer8 true false false true false true z h =
      -(h * (3 * h ^ 2 - 6 * h * z + 4 * z ^ 2 + 4)) ∧
    offDiagTransfer8 false true false false true true z h =
      -(h * (3 * h ^ 2 - 6 * h * z + 4 * z ^ 2 + 4)) ∧
    offDiagTransfer8 false false false false false true z h =
      -(4 * h * (2 * h ^ 2 - 3 * h * z + z ^ 2 + 1)) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
  · simp only [offDiagTransfer8, tracedVol0_4, tracedVol1_2, chain0Scaled, chain1Scaled,
      crossing2]
    ring

/-- The cleared signs behind item 2: with `z = q³·di`, `h = q − qi`,
`(h − 2z)·q(q²+1) = −(q⁴+1)`, `(5h − 6z)·q(q²+1) = −(q⁴+5)`, and `h·q = q² − 1`. -/
theorem toffoli_flip_gap_cleared {q qi di : R} (hqi : q * qi = 1) (hdi : (q ^ 2 + 1) * di = 1) :
    ((q - qi) - 2 * (q ^ 3 * di)) * (q * (q ^ 2 + 1)) = -(q ^ 4 + 1) ∧
    (5 * (q - qi) - 6 * (q ^ 3 * di)) * (q * (q ^ 2 + 1)) = -(q ^ 4 + 5) ∧
    (q - qi) * q = q ^ 2 - 1 := by
  refine ⟨?_, ?_, ?_⟩
  · linear_combination (-(q ^ 2 + 1)) * hqi + (-2 * q ^ 4) * hdi
  · linear_combination (-5 * (q ^ 2 + 1)) * hqi + (-6 * q ^ 4) * hdi
  · linear_combination (-1 : R) * hqi

/-- **Item 2 (no universal core).** In every ordered commutative ring, for `q > 0`, `q ≠ 1`, with
witnesses `q · qi = 1`, `(q² + 1) · di = 1`, `z = q³·di`, `h = q − qi`, the three target flips are
strictly ordered, `P(𝔭𝔭) < P(mixed) < P(𝔫𝔫)`, hence pairwise distinct: the differences are
`3h²(h − 2z)` and `h²(5h − 6z)` (times `8`), with `h ≠ 0` and `h − 2z`, `5h − 6z` negative. -/
theorem toffoli_item2_no_universal_core [LinearOrder R] [IsStrictOrderedRing R] {q qi di : R}
    (hq : 0 < q) (hq1 : q ≠ 1) (hqi : q * qi = 1) (hdi : (q ^ 2 + 1) * di = 1) :
    let z := q ^ 3 * di
    let h := q - qi
    offDiagTransfer8 true true false true true true z h <
        offDiagTransfer8 true false false true false true z h ∧
      offDiagTransfer8 true false false true false true z h <
        offDiagTransfer8 false false false false false true z h ∧
      offDiagTransfer8 true false false true false true z h =
        offDiagTransfer8 false true false false true true z h := by
  intro z h
  obtain ⟨epp, emx, emx', enn⟩ := toffoli_flip_closed_forms z h
  obtain ⟨g1, g2, g3⟩ := toffoli_flip_gap_cleared hqi hdi
  have hd : 0 < q * (q ^ 2 + 1) := by positivity
  have n1 : h - 2 * z < 0 := by
    by_contra hc; push_neg at hc
    have := mul_nonneg hc hd.le
    have : (0 : R) < q ^ 4 + 1 := by positivity
    linarith
  have n2 : 5 * h - 6 * z < 0 := by
    by_contra hc; push_neg at hc
    have := mul_nonneg hc hd.le
    have : (0 : R) < q ^ 4 + 5 := by positivity
    linarith
  have hh : h ≠ 0 := by
    intro h0
    have : q ^ 2 - 1 = 0 := by rw [← g3]; exact mul_eq_zero_of_left h0 q
    have hq' : (q - 1) * (q + 1) = 0 := by linear_combination this
    rcases mul_eq_zero.1 hq' with h1 | h1
    · exact hq1 (by linarith)
    · linarith
  have hh2 : 0 < h ^ 2 := by positivity
  refine ⟨?_, ?_, by rw [emx, emx']⟩
  · rw [epp, emx]
    have : 0 < h ^ 2 * (2 * z - h) := mul_pos hh2 (by linarith)
    nlinarith
  · rw [emx, enn]
    have : 0 < h ^ 2 * (6 * z - 5 * h) := mul_pos hh2 (by linarith)
    nlinarith

end NoUniversalCore

end QOU.InformationTheory
