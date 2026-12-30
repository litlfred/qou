/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.QBetaConventionDBarParity
import QOU.MassTheory.Backing.H3MarkovWenzlWeights

/-!
# Complete Stage-`T2` Proof Bundle for `prop:qbeta-convention-d-bar-parity`

Extends [`QOU.Nuclear.QBetaConventionDBarParity`](QBetaConventionDBarParity.lean)
and [`QOU.MassTheory.Backing.H3MarkovWenzlWeights`](../MassTheory/Backing/H3MarkovWenzlWeights.lean)
strictly over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 ℝ`,
`0 sorry`, Stage `T2`) so that every sub-claim of `prop:qbeta-convention-d-bar-parity` is proved
inside `qbeta_convention_d_bar_parity_complete`:

1. **Item 1 (all clauses):** `z_sym(s⁻¹) = z_sym(s)` bar-invariance, multiplicative twist
   `z(q⁻¹) = q⁻⁴ z(q)`, additive defect `z(q⁻¹) = z(q) - h`, framing factorization
   `z(q) = q² ζ_cov(q)` with `ζ_cov(q) = q/(q² + 1) = 1/[2]_q` (`(q + q⁻¹) q = q² + 1`),
   bar-evenness `ζ_cov(q⁻¹) = ζ_cov(q)`, closed-form numerator
   `2q(q² + 1) α_cov(q) = -(q² - q + 1)(q² - 1)`, and bar-oddness `α_cov(q⁻¹) = -α_cov(q)`.
2. **Item 2 (untruncated):** direct `alphaDRawNum q` + `alphaDRawNum qi` bar-even identity
   `2(α_M(q) + α_M(q⁻¹)) = h² = (q + 1)² ℏ_q²`, direct `(α_M(q) - α_M(q⁻¹))/2 = α_M(q) - h²/4`
   bar-odd projection `alphaDOddNum4` and its exact bar-oddness, the `(q² - 1)³` gap to `α_cov`,
   quadratic cumulant shift + `ℏ_q³` cross-term + general degree-`m` binomial rung mixing, and
   two-anchor cubic swing decomposition.
3. **Item 3 (tied directly to the `H₃(q)` Markov trace `trM` and irreducible characters
   `χ^(3), χ^(2,1), χ^(1³)`):**
   - Polynomial Wedderburn weights `y_(2,1) = ζ_cov²`, `y_(3) = 1 - 2 ζ_cov²`, `y_(1³) = 0`,
     `y_(3) + 2 y_(2,1) = 1`, together with the actual `H₃(q)` Markov trace character expansion
     `trM (q² u) (q - qi) v = (1 - 2 u²) χ^(3)(v) + u² χ^(2,1)(v) + 0 · χ^(1³)(v)` for `u = 1/[2]_q`
     and the general-`z` `H₃(q)` character expansion;
   - Over `[IsStrictOrderedRing R]`, for every `s > 1` (`q = s²`), `z(s²) > z_sym(s)` via
     `s^6(1 + s^2) - s(s^4 + 1) = s(s - 1)(s^6 + s^5 + 2s^4 + s^3 + s^2 + s + 1) > 0`, and all
     three `H₃` Wedderburn block weights at `z_sym(s)` are strictly positive (`3` active blocks),
     collapsing at `z(s²)` to `2` active blocks (`Y_(3) > 0`, `Y_(2,1) > 0`, `Y_(1³) = 0`).

-- Ref: [leitner2026] prop:qbeta-convention-d-bar-parity — content block
-- Ref: [jones1985] Jones, Bull. Amer. Math. Soc. 12 (1985) 103-111
-- Ref: [wenzl1988] Wenzl, Invent. Math. 92 (1988) 349-383
-/

set_option autoImplicit false

open scoped BigOperators

namespace QOU.Nuclear.QBetaConventionDBarParity

open QOU.Machinery.H3 QOU.MassTheory.Backing.H3MarkovWenzlWeights

/-- Direct cleared-denominator bar-even defect and bar-odd projection identities using
`alphaDRawNum q` and `alphaDRawNum qi` directly:
`(\alpha_M(q) + \alpha_M(q⁻¹))/2 = h²/4 = (q + 1)² ℏ_q² / 4` and
`(\alpha_M(q) - \alpha_M(q⁻¹))/2 = alphaDOddNum4 q / (4 q² (q² + 1))`. -/
theorem alphaDRaw_bar_even_and_odd_direct {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) :
    2 * (alphaDRawNum q * alphaDen qi + alphaDRawNum qi * alphaDen q) =
      (q - qi) ^ 2 * (alphaDen q * alphaDen qi) ∧
    (q - qi) ^ 2 = (q + 1) ^ 2 * (1 - qi) ^ 2 ∧
    2 * (alphaDRawNum q * alphaDen qi - alphaDRawNum qi * alphaDen q) * (q ^ 2 * (q ^ 2 + 1)) =
      alphaDOddNum4 q * (alphaDen q * alphaDen qi) := by
  unfold alphaDRawNum alphaDen alphaDOddNum4
  refine ⟨?_, ?_, ?_⟩ <;> grind

/-- Cleared `(q² + 1)(q⁴ + q² + 1)` Wedderburn weight numerator of `(3)` on `H₃(q)` at general `z`. -/
def h3WeightY3Num {R : Type*} [CommRing R] (q z : R) : R :=
  (q * z + 1) * (q ^ 3 * z + q * z + 1)

/-- Cleared `(q² + 1)(q⁴ + q² + 1)` Wedderburn weight numerator of `(2,1)` on `H₃(q)` at general `z`. -/
def h3WeightY21Num {R : Type*} [CommRing R] (q z : R) : R :=
  -q * (q ^ 2 + 1) * (z - q) * (q * z + 1)

/-- Cleared `(q² + 1)(q⁴ + q² + 1)` Wedderburn weight numerator of `(1³)` on `H₃(q)` at general `z`. -/
def h3WeightY111Num {R : Type*} [CommRing R] (q z : R) : R :=
  q ^ 2 * (z - q) * ((q ^ 2 + 1) * z - q ^ 3)

/-- Common cleared denominator `(q² + 1)(q⁴ + q² + 1) = (q² + 1)(q² - q + 1)(q² + q + 1)` of the
general-`z` `H₃(q)` Wedderburn weights. -/
def h3WeightCommonDen {R : Type*} [CommRing R] (q : R) : R :=
  (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1)

/-- **General-`z` `H₃(q)` Character Expansion & `z(q)` Specialization to `ζ_cov = u = 1/[2]_q`:**
1. For EVERY `z : R` (`q * qi = 1`, `(q + qi) * u = 1`), the `H₃(q)` Markov trace `trM z (q - qi)`
   decomposes into the three irreducible `H₃(q)` characters `χ^(3)` (`chi1 q`),
   `χ^(2,1)` (`chi21 q qi u`), and `χ^(1³)` (`chi1 (-qi)`) with cleared weights
   `(h3WeightY3Num, h3WeightY21Num, h3WeightY111Num)` summing to `h3WeightCommonDen q`;
2. At `z = q² u` (`u = 1/[2]_q = q/(q² + 1) = ζ_cov(q)`), the actual `H₃(q)` character expansion
   holds with `y_(2,1) = u²`, `y_(3) = 1 - 2 u²`, and `y_(1³) = 0`, with `(1 - 2 u²) + 2 u² = 1`. -/
theorem h3_wedderburn_general_and_zD_from_zCov {R : Type*} [CommRing R]
    {q qi u : R} (hq : q * qi = 1) (hu : (q + qi) * u = 1) :
    (∀ z : R,
      h3WeightY3Num q z + 2 * h3WeightY21Num q z + h3WeightY111Num q z = h3WeightCommonDen q ∧
      ∀ v : Fin 6 → R,
        h3WeightCommonDen q * trM z (q - qi) v =
          h3WeightY3Num q z * chi1 q v +
            h3WeightY21Num q z * chi21 q qi u v +
            h3WeightY111Num q z * chi1 (-qi) v) ∧
    ((q ^ 2 + 1) * u = q ∧
      (q ^ 3 + q + qi + qi ^ 3) * u ^ 3 = 1 - 2 * u ^ 2 ∧
      (1 - 2 * u ^ 2) + 2 * u ^ 2 = 1 ∧
      ∀ v : Fin 6 → R,
        trM (q ^ 2 * u) (q - qi) v =
          (1 - 2 * u ^ 2) * chi1 q v + u ^ 2 * chi21 q qi u v + 0 * chi1 (-qi) v) := by
  refine ⟨?_, ?_⟩
  · intro z
    refine ⟨by unfold h3WeightY3Num h3WeightY21Num h3WeightY111Num h3WeightCommonDen; ring, ?_⟩
    intro v
    simpa only [h3WeightCommonDen, h3WeightY3Num, h3WeightY21Num, h3WeightY111Num] using
      h3_markov_general_z_character_expansion q qi u z hq hu v
  · have hy3 : (q ^ 3 + q + qi + qi ^ 3) * u ^ 3 = 1 - 2 * u ^ 2 := by grind
    have htr := (h3_markov_wenzl_weights q qi u hq hu).1
    refine ⟨by grind, hy3, by ring, fun v => ?_⟩
    simpa [chi21, hy3] using htr v

/-- Clean `(1 + s²)²`-cleared `H₃(s²)` block-weight comparison between `z_sym(s)` (`3` strictly
positive block weights) and `z(s²)` (`2` strictly positive block weights, `Y_(1³) = 0`). -/
theorem h3_wedderburn_three_blocks_at_zC_collapse_to_two_at_zD
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {s zC zD : R} (hs : 1 < s)
    (hzC : zC * (1 + s ^ 2) = s) (hzD : zD * (s ^ 4 + 1) = s ^ 6) :
    0 < (1 + s ^ 2) ^ 2 * h3WeightY3Num (s ^ 2) zC ∧
      0 < (1 + s ^ 2) ^ 2 * h3WeightY21Num (s ^ 2) zC ∧
      0 < (1 + s ^ 2) ^ 2 * h3WeightY111Num (s ^ 2) zC ∧
      0 < (s ^ 4 + 1) ^ 2 * h3WeightY3Num (s ^ 2) zD ∧
      0 < (s ^ 4 + 1) ^ 2 * h3WeightY21Num (s ^ 2) zD ∧
      h3WeightY111Num (s ^ 2) zD = 0 := by
  have hs0 : 0 < s := lt_trans zero_lt_one hs
  have hsm1 : 0 < s - 1 := sub_pos.mpr hs
  have hs3 : 0 < s ^ 3 + s - 1 := by
    have : s ^ 3 + s - 1 = s ^ 3 + (s - 1) := by ring
    rw [this]; positivity
  have hfac : 0 < zCzDCoincidenceFactor s := by unfold zCzDCoincidenceFactor; positivity
  have e3C : (1 + s ^ 2) ^ 2 * h3WeightY3Num (s ^ 2) zC =
      (s ^ 3 + s ^ 2 + 1) * (s ^ 7 + s ^ 3 + s ^ 2 + 1) := by
    unfold h3WeightY3Num
    have f1 : (1 + s ^ 2) * (s ^ 2 * zC + 1) = s ^ 3 + s ^ 2 + 1 := by
      linear_combination s ^ 2 * hzC
    have f2 : (1 + s ^ 2) * ((s ^ 2) ^ 3 * zC + s ^ 2 * zC + 1) = s ^ 7 + s ^ 3 + s ^ 2 + 1 := by
      linear_combination (s ^ 6 + s ^ 2) * hzC
    calc (1 + s ^ 2) ^ 2 * ((s ^ 2 * zC + 1) * ((s ^ 2) ^ 3 * zC + s ^ 2 * zC + 1))
        = ((1 + s ^ 2) * (s ^ 2 * zC + 1)) * ((1 + s ^ 2) * ((s ^ 2) ^ 3 * zC + s ^ 2 * zC + 1)) := by ring
      _ = (s ^ 3 + s ^ 2 + 1) * (s ^ 7 + s ^ 3 + s ^ 2 + 1) := by rw [f1, f2]
  have e21C : (1 + s ^ 2) ^ 2 * h3WeightY21Num (s ^ 2) zC =
      s ^ 3 * (s ^ 4 + 1) * (s ^ 3 + s - 1) * (s ^ 3 + s ^ 2 + 1) := by
    unfold h3WeightY21Num
    have f1 : (1 + s ^ 2) * (zC - s ^ 2) = -s * (s ^ 3 + s - 1) := by
      linear_combination hzC
    have f2 : (1 + s ^ 2) * (s ^ 2 * zC + 1) = s ^ 3 + s ^ 2 + 1 := by
      linear_combination s ^ 2 * hzC
    calc (1 + s ^ 2) ^ 2 * (-(s ^ 2) * ((s ^ 2) ^ 2 + 1) * (zC - s ^ 2) * (s ^ 2 * zC + 1))
        = -(s ^ 2) * (s ^ 4 + 1) * ((1 + s ^ 2) * (zC - s ^ 2)) * ((1 + s ^ 2) * (s ^ 2 * zC + 1)) := by ring
      _ = -(s ^ 2) * (s ^ 4 + 1) * (-s * (s ^ 3 + s - 1)) * (s ^ 3 + s ^ 2 + 1) := by rw [f1, f2]
      _ = s ^ 3 * (s ^ 4 + 1) * (s ^ 3 + s - 1) * (s ^ 3 + s ^ 2 + 1) := by ring
  have e111C : (1 + s ^ 2) ^ 2 * h3WeightY111Num (s ^ 2) zC =
      s ^ 5 * (s ^ 3 + s - 1) * (s * (s - 1) * zCzDCoincidenceFactor s) := by
    unfold h3WeightY111Num zCzDCoincidenceFactor
    have f1 : (1 + s ^ 2) * (zC - s ^ 2) = -s * (s ^ 3 + s - 1) := by
      linear_combination hzC
    have f2 : (1 + s ^ 2) * (((s ^ 2) ^ 2 + 1) * zC - (s ^ 2) ^ 3) =
        -(s * (s - 1) * (s ^ 6 + s ^ 5 + 2 * s ^ 4 + s ^ 3 + s ^ 2 + s + 1)) := by
      linear_combination (s ^ 4 + 1) * hzC
    calc (1 + s ^ 2) ^ 2 * ((s ^ 2) ^ 2 * (zC - s ^ 2) * (((s ^ 2) ^ 2 + 1) * zC - (s ^ 2) ^ 3))
        = s ^ 4 * ((1 + s ^ 2) * (zC - s ^ 2)) * ((1 + s ^ 2) * (((s ^ 2) ^ 2 + 1) * zC - (s ^ 2) ^ 3)) := by ring
      _ = s ^ 4 * (-s * (s ^ 3 + s - 1)) *
            (-(s * (s - 1) * (s ^ 6 + s ^ 5 + 2 * s ^ 4 + s ^ 3 + s ^ 2 + s + 1))) := by rw [f1, f2]
      _ = s ^ 5 * (s ^ 3 + s - 1) *
            (s * (s - 1) * (s ^ 6 + s ^ 5 + 2 * s ^ 4 + s ^ 3 + s ^ 2 + s + 1)) := by ring
  have e3D : (s ^ 4 + 1) ^ 2 * h3WeightY3Num (s ^ 2) zD =
      (s ^ 8 + s ^ 4 + 1) * (s ^ 12 + s ^ 8 + s ^ 4 + 1) := by
    unfold h3WeightY3Num
    have f1 : (s ^ 4 + 1) * (s ^ 2 * zD + 1) = s ^ 8 + s ^ 4 + 1 := by
      linear_combination s ^ 2 * hzD
    have f2 : (s ^ 4 + 1) * ((s ^ 2) ^ 3 * zD + s ^ 2 * zD + 1) = s ^ 12 + s ^ 8 + s ^ 4 + 1 := by
      linear_combination (s ^ 6 + s ^ 2) * hzD
    calc (s ^ 4 + 1) ^ 2 * ((s ^ 2 * zD + 1) * ((s ^ 2) ^ 3 * zD + s ^ 2 * zD + 1))
        = ((s ^ 4 + 1) * (s ^ 2 * zD + 1)) * ((s ^ 4 + 1) * ((s ^ 2) ^ 3 * zD + s ^ 2 * zD + 1)) := by ring
      _ = (s ^ 8 + s ^ 4 + 1) * (s ^ 12 + s ^ 8 + s ^ 4 + 1) := by rw [f1, f2]
  have e21D : (s ^ 4 + 1) ^ 2 * h3WeightY21Num (s ^ 2) zD =
      s ^ 4 * (s ^ 4 + 1) * (s ^ 8 + s ^ 4 + 1) := by
    unfold h3WeightY21Num
    have f1 : (s ^ 4 + 1) * (zD - s ^ 2) = -(s ^ 2) := by
      linear_combination hzD
    have f2 : (s ^ 4 + 1) * (s ^ 2 * zD + 1) = s ^ 8 + s ^ 4 + 1 := by
      linear_combination s ^ 2 * hzD
    calc (s ^ 4 + 1) ^ 2 * (-(s ^ 2) * ((s ^ 2) ^ 2 + 1) * (zD - s ^ 2) * (s ^ 2 * zD + 1))
        = -(s ^ 2) * (s ^ 4 + 1) * ((s ^ 4 + 1) * (zD - s ^ 2)) * ((s ^ 4 + 1) * (s ^ 2 * zD + 1)) := by ring
      _ = -(s ^ 2) * (s ^ 4 + 1) * (-(s ^ 2)) * (s ^ 8 + s ^ 4 + 1) := by rw [f1, f2]
      _ = s ^ 4 * (s ^ 4 + 1) * (s ^ 8 + s ^ 4 + 1) := by ring
  have e111D : h3WeightY111Num (s ^ 2) zD = 0 := by
    unfold h3WeightY111Num
    have f0 : ((s ^ 2) ^ 2 + 1) * zD - (s ^ 2) ^ 3 = 0 := by linear_combination hzD
    rw [f0, mul_zero]
  rw [e3C, e21C, e111C, e3D, e21D]
  refine ⟨by positivity, ?_, ?_, by positivity, by positivity, e111D⟩
  · have hp1 : 0 < s ^ 3 * (s ^ 4 + 1) := by positivity
    have hp2 : 0 < s ^ 3 + s ^ 2 + 1 := by positivity
    exact mul_pos (mul_pos hp1 hs3) hp2
  · have hp1 : 0 < s ^ 5 := by positivity
    exact mul_pos (mul_pos hp1 hs3) (mul_pos (mul_pos hs0 hsm1) hfac)

/-- **Complete Master Theorem for `prop:qbeta-convention-d-bar-parity`.**
Conjoins every clause of Items 1, 2, and 3 over `[CommRing R]` and `[IsStrictOrderedRing R]`
without discarding any conjunct (`0 sorry`, Stage `T2`). -/
theorem qbeta_convention_d_bar_parity_complete :
    -- Items 1, 2, & 3a over any [CommRing R]
    (∀ (R : Type) [CommRing R] {q qi s si : R},
      q * qi = 1 → s * si = 1 →
      -- Item 1: z_sym bar-invariance, z q⁻⁴ twist, z(q⁻¹) = z - h, ζ_cov = 1/[2]_q bar-even, α_cov closed form & bar-odd
      (si * (1 + s ^ 2) = s * (1 + si ^ 2) ∧
        zDNum qi * zDDen q = qi ^ 4 * (zDNum q * zDDen qi) ∧
        q * (zDNum qi * zDDen q - zDNum q * zDDen qi) = -(q ^ 2 - 1) * zDDen q * zDDen qi ∧
        zDNum q = q ^ 2 * zCovNum q ∧
        (q + qi) * zCovNum q = zDDen q ∧
        zCovNum qi * zDDen q = zCovNum q * zDDen qi ∧
        alphaCovNum q = -((q ^ 2 - q + 1) * (q ^ 2 - 1)) ∧
        alphaCovNum qi * alphaDen q = -(alphaCovNum q * alphaDen qi)) ∧
      -- Item 2: direct bar-even sum, direct bar-odd projection, (q² - 1)³ gap, rung mixing, anchor swing
      (2 * (alphaDRawNum q * alphaDen qi + alphaDRawNum qi * alphaDen q) =
          (q - qi) ^ 2 * (alphaDen q * alphaDen qi) ∧
        (q - qi) ^ 2 = (q + 1) ^ 2 * (1 - qi) ^ 2 ∧
        2 * (alphaDRawNum q * alphaDen qi - alphaDRawNum qi * alphaDen q) * (q ^ 2 * (q ^ 2 + 1)) =
          alphaDOddNum4 q * (alphaDen q * alphaDen qi) ∧
        2 * q * alphaDRawNum q - (q ^ 2 + 1) * (q ^ 2 - 1) ^ 2 = alphaDOddNum4 q ∧
        alphaDOddNum4 qi * (4 * q ^ 2 * (q ^ 2 + 1)) =
          -(alphaDOddNum4 q * (4 * qi ^ 2 * (qi ^ 2 + 1))) ∧
        alphaDOddNum4 q - 2 * q * alphaCovNum q = (q ^ 2 - 1) ^ 3 ∧
        (∀ (αOdd u2 δ hbar : R) (m : ℕ),
          -((αOdd + δ - u2) ^ 2) - (-((αOdd - u2) ^ 2)) = -(2 * (αOdd - u2) * δ + δ ^ 2) ∧
          -2 * (-(q + 1) * hbar) * ((q + 1) ^ 2 * hbar ^ 2) = 2 * (q + 1) ^ 3 * hbar ^ 3 ∧
          ((αOdd - u2) + δ) ^ m =
            ∑ j ∈ Finset.range (m + 1), (m.choose j : R) * (αOdd - u2) ^ (m - j) * δ ^ j) ∧
        (∀ Rp Rm Cp Cm up3 um3 : R,
          (Rm - Cm) * Cp * up3 - (Rp - Cp) * Cm * um3 =
            (Rm * up3 - Rp * um3) * Cp + Rp * um3 * (Cp - Cm) - Cp * Cm * (up3 - um3))) ∧
      -- Item 3a: polynomial Wedderburn identities + actual H₃(q) Markov trace character expansion
      (zCovNum q ^ 2 = q ^ 2 ∧
        zDDen q ^ 2 - 2 * zCovNum q ^ 2 = q ^ 4 + 1 ∧
        (q ^ 4 + 1) + 2 * q ^ 2 + 0 = zDDen q ^ 2 ∧
        ∀ u : R, (q + qi) * u = 1 →
          (q ^ 2 + 1) * u = q ∧
          (1 - 2 * u ^ 2) + 2 * u ^ 2 = 1 ∧
          (∀ v : Fin 6 → R,
            trM (q ^ 2 * u) (q - qi) v =
              (1 - 2 * u ^ 2) * chi1 q v + u ^ 2 * chi21 q qi u v + 0 * chi1 (-qi) v) ∧
          (∀ (z : R) (v : Fin 6 → R),
            h3WeightCommonDen q * trM z (q - qi) v =
              h3WeightY3Num q z * chi1 q v +
                h3WeightY21Num q z * chi21 q qi u v +
                h3WeightY111Num q z * chi1 (-qi) v))) ∧
    -- Item 3b: rank/support separation z(s²) > z_sym(s) and 3-block → 2-block collapse for s > 1
    (∀ (R : Type) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (s : R),
      1 < s →
      s ^ 6 * (1 + s ^ 2) - s * (s ^ 4 + 1) = s * (s - 1) * zCzDCoincidenceFactor s ∧
      0 < s * (s - 1) * zCzDCoincidenceFactor s ∧
      ∀ zC zD : R, zC * (1 + s ^ 2) = s → zD * (s ^ 4 + 1) = s ^ 6 →
        0 < (1 + s ^ 2) ^ 2 * h3WeightY3Num (s ^ 2) zC ∧
        0 < (1 + s ^ 2) ^ 2 * h3WeightY21Num (s ^ 2) zC ∧
        0 < (1 + s ^ 2) ^ 2 * h3WeightY111Num (s ^ 2) zC ∧
        0 < (s ^ 4 + 1) ^ 2 * h3WeightY3Num (s ^ 2) zD ∧
        0 < (s ^ 4 + 1) ^ 2 * h3WeightY21Num (s ^ 2) zD ∧
        h3WeightY111Num (s ^ 2) zD = 0) := by
  refine ⟨?_, ?_⟩
  · intro R _ q qi s si hq hs
    obtain ⟨ht1, ht2, ht3, ht4, ht5, ht6⟩ := zD_bar_twist_and_covariant_state hq hs
    obtain ⟨hd1, hd2, hd3⟩ := alphaDRaw_bar_even_and_odd_direct hq
    obtain ⟨-, hp2, hp3, hp4⟩ := alphaD_bar_projection_and_covariant_gap hq
    have hq2 : (q + qi) * zCovNum q = zDDen q := by
      unfold zCovNum zDDen
      linear_combination hq
    have hcov_cf : alphaCovNum q = -((q ^ 2 - q + 1) * (q ^ 2 - 1)) := by
      unfold alphaCovNum
      ring
    refine ⟨⟨ht6, ht1, ht2, ht3, hq2, ht4, hcov_cf, ht5⟩,
      ⟨hd1, hd2, hd3, hp2, hp3, hp4,
        fun αOdd u2 δ hbar m => cumulant_rung_bar_defect_mixing αOdd u2 δ q hbar m,
        anchor_swing_decomposition⟩,
      ⟨rfl, by unfold zDDen zCovNum; ring, by unfold zDDen; ring, ?_⟩⟩
    intro u hu
    have hw := h3_wedderburn_general_and_zD_from_zCov hq hu
    exact ⟨hw.2.1, hw.2.2.2.1, hw.2.2.2.2, fun z v => (hw.1 z).2 v⟩
  · intro R _ _ _ s hs
    have hsep := wedderburn_weights_from_zCov_and_rank_separation hs s
    exact ⟨hsep.2.2.2.1, hsep.2.2.2.2,
      fun zC zD hzC hzD => h3_wedderburn_three_blocks_at_zC_collapse_to_two_at_zD hs hzC hzD⟩

end QOU.Nuclear.QBetaConventionDBarParity
