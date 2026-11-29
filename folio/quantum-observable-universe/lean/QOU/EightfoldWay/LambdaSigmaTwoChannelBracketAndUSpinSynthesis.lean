/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.EightfoldWay.HyperbolicMesonClaspAndDiquarkSplit
import QOU.EightfoldWay.USpinColemanGlashowLambdaSigma
import HeckeTemperleyLieb.QIntegerCanonical
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# `Λ–Σ⁰` Two-Channel `S^{(2,1)}` Commutant Completeness, Parameter-Free Borromean-to-One-Crossing Ratio, and Charge-Value-Free 8-Baryon Coleman–Glashow + Neutral Mixing Synthesis (`qou-pwz4`, `qou-rgj8`)

Over generic commutative rings `[CommRing R]` and fields `[Field K]` (`AGENTS.md` §7c: zero `ℝ`,
zero empirical constants, zero `sorry`, zero custom axioms), this module closes `qou-pwz4`:

1. **§1 2D Commutant Completeness on `S^{(2,1)}` Over `H_2(K, q) = ⟨σ_1⟩` (`[Field K]`):**
   - Proves linear independence of the singlet (`I = 0`, `projDiquarkLambda`) and triplet (`I = 1`,
     `projDiquarkSigma0`) `ud`-diquark idempotents (`diquark_projectors_linear_independent`).
   - Proves **`commutant_h2_iff_unique_diquark_projector_comb`**: for every `2 × 2` matrix `M` on
     `S^{(2,1)}`, `M` commutes with the `(1, 2)` isospin Hecke generator `ρ_{(2,1)}(σ_1)` if and
     only if `M = M_{0,0} • P_Λ(q) + M_{1,1} • P_{Σ⁰}(q)` uniquely. Thus the isospin-preserving
     endomorphism algebra `End_{H_2(K, q)}(S^{(2,1)})` is 2-dimensional and spanned by `{P_Λ, P_{Σ⁰}}`.

2. **§2 Parameter-Free Rational Ratio Between Borromean `V^3` and 1-Crossing Hyperfine Splittings:**
   - Proves that both the 1-crossing generator `ρ_{(2,1)}(σ_1)` (`Σ⁰ - Λ`) and the Temperley–Lieb
     diquark exchange operator `e_{12} = q I_2 - ρ_{(2,1)}(σ_1)` (`Λ - Σ⁰`) split the two diquark
     channels by `[2]_q = q + q⁻¹`.
   - Proves **`borromean_v3_to_one_crossing_hyperfine_ratio`**: the ratio of the Borromean `V^3`
     splitting `tr(P_Λ V^3) - tr(P_{Σ⁰} V^3)` to the 1-crossing hyperfine splitting equals the
     exact parameter-free rational function
     `(q - q⁻¹)^3 (q^2 + q⁻²) [3]_q / [2]_q^2 = (q^2 - 1)^3 (q^4 + 1) (q^4 + q^2 + 1) / (q^5 (q^2 + 1)^2)`,
     strictly positive for all `q > 1` (`borromean_to_one_crossing_ratio_pos_of_gt_one`).

3. **§3 Full 8-Baryon Octet Charge-Value-Free Coleman–Glashow + `Λ–Σ⁰` Electromagnetic Mixing (`qd = qs` Only):**
   - Over **every** `[CommRing R]`, assuming **only** U-spin charge equality `qd = qs` (with NO
     assumption `qu = 2/3` or `qd = -1/3`), proves:
     * **`charge_free_outer_coleman_glashow_any_kernel`**: on the 6 outer octet baryons
       `(p, n, Σ⁺, Σ⁻, Ξ⁰, Ξ⁻)`, the connected adjacent-charge electromagnetic trace satisfies
       `(δ_p - δ_n) - (δ_{Σ⁺} - δ_{Σ⁻}) + (δ_{Ξ⁰} - δ_{Ξ⁻}) = 0` for **arbitrary** `3 × 3` braid
       matrices `BA, BB : Matrix (Fin 3) (Fin 3) R` (specializing at `(2/3, -1/3, -1/3)` to
       `USpinColemanGlashowLambdaSigma.coleman_glashow_borromeanV3_connected`).
     * **`charge_free_eight_baryon_neutral_cg_and_dalitz_von_hippel_mixing`**: on the full 8-baryon
       octet including the 6-state `(u, d, s)` permutation realization of `Σ⁰` (`I = 1`, norm² `12`)
       and `Λ` (`I = 0`, norm² `4`), cleared of `12` over `[CommRing R]` AND normalized over `[Field K]`,
       assuming ONLY `qd = qs`:
       1. Outer Coleman–Glashow: `(δ_p - δ_n) - (δ_{Σ⁺} - δ_{Σ⁻}) + (δ_{Ξ⁰} - δ_{Ξ⁻}) = 0`;
       2. Neutral Coleman–Glashow: `2 δ_n = 3 δ_Λ - δ_{Σ⁰}` and `2 δ_{Ξ⁰} = 3 δ_Λ - δ_{Σ⁰}`;
       3. Cascade-to-neutral bridge: `δ_{Σ⁰} - δ_Λ = δ_{Ξ⁰} - δ_{Ξ⁻}`;
       4. Square-root-free Dalitz–von Hippel neutral electromagnetic mixing law:
          `4 δ_{ΛΣ⁰}^2 = 3 (δ_Λ - δ_{Σ⁰})^2 = 3 (δ_{Ξ⁰} - δ_{Ξ⁻})^2`
          (`= (1 / 3) qd^2 (qu - qd)^2`, strictly non-zero whenever `qd ≠ 0` and `qu ≠ qd`).

-- Ref: [colemanglashow1961] Coleman & Glashow, Phys. Rev. Lett. 6 (1961) 423
-- Ref: [gellmann1962] Gell-Mann, Phys. Rev. 125 (1962) 1067
-- Ref: [jimbo1986] Jimbo, Lett. Math. Phys. 11 (1986) 247-252
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.LambdaSigmaTwoChannelBracketAndUSpinSynthesis

open Matrix
open QOU.QInteger (qIntBal qIntBal_def)
open QOU.QBeta.BorromeanFlavourPivotalUnification
  (rho21_sigma0 rho21_sigma0_eq rho21_V)
open QOU.Eightfold.HyperbolicMesonClaspAndDiquarkSplit
  (projDiquarkLambda projDiquarkSigma0 projDiquarkLambda_eq projDiquarkSigma0_eq
   qBracket3 trace_projDiquark_V_and_V3_split)
open QOU.Eightfold.USpinColemanGlashowLambdaSigma
  (qUp qDown qStrange)

/-! ## §1 2D Commutant Completeness on `S^{(2,1)}` Over `H_2(K, q) = ⟨σ_1⟩` -/

section H2CommutantCompleteness

variable {K : Type*} [Field K]

/-- Linear independence of the singlet (`P_Λ`) and triplet (`P_{Σ⁰}`) diquark projectors on `S^{(2,1)}`. -/
theorem diquark_projectors_linear_independent {q : K} (hq2 : q + q⁻¹ ≠ 0) (α β : K) :
    α • projDiquarkLambda q + β • projDiquarkSigma0 q = 0 ↔ α = 0 ∧ β = 0 := by
  rw [projDiquarkLambda_eq hq2, projDiquarkSigma0_eq hq2]
  constructor
  · intro h
    have h00 := congr_arg (fun M : Matrix (Fin 2) (Fin 2) K => M 0 0) h
    have h11 := congr_arg (fun M : Matrix (Fin 2) (Fin 2) K => M 1 1) h
    simp at h00 h11
    exact ⟨h00, h11⟩
  · rintro ⟨rfl, rfl⟩
    simp

/-- Every linear combination of `projDiquarkLambda q` and `projDiquarkSigma0 q` commutes with `ρ_{(2,1)}(σ_1)`. -/
theorem span_diquark_projectors_commutes_sigma1 {q : K} (hq : q ≠ 0) (hq2 : q + q⁻¹ ≠ 0)
    (α β : K) :
    (α • projDiquarkLambda q + β • projDiquarkSigma0 q) * rho21_sigma0 q =
      rho21_sigma0 q * (α • projDiquarkLambda q + β • projDiquarkSigma0 q) := by
  have hqp : q ^ 2 + 1 ≠ 0 := by
    intro h0
    apply hq2
    have hm : q * (q + q⁻¹) = q ^ 2 + 1 := by field_simp [hq]
    exact (mul_eq_zero.mp (hm.trans h0)).resolve_left hq
  rw [projDiquarkLambda_eq hq2, projDiquarkSigma0_eq hq2, rho21_sigma0_eq]
  ext i j
  fin_cases i <;> fin_cases j <;>
    (simp [Matrix.mul_apply, Fin.sum_univ_two]; try field_simp [hq, hq2, hqp]; try ring)

/-- **2D `H_2(K, q)` Commutant Completeness Theorem (`commutant_h2_iff_unique_diquark_projector_comb`)**:
On the `2 × 2` mixed-symmetry module `S^{(2,1)}` (`q ≠ 0`, `q + q⁻¹ ≠ 0`), an operator `M`
commutes with the `(1, 2)` isospin Hecke generator `ρ_{(2,1)}(σ_1)` if and only if
`M = M 0 0 • projDiquarkLambda q + M 1 1 • projDiquarkSigma0 q`, and the pair `(α, β)` in
`M = α • projDiquarkLambda q + β • projDiquarkSigma0 q` is unique. -/
theorem commutant_h2_iff_unique_diquark_projector_comb {q : K} (hq : q ≠ 0) (hq2 : q + q⁻¹ ≠ 0)
    (M : Matrix (Fin 2) (Fin 2) K) :
    (M * rho21_sigma0 q = rho21_sigma0 q * M ↔
      M = M 0 0 • projDiquarkLambda q + M 1 1 • projDiquarkSigma0 q) ∧
    (M * rho21_sigma0 q = rho21_sigma0 q * M ↔
      ∃! p : K × K, M = p.1 • projDiquarkLambda q + p.2 • projDiquarkSigma0 q) := by
  have hexplicit :
      M * rho21_sigma0 q = rho21_sigma0 q * M ↔
        M = M 0 0 • projDiquarkLambda q + M 1 1 • projDiquarkSigma0 q := by
    constructor
    · intro hcomm
      rw [rho21_sigma0_eq] at hcomm
      have h00 := congr_arg (fun X : Matrix (Fin 2) (Fin 2) K => X 0 0) hcomm
      have h01 := congr_arg (fun X : Matrix (Fin 2) (Fin 2) K => X 0 1) hcomm
      simp [Matrix.mul_apply, Fin.sum_univ_two] at h00 h01
      have hc0 : M 1 0 = 0 := by linear_combination h00
      have hb : M 0 1 * (q + q⁻¹) = M 0 0 - M 1 1 := by linear_combination h01
      have hb_eq : M 0 1 = (M 0 0 - M 1 1) * (q + q⁻¹)⁻¹ := by
        apply mul_right_cancel₀ hq2
        rw [mul_assoc, inv_mul_cancel₀ hq2, mul_one]
        exact hb
      rw [projDiquarkLambda_eq hq2, projDiquarkSigma0_eq hq2]
      ext i j
      fin_cases i <;> fin_cases j
      · simp
      · simp [hb_eq]; ring
      · simp [hc0]
      · simp
    · intro hM
      rw [hM]
      exact span_diquark_projectors_commutes_sigma1 hq hq2 (M 0 0) (M 1 1)
  refine ⟨hexplicit, ?_⟩
  constructor
  · intro hcomm
    refine ⟨(M 0 0, M 1 1), hexplicit.mp hcomm, ?_⟩
    rintro ⟨α, β⟩ hαβ
    have hM0 := hexplicit.mp hcomm
    have hdiff :
        (α - M 0 0) • projDiquarkLambda q + (β - M 1 1) • projDiquarkSigma0 q = 0 := by
      have heq : α • projDiquarkLambda q + β • projDiquarkSigma0 q =
          M 0 0 • projDiquarkLambda q + M 1 1 • projDiquarkSigma0 q := hαβ.symm.trans hM0
      rw [sub_smul, sub_smul]
      calc
        (α • projDiquarkLambda q - M 0 0 • projDiquarkLambda q) +
            (β • projDiquarkSigma0 q - M 1 1 • projDiquarkSigma0 q)
            = (α • projDiquarkLambda q + β • projDiquarkSigma0 q) -
                (M 0 0 • projDiquarkLambda q + M 1 1 • projDiquarkSigma0 q) := by abel
        _ = 0 := sub_eq_zero.mpr heq
    rcases (diquark_projectors_linear_independent hq2 (α - M 0 0) (β - M 1 1)).mp hdiff with
      ⟨hα, hβ⟩
    exact Prod.ext (sub_eq_zero.mp hα) (sub_eq_zero.mp hβ)
  · rintro ⟨⟨α, β⟩, hM, _⟩
    rw [hM]
    exact span_diquark_projectors_commutes_sigma1 hq hq2 α β

end H2CommutantCompleteness

/-! ## §2 Parameter-Free Rational Ratio Between Borromean `V^3` and 1-Crossing Hyperfine Splittings -/

section TwoChannelHyperfineRatio

/-- Temperley–Lieb `(1, 2)` diquark singlet exchange `e_{12}(q) = q I_2 - ρ_{(2,1)}(σ_1)` on `S^{(2,1)}`. -/
def diquarkExchange12 {K : Type*} [Field K] (q : K) : Matrix (Fin 2) (Fin 2) K :=
  q • (1 : Matrix (Fin 2) (Fin 2) K) - rho21_sigma0 q

/-- Two-channel `H_3(q)` baryon hyperfine operator `H(α, β) = α • ρ_{(2,1)}(σ_1) + β • ρ_{(2,1)}(V^3)`. -/
def twoChannelHyperfineOp {K : Type*} [Field K] (α β q : K) : Matrix (Fin 2) (Fin 2) K :=
  α • rho21_sigma0 q + β • (rho21_V q ^ 3)

/-- **Parameter-Free Borromean `V^3` to 1-Crossing Hyperfine Splitting Ratio**:
1. Both the 1-crossing `σ_1` hyperfine splitting `tr(P_{Σ⁰} σ_1) - tr(P_Λ σ_1)` and the
   Temperley–Lieb `e_{12}` splitting `tr(P_Λ e_{12}) - tr(P_{Σ⁰} e_{12})` equal `[2]_q = q + q⁻¹`.
2. The ratio of the Borromean `V^3` splitting `tr(P_Λ V^3) - tr(P_{Σ⁰} V^3)` to the 1-crossing
   hyperfine splitting equals the exact parameter-free rational function
   `(q - q⁻¹)^3 (q^2 + q⁻²) [3]_q / [2]_q^2 = (q^2 - 1)^3 (q^4 + 1) (q^4 + q^2 + 1) / (q^5 (q^2 + 1)^2)`.
3. On `twoChannelHyperfineOp α β q`, the `Σ⁰ - Λ` splitting is
   `α (q + q⁻¹) - β (q - q⁻¹)^3 (q^2 + q⁻²) [3]_q / (q + q⁻¹)`. -/
theorem borromean_v3_to_one_crossing_hyperfine_ratio {K : Type*} [Field K] {q : K}
    (hq : q ≠ 0) (hq2 : q + q⁻¹ ≠ 0) (α β : K) :
    (projDiquarkSigma0 q * rho21_sigma0 q).trace -
        (projDiquarkLambda q * rho21_sigma0 q).trace = q + q⁻¹ ∧
    (projDiquarkLambda q * diquarkExchange12 q).trace -
        (projDiquarkSigma0 q * diquarkExchange12 q).trace = q + q⁻¹ ∧
    ((projDiquarkLambda q * (rho21_V q ^ 3)).trace -
        (projDiquarkSigma0 q * (rho21_V q ^ 3)).trace) /
      ((projDiquarkSigma0 q * rho21_sigma0 q).trace -
        (projDiquarkLambda q * rho21_sigma0 q).trace) =
      (q - q⁻¹) ^ 3 * (q ^ 2 + q⁻¹ ^ 2) * qBracket3 q / (q + q⁻¹) ^ 2 ∧
    (q - q⁻¹) ^ 3 * (q ^ 2 + q⁻¹ ^ 2) * qBracket3 q / (q + q⁻¹) ^ 2 =
      (q ^ 2 - 1) ^ 3 * (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1) / (q ^ 5 * (q ^ 2 + 1) ^ 2) ∧
    (projDiquarkSigma0 q * twoChannelHyperfineOp α β q).trace -
        (projDiquarkLambda q * twoChannelHyperfineOp α β q).trace =
      α * (q + q⁻¹) -
        β * ((q - q⁻¹) ^ 3 * (q ^ 2 + q⁻¹ ^ 2) * qBracket3 q / (q + q⁻¹)) := by
  have hqp : q ^ 2 + 1 ≠ 0 := by
    intro h0
    apply hq2
    have hm : q * (q + q⁻¹) = q ^ 2 + 1 := by field_simp [hq]
    exact (mul_eq_zero.mp (hm.trans h0)).resolve_left hq
  have h1 :
      (projDiquarkSigma0 q * rho21_sigma0 q).trace -
        (projDiquarkLambda q * rho21_sigma0 q).trace = q + q⁻¹ := by
    rw [projDiquarkSigma0_eq hq2, projDiquarkLambda_eq hq2, rho21_sigma0_eq]
    simp [Matrix.trace_fin_two]
  have h2 :
      (projDiquarkLambda q * diquarkExchange12 q).trace -
        (projDiquarkSigma0 q * diquarkExchange12 q).trace = q + q⁻¹ := by
    unfold diquarkExchange12
    rw [Matrix.mul_sub, Matrix.mul_sub, Matrix.mul_smul, Matrix.mul_smul,
        Matrix.mul_one, Matrix.mul_one, Matrix.trace_sub, Matrix.trace_sub,
        Matrix.trace_smul, Matrix.trace_smul, smul_eq_mul, smul_eq_mul]
    have htrL : (projDiquarkLambda q).trace = 1 := by
      rw [projDiquarkLambda_eq hq2]; simp [Matrix.trace_fin_two]
    have htrS : (projDiquarkSigma0 q).trace = 1 := by
      rw [projDiquarkSigma0_eq hq2]; simp [Matrix.trace_fin_two]
    rw [htrL, htrS]
    linear_combination h1
  have hv3 := (trace_projDiquark_V_and_V3_split hq hq2).2.2.2
  have hrat1 :
      ((projDiquarkLambda q * (rho21_V q ^ 3)).trace -
          (projDiquarkSigma0 q * (rho21_V q ^ 3)).trace) /
        ((projDiquarkSigma0 q * rho21_sigma0 q).trace -
          (projDiquarkLambda q * rho21_sigma0 q).trace) =
        (q - q⁻¹) ^ 3 * (q ^ 2 + q⁻¹ ^ 2) * qBracket3 q / (q + q⁻¹) ^ 2 := by
    rw [hv3, h1, div_div, ← sq]
  have hrat2 :
      (q - q⁻¹) ^ 3 * (q ^ 2 + q⁻¹ ^ 2) * qBracket3 q / (q + q⁻¹) ^ 2 =
        (q ^ 2 - 1) ^ 3 * (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1) / (q ^ 5 * (q ^ 2 + 1) ^ 2) := by
    unfold qBracket3
    field_simp [hq, hq2, hqp]
  refine ⟨h1, h2, hrat1, hrat2, ?_⟩
  unfold twoChannelHyperfineOp
  rw [Matrix.mul_add, Matrix.mul_add, Matrix.mul_smul, Matrix.mul_smul,
      Matrix.mul_smul, Matrix.mul_smul, Matrix.trace_add, Matrix.trace_add,
      Matrix.trace_smul, Matrix.trace_smul, Matrix.trace_smul, Matrix.trace_smul,
      smul_eq_mul, smul_eq_mul, smul_eq_mul, smul_eq_mul]
  linear_combination α * h1 - β * hv3

/-- Strict positivity of the Borromean-to-one-crossing hyperfine ratio for all `q > 1` over any
strictly ordered field (`0 < q - 1` implies `(q^2 - 1)^3 > 0`). -/
theorem borromean_to_one_crossing_ratio_pos_of_gt_one {R : Type*}
    [Field R] [LinearOrder R] [IsStrictOrderedRing R] (q : R) (hq1 : 1 < q) :
    0 < (q ^ 2 - 1) ^ 3 * (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1) / (q ^ 5 * (q ^ 2 + 1) ^ 2) := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hq2m1 : 0 < q ^ 2 - 1 := by
    have hf : q ^ 2 - 1 = (q - 1) * (q + 1) := by ring
    rw [hf]
    exact mul_pos (sub_pos.mpr hq1) (by linarith)
  have hq41 : 0 < q ^ 4 + 1 := by positivity
  have hq421 : 0 < q ^ 4 + q ^ 2 + 1 := by positivity
  have hden : 0 < q ^ 5 * (q ^ 2 + 1) ^ 2 := by positivity
  exact div_pos (mul_pos (mul_pos (pow_pos hq2m1 3) hq41) hq421) hden

end TwoChannelHyperfineRatio

/-! ## §3 Charge-Value-Free 8-Baryon Octet Coleman–Glashow + `Λ–Σ⁰` Electromagnetic Mixing (`qd = qs` Only) -/

section ChargeValueFreeEightBaryonSynthesis

/-- Generic `3 × 3` adjacent pairwise charge matrix `Q_{Adj}^{(a,a,b)} = Q_{12} + Q_{23}` on
permutation basis `(|aab⟩, |aba⟩, |baa⟩)` over **any** `[CommRing R]`. -/
def qAdjAAB {R : Type*} [CommRing R] (qa qb : R) : Matrix (Fin 3) (Fin 3) R :=
  !![qa * qa + qa * qb, 0, 0;
     0, 2 * qa * qb, 0;
     0, 0, qa * qb + qb * qa]

/-- Generic `3 × 3` adjacent pairwise charge matrix `Q_{Adj}^{(a,b,b)} = Q_{12} + Q_{23}` on
permutation basis `(|abb⟩, |bab⟩, |bba⟩)` over **any** `[CommRing R]`. -/
def qAdjABB {R : Type*} [CommRing R] (qa qb : R) : Matrix (Fin 3) (Fin 3) R :=
  !![qa * qb + qb * qb, 0, 0;
     0, 2 * qa * qb, 0;
     0, 0, qb * qb + qa * qb]

/-- Denominator-free connected electromagnetic trace `tr((3 • Q_{Adj} - tr(Q_{Adj}) • I_3) * B)`
over any `[CommRing R]` (zero divisions by `3`!). -/
def trConnScaled3 {R : Type*} [CommRing R] (Q B : Matrix (Fin 3) (Fin 3) R) : R :=
  (((3 : R) • Q - Q.trace • (1 : Matrix (Fin 3) (Fin 3) R)) * B).trace

/-- **Charge-Value-Free Outer Coleman–Glashow Theorem (`charge_free_outer_coleman_glashow_any_kernel`)**:
Over **every** `[CommRing R]`, for **arbitrary** quark charges `qu qd qs : R` satisfying ONLY
`qd = qs` and **arbitrary** `3 × 3` braid matrices `BA BB : Matrix (Fin 3) (Fin 3) R`:
1. `qAdjAAB qu qs = qAdjAAB qu qd` (`Σ⁺ = p`), `qAdjABB qu qs = qAdjABB qu qd` (`Ξ⁰ = n`), and
   `qAdjAAB qd qs = qAdjABB qd qs = (2 * qd^2) • I_3` (`Σ⁻ = Ξ⁻`);
2. Both connected traces on `Σ⁻` and `Ξ⁻` vanish identically (`= 0`) even when `BA ≠ BB`;
3. The alternating outer Coleman–Glashow electromagnetic combination vanishes identically:
   `(δ_p - δ_n) - (δ_{Σ⁺} - δ_{Σ⁻}) + (δ_{Ξ⁰} - δ_{Ξ⁻}) = 0`. -/
theorem charge_free_outer_coleman_glashow_any_kernel {R : Type*} [CommRing R]
    (qu qd qs : R) (hqds : qd = qs) (BA BB : Matrix (Fin 3) (Fin 3) R) :
    qAdjAAB qu qs = qAdjAAB qu qd ∧
    qAdjABB qu qs = qAdjABB qu qd ∧
    qAdjAAB qd qs = (2 * qd ^ 2) • (1 : Matrix (Fin 3) (Fin 3) R) ∧
    qAdjABB qd qs = (2 * qd ^ 2) • (1 : Matrix (Fin 3) (Fin 3) R) ∧
    trConnScaled3 (qAdjAAB qd qs) BA = 0 ∧
    trConnScaled3 (qAdjABB qd qs) BB = 0 ∧
    (trConnScaled3 (qAdjAAB qu qd) BA - trConnScaled3 (qAdjABB qu qd) BB) -
      (trConnScaled3 (qAdjAAB qu qs) BA - trConnScaled3 (qAdjAAB qd qs) BA) +
      (trConnScaled3 (qAdjABB qu qs) BB - trConnScaled3 (qAdjABB qd qs) BB) = 0 := by
  subst hqds
  have hsm : qAdjAAB qd qd = (2 * qd ^ 2) • (1 : Matrix (Fin 3) (Fin 3) R) := by
    ext i j; fin_cases i <;> fin_cases j <;> (simp [qAdjAAB]; try ring)
  have hxm : qAdjABB qd qd = (2 * qd ^ 2) • (1 : Matrix (Fin 3) (Fin 3) R) := by
    ext i j; fin_cases i <;> fin_cases j <;> (simp [qAdjABB]; try ring)
  have hzero_scalar : ∀ B : Matrix (Fin 3) (Fin 3) R,
      trConnScaled3 ((2 * qd ^ 2) • (1 : Matrix (Fin 3) (Fin 3) R)) B = 0 := by
    intro B
    unfold trConnScaled3
    have htr : ((2 * qd ^ 2) • (1 : Matrix (Fin 3) (Fin 3) R)).trace = (3 : R) * (2 * qd ^ 2) := by
      simp; ring
    rw [htr, smul_smul, sub_self, Matrix.zero_mul, Matrix.trace_zero]
  have hsm0 : trConnScaled3 (qAdjAAB qd qd) BA = 0 := by rw [hsm]; exact hzero_scalar BA
  have hxm0 : trConnScaled3 (qAdjABB qd qd) BB = 0 := by rw [hxm]; exact hzero_scalar BB
  refine ⟨rfl, rfl, hsm, hxm, hsm0, hxm0, ?_⟩
  rw [hsm0, hxm0]
  ring

/-- Six-state `(u, d, s)` permutation diquark charge-product vector `Q_{12}` on
`(|uds⟩, |usd⟩, |dus⟩, |dsu⟩, |sud⟩, |sdu⟩)` over any `[CommRing R]`. -/
def pairChargeUDS {R : Type*} [CommRing R] (qu qd qs : R) : Fin 6 → R :=
  ![qu * qd, qu * qs, qd * qu, qd * qs, qs * qu, qs * qd]

/-- Unnormalized `I = 1` `Σ⁰` SU(3)-octet vector `(2, -1, 2, -1, -1, -1)` (`norm² = 12`). -/
def vecSigma0 {R : Type*} [CommRing R] : Fin 6 → R :=
  ![2, -1, 2, -1, -1, -1]

/-- Unnormalized `I = 0` `Λ` SU(3)-octet vector `(0, 1, 0, -1, 1, -1)` (`norm² = 4`). -/
def vecLambda {R : Type*} [CommRing R] : Fin 6 → R :=
  ![0, 1, 0, -1, 1, -1]

/-- Three-state `(a, a, b)` octet diquark vector `(2, -1, -1)` (`norm² = 6`, identical `a` pair symmetric). -/
def vecAAB {R : Type*} [CommRing R] : Fin 3 → R :=
  ![2, -1, -1]

/-- Three-state `(a, b, b)` octet diquark vector `(-1, -1, 2)` (`norm² = 6`, identical `b` pair symmetric). -/
def vecABB {R : Type*} [CommRing R] : Fin 3 → R :=
  ![-1, -1, 2]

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

/-- Squared `12 × δ_{ΛΣ⁰}` (`= (12 / √48)^2 * rawMix^2 = 3 * rawMix^2`, totally square-root-free!). -/
def sqTwelveDeltaLambdaSigma0 {R : Type*} [CommRing R] (qu qd qs : R) : R :=
  3 * (rawMixLambdaSigma0 qu qd qs) ^ 2

/-- **Full 8-Baryon Charge-Value-Free Coleman–Glashow + `Λ–Σ⁰` Dalitz–von Hippel Mixing Theorem (`[CommRing R]`)**:
Over **every** commutative ring `R`, for **arbitrary** `qu qd qs : R` satisfying **ONLY** `qd = qs`:
1. `vecSigma0` and `vecLambda` are orthogonal with squared norms `12` and `4`;
2. **Outer Coleman–Glashow**: `(12 δ_p - 12 δ_n) - (12 δ_{Σ⁺} - 12 δ_{Σ⁻}) + (12 δ_{Ξ⁰} - 12 δ_{Ξ⁻}) = 0`;
3. **Neutral Coleman–Glashow**: `2 * (12 δ_n) = 3 * (12 δ_Λ) - (12 δ_{Σ⁰})` and `2 * (12 δ_{Ξ⁰}) = 3 * (12 δ_Λ) - (12 δ_{Σ⁰})`;
4. **Cascade-to-neutral identity**: `(12 δ_{Σ⁰}) - (12 δ_Λ) = (12 δ_{Ξ⁰}) - (12 δ_{Ξ⁻}) = 4 * qd * (qu - qd)`;
5. **Square-root-free Dalitz–von Hippel `Λ–Σ⁰` electromagnetic mixing law**:
   `4 * (12 δ_{ΛΣ⁰})^2 = 3 * (12 δ_Λ - 12 δ_{Σ⁰})^2 = 48 * qd^2 * (qu - qd)^2`! -/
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
    sqTwelveDeltaLambdaSigma0 rawMixLambdaSigma0 pairChargeUDS vecSigma0 vecLambda vecAAB vecABB
  simp only [Fin.sum_univ_six, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring, by ring, by ring, by ring, by ring⟩

/-- Normalized `[Field K]` (`2 ≠ 0`, `3 ≠ 0`) 8-baryon electromagnetic shifts and specialization
at `(qu, qd, qs) = (qUp K, qDown K, qStrange K) = (+2/3, -1/3, -1/3)`:
`4 δ_{ΛΣ⁰}^2 = 3 (δ_Λ - δ_{Σ⁰})^2 = 1 / 27 ≠ 0` (`δ_{ΛΣ⁰}^2 = 1 / 108`). -/
theorem field_normalized_eight_baryon_mixing_and_sm_specialization
    {K : Type*} [Field K] (h2 : (2 : K) ≠ 0) (h3 : (3 : K) ≠ 0)
    (qu qd qs : K) (hqds : qd = qs) :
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
      sqTwelveDeltaLambdaSigma0 (qUp K) (qDown K) (qStrange K) / 144 = (1 : K) / 108) := by
  intro dN dXi0 dXiM dSig0 dLam sqMix
  have h12 : (12 : K) ≠ 0 := by
    have e : (12 : K) = 2 * 2 * 3 := by ring
    rw [e]; exact mul_ne_zero (mul_ne_zero h2 h2) h3
  have h144 : (144 : K) ≠ 0 := by
    have e : (144 : K) = 12 * 12 := by ring
    rw [e]; exact mul_ne_zero h12 h12
  obtain ⟨_, _, _, _, hcgN, _, hcas, _, hmix, hmix48⟩ :=
    charge_free_eight_baryon_neutral_cg_and_dalitz_von_hippel_mixing qu qd qs hqds
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · dsimp only [dN, dLam, dSig0]
    apply mul_left_cancel₀ h12
    have hl : 12 * (2 * (twelveDeltaABB qu qd / 12)) = 2 * twelveDeltaABB qu qd := by
      field_simp [h12]
    have hr : 12 * (3 * (twelveDeltaLambda qu qd qs / 12) - twelveDeltaSigma0 qu qd qs / 12) =
        3 * twelveDeltaLambda qu qd qs - twelveDeltaSigma0 qu qd qs := by
      field_simp [h12]
    rw [hl, hr, hcgN]
  · dsimp only [dSig0, dLam, dXi0, dXiM]
    apply mul_left_cancel₀ h12
    have hl : 12 * (twelveDeltaSigma0 qu qd qs / 12 - twelveDeltaLambda qu qd qs / 12) =
        twelveDeltaSigma0 qu qd qs - twelveDeltaLambda qu qd qs := by
      field_simp [h12]
    have hr : 12 * (twelveDeltaABB qu qs / 12 - twelveDeltaABB qd qs / 12) =
        twelveDeltaABB qu qs - twelveDeltaABB qd qs := by
      field_simp [h12]
    rw [hl, hr, hcas]
  · dsimp only [sqMix, dLam, dSig0]
    apply mul_left_cancel₀ h144
    have hl : 144 * (4 * (sqTwelveDeltaLambdaSigma0 qu qd qs / 144)) =
        4 * sqTwelveDeltaLambdaSigma0 qu qd qs := by
      field_simp [h144]
    have hr : 144 * (3 * (twelveDeltaLambda qu qd qs / 12 - twelveDeltaSigma0 qu qd qs / 12) ^ 2) =
        3 * (twelveDeltaLambda qu qd qs - twelveDeltaSigma0 qu qd qs) ^ 2 := by
      have h144_eq : (144 : K) = 12 ^ 2 := by ring
      rw [h144_eq]
      field_simp [h12]
    rw [hl, hr, hmix]
  · dsimp only [sqMix]
    have h4 : (4 : K) ≠ 0 := by
      have e : (4 : K) = 2 * 2 := by ring
      rw [e]; exact mul_ne_zero h2 h2
    apply mul_left_cancel₀ h144
    apply mul_left_cancel₀ h4
    have hl : 4 * (144 * (sqTwelveDeltaLambdaSigma0 qu qd qs / 144)) =
        4 * sqTwelveDeltaLambdaSigma0 qu qd qs := by
      field_simp [h144]
    have hr : 4 * (144 * (qd ^ 2 * (qu - qd) ^ 2 / 12)) = 48 * qd ^ 2 * (qu - qd) ^ 2 := by
      have h144_12 : (144 : K) = 12 * 12 := by ring
      rw [h144_12]
      field_simp [h12]; ring
    rw [hl, hr, hmix48]
  · unfold sqTwelveDeltaLambdaSigma0 rawMixLambdaSigma0 pairChargeUDS vecSigma0 vecLambda
      qUp qDown qStrange
    simp only [Fin.sum_univ_six, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
    have h108 : (108 : K) ≠ 0 := by
      have e : (108 : K) = 12 * 3 * 3 := by ring
      rw [e]; exact mul_ne_zero (mul_ne_zero h12 h3) h3
    rw [div_eq_div_iff h144 h108]
    field_simp [h3]
    ring

end ChargeValueFreeEightBaryonSynthesis

end QOU.EightfoldWay.LambdaSigmaTwoChannelBracketAndUSpinSynthesis
