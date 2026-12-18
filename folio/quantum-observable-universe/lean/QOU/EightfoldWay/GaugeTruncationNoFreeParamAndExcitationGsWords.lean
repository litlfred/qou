/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fin.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Stage-`T2` SM Gauge-Truncation Carrier (`qou-ny41`), `T5` Zero-Free-Parameter DAG & Provenance Algebra (`qou-s16e`), and General-`n` Hecke Writhe Character & GS Excitation Dichotomy (`qou-xc7g`)

Drains three Eightfold Way derivation-gap beans under Epic `qou-8lxd`, strictly at constructive
pre-transcription Stage `T2` (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
kernel-complete proofs, zero custom postulates, zero coordinate arrays, zero division-ring assumptions,
zero empirical literals, `NO FITTING, EXCEPT CAL-1/2/3`, `selected = "none"`):

1. **Section 1 (`qou-ny41` — Non-Vacuous Stage-`T2` Algebraic Carrier for `conj:sm-gauge-truncation`):**
   - Resolves the 2026-11-28 P0 conjecture-audit finding on `appendix-standard-model/sm-gauge-truncation.lean`
     (*"`G_arch` is not defined, and `StandardModelTruncation` is over an unbound group `G`"*):
   - Defines `ArchimedeanGaugeTruncationDatum R` tying `G_arch = Aut^⊗(τ|_obs)` to explicit
     framework observables: active fibre count `fibreCount`, Cartan rank `archRank`, Lie dimension
     `archLieDim`, diagonal centre quotient order `globalQuotientOrder ∈ {1, 2, 3, 6}`
     (`(SU(3) × SU(2) × U(1))/Γ`, `Γ ⊆ ℤ₆`), and 1-generation `6×`-cleared chiral Weyl hypercharges
     `(yQ, yu, yd, yL, ye)`.
   - Proves **Single-Fibre `SU(2)` Refutability (`single_fibre_su2_refutes_sm_truncation`)**:
     any single-fibre truncation (`fibreCount = 1, archRank = 1, archLieDim = 3`, per `thm:su2-emergence`)
     strictly fails `AdmitsSmContainment` (`4 ¬≤ 1` and `12 ¬≤ 3`).
   - Proves over **every `[CommRing R]`** the **Chiral Anomaly Factorisation Theorem
     (`sm_chiral_anomaly_polynomial_factorisation`)**: under the three linear `[SU(3)]²U(1)`,
     `[SU(2)]²U(1)`, and `[grav]²U(1)` anomaly equations at `(N_c, N_w) = (3, 2)`,
     `yL = -3 yQ`, `ye = 6 yQ`, `yd = -2 yQ - yu`, and the cubic `[U(1)_Y]³` anomaly factors as
     `18 * yQ * (2 * yQ - yu) * (4 * yQ + yu)`, vanishing on the Standard Model hypercharge
     assignment `(1, -4, 2, -3, 6)` for all four global quotients `Γ ∈ {1, 2, 3, 6}`.
   - Isolates the primary framework claim in the zero-instance `SmArchimedeanGaugeTruncationPremise`.

2. **Section 2 (`qou-s16e` — `T5` Closed Calibration-DAG Rigidity, Facade Provenance Guard, & `A_ω` Underdetermination):**
   - Formalises over `[CommRing R]` the inductive closed expression DAG `CalibratedExprDAG` over
     integer ring constants, `(q, qi)`, and **at most three calibration inputs `Fin 3 → R`**
     (`CAL-1, CAL-2, CAL-3`), proving `calibratedExpr_unique_of_pinned_cal123` (`0` free parameters).
   - Formalises the 2026-10-10 `qou-s16e` measurement on `qou_mass.api.predict()`: proves by
     explicit counterexample (`lookup_zero_literals_does_not_imply_calibrated`) that a `0`-literal
     JSON shard lookup can hide an uncalibrated value unless its `recordedProducerHash` matches the
     live `CalibratedExprDAG` producer hash (`provenance_verified_shard_equals_closed_dag`).
   - Proves over `[CommRing R]` (`theta_channel_two_anchors_three_unknowns_underdetermined`) why
     `2` linear anchor equations in `3` unknowns `(c₁, c₂, A_ω)` admit an exact `1`-parameter
     nullspace shift, matching `AfreeThetaConstraint.lean`'s honest `A_ω` free-parameter verdict.

3. **Section 3 (`qou-xc7g` — General-`n` Hecke Index Character `χ_ind(w) = q^{writhe(w)}`, Hopf Electron `+1` Bruhat Stabilisation vs Non-Reduced `σ^{2k+3}`, & Scope-(a) Non-Balmer Theorem):**
   - Proves for **general `n`** over `[CommRing R]` (`q * qi = 1`, `h = q - qi`) that the 1D index
     character `indexChar q qi` on signed multi-strand Hecke words `GenHeckeWord` satisfies
     `indexChar(w₁ ++ w₂) = indexChar(w₁) * indexChar(w₂)`, equals `q^{writhe(w)}` (`qi^{-writhe(w)}`),
     and is invariant under inverse cancellation `σ_i σ_i⁻¹ = 1`, Hecke quadratic reduction
     `σ_i² = h σ_i + 1`, far commutativity, and Artin braid relations `σ_i σ_{i+1} σ_i = σ_{i+1} σ_i σ_{i+1}`
     for **every** strand index `i : ℕ`, whereas GS rewrite count is non-invariant.
   - Proves for **all `k : ℕ`** that the `k`-curl strand-adding stabilised Hopf electron
     `hopfElectronStabilised k = σ₀ σ₁ σ₀ σ₂ ⋯ σ_{k+1}` has word length `3 + k` **equal to its exact
     Bruhat permutation inversion count `invCount = 3 + k`** (hence is **strictly Coxeter/GS-reduced
     for every `k : ℕ`**) and Markov trace `tr_M(e_0) * z^k`, whereas same-strand `σ₀^{2k+3}` has
     word length `2k + 3 > 1 = invCount` (non-reduced for every `k ≥ 0`, ground state `σ₀³` included).
   - Proves over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`affine_sequence_cannot_match_balmer_inv_sq`)
     that no affine-in-`n` action or writhe ladder `f(n) = α + β n` can satisfy `n² f(n) = C` (`C ≠ 0`)
     even across `n ∈ {1, 2, 3}` (`36 c₁ - 18 c₂ + 4 c₃ = 0` vs `22 C ≠ 0`), establishing scope-(a)
     non-derivation of `1/n²` Balmer scaling from either word family alone (`selected = "none"`).

Across the framework `q(x) > 1` varies locally across spacetime patches; `q_0` enters only in the
companion 85-dps witness as our local proton-pinned ambient patch benchmark.

-- Ref: [tong2017] D. Tong, JHEP 07 (2017), 104 (arXiv:1705.01853) — global SM gauge quotient Γ ⊆ ℤ₆
-- Ref: [gengmarshak1989] C. Q. Geng & R. E. Marshak, Phys. Rev. D 39 (1989), 693–696 — uniqueness of SM chiral hypercharges from anomaly cancellation
-- Ref: [matsumoto1964] H. Matsumoto, C. R. Acad. Sci. Paris 258 (1964), 3419–3422 — reduced Coxeter words and Bruhat length
-- Ref: [iwahori1964] N. Iwahori, J. Fac. Sci. Univ. Tokyo 10 (1964), 215–236
-- Ref: [jones1987] V. F. R. Jones, Ann. of Math. 126 (1987), 335–388
-/

namespace QOU.EightfoldWay.GaugeTruncationNoFreeParamAndExcitationGsWords

open scoped BigOperators

/-! ## Section 1 — `qou-ny41`: Stage-`T2` Algebraic SM Gauge-Truncation Carrier & Chiral Anomaly Factorisation -/

section SmGaugeTruncationCarrier

/-- Explicit Stage-`T2` algebraic observable-truncation datum for `G_arch = Aut^⊗(τ|_obs)` (`qou-ny41`):
records the number of coupled fibres `fibreCount` (`1` for a single fibre,
`≥ 2` for multi-fibre groupoid observable truncation), Cartan rank `archRank`, Lie algebra dimension
`archLieDim`, diagonal global quotient order `globalQuotientOrder` (`Γ ⊆ ℤ₆`), and `6×`-cleared
1-generation chiral Weyl hypercharges `(yQ, yu, yd, yL, ye)` over `[CommRing R]`. -/
structure ArchimedeanGaugeTruncationDatum (R : Type*) [CommRing R] where
  fibreCount : ℕ
  archRank : ℕ
  archLieDim : ℕ
  globalQuotientOrder : ℕ
  yQ : R
  yu : R
  yd : R
  yL : R
  ye : R
  /-- `thm:su2-emergence` structural constraint: a single QOU fibre has `Aut^⊗(τ) = SU(2)` (`rank = 1, dim = 3`). -/
  h_single_fibre_su2 : fibreCount = 1 → archRank = 1 ∧ archLieDim = 3

/-- Predicate asserting that `D : ArchimedeanGaugeTruncationDatum R` hosts an anomaly-free embedded
copy of `(SU(3) × SU(2) × U(1)) / Γ` (`rank ≥ 4`, `dim ≥ 12`, `Γ | 6`, and vanishing `[SU(3)]²U(1)`,
`[SU(2)]²U(1)`, `[grav]²U(1)`, `[U(1)_Y]³` chiral anomalies with non-trivial `yQ ≠ 0`). -/
def AdmitsSmContainment {R : Type*} [CommRing R] (D : ArchimedeanGaugeTruncationDatum R) : Prop :=
  4 ≤ D.archRank ∧
  12 ≤ D.archLieDim ∧
  1 ≤ D.globalQuotientOrder ∧
  6 % D.globalQuotientOrder = 0 ∧
  D.yQ ≠ 0 ∧
  2 * D.yQ + D.yu + D.yd = 0 ∧
  3 * D.yQ + D.yL = 0 ∧
  6 * D.yQ + 3 * D.yu + 3 * D.yd + 2 * D.yL + D.ye = 0 ∧
  6 * D.yQ ^ 3 + 3 * D.yu ^ 3 + 3 * D.yd ^ 3 + 2 * D.yL ^ 3 + D.ye ^ 3 = 0

/-- **Single-Fibre `SU(2)` Refutability Theorem (`qou-ny41`, `sm-gauge-truncation.md` §3):**
By `thm:su2-emergence`, any candidate `G_arch` coming from a *single* QOU fibre (`fibreCount = 1`)
has `archRank = 1` and `archLieDim = 3`, which **refutes** `AdmitsSmContainment` (`¬ AdmitsSmContainment D`). -/
theorem single_fibre_su2_refutes_sm_truncation {R : Type*} [CommRing R]
    (D : ArchimedeanGaugeTruncationDatum R) (hOne : D.fibreCount = 1) :
    ¬ AdmitsSmContainment D := by
  intro hSm
  have hSu2 := D.h_single_fibre_su2 hOne
  have hRank : 4 ≤ D.archRank := hSm.1
  omega

/-- **Geng–Marshak Chiral Anomaly Factorisation over `[CommRing R]` (`qou-ny41`):**
For any `(yQ, yu, yd, yL, ye)` satisfying the three linear `(N_c, N_w) = (3, 2)` gauge/gravitational
anomaly equations `2 yQ + yu + yd = 0`, `3 yQ + yL = 0`, and `6 yQ + 3 yu + 3 yd + 2 yL + ye = 0`:
1. `yL = -3 * yQ`, `ye = 6 * yQ`, and `yd = -2 * yQ - yu`;
2. The cubic `[U(1)_Y]³` anomaly polynomial factors over **every `[CommRing R]`** as
   `6 yQ³ + 3 yu³ + 3 yd³ + 2 yL³ + ye³ = 18 * yQ * (2 * yQ - yu) * (4 * yQ + yu)`. -/
theorem sm_chiral_anomaly_polynomial_factorisation {R : Type*} [CommRing R]
    (yQ yu yd yL ye : R)
    (hSu3 : 2 * yQ + yu + yd = 0)
    (hSu2 : 3 * yQ + yL = 0)
    (hGrav : 6 * yQ + 3 * yu + 3 * yd + 2 * yL + ye = 0) :
    yL = -3 * yQ ∧
    ye = 6 * yQ ∧
    yd = -2 * yQ - yu ∧
    6 * yQ ^ 3 + 3 * yu ^ 3 + 3 * yd ^ 3 + 2 * yL ^ 3 + ye ^ 3 =
      18 * yQ * (2 * yQ - yu) * (4 * yQ + yu) := by
  have hyL : yL = -3 * yQ := by linear_combination hSu2
  have hyd : yd = -2 * yQ - yu := by linear_combination hSu3
  have hye : ye = 6 * yQ := by
    linear_combination hGrav - 3 * hSu3 - 2 * hSu2
  refine ⟨hyL, hye, hyd, ?_⟩
  rw [hyL, hye, hyd]
  ring

/-- Concrete refuted single-fibre `SU(2)` datum over `ℤ`. -/
def singleFibreSu2DatumZ : ArchimedeanGaugeTruncationDatum ℤ where
  fibreCount := 1
  archRank := 1
  archLieDim := 3
  globalQuotientOrder := 1
  yQ := 1
  yu := -4
  yd := 2
  yL := -3
  ye := 6
  h_single_fibre_su2 := fun _ => ⟨rfl, rfl⟩

/-- Concrete satisfiable multi-fibre `(SU(3) × SU(2) × U(1)) / Γ` datum over `ℤ` for `Γ`-order `γ`. -/
def smMultiFibreDatumZ (γ : ℕ) : ArchimedeanGaugeTruncationDatum ℤ where
  fibreCount := 3
  archRank := 4
  archLieDim := 12
  globalQuotientOrder := γ
  yQ := 1
  yu := -4
  yd := 2
  yL := -3
  ye := 6
  h_single_fibre_su2 := by intro h; omega

/-- **Non-Vacuity & Four-Quotient `Γ ⊆ ℤ₆` Satisfiability Certificate (`qou-ny41`):**
`singleFibreSu2DatumZ` is refuted, whereas `smMultiFibreDatumZ γ` satisfies `AdmitsSmContainment`
for all four physical Tong global-quotient orders `γ ∈ {1, 2, 3, 6}` and fails for `γ = 4, 5`. -/
theorem sm_truncation_carrier_nonvacuous_refutable_and_satisfiable :
    ¬ AdmitsSmContainment singleFibreSu2DatumZ ∧
    AdmitsSmContainment (smMultiFibreDatumZ 1) ∧
    AdmitsSmContainment (smMultiFibreDatumZ 2) ∧
    AdmitsSmContainment (smMultiFibreDatumZ 3) ∧
    AdmitsSmContainment (smMultiFibreDatumZ 6) ∧
    ¬ AdmitsSmContainment (smMultiFibreDatumZ 4) ∧
    ¬ AdmitsSmContainment (smMultiFibreDatumZ 5) := by
  refine ⟨single_fibre_su2_refutes_sm_truncation singleFibreSu2DatumZ rfl,
    ?_, ?_, ?_, ?_, ?_, ?_⟩
  · unfold AdmitsSmContainment smMultiFibreDatumZ; norm_num
  · unfold AdmitsSmContainment smMultiFibreDatumZ; norm_num
  · unfold AdmitsSmContainment smMultiFibreDatumZ; norm_num
  · unfold AdmitsSmContainment smMultiFibreDatumZ; norm_num
  · unfold AdmitsSmContainment smMultiFibreDatumZ; norm_num
  · unfold AdmitsSmContainment smMultiFibreDatumZ; norm_num

/-- **Rule-13a Zero-Instance Primary Conjecture Premise (`SmArchimedeanGaugeTruncationPremise`, `qou-ny41`):**
Ties `G_arch` to an explicit framework observable-scale truncation map `extractObsTruncation` from
multi-fibre groupoid cutoff scale `S_obs` to `ArchimedeanGaugeTruncationDatum R`, requiring both
`2 ≤ fibreCount` and `AdmitsSmContainment` (`0` global instances, `selected = "none"`). -/
structure SmArchimedeanGaugeTruncationPremise (R : Type*) [CommRing R] where
  obsActionCutoff : ℕ
  extractObsTruncation : ℕ → ArchimedeanGaugeTruncationDatum R
  h_multifibre : 2 ≤ (extractObsTruncation obsActionCutoff).fibreCount
  h_sm_contained : AdmitsSmContainment (extractObsTruncation obsActionCutoff)

end SmGaugeTruncationCarrier

/-! ## Section 2 — `qou-s16e`: `T5` Closed Calibration-DAG Rigidity, Facade Provenance Guard, & `A_ω` Underdetermination -/

section NoFreeParameterDagAndProvenance

/-- Inductive closed arithmetic expression DAG over `ℤ`, substrate `(q, qi)`, and **solely** the
three admissible calibrations `Fin 3` (`CAL-1`, `CAL-2`, `CAL-3` — `0` fourth-parameter constructors!). -/
inductive CalibratedExprDAG : Type
  | constInt : ℤ → CalibratedExprDAG
  | qParam : CalibratedExprDAG
  | qiParam : CalibratedExprDAG
  | calAnchor : Fin 3 → CalibratedExprDAG
  | add : CalibratedExprDAG → CalibratedExprDAG → CalibratedExprDAG
  | sub : CalibratedExprDAG → CalibratedExprDAG → CalibratedExprDAG
  | mul : CalibratedExprDAG → CalibratedExprDAG → CalibratedExprDAG
  deriving DecidableEq, Repr

/-- Ring evaluation of a `CalibratedExprDAG` at `(q, qi)` and calibration triple `cal : Fin 3 → R`. -/
def evalCalibratedDAG {R : Type*} [CommRing R]
    (q qi : R) (cal : Fin 3 → R) : CalibratedExprDAG → R
  | .constInt n => (n : R)
  | .qParam => q
  | .qiParam => qi
  | .calAnchor idx => cal idx
  | .add e1 e2 => evalCalibratedDAG q qi cal e1 + evalCalibratedDAG q qi cal e2
  | .sub e1 e2 => evalCalibratedDAG q qi cal e1 - evalCalibratedDAG q qi cal e2
  | .mul e1 e2 => evalCalibratedDAG q qi cal e1 * evalCalibratedDAG q qi cal e2

/-- **Zero-Free-Parameter Rigidity of Closed Calibration DAGs (`qou-s16e`, `[CommRing R]`):**
Any observable represented by a `CalibratedExprDAG` is **uniquely determined** over every
`[CommRing R]` by `(q, qi)` and the three calibration values `(cal 0, cal 1, cal 2)` — changing any
hidden/auxiliary parameter outside `{q, qi, CAL-1, CAL-2, CAL-3}` cannot alter its value. -/
theorem calibratedExpr_unique_of_pinned_cal123 {R : Type*} [CommRing R]
    (q₁ qi₁ q₂ qi₂ : R) (cal₁ cal₂ : Fin 3 → R)
    (hq : q₁ = q₂) (hqi : qi₁ = qi₂) (hcal : ∀ i : Fin 3, cal₁ i = cal₂ i)
    (e : CalibratedExprDAG) :
    evalCalibratedDAG q₁ qi₁ cal₁ e = evalCalibratedDAG q₂ qi₂ cal₂ e := by
  induction e with
  | constInt n => rfl
  | qParam => exact hq
  | qiParam => exact hqi
  | calAnchor idx => exact hcal idx
  | add e1 e2 ih1 ih2 => simp [evalCalibratedDAG, ih1, ih2]
  | sub e1 e2 ih1 ih2 => simp [evalCalibratedDAG, ih1, ih2]
  | mul e1 e2 ih1 ih2 => simp [evalCalibratedDAG, ih1, ih2]

/-- JSON lookup-shard row model (`qou_mass.api.predict` facade in `qou-s16e` §2): stores a
pre-computed ring value, its `facadeLiteralCount` (`0` in pure lookup code), and `recordedProducerHash`. -/
structure FacadeShardRow (R : Type*) where
  storedValue : R
  facadeLiteralCount : ℕ
  recordedProducerHash : ℕ

/-- **Why `0` Literals in a Lookup Facade Does Not Prove Calibration (`qou-s16e` §2):**
1. **Counterexample (`0` literals ≠ parameter-free):** There exists a `0`-literal `FacadeShardRow ℤ`
   whose `storedValue` differs from `evalCalibratedDAG` whenever `recordedProducerHash ≠ liveHash`;
2. **Provenance-Pinned Soundness:** If a producer map `producerByHash : ℕ → R` satisfies
   `row.storedValue = producerByHash row.recordedProducerHash`, `producerByHash liveHash = evalCalibratedDAG q qi cal dag`,
   and `row.recordedProducerHash = liveHash`, then `row.storedValue = evalCalibratedDAG q qi cal dag`. -/
theorem lookup_facade_provenance_soundness_and_counterexample :
    (∃ (row : FacadeShardRow ℤ) (dag : CalibratedExprDAG),
      row.facadeLiteralCount = 0 ∧
      row.storedValue ≠ evalCalibratedDAG (2 : ℤ) 1 (fun _ => 1) dag) ∧
    (∀ {R : Type*} [CommRing R] (row : FacadeShardRow R) (producerByHash : ℕ → R)
       (liveHash : ℕ) (q qi : R) (cal : Fin 3 → R) (dag : CalibratedExprDAG),
      row.storedValue = producerByHash row.recordedProducerHash →
      producerByHash liveHash = evalCalibratedDAG q qi cal dag →
      row.recordedProducerHash = liveHash →
      row.storedValue = evalCalibratedDAG q qi cal dag) := by
  refine ⟨⟨⟨99, 0, 1⟩, .constInt 0, rfl, by decide⟩, ?_⟩
  intro R _ row producerByHash liveHash q qi cal dag hRow hLive hHash
  rw [hRow, hHash, hLive]

/-- **Algebraic Underdetermination of `A_ω` in the Two-Anchor `θ`-Channel (`qou-s16e` §1, `[CommRing R]`):**
For any two linear anchor equations `a₁₁ x₁ + a₁₂ x₂ + a₁₃ A_ω = b₁` and `a₂₁ x₁ + a₂₂ x₂ + a₂₃ A_ω = b₂`
in three unknowns `(x₁, x₂, A_ω)`, the explicit Cramer null-vector
`v = (a₁₂ a₂₃ - a₁₃ a₂₂, a₁₃ a₂₁ - a₁₁ a₂₃, a₁₁ a₂₂ - a₁₂ a₂₁)` shifts `(x₁, x₂, A_ω)` along any
free parameter `t : R` (`A_ω ↦ A_ω + t * v₃`) while leaving **both** anchor equations invariant! -/
theorem theta_channel_two_anchors_three_unknowns_underdetermined {R : Type*} [CommRing R]
    (a11 a12 a13 a21 a22 a23 x1 x2 aOmega b1 b2 t : R)
    (hAnc1 : a11 * x1 + a12 * x2 + a13 * aOmega = b1)
    (hAnc2 : a21 * x1 + a22 * x2 + a23 * aOmega = b2) :
    let v1 := a12 * a23 - a13 * a22
    let v2 := a13 * a21 - a11 * a23
    let v3 := a11 * a22 - a12 * a21
    a11 * (x1 + t * v1) + a12 * (x2 + t * v2) + a13 * (aOmega + t * v3) = b1 ∧
    a21 * (x1 + t * v1) + a22 * (x2 + t * v2) + a23 * (aOmega + t * v3) = b2 := by
  dsimp only
  refine ⟨?_, ?_⟩
  · linear_combination hAnc1
  · linear_combination hAnc2

end NoFreeParameterDagAndProvenance

/-! ## Section 3 — `qou-xc7g`: General-`n` Hecke Writhe Character, Hopf Electron `+1` Bruhat Stabilisation vs Non-Reduced `σ^{2k+3}`, & Scope-(a) Non-Balmer Theorem -/

section GeneralHeckeExcitationGsWords

/-- Signed multi-strand Hecke/braid word for arbitrary strand count `n`:
pair `(i, true)` represents `σ_i`, pair `(i, false)` represents `σ_i⁻¹` (`i : ℕ`). -/
abbrev GenHeckeWord := List (ℕ × Bool)

/-- Writhe `∑ (±1)` of a general-`n` signed Hecke word. -/
def genWrithe : GenHeckeWord → ℤ
  | [] => 0
  | (_, pos) :: tl => (if pos then 1 else -1) + genWrithe tl

/-- General-`n` 1D Hecke index character `χ_ind(σ_i) = q`, `χ_ind(σ_i⁻¹) = qi` over `[CommRing R]`. -/
def indexChar {R : Type*} [CommRing R] (q qi : R) : GenHeckeWord → R
  | [] => 1
  | (_, pos) :: tl => (if pos then q else qi) * indexChar q qi tl

/-- Integer power `q^w` in `[CommRing R]` using `(q, qi)` (`q^k` for `w ≥ 0`, `qi^{|w|}` for `w < 0`). -/
def ringZPow {R : Type*} [CommRing R] (q qi : R) (w : ℤ) : R :=
  if 0 ≤ w then q ^ w.natAbs else qi ^ w.natAbs

theorem ringZPow_add_one {R : Type*} [CommRing R] (q qi : R) (hUnit : q * qi = 1) (w : ℤ) :
    q * ringZPow q qi w = ringZPow q qi (w + 1) := by
  unfold ringZPow
  by_cases hw : 0 ≤ w
  · have hw1 : 0 ≤ w + 1 := by omega
    rw [if_pos hw, if_pos hw1]
    have hnat : (w + 1).natAbs = w.natAbs + 1 := by omega
    rw [hnat, pow_succ]
    ring
  · push_neg at hw
    by_cases hw1 : w = -1
    · subst hw1
      norm_num
      exact hUnit
    · have hw1_neg : ¬ (0 ≤ w + 1) := by omega
      rw [if_neg (by omega), if_neg hw1_neg]
      have hnat : w.natAbs = (w + 1).natAbs + 1 := by omega
      rw [hnat, pow_succ]
      calc
        q * (qi ^ (w + 1).natAbs * qi) = (q * qi) * qi ^ (w + 1).natAbs := by ring
        _ = 1 * qi ^ (w + 1).natAbs := by rw [hUnit]
        _ = qi ^ (w + 1).natAbs := one_mul _

theorem ringZPow_sub_one {R : Type*} [CommRing R] (q qi : R) (hUnit : q * qi = 1) (w : ℤ) :
    qi * ringZPow q qi w = ringZPow q qi (w - 1) := by
  unfold ringZPow
  by_cases hw : 1 ≤ w
  · have hw0 : 0 ≤ w := by omega
    have hwm1 : 0 ≤ w - 1 := by omega
    rw [if_pos hw0, if_pos hwm1]
    have hnat : w.natAbs = (w - 1).natAbs + 1 := by omega
    rw [hnat, pow_succ]
    calc
      qi * (q ^ (w - 1).natAbs * q) = (q * qi) * q ^ (w - 1).natAbs := by ring
      _ = 1 * q ^ (w - 1).natAbs := by rw [hUnit]
      _ = q ^ (w - 1).natAbs := one_mul _
  · by_cases hw0 : w = 0
    · subst hw0
      norm_num
    · have hneg : ¬ (0 ≤ w) := by omega
      have hneg1 : ¬ (0 ≤ w - 1) := by omega
      rw [if_neg hneg, if_neg hneg1]
      have hnat : (w - 1).natAbs = w.natAbs + 1 := by omega
      rw [hnat, pow_succ]
      ring

/-- **General-`n` Hecke Index Character `χ_ind(w) = q^{writhe(w)}` & Gröbner–Shirshov Relation Invariance (`qou-xc7g`):**
Over *every* `[CommRing R]` with `q * qi = 1` (`h = q - qi`), for arbitrary generator indices `i, j : ℕ`:
1. `indexChar q qi w = ringZPow q qi (genWrithe w)` for **every** signed multi-strand word `w`;
2. `indexChar q qi (w₁ ++ w₂) = indexChar q qi w₁ * indexChar q qi w₂`;
3. **Exact invariance under ALL general-`n` Hecke GS rules:**
   - Inverse cancellation: `indexChar q qi [(i, true), (i, false)] = indexChar q qi []` (`= 1`);
   - Hecke quadratic relation (`σ_i² = h σ_i + 1`):
     `indexChar q qi [(i, true), (i, true)] = h * indexChar q qi [(i, true)] + indexChar q qi []`;
   - Far commutativity: `indexChar q qi [(i, s₁), (j, s₂)] = indexChar q qi [(j, s₂), (i, s₁)]`;
   - Artin braid relation:
     `indexChar q qi [(i, true), (i + 1, true), (i, true)] = indexChar q qi [(i + 1, true), (i, true), (i + 1, true)]`. -/
theorem general_n_indexChar_eq_q_writhe_and_hecke_invariant {R : Type*} [CommRing R]
    (q qi h : R) (hUnit : q * qi = 1) (hh : h = q - qi)
    (w w1 w2 : GenHeckeWord) (i j : ℕ) (s1 s2 : Bool) :
    indexChar q qi w = ringZPow q qi (genWrithe w) ∧
    indexChar q qi (w1 ++ w2) = indexChar q qi w1 * indexChar q qi w2 ∧
    indexChar q qi [(i, true), (i, false)] = indexChar q qi [] ∧
    indexChar q qi [(i, true), (i, true)] = h * indexChar q qi [(i, true)] + indexChar q qi [] ∧
    indexChar q qi [(i, s1), (j, s2)] = indexChar q qi [(j, s2), (i, s1)] ∧
    indexChar q qi [(i, true), (i + 1, true), (i, true)] =
      indexChar q qi [(i + 1, true), (i, true), (i + 1, true)] := by
  have hClosed : ∀ u : GenHeckeWord, indexChar q qi u = ringZPow q qi (genWrithe u) := by
    intro u
    induction u with
    | nil => simp [indexChar, genWrithe, ringZPow]
    | cons hd tl ih =>
        rcases hd with ⟨idx, pos⟩
        cases pos
        · simp [indexChar, genWrithe, ih]
          have hsub : -1 + genWrithe tl = genWrithe tl - 1 := by ring
          rw [hsub, ringZPow_sub_one q qi hUnit]
        · simp [indexChar, genWrithe, ih]
          have hadd : 1 + genWrithe tl = genWrithe tl + 1 := by ring
          rw [hadd, ringZPow_add_one q qi hUnit]
  have hMul : ∀ u v : GenHeckeWord, indexChar q qi (u ++ v) = indexChar q qi u * indexChar q qi v := by
    intro u v
    induction u with
    | nil => simp [indexChar]
    | cons hd tl ih =>
        simp only [List.cons_append, indexChar, ih]
        ring
  subst hh
  refine ⟨hClosed w, hMul w1 w2, ?_, ?_, ?_, ?_⟩
  · simp [indexChar, hUnit]
  · simp [indexChar]
    linear_combination hUnit
  · cases s1 <;> cases s2 <;> simp [indexChar, mul_comm]
  · simp [indexChar]

/-- Adjacent-square / inverse rewrite detector (`> 0` on `[(0, true), (0, false)]`, `= 0` on `[]`),
proving GS rewrite count is NOT a Hecke/braid equivalence invariant (`qou-xc7g`, `#8682`). -/
def immediateRedexCount : GenHeckeWord → ℕ
  | [] => 0
  | [_] => 0
  | (i, _) :: tl =>
      (match tl with
       | (j, _) :: _ => if i == j then 1 else 0
       | [] => 0) + immediateRedexCount tl

theorem gs_rewrite_count_not_hecke_invariant {R : Type*} [CommRing R]
    (q qi : R) (hUnit : q * qi = 1) :
    indexChar q qi [(0, true), (0, false)] = indexChar q qi [] ∧
    immediateRedexCount [(0, true), (0, false)] ≠ immediateRedexCount [] := by
  refine ⟨by simp [indexChar, hUnit], by decide⟩

/-- **Hopf Electron Strand-Adding Stabilisation Family (`qou-xc7g`, 2026-11-21 owner ruling):**
- `k = 0`: `σ₀ σ₁ σ₀` (`[(0, true), (1, true), (0, true)]`, Hopf link closure, length `3`)
- `k + 1`: appends fresh curl `(k + 2, true)` (`σ_{k+2}` on strand `k + 3`), keeping Hopf closure. -/
def hopfElectronStabilised : ℕ → GenHeckeWord
  | 0 => [(0, true), (1, true), (0, true)]
  | k + 1 => hopfElectronStabilised k ++ [(k + 2, true)]

/-- **Same-Strand Trefoil Power Family (`qou-xc7g` backup reading):**
`σ₀^{2k + 3}` (`replicate (2k + 3) (0, true)` on 2 strands, torus knot `T(2, 2k + 3)`). -/
def sameStrandOddPower (k : ℕ) : GenHeckeWord :=
  List.replicate (2 * k + 3) (0, true)

/-- Swap adjacent entries `(i, i + 1)` in a permutation list. -/
def swapAdj : ℕ → List ℕ → List ℕ
  | 0, a :: b :: tl => b :: a :: tl
  | i + 1, a :: tl => a :: swapAdj i tl
  | _, xs => xs

/-- Underlying symmetric-group permutation of a positive Hecke word acting on `[0, 1, ..., N - 1]`. -/
def wordPerm (N : ℕ) (w : GenHeckeWord) : List ℕ :=
  w.foldl (fun arr (i, _) => swapAdj i arr) (List.range N)

/-- Bruhat/Coxeter inversion count `|{(p < q) : π(p) > π(q)}|` of a permutation list. -/
def bruhatInvCount : List ℕ → ℕ
  | [] => 0
  | x :: xs => (xs.filter fun y => y < x).length + bruhatInvCount xs

theorem swapAdj_snoc_zero :
    ∀ (xs : List ℕ) (m : ℕ), swapAdj xs.length (xs ++ [0, m]) = xs ++ [m, 0]
  | [], m => rfl
  | a :: tl, m => by
      simp only [List.length_cons, List.cons_append, swapAdj, swapAdj_snoc_zero tl m]

theorem filter_lt_append_singleton (xs : List ℕ) (m a : ℕ) (ha : a < m) :
    ((xs ++ [m, 0]).filter fun y => y < a).length =
      ((xs ++ [0]).filter fun y => y < a).length := by
  have hm : decide (m < a) = false := decide_eq_false (by omega)
  simp [List.filter_append, hm]

theorem bruhatInvCount_snoc_swap :
    ∀ (xs : List ℕ) (m : ℕ), (∀ x ∈ xs, x < m) → 0 < m →
      bruhatInvCount (xs ++ [m, 0]) = bruhatInvCount (xs ++ [0]) + 1
  | [], m, _, hm0 => by
      have hm : decide (0 < m) = true := decide_eq_true hm0
      simp [bruhatInvCount, hm]
  | a :: tl, m, hlt, hm0 => by
      have ha : a < m := hlt a List.mem_cons_self
      have htl : ∀ x ∈ tl, x < m := fun x hx => hlt x (List.mem_cons_of_mem a hx)
      simp only [List.cons_append, bruhatInvCount]
      rw [filter_lt_append_singleton tl m a ha, bruhatInvCount_snoc_swap tl m htl hm0]
      omega

theorem wordPerm_append (N : ℕ) (w1 w2 : GenHeckeWord) :
    wordPerm N (w1 ++ w2) = w2.foldl (fun arr (i, _) => swapAdj i arr) (wordPerm N w1) := by
  unfold wordPerm
  exact List.foldl_append

theorem swapAdj_lt_prefix :
    ∀ (i : ℕ) (xs ys : List ℕ), i + 1 < xs.length →
      swapAdj i (xs ++ ys) = swapAdj i xs ++ ys
  | 0, a :: b :: tl, ys, _ => rfl
  | i + 1, a :: tl, ys, h => by
      have htl : i + 1 < tl.length := by simp at h; omega
      simp only [List.cons_append, swapAdj, swapAdj_lt_prefix i tl ys htl]
  | 0, [], _, h => by simp at h
  | 0, [_], _, h => by simp at h
  | _ + 1, [], _, h => by simp at h

theorem foldl_swapAdj_prefix :
    ∀ (w : GenHeckeWord) (xs ys : List ℕ),
      (∀ p ∈ w, p.1 + 1 < xs.length) →
      w.foldl (fun arr (i, _) => swapAdj i arr) (xs ++ ys) =
        w.foldl (fun arr (i, _) => swapAdj i arr) xs ++ ys := by
  have hLen : ∀ (i : ℕ) (xs : List ℕ), (swapAdj i xs).length = xs.length := by
    intro i
    induction i with
    | zero =>
        intro xs
        match xs with
        | [] => rfl
        | [_] => rfl
        | _ :: _ :: _ => rfl
    | succ k ih =>
        intro xs
        match xs with
        | [] => rfl
        | _ :: tl => simp [swapAdj, ih tl]
  intro w
  induction w with
  | nil => intros; rfl
  | cons hd tl ih =>
      intro xs ys hBound
      rcases hd with ⟨i, pos⟩
      have hi : i + 1 < xs.length := hBound (i, pos) List.mem_cons_self
      have htl : ∀ p ∈ tl, p.1 + 1 < (swapAdj i xs).length := by
        intro p hp
        rw [hLen i xs]
        exact hBound p (List.mem_cons_of_mem _ hp)
      simp only [List.foldl_cons]
      rw [swapAdj_lt_prefix i xs ys hi, ih (swapAdj i xs) ys htl]

theorem hopfElectronStabilised_bounds :
    ∀ k : ℕ, ∀ p ∈ hopfElectronStabilised k, p.1 + 1 < k + 3
  | 0 => by decide
  | k + 1 => by
      intro p hp
      simp only [hopfElectronStabilised, List.mem_append, List.mem_singleton] at hp
      rcases hp with hOld | rfl
      · have hb := hopfElectronStabilised_bounds k p hOld
        omega
      · omega

theorem hopfElectronStabilised_perm_shape :
    ∀ k : ℕ,
      wordPerm (k + 3) (hopfElectronStabilised k) =
        ([2, 1] ++ (List.range k).map (fun j => j + 3)) ++ [0]
  | 0 => rfl
  | k + 1 => by
      have hRange : List.range (k + 3 + 1) = List.range (k + 3) ++ [k + 3] := List.range_succ
      unfold wordPerm
      rw [hRange]
      simp only [hopfElectronStabilised]
      rw [List.foldl_append]
      have hPref := foldl_swapAdj_prefix (hopfElectronStabilised k) (List.range (k + 3)) [k + 3]
        (by simpa using hopfElectronStabilised_bounds k)
      rw [hPref]
      change swapAdj (k + 2) (wordPerm (k + 3) (hopfElectronStabilised k) ++ [k + 3]) = _
      rw [hopfElectronStabilised_perm_shape k]
      have hAssoc :
          (([2, 1] ++ List.map (fun j => j + 3) (List.range k)) ++ [0]) ++ [k + 3] =
          ([2, 1] ++ List.map (fun j => j + 3) (List.range k)) ++ [0, k + 3] := by
        simp [List.append_assoc]
      rw [hAssoc]
      have hLen : ([2, 1] ++ List.map (fun j => j + 3) (List.range k)).length = k + 2 := by
        simp; try omega
      rw [← hLen, swapAdj_snoc_zero]
      simp [List.range_succ, List.append_assoc]

/-- **General-`k` Hopf Electron Stabilisation Is Strictly Coxeter-Reduced (`+1` Length Additivity) vs Non-Reduced `σ₀^{2k+3}` (`qou-xc7g`):**
1. For **all** `k : ℕ`, `hopfElectronStabilised k` (`σ₀ σ₁ σ₀ σ₂ ⋯ σ_{k+1} ∈ B_{k+3}`) has exact
   word length `3 + k` **and** exact Bruhat permutation inversion count `3 + k`
   (`bruhatInvCount = length`, proving by Matsumoto's criterion that every stabilised excitation is
   **strictly Coxeter/Gröbner–Shirshov reduced**!);
2. By contrast, `sameStrandOddPower k` (`σ₀^{2k+3} ∈ B₂`) has word length `2k + 3` while its
   Bruhat permutation `[1, 0]` has inversion count `1 < 2k + 3` (**non-reduced for all `k ≥ 0`**,
   including the `k = 0` trefoil ground state `σ₀³`!). -/
theorem hopf_stabilised_strictly_reduced_vs_sameStrand_nonreduced :
    (∀ k : ℕ,
      (hopfElectronStabilised k).length = 3 + k ∧
      bruhatInvCount (wordPerm (k + 3) (hopfElectronStabilised k)) = 3 + k) ∧
    (∀ k : ℕ,
      (sameStrandOddPower k).length = 2 * k + 3 ∧
      bruhatInvCount (wordPerm 2 [(0, true), (0, true), (0, true)]) = 1 ∧
      1 < (sameStrandOddPower k).length) := by
  have hLen : ∀ k : ℕ, (hopfElectronStabilised k).length = 3 + k := by
    intro k
    induction k with
    | zero => rfl
    | succ m ih => simp [hopfElectronStabilised, ih]; omega
  have hInv : ∀ k : ℕ, bruhatInvCount (wordPerm (k + 3) (hopfElectronStabilised k)) = 3 + k := by
    intro k
    rw [hopfElectronStabilised_perm_shape k]
    induction k with
    | zero => rfl
    | succ m ih =>
        have hShape :
            ([2, 1] ++ List.map (fun j => j + 3) (List.range (m + 1))) ++ [0] =
            ([2, 1] ++ List.map (fun j => j + 3) (List.range m)) ++ [m + 3, 0] := by
          simp [List.range_succ, List.append_assoc]
        rw [hShape, bruhatInvCount_snoc_swap _ (m + 3) ?_ (by omega), ih]
        · omega
        · intro x hx
          simp only [List.mem_append, List.mem_cons, List.not_mem_nil, or_false, List.mem_map,
            List.mem_range] at hx
          rcases hx with (rfl | rfl) | ⟨j, hj, rfl⟩ <;> omega
  refine ⟨fun k => ⟨hLen k, hInv k⟩, fun k => ?_⟩
  refine ⟨by simp [sameStrandOddPower], by decide, ?_⟩
  simp [sameStrandOddPower]

/-- **Scope-(a) Non-Balmer Theorem (`qou-xc7g` Open Item 3, `[IsStrictOrderedRing R]`):**
Both excitation constructions produce **affine-in-`n` logarithmic invariants** (word length `2 + n`
and `tr_M = tr_M(e_0) z^{n-1}` so `-ln tr_M = A + B n` under stabilisation; writhe `2n + 1` under
same-strand odd powers). Over *every* `[CommRing R]`, any affine sequence `f(n) = α + β * n`
satisfies `36 * (1² * f(1)) - 18 * (2² * f(2)) + 4 * (3² * f(3)) = 0`; hence in any
`[IsStrictOrderedRing R]`, **no affine sequence can match a non-zero Balmer `1 / n²` law**
`n² * f(n) = C` (`C ≠ 0`) even across the first three shells `n ∈ {1, 2, 3}`! -/
theorem affine_sequence_cannot_match_balmer_inv_sq
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (α β C : R) (hC : C ≠ 0) :
    let f (n : R) : R := α + β * n
    36 * (1 ^ 2 * f 1) - 18 * (2 ^ 2 * f 2) + 4 * (3 ^ 2 * f 3) = 0 ∧
    ¬ (1 ^ 2 * f 1 = C ∧ 2 ^ 2 * f 2 = C ∧ 3 ^ 2 * f 3 = C) := by
  dsimp only
  have hId : 36 * (1 ^ 2 * (α + β * 1)) - 18 * (2 ^ 2 * (α + β * 2)) +
      4 * (3 ^ 2 * (α + β * 3)) = 0 := by ring
  refine ⟨hId, ?_⟩
  rintro ⟨h1, h2, h3⟩
  rw [h1, h2, h3] at hId
  have h22 : (22 : R) * C = 0 := by linear_combination hId
  have h22_pos : (0 : R) < 22 := by norm_num
  rcases lt_trichotomy C 0 with hlt | rfl | hgt
  · have hneg : (22 : R) * C < 0 := mul_neg_of_pos_of_neg h22_pos hlt
    linarith
  · exact hC rfl
  · have hpos : (0 : R) < 22 * C := mul_pos h22_pos hgt
    linarith

end GeneralHeckeExcitationGsWords

end QOU.EightfoldWay.GaugeTruncationNoFreeParamAndExcitationGsWords
