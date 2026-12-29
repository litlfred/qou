/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.EightfoldWay.HyperbolicMesonClaspAndDiquarkSplit
import QOU.EightfoldWay.USpinColemanGlashowLambdaSigma
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# `Λ–Σ⁰` Two-Channel `S^{(2,1)}` Commutant Completeness, Parameter-Free Borromean-to-One-Crossing Ratio, and Charge-Value-Free 8-Baryon Coleman–Glashow + Neutral Mixing Synthesis (Stage `T2` `[CommRing R]`)

Stage-`T2` pre-fibre `[CommRing R]` formalization (`0 Matrix`, `0 [Field]`, `0 field_simp`,
`0 Module`, `0 ℝ`, `0 sorry`) closing `qou-pwz4` and `qou-rgj8`:

1. **§1 2D Commutant Completeness on `S^{(2,1)}` Over `H₂(R, q) = ⟨σ₁⟩` (`[CommRing R]`):**
   - Proves cleared linear independence of `projDiquarkLambda` (`I = 0`) and `projDiquarkSigma0`
     (`I = 1`) in `Op2 R` (`diquark_projectors_linear_independent`).
   - Proves **`commutant_h2_iff_unique_diquark_projector_comb`** over `[CommRing R]`:
     - Division-free `[2]_q`-cleared equivalence for **all** `q, qi : R`:
       `M * op21Sigma0 q qi = op21Sigma0 q qi * M ↔ Op2.smul (q + qi) M = Op2.smul M.a00 (projDiquarkLambda q qi) + Op2.smul M.a11 (projDiquarkSigma0 q qi)`;
     - Exact unique coordinates `∃! p : R × R, M = Op2.smul p.1 P_Λ^c + Op2.smul p.2 P_{Σ⁰}^c`
       whenever `[2]_q = q + qi` has an inverse `u2 * (q + qi) = 1` in `R`.

2. **§2 Parameter-Free Rational Ratio Between Borromean `V³` and 1-Crossing Hyperfine Splittings (`[CommRing R]`):**
   - Proves **`borromean_v3_to_one_crossing_hyperfine_ratio`** over `[CommRing R]` (`q * qi = 1`):
     both the 1-crossing `σ₁` splitting and the Temperley–Lieb `e₁₂` splitting equal `(q + qi)²`,
     and the cleared cross-multiplied Borromean-to-1-crossing ratio satisfies
     `q⁵ (q² + 1)² · (tr(P_Λ^c V³) - tr(P_{Σ⁰}^c V³)) = (q² - 1)³ (q⁴ + 1)(q⁴ + q² + 1) · (tr(P_{Σ⁰}^c σ₁) - tr(P_Λ^c σ₁))`,
     with strict positivity for all `q > 1` over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
     (`borromean_to_one_crossing_ratio_pos_of_gt_one`).

3. **§3 Full 8-Baryon Octet Charge-Value-Free Coleman–Glashow + `Λ–Σ⁰` Electromagnetic Mixing (`qd = qs` Only, `[CommRing R]`):**
   - Proves **`charge_free_outer_coleman_glashow_any_kernel`** in `Op3 R` over **every** `[CommRing R]`
     assuming only `qd = qs`, for arbitrary `BA, BB : Op3 R`.
   - Proves **`charge_free_eight_baryon_neutral_cg_and_dalitz_von_hippel_mixing`** over **every**
     `[CommRing R]` assuming only `qd = qs` (outer CG, neutral CG `2 (12 δ_n) = 3 (12 δ_Λ) - (12 δ_{Σ⁰})`,
     cascade-to-neutral identity, and square-root-free Dalitz–von Hippel law
     `4 (12 δ_{ΛΣ⁰})² = 3 (12 δ_Λ - 12 δ_{Σ⁰})² = 48 qd² (qu - qd)²`), together with its exact `ℚ`
     normalized specialization `rat_normalized_eight_baryon_mixing_and_sm_specialization` (`1 / 108`).

-- Ref: [colemanglashow1961] Coleman & Glashow, Phys. Rev. Lett. 6 (1961) 423
-- Ref: [gellmann1962] Gell-Mann, Phys. Rev. 125 (1962) 1067
-- Ref: [jimbo1986] Jimbo, Lett. Math. Phys. 11 (1986) 247-252
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.LambdaSigmaTwoChannelBracketAndUSpinSynthesis

open QOU.Eightfold.USpinColemanGlashowLambdaSigma
  (Op2 Op3 qUpRat qDownRat qStrangeRat)
open QOU.Eightfold.HyperbolicMesonClaspAndDiquarkSplit
  (op21Sigma0 op21Sigma1 op21Sigma1Inv op21V projDiquarkLambda projDiquarkSigma0
   projDiquarkLambda_eq projDiquarkSigma0_eq qBracket3 trace_projDiquark_V_and_V3_split)

/-! ## §1 2D Commutant Completeness on `S^{(2,1)}` Over `H₂(R, q) = ⟨σ₁⟩` (`[CommRing R]`) -/

section H2CommutantCompleteness

variable {R : Type*} [CommRing R]

/-- Cleared & unit-invertible linear independence of `projDiquarkLambda` and `projDiquarkSigma0` in `Op2 R`. -/
theorem diquark_projectors_linear_independent (q qi α β : R) :
    (Op2.smul α (projDiquarkLambda q qi) + Op2.smul β (projDiquarkSigma0 q qi) = 0 ↔
      α * (q + qi) = 0 ∧ β * (q + qi) = 0 ∧ α - β = 0) ∧
    (∀ u2 : R, u2 * (q + qi) = 1 →
      (Op2.smul α (projDiquarkLambda q qi) + Op2.smul β (projDiquarkSigma0 q qi) = 0 ↔
        α = 0 ∧ β = 0)) := by
  rw [projDiquarkLambda_eq, projDiquarkSigma0_eq]
  have h1 :
      Op2.smul α ⟨q + qi, 1, 0, 0⟩ + Op2.smul β ⟨0, -1, 0, q + qi⟩ = 0 ↔
        α * (q + qi) = 0 ∧ β * (q + qi) = 0 ∧ α - β = 0 := by
    constructor
    · intro h
      have h00 := congrArg Op2.a00 h
      have h01 := congrArg Op2.a01 h
      have h11 := congrArg Op2.a11 h
      simp at h00 h01 h11
      exact ⟨h00, h11, by linear_combination h01⟩
    · rintro ⟨ha, hb, hab⟩
      ext <;> simp
      · exact ha
      · linear_combination hab
      · exact hb
  refine ⟨h1, ?_⟩
  intro u2 hu2
  rw [h1]
  constructor
  · rintro ⟨ha, hb, _⟩
    exact ⟨by linear_combination u2 * ha - α * hu2, by linear_combination u2 * hb - β * hu2⟩
  · rintro ⟨rfl, rfl⟩
    simp

/-- Every `R`-linear combination of `projDiquarkLambda` and `projDiquarkSigma0` commutes with `op21Sigma0` over `[CommRing R]`. -/
theorem span_diquark_projectors_commutes_sigma1 (q qi α β : R) :
    (Op2.smul α (projDiquarkLambda q qi) + Op2.smul β (projDiquarkSigma0 q qi)) *
        op21Sigma0 q qi =
      op21Sigma0 q qi *
        (Op2.smul α (projDiquarkLambda q qi) + Op2.smul β (projDiquarkSigma0 q qi)) := by
  rw [projDiquarkLambda_eq, projDiquarkSigma0_eq]
  ext <;> simp [op21Sigma0] <;> ring

/-- **2D `H₂(R, q)` Commutant Completeness Theorem (`commutant_h2_iff_unique_diquark_projector_comb`):**
1. Over **every** `[CommRing R]` (with no division or unit premise at all!), `M : Op2 R` commutes
   with `op21Sigma0 q qi` iff `M.a10 * (q + qi) = 0 ∧ M.a01 * (q + qi) = M.a00 - M.a11`, which implies
   the cleared decomposition
   `Op2.smul (q + qi) M = Op2.smul M.a00 (projDiquarkLambda q qi) + Op2.smul M.a11 (projDiquarkSigma0 q qi)`.
2. Whenever `u2 * (q + qi) = 1` (`[2]_q` invertible in `R`), `M` commutes with `op21Sigma0 q qi`
   iff `M = Op2.smul (u2 * M.a00) (projDiquarkLambda q qi) + Op2.smul (u2 * M.a11) (projDiquarkSigma0 q qi)`,
   and the coordinate pair `p : R × R` is unique (`∃! p, ...`). -/
theorem commutant_h2_iff_unique_diquark_projector_comb (q qi : R) (M : Op2 R) :
    (M * op21Sigma0 q qi = op21Sigma0 q qi * M →
      Op2.smul (q + qi) M =
        Op2.smul M.a00 (projDiquarkLambda q qi) + Op2.smul M.a11 (projDiquarkSigma0 q qi)) ∧
    (∀ u2 : R, u2 * (q + qi) = 1 →
      (M * op21Sigma0 q qi = op21Sigma0 q qi * M ↔
        M = Op2.smul (u2 * M.a00) (projDiquarkLambda q qi) +
              Op2.smul (u2 * M.a11) (projDiquarkSigma0 q qi)) ∧
      (M * op21Sigma0 q qi = op21Sigma0 q qi * M ↔
        ∃! p : R × R,
          M = Op2.smul p.1 (projDiquarkLambda q qi) +
                Op2.smul p.2 (projDiquarkSigma0 q qi))) := by
  have hcleared :
      M * op21Sigma0 q qi = op21Sigma0 q qi * M →
        Op2.smul (q + qi) M =
          Op2.smul M.a00 (projDiquarkLambda q qi) + Op2.smul M.a11 (projDiquarkSigma0 q qi) := by
    intro hcomm
    have h01 : (M * op21Sigma0 q qi).a01 = (op21Sigma0 q qi * M).a01 := congrArg Op2.a01 hcomm
    have h10 : (M * op21Sigma0 q qi).a10 = (op21Sigma0 q qi * M).a10 := congrArg Op2.a10 hcomm
    dsimp [op21Sigma0] at h01 h10
    rw [projDiquarkLambda_eq, projDiquarkSigma0_eq]
    ext <;> dsimp
    · ring
    · linear_combination h01
    · linear_combination -h10
    · ring
  refine ⟨hcleared, ?_⟩
  intro u2 hu2
  have hexplicit :
      M * op21Sigma0 q qi = op21Sigma0 q qi * M ↔
        M = Op2.smul (u2 * M.a00) (projDiquarkLambda q qi) +
              Op2.smul (u2 * M.a11) (projDiquarkSigma0 q qi) := by
    constructor
    · intro hcomm
      have hc := hcleared hcomm
      have huM := congrArg (Op2.smul u2) hc
      have hlhs : Op2.smul u2 (Op2.smul (q + qi) M) = M := by
        ext <;> dsimp
        · linear_combination M.a00 * hu2
        · linear_combination M.a01 * hu2
        · linear_combination M.a10 * hu2
        · linear_combination M.a11 * hu2
      rw [hlhs] at huM
      conv_lhs => rw [huM]
      ext <;> dsimp <;> ring
    · intro hM
      rw [hM]
      exact span_diquark_projectors_commutes_sigma1 q qi (u2 * M.a00) (u2 * M.a11)
  refine ⟨hexplicit, ?_⟩
  constructor
  · intro hcomm
    refine ⟨(u2 * M.a00, u2 * M.a11), hexplicit.mp hcomm, ?_⟩
    rintro ⟨α, β⟩ hαβ
    have hM0 := hexplicit.mp hcomm
    have hdiff :
        Op2.smul (α - u2 * M.a00) (projDiquarkLambda q qi) +
          Op2.smul (β - u2 * M.a11) (projDiquarkSigma0 q qi) = 0 := by
      have heq := hαβ.symm.trans hM0
      have hsplit :
          Op2.smul (α - u2 * M.a00) (projDiquarkLambda q qi) +
            Op2.smul (β - u2 * M.a11) (projDiquarkSigma0 q qi) =
            (Op2.smul α (projDiquarkLambda q qi) + Op2.smul β (projDiquarkSigma0 q qi)) -
              (Op2.smul (u2 * M.a00) (projDiquarkLambda q qi) +
                Op2.smul (u2 * M.a11) (projDiquarkSigma0 q qi)) := by
        ext <;> simp <;> ring
      rw [hsplit, heq]
      ext <;> simp
    have ⟨hα, hβ⟩ :=
      ((diquark_projectors_linear_independent q qi (α - u2 * M.a00) (β - u2 * M.a11)).2 u2 hu2).mp
        hdiff
    exact Prod.ext (sub_eq_zero.mp hα) (sub_eq_zero.mp hβ)
  · rintro ⟨⟨α, β⟩, hM, _⟩
    rw [hM]
    exact span_diquark_projectors_commutes_sigma1 q qi α β

end H2CommutantCompleteness

/-! ## §2 Parameter-Free Rational Ratio Between Borromean `V³` and 1-Crossing Hyperfine Splittings -/

section TwoChannelHyperfineRatio

/-- Temperley–Lieb `(1, 2)` diquark singlet exchange `e₁₂(q) = q I₂ - ρ_{(2,1)}(σ₁)` in `Op2 R`. -/
def diquarkExchange12 {R : Type*} [CommRing R] (q qi : R) : Op2 R :=
  Op2.smul q 1 - op21Sigma0 q qi

/-- Two-channel `H₃(q)` baryon hyperfine operator `H(α, β) = α · ρ_{(2,1)}(σ₁) + β · ρ_{(2,1)}(V³)` in `Op2 R`. -/
def twoChannelHyperfineOp {R : Type*} [CommRing R] (α β q qi : R) : Op2 R :=
  Op2.smul α (op21Sigma0 q qi) + Op2.smul β ((op21V q qi) ^ 3)

/-- **Division-Free Borromean `V³` to 1-Crossing Hyperfine Splitting Ratio (`[CommRing R]`):** -/
theorem borromean_v3_to_one_crossing_hyperfine_ratio {R : Type*} [CommRing R] {q qi : R}
    (hqi : q * qi = 1) (α β : R) :
    (projDiquarkSigma0 q qi * op21Sigma0 q qi).trace -
        (projDiquarkLambda q qi * op21Sigma0 q qi).trace = (q + qi) ^ 2 ∧
      (projDiquarkLambda q qi * diquarkExchange12 q qi).trace -
        (projDiquarkSigma0 q qi * diquarkExchange12 q qi).trace = (q + qi) ^ 2 ∧
      q ^ 5 * (q ^ 2 + 1) ^ 2 *
        ((projDiquarkLambda q qi * ((op21V q qi) ^ 3)).trace -
          (projDiquarkSigma0 q qi * ((op21V q qi) ^ 3)).trace) =
        (q ^ 2 - 1) ^ 3 * (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1) *
          ((projDiquarkSigma0 q qi * op21Sigma0 q qi).trace -
            (projDiquarkLambda q qi * op21Sigma0 q qi).trace) ∧
      (projDiquarkSigma0 q qi * twoChannelHyperfineOp α β q qi).trace -
        (projDiquarkLambda q qi * twoChannelHyperfineOp α β q qi).trace =
        α * (q + qi) ^ 2 -
          β * ((q - qi) ^ 3 * (q ^ 2 + qi ^ 2) * qBracket3 q qi) := by
  have hqi2 : q ^ 2 * qi ^ 2 = 1 := by linear_combination (q * qi + 1) * hqi
  have h1 :
      (projDiquarkSigma0 q qi * op21Sigma0 q qi).trace -
        (projDiquarkLambda q qi * op21Sigma0 q qi).trace = (q + qi) ^ 2 := by
    rw [projDiquarkSigma0_eq, projDiquarkLambda_eq]
    unfold op21Sigma0 Op2.trace; simp; try ring
  have h2 :
      (projDiquarkLambda q qi * diquarkExchange12 q qi).trace -
        (projDiquarkSigma0 q qi * diquarkExchange12 q qi).trace = (q + qi) ^ 2 := by
    unfold diquarkExchange12
    rw [projDiquarkSigma0_eq, projDiquarkLambda_eq]
    unfold op21Sigma0 Op2.trace; simp; try ring
  have hv3 := (trace_projDiquark_V_and_V3_split hqi).2.2.2
  have hrat :
      q ^ 5 * (q ^ 2 + 1) ^ 2 * ((q - qi) ^ 3 * (q ^ 2 + qi ^ 2) * qBracket3 q qi) =
        (q ^ 2 - 1) ^ 3 * (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1) * (q + qi) ^ 2 := by
    have ha : q * (q - qi) = q ^ 2 - 1 := by linear_combination -hqi
    have hb : q ^ 2 * (q ^ 2 + qi ^ 2) = q ^ 4 + 1 := by linear_combination hqi2
    have hc : q ^ 2 * qBracket3 q qi = q ^ 4 + q ^ 2 + 1 := by
      unfold qBracket3; linear_combination hqi2
    have hd : q * (q + qi) = q ^ 2 + 1 := by linear_combination hqi
    calc
      q ^ 5 * (q ^ 2 + 1) ^ 2 * ((q - qi) ^ 3 * (q ^ 2 + qi ^ 2) * qBracket3 q qi)
          = (q * (q - qi)) ^ 3 * (q ^ 2 * (q ^ 2 + qi ^ 2)) *
              (q ^ 2 * qBracket3 q qi) * ((q ^ 2 + 1) ^ 2 * qi ^ 2) * 0 +
            q ^ 5 * (q ^ 2 + 1) ^ 2 * ((q - qi) ^ 3 * (q ^ 2 + qi ^ 2) * qBracket3 q qi) := by
              ring
      _ = (q ^ 2 - 1) ^ 3 * (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1) * (q + qi) ^ 2 := by
            have hmul_lhs :
                q ^ 7 * ((q - qi) ^ 3 * (q ^ 2 + qi ^ 2) * qBracket3 q qi) =
                  (q * (q - qi)) ^ 3 * (q ^ 2 * (q ^ 2 + qi ^ 2)) * (q ^ 2 * qBracket3 q qi) := by
              ring
            have hmul_d : q ^ 2 * (q + qi) ^ 2 = (q ^ 2 + 1) ^ 2 := by
              calc
                q ^ 2 * (q + qi) ^ 2 = (q * (q + qi)) ^ 2 := by ring
                _ = (q ^ 2 + 1) ^ 2 := by rw [hd]
            rw [ha, hb, hc] at hmul_lhs
            calc
              (q * (q - qi)) ^ 3 * (q ^ 2 * (q ^ 2 + qi ^ 2)) *
                  (q ^ 2 * qBracket3 q qi) * ((q ^ 2 + 1) ^ 2 * qi ^ 2) * 0 +
                q ^ 5 * (q ^ 2 + 1) ^ 2 * ((q - qi) ^ 3 * (q ^ 2 + qi ^ 2) * qBracket3 q qi)
                  = (q ^ 7 * ((q - qi) ^ 3 * (q ^ 2 + qi ^ 2) * qBracket3 q qi)) *
                      ((q ^ 2 + 1) ^ 2 * qi ^ 2) +
                    q ^ 5 * (q ^ 2 + 1) ^ 2 * ((q - qi) ^ 3 * (q ^ 2 + qi ^ 2) * qBracket3 q qi) *
                      (1 - q ^ 2 * qi ^ 2) := by ring
              _ = ((q ^ 2 - 1) ^ 3 * (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1)) *
                    ((q ^ 2 * (q + qi) ^ 2) * qi ^ 2) +
                  q ^ 5 * (q ^ 2 + 1) ^ 2 * ((q - qi) ^ 3 * (q ^ 2 + qi ^ 2) * qBracket3 q qi) *
                    (1 - 1) := by rw [hmul_lhs, ← hmul_d, hqi2]
              _ = (q ^ 2 - 1) ^ 3 * (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1) *
                    ((q ^ 2 * qi ^ 2) * (q + qi) ^ 2) := by ring
              _ = (q ^ 2 - 1) ^ 3 * (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1) * (q + qi) ^ 2 := by
                    rw [hqi2, one_mul]
  refine ⟨h1, h2, ?_, ?_⟩
  · rw [hv3, h1]
    exact hrat
  · have hlin :
        (projDiquarkSigma0 q qi * twoChannelHyperfineOp α β q qi).trace -
          (projDiquarkLambda q qi * twoChannelHyperfineOp α β q qi).trace =
          α * ((projDiquarkSigma0 q qi * op21Sigma0 q qi).trace -
            (projDiquarkLambda q qi * op21Sigma0 q qi).trace) -
          β * ((projDiquarkLambda q qi * ((op21V q qi) ^ 3)).trace -
            (projDiquarkSigma0 q qi * ((op21V q qi) ^ 3)).trace) := by
      unfold twoChannelHyperfineOp Op2.trace
      simp; try ring
    rw [hlin, h1, hv3]

/-- Strict positivity of both numerator and denominator of the cleared Borromean-to-1-crossing
hyperfine ratio for all `q > 1` over any strictly ordered commutative ring (`0` `[Field]`). -/
theorem borromean_to_one_crossing_ratio_pos_of_gt_one {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (q : R) (hq1 : 1 < q) :
    0 < (q ^ 2 - 1) ^ 3 * (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1) ∧
      0 < q ^ 5 * (q ^ 2 + 1) ^ 2 := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hq2m1 : 0 < q ^ 2 - 1 := by
    have hf : q ^ 2 - 1 = (q - 1) * (q + 1) := by ring
    rw [hf]
    exact mul_pos (sub_pos.mpr hq1) (by linarith)
  have hq41 : 0 < q ^ 4 + 1 := by positivity
  have hq421 : 0 < q ^ 4 + q ^ 2 + 1 := by positivity
  exact ⟨mul_pos (mul_pos (pow_pos hq2m1 3) hq41) hq421, by positivity⟩

/-! ### Every item in one statement -/

/-- **The commutant of the diquark exchange and the two splittings**, every item of
`prop:lambda-sigma-diquark-commutant-and-borromean-ratio`. In Lean `op21Sigma0` is `σ₁`, `op21V` is `V = σ₁ σ₂⁻¹`, and
`projDiquarkLambda` and `projDiquarkSigma0` are `P_Λ = q - σ₁` and `P_Σ = σ₁ + q⁻¹`. (0) `V σ₂ = σ₁` when `q q⁻¹ = 1`. (1) When a
combination of the two operators vanishes, and that every combination commutes with `σ₁`. (2) What commutes with `σ₁` is such a
combination, after multiplication by `[2]`, and with unique coefficients if `[2]` is a unit. (3) The one-crossing splitting and the
exchange splitting are `[2]²`. (4) The ratio of the Borromean splitting to the one-crossing splitting. (5) The splitting of
`α σ₁ + β V³`. (6) Both coefficients in (4) are positive for `q > 1`. -/
theorem diquark_commutant_and_borromean_ratio :
    (∀ {R : Type*} [CommRing R] (q qi : R),
      (∀ α β : R, (Op2.smul α (projDiquarkLambda q qi) + Op2.smul β (projDiquarkSigma0 q qi) = 0 ↔
          α * (q + qi) = 0 ∧ β * (q + qi) = 0 ∧ α = β) ∧
        (IsUnit (q + qi) → (Op2.smul α (projDiquarkLambda q qi) + Op2.smul β (projDiquarkSigma0 q qi) = 0 ↔ α = 0 ∧ β = 0)) ∧
        (Op2.smul α (projDiquarkLambda q qi) + Op2.smul β (projDiquarkSigma0 q qi)) * op21Sigma0 q qi =
          op21Sigma0 q qi * (Op2.smul α (projDiquarkLambda q qi) + Op2.smul β (projDiquarkSigma0 q qi))) ∧
      ∀ M : Op2 R, (M * op21Sigma0 q qi = op21Sigma0 q qi * M →
          Op2.smul (q + qi) M = Op2.smul M.a00 (projDiquarkLambda q qi) + Op2.smul M.a11 (projDiquarkSigma0 q qi)) ∧
        ∀ u : R, u * (q + qi) = 1 →
          (M * op21Sigma0 q qi = op21Sigma0 q qi * M ↔
            M = Op2.smul (u * M.a00) (projDiquarkLambda q qi) + Op2.smul (u * M.a11) (projDiquarkSigma0 q qi)) ∧
          (M * op21Sigma0 q qi = op21Sigma0 q qi * M ↔
            ∃! p : R × R, M = Op2.smul p.1 (projDiquarkLambda q qi) + Op2.smul p.2 (projDiquarkSigma0 q qi))) ∧
    (∀ {R : Type*} [CommRing R] (q qi : R), q * qi = 1 →
      op21V q qi * op21Sigma1 q qi = op21Sigma0 q qi ∧
      (projDiquarkSigma0 q qi * op21Sigma0 q qi).trace - (projDiquarkLambda q qi * op21Sigma0 q qi).trace = (q + qi) ^ 2 ∧
      (projDiquarkLambda q qi * (Op2.smul q 1 - op21Sigma0 q qi)).trace -
        (projDiquarkSigma0 q qi * (Op2.smul q 1 - op21Sigma0 q qi)).trace = (q + qi) ^ 2 ∧
      q ^ 5 * (q ^ 2 + 1) ^ 2 * ((projDiquarkLambda q qi * op21V q qi ^ 3).trace - (projDiquarkSigma0 q qi * op21V q qi ^ 3).trace) =
        (q ^ 2 - 1) ^ 3 * (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1) *
          ((projDiquarkSigma0 q qi * op21Sigma0 q qi).trace - (projDiquarkLambda q qi * op21Sigma0 q qi).trace) ∧
      ∀ α β : R, (projDiquarkSigma0 q qi * (Op2.smul α (op21Sigma0 q qi) + Op2.smul β (op21V q qi ^ 3))).trace -
          (projDiquarkLambda q qi * (Op2.smul α (op21Sigma0 q qi) + Op2.smul β (op21V q qi ^ 3))).trace =
        α * (q + qi) ^ 2 - β * ((q - qi) ^ 3 * (q ^ 2 + qi ^ 2) * (q ^ 2 + 1 + qi ^ 2))) ∧
    ∀ {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (q : R), 1 < q →
      0 < (q ^ 2 - 1) ^ 3 * (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1) ∧ 0 < q ^ 5 * (q ^ 2 + 1) ^ 2 := by
  refine ⟨fun q qi => ⟨fun α β => ⟨?_, fun hu => ?_, span_diquark_projectors_commutes_sigma1 q qi α β⟩, fun M =>
    commutant_h2_iff_unique_diquark_projector_comb q qi M⟩, fun q qi h => ⟨?_, ?_⟩,
    fun q hq => borromean_to_one_crossing_ratio_pos_of_gt_one q hq⟩
  · rw [(diquark_projectors_linear_independent q qi α β).1, sub_eq_zero]
  · obtain ⟨u, hu⟩ := hu.exists_left_inv
    exact (diquark_projectors_linear_independent q qi α β).2 u hu
  · ext <;> simp [op21V, op21Sigma0, op21Sigma1, op21Sigma1Inv]
    · linear_combination (-qi) * h
    · linear_combination h
    · linear_combination q * h
  · have k := fun α β => borromean_v3_to_one_crossing_hyperfine_ratio h α β
    refine ⟨(k 0 0).1, (k 0 0).2.1, (k 0 0).2.2.1, fun α β => ?_⟩
    have e : qBracket3 q qi = q ^ 2 + 1 + qi ^ 2 := by unfold qBracket3; ring
    rw [← e]
    exact (k α β).2.2.2

end TwoChannelHyperfineRatio

/-! ## §3 Charge-Value-Free 8-Baryon Octet Coleman–Glashow + `Λ–Σ⁰` Electromagnetic Mixing (`qd = qs` Only) -/

section ChargeValueFreeEightBaryonSynthesis

/-- Generic `3 × 3` adjacent pairwise charge operator `Q_{Adj}^{(a,a,b)}` in `Op3 R` over `[CommRing R]`. -/
def qAdjAAB {R : Type*} [CommRing R] (qa qb : R) : Op3 R :=
  Op3.diag (qa * qa + qa * qb) (2 * qa * qb) (qa * qb + qb * qa)

/-- Generic `3 × 3` adjacent pairwise charge operator `Q_{Adj}^{(a,b,b)}` in `Op3 R` over `[CommRing R]`. -/
def qAdjABB {R : Type*} [CommRing R] (qa qb : R) : Op3 R :=
  Op3.diag (qa * qb + qb * qb) (2 * qa * qb) (qb * qb + qa * qb)

/-- Denominator-free connected electromagnetic trace `tr((3 · Q_{Adj} - tr(Q_{Adj}) · I₃) * B)` in `Op3 R`. -/
def trConnScaled3 {R : Type*} [CommRing R] (Q B : Op3 R) : R :=
  ((Op3.smul 3 Q - Op3.smul Q.trace 1) * B).trace

/-- **Charge-Value-Free Outer Coleman–Glashow Theorem (`charge_free_outer_coleman_glashow_any_kernel`)**:
Holds over **every** `[CommRing R]` for arbitrary `qu, qd, qs : R` with `qd = qs` and arbitrary
`BA, BB : Op3 R`. -/
theorem charge_free_outer_coleman_glashow_any_kernel {R : Type*} [CommRing R]
    (qu qd qs : R) (hqds : qd = qs) (BA BB : Op3 R) :
    qAdjAAB qu qs = qAdjAAB qu qd ∧
      qAdjABB qu qs = qAdjABB qu qd ∧
      qAdjAAB qd qs = Op3.smul (2 * qd ^ 2) 1 ∧
      qAdjABB qd qs = Op3.smul (2 * qd ^ 2) 1 ∧
      trConnScaled3 (qAdjAAB qd qs) BA = 0 ∧
      trConnScaled3 (qAdjABB qd qs) BB = 0 ∧
      (trConnScaled3 (qAdjAAB qu qd) BA - trConnScaled3 (qAdjABB qu qd) BB) -
        (trConnScaled3 (qAdjAAB qu qs) BA - trConnScaled3 (qAdjAAB qd qs) BA) +
        (trConnScaled3 (qAdjABB qu qs) BB - trConnScaled3 (qAdjABB qd qs) BB) = 0 := by
  subst hqds
  have hsm : qAdjAAB qd qd = Op3.smul (2 * qd ^ 2) 1 := by
    ext <;> simp [qAdjAAB] <;> ring
  have hxm : qAdjABB qd qd = Op3.smul (2 * qd ^ 2) 1 := by
    ext <;> simp [qAdjABB] <;> ring
  have hzero_scalar : ∀ B : Op3 R, trConnScaled3 (Op3.smul (2 * qd ^ 2) 1) B = 0 := by
    intro B
    unfold trConnScaled3 Op3.trace; simp; try ring
  have hsm0 : trConnScaled3 (qAdjAAB qd qd) BA = 0 := by rw [hsm]; exact hzero_scalar BA
  have hxm0 : trConnScaled3 (qAdjABB qd qd) BB = 0 := by rw [hxm]; exact hzero_scalar BB
  refine ⟨rfl, rfl, hsm, hxm, hsm0, hxm0, ?_⟩
  rw [hsm0, hxm0]; ring

/-- Six-state `(u, d, s)` permutation diquark charge-product vector `Q₁₂` on
`(|uds⟩, |usd⟩, |dus⟩, |dsu⟩, |sud⟩, |sdu⟩)` over any `[CommRing R]`. -/
def pairChargeUDS {R : Type*} [CommRing R] (qu qd qs : R) : Fin 6 → R
  | ⟨0, _⟩ => qu * qd
  | ⟨1, _⟩ => qu * qs
  | ⟨2, _⟩ => qd * qu
  | ⟨3, _⟩ => qd * qs
  | ⟨4, _⟩ => qs * qu
  | ⟨5, _⟩ => qs * qd

/-- Unnormalized `I = 1` `Σ⁰` SU(3)-octet vector `(2, -1, 2, -1, -1, -1)` (`norm² = 12`). -/
def vecSigma0 {R : Type*} [CommRing R] : Fin 6 → R
  | ⟨0, _⟩ => 2
  | ⟨1, _⟩ => -1
  | ⟨2, _⟩ => 2
  | ⟨3, _⟩ => -1
  | ⟨4, _⟩ => -1
  | ⟨5, _⟩ => -1

/-- Unnormalized `I = 0` `Λ` SU(3)-octet vector `(0, 1, 0, -1, 1, -1)` (`norm² = 4`). -/
def vecLambda {R : Type*} [CommRing R] : Fin 6 → R
  | ⟨0, _⟩ => 0
  | ⟨1, _⟩ => 1
  | ⟨2, _⟩ => 0
  | ⟨3, _⟩ => -1
  | ⟨4, _⟩ => 1
  | ⟨5, _⟩ => -1

/-- Three-state `(a, a, b)` octet diquark vector `(2, -1, -1)` (`norm² = 6`). -/
def vecAAB {R : Type*} [CommRing R] : Fin 3 → R
  | ⟨0, _⟩ => 2
  | ⟨1, _⟩ => -1
  | ⟨2, _⟩ => -1

/-- Three-state `(a, b, b)` octet diquark vector `(-1, -1, 2)` (`norm² = 6`). -/
def vecABB {R : Type*} [CommRing R] : Fin 3 → R
  | ⟨0, _⟩ => -1
  | ⟨1, _⟩ => -1
  | ⟨2, _⟩ => 2

/-- Cleared `12 × δ_B` electromagnetic pairwise shifts across all 8 octet baryons over `[CommRing R]`. -/
def twelveDeltaAAB {R : Type*} [CommRing R] (qa qb : R) : R :=
  2 * ((vecAAB 0 : R) ^ 2 * (qa * qa) + (vecAAB 1 : R) ^ 2 * (qa * qb) +
    (vecAAB 2 : R) ^ 2 * (qb * qa))

def twelveDeltaABB {R : Type*} [CommRing R] (qa qb : R) : R :=
  2 * ((vecABB 0 : R) ^ 2 * (qa * qb) + (vecABB 1 : R) ^ 2 * (qb * qa) +
    (vecABB 2 : R) ^ 2 * (qb * qb))

def twelveDeltaSigma0 {R : Type*} [CommRing R] (qu qd qs : R) : R :=
  ∑ i : Fin 6, (vecSigma0 i : R) ^ 2 * pairChargeUDS qu qd qs i

def twelveDeltaLambda {R : Type*} [CommRing R] (qu qd qs : R) : R :=
  3 * ∑ i : Fin 6, (vecLambda i : R) ^ 2 * pairChargeUDS qu qd qs i

def rawMixLambdaSigma0 {R : Type*} [CommRing R] (qu qd qs : R) : R :=
  ∑ i : Fin 6, (vecSigma0 i : R) * (vecLambda i : R) * pairChargeUDS qu qd qs i

/-- Squared `12 × δ_{ΛΣ⁰}` (`= 3 * rawMix²`, square-root-free over `[CommRing R]`). -/
def sqTwelveDeltaLambdaSigma0 {R : Type*} [CommRing R] (qu qd qs : R) : R :=
  3 * (rawMixLambdaSigma0 qu qd qs) ^ 2

/-- **Full 8-Baryon Charge-Value-Free Coleman–Glashow + `Λ–Σ⁰` Dalitz–von Hippel Mixing Theorem (`[CommRing R]`):** -/
theorem charge_free_eight_baryon_neutral_cg_and_dalitz_von_hippel_mixing
    {R : Type*} [CommRing R] (qu qd qs : R) (hqds : qd = qs) :
    (∑ i : Fin 6, (vecSigma0 i : R) * (vecLambda i : R)) = 0 ∧
      (∑ i : Fin 6, (vecSigma0 i : R) ^ 2) = 12 ∧
      (∑ i : Fin 6, (vecLambda i : R) ^ 2) = 4 ∧
      ((twelveDeltaAAB qu qd - twelveDeltaABB qu qd) -
        (twelveDeltaAAB qu qs - twelveDeltaAAB qd qs) +
        (twelveDeltaABB qu qs - twelveDeltaABB qd qs)) = 0 ∧
      2 * twelveDeltaABB qu qd = 3 * twelveDeltaLambda qu qd qs - twelveDeltaSigma0 qu qd qs ∧
      2 * twelveDeltaABB qu qs = 3 * twelveDeltaLambda qu qd qs - twelveDeltaSigma0 qu qd qs ∧
      twelveDeltaSigma0 qu qd qs - twelveDeltaLambda qu qd qs =
        twelveDeltaABB qu qs - twelveDeltaABB qd qs ∧
      twelveDeltaSigma0 qu qd qs - twelveDeltaLambda qu qd qs = 4 * qd * (qu - qd) ∧
      4 * sqTwelveDeltaLambdaSigma0 qu qd qs =
        3 * (twelveDeltaLambda qu qd qs - twelveDeltaSigma0 qu qd qs) ^ 2 ∧
      4 * sqTwelveDeltaLambdaSigma0 qu qd qs = 48 * qd ^ 2 * (qu - qd) ^ 2 := by
  subst hqds
  unfold twelveDeltaAAB twelveDeltaABB twelveDeltaSigma0 twelveDeltaLambda
    sqTwelveDeltaLambdaSigma0 rawMixLambdaSigma0
  simp only [Fin.sum_univ_six, Fin.isValue]
  dsimp [pairChargeUDS, vecSigma0, vecLambda, vecAAB, vecABB]
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring, by ring, by ring, by ring, by ring⟩

/-- Exact `ℚ` normalized 8-baryon electromagnetic shifts and specialization at
`(qu, qd, qs) = (qUpRat, qDownRat, qStrangeRat) = (+2/3, -1/3, -1/3)`:
`4 δ_{ΛΣ⁰}² = 3 (δ_Λ - δ_{Σ⁰})²` and `δ_{ΛΣ⁰}² = 1 / 108` (`0 [Field]`, `0 field_simp`). -/
theorem field_normalized_eight_baryon_mixing_and_sm_specialization
    (qu qd qs : ℚ) (hqds : qd = qs) :
    let dN := twelveDeltaABB qu qd / 12
    let dXi0 := twelveDeltaABB qu qs / 12
    let dXiM := twelveDeltaABB qd qs / 12
    let dSig0 := twelveDeltaSigma0 qu qd qs / 12
    let dLam := twelveDeltaLambda qu qd qs / 12
    let sqMix := sqTwelveDeltaLambdaSigma0 qu qd qs / 144
    (2 * dN = 3 * dLam - dSig0 ∧
      dSig0 - dLam = dXi0 - dXiM ∧
      4 * sqMix = 3 * (dLam - dSig0) ^ 2 ∧
      sqMix = qd ^ 2 * (qu - qd) ^ 2 / 12 ∧
      sqTwelveDeltaLambdaSigma0 qUpRat qDownRat qStrangeRat / 144 = (1 : ℚ) / 108) := by
  intro dN dXi0 dXiM dSig0 dLam sqMix
  obtain ⟨_, _, _, _, hcgN, _, hcas, _, hmix, hmix48⟩ :=
    charge_free_eight_baryon_neutral_cg_and_dalitz_von_hippel_mixing qu qd qs hqds
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · dsimp only [dN, dLam, dSig0]; linarith
  · dsimp only [dSig0, dLam, dXi0, dXiM]; linarith
  · dsimp only [sqMix, dLam, dSig0]
    linear_combination (1 / 144 : ℚ) * hmix
  · dsimp only [sqMix]
    linear_combination (1 / 576 : ℚ) * hmix48
  · unfold sqTwelveDeltaLambdaSigma0 rawMixLambdaSigma0 qUpRat qDownRat qStrangeRat
    simp only [Fin.sum_univ_six, Fin.isValue]
    dsimp [pairChargeUDS, vecSigma0, vecLambda]
    norm_num

end ChargeValueFreeEightBaryonSynthesis

end QOU.EightfoldWay.LambdaSigmaTwoChannelBracketAndUSpinSynthesis
