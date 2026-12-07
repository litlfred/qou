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

section FieldClosedForms

variable {F : Type*} [Field F] [CharZero F]

omit [CharZero F] in
/-- **Item 1, distinctness.** In a field of characteristic `≠ 2`, the three control-crossing volumes
`2 V̂₁(𝔭𝔭) = 2z`, `2 V̂₁(mixed) = 2z − h`, `2 V̂₁(𝔫𝔫) = 2z − 2h` are pairwise distinct as soon as
`h ≠ 0`. -/
theorem tracedVol1_2_control_types_distinct (z h : F) (h2 : (2 : F) ≠ 0) (hh : h ≠ 0) :
    tracedVol1_2 true true z h ≠ tracedVol1_2 true false z h ∧
    tracedVol1_2 true false z h ≠ tracedVol1_2 false false z h ∧
    tracedVol1_2 true true z h ≠ tracedVol1_2 false false z h := by
  obtain ⟨e1, e2, -, e4⟩ := tracedVol1_2_control_types z h
  rw [e1, e2, e4]
  refine ⟨?_, ?_, ?_⟩ <;> intro heq
  · exact hh (by linear_combination heq)
  · exact hh (by linear_combination heq)
  · exact (mul_ne_zero h2 hh) (by linear_combination heq)

/-- **Item 6, `P_{7,7}`.** `8 P_{7,7} = diagTransfer8 7` at `z = q³/(q²+1)`, `h = q − 1/q` equals
`8 · q³(q⁴+1)/(q²+1)²`. -/
theorem diag_77_closed_form {q : F} (hq : q ≠ 0) (hd : q ^ 2 + 1 ≠ 0) :
    diagTransfer8 true true true (q ^ 3 / (q ^ 2 + 1)) (q - 1 / q) / 8 =
      q ^ 3 * (q ^ 4 + 1) / (q ^ 2 + 1) ^ 2 := by
  simp only [diagTransfer8, tracedVol0_4, tracedVol1_2, chain0Scaled, chain1Scaled, crossing2]
  field_simp
  ring

/-- **Item 6, `P_{6,6}`.** `diagTransfer8 6 / 8 = (q⁴+1)(q⁴+q²+2)/(4q(q²+1)²)`. -/
theorem diag_66_closed_form {q : F} (hq : q ≠ 0) (hd : q ^ 2 + 1 ≠ 0) :
    diagTransfer8 true true false (q ^ 3 / (q ^ 2 + 1)) (q - 1 / q) / 8 =
      (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 2) / (4 * q * (q ^ 2 + 1) ^ 2) := by
  simp only [diagTransfer8, tracedVol0_4, tracedVol1_2, chain0Scaled, chain1Scaled, crossing2]
  field_simp
  ring

/-- **Item 3, the `q`-AND `P_{7,6}`** (input column `6`, output `7`):
`offDiagTransfer8 6 7 / 8 = −(q−1)(q+1)(q⁶+q⁴+2q²+1)/(2q(q²+1)²)`. -/
theorem offDiag_76_closed_form {q : F} (hq : q ≠ 0) (hd : q ^ 2 + 1 ≠ 0) (h2 : (2 : F) ≠ 0) :
    offDiagTransfer8 true true false true true true (q ^ 3 / (q ^ 2 + 1)) (q - 1 / q) / 8 =
      -((q - 1) * (q + 1) * (q ^ 6 + q ^ 4 + 2 * q ^ 2 + 1)) / (2 * q * (q ^ 2 + 1) ^ 2) := by
  simp only [offDiagTransfer8, tracedVol0_4, tracedVol1_2, chain0Scaled, chain1Scaled, crossing2]
  field_simp
  ring

/-- **Item 4, the reverse flip `P_{6,7}`** (input column `7`, output `6`):
`offDiagTransfer8 7 6 / 8 = (q−1)(q+1)(2q⁶+q⁴+q²+1)/(2q(q²+1)²)`. -/
theorem offDiag_67_closed_form {q : F} (hq : q ≠ 0) (hd : q ^ 2 + 1 ≠ 0) (h2 : (2 : F) ≠ 0) :
    offDiagTransfer8 true true true true true false (q ^ 3 / (q ^ 2 + 1)) (q - 1 / q) / 8 =
      (q - 1) * (q + 1) * (2 * q ^ 6 + q ^ 4 + q ^ 2 + 1) / (2 * q * (q ^ 2 + 1) ^ 2) := by
  simp only [offDiagTransfer8, tracedVol0_4, tracedVol1_2, chain0Scaled, chain1Scaled, crossing2]
  field_simp
  ring

/-- **Antisymmetry defect.** `P_{6,7} + P_{7,6} = q(q−1)²(q+1)²/(2(q²+1))`. -/
theorem offDiag_antisymmetry_defect {q : F} (hq : q ≠ 0) (hd : q ^ 2 + 1 ≠ 0) (h2 : (2 : F) ≠ 0) :
    offDiagTransfer8 true true true true true false (q ^ 3 / (q ^ 2 + 1)) (q - 1 / q) / 8 +
      offDiagTransfer8 true true false true true true (q ^ 3 / (q ^ 2 + 1)) (q - 1 / q) / 8 =
      q * (q - 1) ^ 2 * (q + 1) ^ 2 / (2 * (q ^ 2 + 1)) := by
  rw [offDiag_67_closed_form hq hd h2, offDiag_76_closed_form hq hd h2]
  field_simp
  ring

end FieldClosedForms

section Ordered

variable {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]

/-- **Toffoli transfer amplitudes: signs and zeros** (`prop:toffoli-transfer-matrix` items 3–6,
`prop:toffoli-lp-stability` item 1). For every `q > 0`, with `z = q³/(q²+1)`, `h = q − 1/q`:
both diagonal amplitudes are strictly positive; each off-diagonal amplitude is zero exactly at
`q = 1`; for `q > 1`, `P_{7,6} < 0 < P_{6,7}`; and the antisymmetry defect `P_{6,7} + P_{7,6}` is
strictly positive away from `q = 1`, so `P_{6,7} ≠ −P_{7,6}` there. -/
theorem toffoli_transfer_amplitudes_signs {q : F} (hq : 0 < q) :
    let z := q ^ 3 / (q ^ 2 + 1)
    let h := q - 1 / q
    0 < diagTransfer8 true true true z h ∧
    0 < diagTransfer8 true true false z h ∧
    (offDiagTransfer8 true true false true true true z h = 0 ↔ q = 1) ∧
    (offDiagTransfer8 true true true true true false z h = 0 ↔ q = 1) ∧
    (1 < q → offDiagTransfer8 true true false true true true z h < 0 ∧
      0 < offDiagTransfer8 true true true true true false z h) ∧
    (q ≠ 1 → 0 < offDiagTransfer8 true true true true true false z h +
      offDiagTransfer8 true true false true true true z h) := by
  intro z h
  have hq0 : q ≠ 0 := hq.ne'
  have hdpos : 0 < q ^ 2 + 1 := by positivity
  have hd : q ^ 2 + 1 ≠ 0 := hdpos.ne'
  have h2 : (2 : F) ≠ 0 := two_ne_zero
  have h8 : (0 : F) < 8 := by norm_num
  have e77 := diag_77_closed_form hq0 hd
  have e66 := diag_66_closed_form hq0 hd
  have e76 := offDiag_76_closed_form hq0 hd h2
  have e67 := offDiag_67_closed_form hq0 hd h2
  have eD := offDiag_antisymmetry_defect hq0 hd h2
  -- express each entry as 8 × closed form
  have x77 : diagTransfer8 true true true z h = 8 * (q ^ 3 * (q ^ 4 + 1) / (q ^ 2 + 1) ^ 2) := by
    rw [← e77]; ring
  have x66 : diagTransfer8 true true false z h =
      8 * ((q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 2) / (4 * q * (q ^ 2 + 1) ^ 2)) := by
    rw [← e66]; ring
  have x76 : offDiagTransfer8 true true false true true true z h =
      8 * (-((q - 1) * (q + 1) * (q ^ 6 + q ^ 4 + 2 * q ^ 2 + 1)) / (2 * q * (q ^ 2 + 1) ^ 2)) := by
    rw [← e76]; ring
  have x67 : offDiagTransfer8 true true true true true false z h =
      8 * ((q - 1) * (q + 1) * (2 * q ^ 6 + q ^ 4 + q ^ 2 + 1) / (2 * q * (q ^ 2 + 1) ^ 2)) := by
    rw [← e67]; ring
  have xD : offDiagTransfer8 true true true true true false z h +
      offDiagTransfer8 true true false true true true z h =
      8 * (q * (q - 1) ^ 2 * (q + 1) ^ 2 / (2 * (q ^ 2 + 1))) := by
    rw [← eD]; ring
  have hden : 0 < 2 * q * (q ^ 2 + 1) ^ 2 := by positivity
  have hs1 : 0 < q ^ 6 + q ^ 4 + 2 * q ^ 2 + 1 := by positivity
  have hs2 : 0 < 2 * q ^ 6 + q ^ 4 + q ^ 2 + 1 := by positivity
  have hq1 : 0 < q + 1 := by linarith
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [x77]; positivity
  · rw [x66]; positivity
  · rw [x76]
    constructor
    · intro h0
      have hnum : (q - 1) * (q + 1) * (q ^ 6 + q ^ 4 + 2 * q ^ 2 + 1) = 0 := by
        rw [mul_eq_zero, neg_div, neg_eq_zero, div_eq_zero_iff] at h0
        rcases h0 with h0 | h0 | h0
        · norm_num at h0
        · exact h0
        · exact absurd h0 hden.ne'
      rcases mul_eq_zero.1 hnum with h1 | h1
      · rcases mul_eq_zero.1 h1 with h3 | h3
        · linarith
        · linarith
      · linarith
    · intro h1; rw [h1]; ring
  · rw [x67]
    constructor
    · intro h0
      have hnum : (q - 1) * (q + 1) * (2 * q ^ 6 + q ^ 4 + q ^ 2 + 1) = 0 := by
        rw [mul_eq_zero, div_eq_zero_iff] at h0
        rcases h0 with h0 | h0 | h0
        · norm_num at h0
        · exact h0
        · exact absurd h0 hden.ne'
      rcases mul_eq_zero.1 hnum with h1 | h1
      · rcases mul_eq_zero.1 h1 with h3 | h3
        · linarith
        · linarith
      · linarith
    · intro h1; rw [h1]; ring
  · intro hgt
    have hp : 0 < q - 1 := by linarith
    refine ⟨?_, ?_⟩
    · rw [x76]
      have : 0 < (q - 1) * (q + 1) * (q ^ 6 + q ^ 4 + 2 * q ^ 2 + 1) / (2 * q * (q ^ 2 + 1) ^ 2) := by
        positivity
      rw [neg_div]; linarith
    · rw [x67]; positivity
  · intro hne
    rw [xD]
    have hsq : 0 < (q - 1) ^ 2 := by
      have : q - 1 ≠ 0 := sub_ne_zero.mpr hne
      positivity
    positivity

end Ordered

/-! ## `prop:toffoli-lp-stability` -/

section LPStability

/-- **Longest-word channel in intrinsic coordinates.** For the all-proton ordering,
`8 (G t)₅ = 8 (z² + 2hz + 3h²z² + h³z + h⁴z²)` over any commutative ring. -/
theorem coneRow5_allProton_zh {R : Type*} [CommRing R] (z h : R) :
    (∑ j : Fin 6, gramMatrixZH z h 5 j * toffoli8NF true true true h j) =
      8 * (z ^ 2 + 2 * h * z + 3 * h ^ 2 * z ^ 2 + h ^ 3 * z + h ^ 4 * z ^ 2) := by
  rw [Fin.sum_univ_six]
  simp only [gramMatrixZH, toffoli8NF, chain0Scaled, chain1Scaled, crossing2]
  ring

variable {F : Type*} [Field F] [CharZero F]

/-- **The longest-word channel in `q`.** At `z = q³/(q²+1)`, `h = q − 1/q`,
`(G t)₅ = (q¹⁰ + q⁶ − q⁴ + q² − 1)/(q² + 1)²` for the all-proton ordering. -/
theorem coneRow5_allProton_closed_form {q : F} (hq : q ≠ 0) (hd : q ^ 2 + 1 ≠ 0) :
    (∑ j : Fin 6, gramConvD q 5 j * toffoliNF true true true q j) =
      (q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1) / (q ^ 2 + 1) ^ 2 := by
  rw [Fin.sum_univ_six]
  simp only [gramConvD, toffoliNF, gramMatrixZH, toffoli8NF, chain0Scaled, chain1Scaled, crossing2]
  field_simp
  ring

omit [CharZero F] in
/-- **The curve relation.** At `z = q³/(q²+1)`, `h = q − 1/q`:
`h³z − h²z² + 4hz − 4z² + 1 = 0`, equivalently `(q + q⁻¹)² z (z − h) = 1`. -/
theorem toffoli_zh_curve_relation {q : F} (hq : q ≠ 0) (hd : q ^ 2 + 1 ≠ 0) :
    let z := q ^ 3 / (q ^ 2 + 1)
    let h := q - 1 / q
    h ^ 3 * z - h ^ 2 * z ^ 2 + 4 * h * z - 4 * z ^ 2 + 1 = 0 ∧
      (q + 1 / q) ^ 2 * z * (z - h) = 1 := by
  intro z h
  refine ⟨?_, ?_⟩ <;>
  · simp only [z, h]
    field_simp
    ring

/-- **Degree-2 amplitude relation.** `(G t)₅` of the all-proton ordering lies in the degree-2
subring generated by `M₀₀ = (q⁴+1)/(q³(q²+1)²)`, `M₃₃ = q(q²+1)/4`, `M₄₄ = (q²+1)/(4q³)` and
`P_{7,7}`, with the stated coefficients. -/
theorem coneRow5_degree_two_relation {q : F} (hq : q ≠ 0) (hd : q ^ 2 + 1 ≠ 0) :
    let M00 := (q ^ 4 + 1) / (q ^ 3 * (q ^ 2 + 1) ^ 2)
    let M33 := q * (q ^ 2 + 1) / 4
    let M44 := (q ^ 2 + 1) / (4 * q ^ 3)
    let P77 := q ^ 3 * (q ^ 4 + 1) / (q ^ 2 + 1) ^ 2
    (∑ j : Fin 6, gramConvD q 5 j * toffoliNF true true true q j) =
      -4 / 9 + 5 / 36 * M00 ^ 2 - 20 / 3 * M00 * M33 - 10 / 9 * M00 * M44 + 5 / 18 * M00 * P77
        - 28 / 9 * M33 ^ 2 + 20 / 3 * M33 * M44 + 38 / 9 * M33 * P77 + 20 / 9 * M44 ^ 2
        + 5 / 36 * P77 ^ 2 := by
  intro M00 M33 M44 P77
  rw [coneRow5_allProton_closed_form hq hd]
  simp only [M00, M33, M44, P77]
  field_simp
  ring

omit [CharZero F] in
/-- The quintic `q¹⁰ + q⁶ − q⁴ + q² − 1` is positive for `q ≥ 9/10`. -/
theorem coneRow5_numerator_pos [LinearOrder F] [IsStrictOrderedRing F] {q : F}
    (hq : 9 / 10 ≤ q) : 0 < q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1 := by
  have hq0 : 0 ≤ q := le_trans (by norm_num) hq
  have hw : 0 ≤ q ^ 2 - 81 / 100 := by nlinarith
  set w := q ^ 2 - 81 / 100 with hwdef
  have hq2 : q ^ 2 = w + 81 / 100 := by rw [hwdef]; ring
  have key : q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1 =
      (w + 81 / 100) ^ 5 + (w + 81 / 100) ^ 3 - (w + 81 / 100) ^ 2 + (w + 81 / 100) - 1 := by
    rw [← hq2]; ring
  rw [key]
  nlinarith [pow_nonneg hw 2, pow_nonneg hw 3, pow_nonneg hw 4, pow_nonneg hw 5]

/-- **`prop:toffoli-lp-stability`, collected** (items 1, 3 and 4). Over an ordered field, with
`z = q³/(q²+1)` and `h = q − 1/q`:

* item 1: the Toffoli amplitude signs and zeros (`toffoli_transfer_amplitudes_signs`);
* item 3: the cleared Gram matrix annihilates the `(1³)` vector `(q³, −q², −q², q, q, −1)`, a
  multiple of `(1, −q⁻¹, −q⁻¹, q⁻², q⁻², −q⁻³)`, for every `q`, and every Gram image is orthogonal to it;
* item 4: for every `q > 1`, every component of `G t` is strictly positive for all eight strand-type
  orderings; and for the all-proton ordering the longest-word channel is
  `(q¹⁰ + q⁶ − q⁴ + q² − 1)/(q² + 1)²`, positive for `q ≥ 9/10`.

Not covered: the numerical eigenvalue and condition number of item 3, and the location of the root
`q_c` of the quintic beyond `q_c < 9/10`. -/
theorem toffoli_lp_stability [LinearOrder F] [IsStrictOrderedRing F] {q : F} (hq : 0 < q) :
    (0 < diagTransfer8 true true true (q ^ 3 / (q ^ 2 + 1)) (q - 1 / q) ∧
      0 < diagTransfer8 true true false (q ^ 3 / (q ^ 2 + 1)) (q - 1 / q) ∧
      (offDiagTransfer8 true true false true true true (q ^ 3 / (q ^ 2 + 1)) (q - 1 / q) = 0 ↔
        q = 1) ∧
      (offDiagTransfer8 true true true true true false (q ^ 3 / (q ^ 2 + 1)) (q - 1 / q) = 0 ↔
        q = 1)) ∧
    (∀ i : Fin 6, (∑ j : Fin 6, gramConvDCleared q i j * antisymVec q j) = 0) ∧
    (1 < q → ∀ (k0 k1 k2 : Bool) (i : Fin 6),
      0 < ∑ j : Fin 6, gramConvD q i j * toffoliNF k0 k1 k2 q j) ∧
    (∑ j : Fin 6, gramConvD q 5 j * toffoliNF true true true q j) =
      (q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1) / (q ^ 2 + 1) ^ 2 ∧
    (9 / 10 ≤ q → 0 < ∑ j : Fin 6, gramConvD q 5 j * toffoliNF true true true q j) := by
  have hq0 : q ≠ 0 := hq.ne'
  have hdpos : 0 < q ^ 2 + 1 := by positivity
  have hd : q ^ 2 + 1 ≠ 0 := hdpos.ne'
  obtain ⟨a1, a2, a3, a4, -, -⟩ := toffoli_transfer_amplitudes_signs hq
  have e5 := coneRow5_allProton_closed_form hq0 hd
  refine ⟨⟨a1, a2, a3, a4⟩, gramConvDCleared_mul_antisymVec_eq_zero q,
    fun h1 k0 k1 k2 i => toffoli_all_eight_orderings_cone_pos_of_one_lt h1 k0 k1 k2 i, e5, ?_⟩
  intro h9
  rw [e5]
  exact div_pos (coneRow5_numerator_pos h9) (by positivity)

end LPStability

end QOU.InformationTheory
