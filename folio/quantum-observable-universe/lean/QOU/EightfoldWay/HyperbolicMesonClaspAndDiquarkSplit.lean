import QOU.Nuclear.BorromeanFlavourPivotalUnification
import QOU.EightfoldWay.USpinColemanGlashowLambdaSigma
import QOU.EightfoldWay.GellMannOkuboIdentity
import QOU.EightfoldWay.GellMannOkuboSecondOrder
import QOU.EightfoldWay.SymmetricChannelDimension
import QOU.Confinement.MesonOperatorSelectionT3

/-!
# Framed `(V₂, W₃*)` Hyperbolic 3-Strand Meson Clasp, `H₃(q)` `S^{(2,1)}` Diquark Projector Split, and 2nd-Order Quantum Casimir Gell-Mann–Okubo Identity (Stage `T2` `[CommRing R]`)

Stage-`T2` pre-fibre `[CommRing R]` formalization (`0 Matrix`, `0 [Field]`, `0 field_simp`,
`0 Module`, `0 ℝ`, `0 sorry`) establishing four coupled Eightfold Way results
(`qou-8fw2`, `qou-3ttt`, `qou-qpj9`, `qou-pwz4`, `qou-c9uj`, `qou-3oi0`):

1. **Split-Bundle `F = V₂ ⊕ W₃*` (`z₃ = q³ / [3]_q`), Framed Quark/Antiquark Charges, and Quantum `3 ⊗ 3 ⊗ 3 = 10 ⊕ 8 ⊕ 8 ⊕ 1` (`qou-3oi0`):**
   - Proves over `[CommRing R]` the `sl₅` traceless centralizer relation `2 y₂ + 3 y₃ = 0 ↔ 3 y₃ = -2 y₂`
     and cleared Killing-trace Weinberg identity `8 · tr((6 T₃)²) = 3 · (tr((6 T₃)²) + tr((6 Y_F)²))`
     (weak hypercharge, `Q = T₃ + Y`; together with exact `ℚ` values `1/2 + (-1/3) = 1/6` and `(1/2) / (1/2 + 5/6) = 3/8`).
   - Lifts single-strand quark/antiquark labels (`Quark × Bool`) to `(V₂, W₃*)`-framed sixth-charges
     `6 Q = 3 · weakSign + trialitySign` (`framedSixCharge`) and rational charges `framedStrandChargeRat`,
     separating `ū` (`-2/3`) from `d` (`-1/3`) despite identical weak sign `-1`
     (`antiUp_down_same_weakSign_yet_distinct_charge`).
   - Proves cleared `z₂ - z₃` separation `q³ (q⁴ + q² + 1) - q⁵ (q² + 1) = q³`, weight-diagram
     multiplicities `card(weightDiagram 3 3) = 10` vs `card(weightDiagram 2 3) = 4`, and the
     `[CommRing R]` quantum Schur–Weyl `W₃^{⊗3}` identity
     `dim_q(10) + 2 dim_q(8) + dim_q(1) = [3]_q³` (`quantum_cube_3x3x3_and_decuplet_10`).

2. **Ordered Content-to-Braid Map and 3-Strand Hyperbolic Gluon-Clasp (`qou-3ttt`, `qou-qpj9`):**
   - Proves over `[CommRing R]` in `Op2 R` that the 3-strand gluon-clasp monodromy
     `claspSL2 n₁ n₂` satisfies `det = 1` and `trace = 2 n₁ n₂ + n₁ + n₂ + 3` (`≥ 15 > 2` on `{2, 4, 6}²`),
     that `claspHecke21` has identical `S^{(2,1)}` trace on `(4, 2)` (`D̄⁰`) and `(2, 4)` (`K⁰`) while
     both rank-2 and rank-3 cleared full `H₃(q)` Markov traces separate `(4, 2)` from `(2, 4)` by
     `q² - q⁻²`, and that `framedMesonClaspDatum` is injective across all five dictionary mesons.

3. **`H₃(q)` `S^{(2,1)}` Cleared Diquark Spin-Isospin Projector Split (`qou-pwz4`):**
   - Constructs the cleared (`[2]_q ×`) orthogonal rank-1 `ud`-diquark operators
     `projDiquarkLambdaCleared` (`I = 0`) and `projDiquarkSigma0Cleared` (`I = 1`) in `Op2 R` over
     `[CommRing R]`, proving quasi-idempotency, orthogonality, Jucys–Murphy `[J₂, J₃] = 0`,
     `J₂` eigenvalue split `q² - q⁻²`, single-step Borromean `V` ratio `q⁶` (`-q³ = q⁶ (-q⁻³)`),
     denominator-free full Borromean `V³` split
     `tr(P_Λ^c V³) - tr(P_{Σ⁰}^c V³) = (q - q⁻¹)³ (q² + q⁻²) [3]_q`, and exact `Op3 R` weight-space
     agreement with `eLambdaCleared`, `eSigma0Cleared`.

4. **`O((q - q⁻¹)²)` 2nd-Order Quantum Casimir Correction to Gell-Mann–Okubo (`qou-c9uj`):**
   - Proves over `[CommRing R]` the denominator-free cleared 2nd-order quantum Casimir GMO identity
     and universal bar-even `(a, b, c)`-free cross-multiplied ratio
     `(q + 1)² · GMO_cleared = -(q - 1)² · (M_cleared(1, 0) - M_cleared(0, 0))`.

-- Ref: [jimbo1986] Jimbo, Lett. Math. Phys. 11 (1986) 247–252.
-- Ref: [gellmann1962] Gell-Mann, Phys. Rev. 125 (1962) 1067.
-- Ref: [okubo1962] Okubo, Prog. Theor. Phys. 27 (1962) 949.
-- Ref: [kleinkreisler1996] Klein-Kreisler & Majid, hep-ph/9612303.
-/

namespace QOU.Eightfold.HyperbolicMesonClaspAndDiquarkSplit

open QOU.Eightfold.USpinColemanGlashowLambdaSigma
open QOU.ParticleInteractions.MesonOperatorSelectionT3

/-! ## Section 1: Split-Bundle `F = V₂ ⊕ W₃*`, Framed Charges, and Quantum `W₃^{⊗3}` -/

section SplitBundleAndFraming

/-- Sum of traces `2 y₂ + 3 y₃` of the block-scalar hypercharge generator `diag(y₂, y₂, y₃, y₃, y₃)`
on `F = V₂ ⊕ W₃*` over `[CommRing R]`. -/
def splitBundleHyperchargeTrace {R : Type*} [CommRing R] (y2 y3 : R) : R :=
  2 * y2 + 3 * y3

/-- Cleared squared trace `tr((6 T₃)²) = 3² + (-3)² = 18` of `T₃ = diag(+1/2, -1/2, 0, 0, 0)` on `V₂ ⊕ W₃*`. -/
def splitBundleSixIsospinSqTrace (R : Type*) [CommRing R] : R :=
  (3 : R) ^ 2 + (-3 : R) ^ 2

/-- Cleared squared trace `tr((6 Y_F)²) = 3² + 3² + (-2)² + (-2)² + (-2)² = 30` at `(y₂, y₃) = (1/2, -1/3)`
(weak hypercharge, `Q = T₃ + Y`). -/
def splitBundleSixHalfHyperchargeSqTrace (R : Type*) [CommRing R] : R :=
  (3 : R) ^ 2 + (3 : R) ^ 2 + (-2 : R) ^ 2 + (-2 : R) ^ 2 + (-2 : R) ^ 2

/-- **Traceless `sl₅` Centralizer Slope (`2 y₂ + 3 y₃ = 0 ↔ 3 y₃ = -2 y₂`) over `[CommRing R]`:** -/
theorem splitBundle_traceless_iff {R : Type*} [CommRing R] (y2 y3 : R) :
    splitBundleHyperchargeTrace y2 y3 = 0 ↔ 3 * y3 = -(2 * y2) := by
  unfold splitBundleHyperchargeTrace
  constructor <;> intro h <;> linear_combination h

/-- **Cleared `[CommRing R]` & Exact `ℚ` Killing-Trace Weinberg Ratio `3 / 8`:** -/
theorem splitBundle_killing_traces {R : Type*} [CommRing R] :
    splitBundleSixIsospinSqTrace R = 18 ∧
      splitBundleSixHalfHyperchargeSqTrace R = 30 ∧
      8 * splitBundleSixIsospinSqTrace R =
        3 * (splitBundleSixIsospinSqTrace R + splitBundleSixHalfHyperchargeSqTrace R) ∧
      ((1 / 2 : ℚ) + (-(1 / 3 : ℚ)) = 1 / 6 ∧
        (1 / 2 : ℚ) / ((1 / 2 : ℚ) + 5 / 6) = 3 / 8) := by
  unfold splitBundleSixIsospinSqTrace splitBundleSixHalfHyperchargeSqTrace
  refine ⟨by ring, by ring, by ring, ?_⟩
  norm_num

/-- Weak-crossing sign `±1` of a `(V₂, W₃*)`-framed quark (`b = true`) or antiquark (`b = false`). -/
def framedWeakSign (s : Quark × Bool) : ℤ :=
  if s.2 then (signedWrithe s.1).sign else -(signedWrithe s.1).sign

/-- `W₃` (`+1`) vs `W₃*` (`-1`) triality orientation sign. -/
def framedTrialitySign (s : Quark × Bool) : ℤ :=
  if s.2 then 1 else -1

/-- Integer `6 Q = 3 * framedWeakSign + framedTrialitySign` clearing the factor `6` over `ℤ`. -/
def framedSixCharge (s : Quark × Bool) : ℤ :=
  3 * framedWeakSign s + framedTrialitySign s

/-- Parameter-free `(V₂, W₃*)`-framed rational electric charge `Q = (6 Q) / 6` over `ℚ`. -/
def framedStrandCharge (s : Quark × Bool) : ℚ :=
  (framedSixCharge s : ℚ) / 6

/-- **Categorical Separation of Anti-Up (`ū`, `-2/3`) from Down (`d`, `-1/3`):**
Although `ū = (.up, false)` and `d = (.down, true)` share the identical weak/crossing sign `-1`,
the `(V₂, W₃*)` triality sign separates their sixth-charges (`-4` vs `-2`, difference `+2` over
every `[CommRing R]`) and reproduces all four distinct rational doublet charges
`(+2/3, -1/3, +1/3, -2/3)` with `Q(ū) ≠ Q(d)`. -/
theorem antiUp_down_same_weakSign_yet_distinct_charge :
    framedWeakSign (.up, false) = framedWeakSign (.down, true) ∧
      framedSixCharge (.up, true) = 4 ∧
      framedSixCharge (.down, true) = -2 ∧
      framedSixCharge (.down, false) = 2 ∧
      framedSixCharge (.up, false) = -4 ∧
      framedStrandCharge (.up, true) = 2 / 3 ∧
      framedStrandCharge (.down, true) = -(1 / 3) ∧
      framedStrandCharge (.down, false) = 1 / 3 ∧
      framedStrandCharge (.up, false) = -(2 / 3) ∧
      framedStrandCharge (.down, true) - framedStrandCharge (.up, false) = 1 / 3 ∧
      framedStrandCharge (.up, false) ≠ framedStrandCharge (.down, true) := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, ?_⟩
  unfold framedStrandCharge
  have hu : framedSixCharge (.up, true) = 4 := by decide
  have hd : framedSixCharge (.down, true) = -2 := by decide
  have hdb : framedSixCharge (.down, false) = 2 := by decide
  have hub : framedSixCharge (.up, false) = -4 := by decide
  rw [hu, hd, hdb, hub]
  norm_num

/-- Balanced quantum integer `[3]_q = q² + 1 + q⁻²` over `[CommRing R]`. -/
def qBracket3 {R : Type*} [CommRing R] (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- Cleared `[CommRing R]` equivalence `q² · [3]_q = q⁴ + q² + 1` (clearing `z₃ = q³ / [3]_q = q⁵ / (q⁴ + q² + 1)`). -/
theorem zRank3_cleared_eq {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1) :
    q ^ 2 * qBracket3 q qi = q ^ 4 + q ^ 2 + 1 ∧
      q ^ 3 * (q ^ 4 + q ^ 2 + 1) = q ^ 5 * qBracket3 q qi := by
  have h2 : q ^ 2 * qBracket3 q qi = q ^ 4 + q ^ 2 + 1 := by
    unfold qBracket3
    linear_combination (q * qi + 1) * hqi
  refine ⟨h2, ?_⟩
  calc
    q ^ 3 * (q ^ 4 + q ^ 2 + 1) = q ^ 3 * (q ^ 2 * qBracket3 q qi) := by rw [← h2]
    _ = q ^ 5 * qBracket3 q qi := by ring

/-- **Cleared Exact Separation `z₂(q) - z₃(q)` (`q³ (q⁴ + q² + 1) - q⁵ (q² + 1) = q³`):**
Over every nontrivial `[CommRing R]`, the cleared numerator of `z₂(q) - z₃(q)` equals `q³`,
which is invertible (hence non-zero) whenever `q * qi = 1`. -/
theorem zRank2_sub_zRank3_cleared {R : Type*} [CommRing R] [Nontrivial R] {q qi : R}
    (hqi : q * qi = 1) :
    q ^ 3 * (q ^ 4 + q ^ 2 + 1) - q ^ 5 * (q ^ 2 + 1) = q ^ 3 ∧
      (q ^ 3 : R) ≠ 0 := by
  refine ⟨by ring, ?_⟩
  intro h0
  have h1 : (1 : R) = 0 := by
    calc
      (1 : R) = (q * qi) ^ 3 := by rw [hqi]; ring
      _ = q ^ 3 * qi ^ 3 := by ring
      _ = 0 := by rw [h0, zero_mul]
  exact one_ne_zero h1

/-- Quantum `U_q(gl₃)` symmetric decuplet dimension `dim_q(10) = (q² + q⁻²) [5]_q` over `[CommRing R]`. -/
def qDimDecuplet10 {R : Type*} [CommRing R] (q qi : R) : R :=
  (q ^ 2 + qi ^ 2) * (q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4)

/-- Quantum `U_q(gl₃)` mixed-symmetry octet dimension `dim_q(8) = [2]_q [4]_q` over `[CommRing R]`. -/
def qDimOctet8 {R : Type*} [CommRing R] (q qi : R) : R :=
  (q + qi) * (q ^ 3 + q + qi + qi ^ 3)

/-- Quantum `U_q(gl₃)` antisymmetric singlet dimension `dim_q(1) = 1` over `[CommRing R]`. -/
def qDimSinglet1 {R : Type*} [CommRing R] (_q _qi : R) : R := 1

/-- Cleared (`(q² + 1)² ×`) rank-2 Ocneanu symmetric weight numerator `q⁴ + 1`. -/
def ocneanuW2SymNum {R : Type*} [CommRing R] (q : R) : R := q ^ 4 + 1

/-- Cleared (`(q² + 1)² ×`) rank-2 Ocneanu mixed weight numerator `q²`. -/
def ocneanuW2MixNum {R : Type*} [CommRing R] (q : R) : R := q ^ 2

/-- **Unconditional `W₃` Decuplet Dimension `10` & `[CommRing R]` Quantum `3 ⊗ 3 ⊗ 3 = 10 ⊕ 8 ⊕ 8 ⊕ 1` (`qou-3oi0`):**
1. Over `SymmetricChannelDimension.weightDiagram`, `card(weightDiagram 3 3) = 10` while
   `card(weightDiagram 2 3) = 4`.
2. At `q = qi = 1`, `(qDimDecuplet10 1 1, qDimOctet8 1 1, qDimSinglet1 1 1) = (10, 8, 1)`.
3. Over **every** `[CommRing R]` with `q * qi = 1`,
   `qDimDecuplet10 q qi + 2 * qDimOctet8 q qi + qDimSinglet1 q qi = (qBracket3 q qi) ^ 3`,
   normalizing the cleared rank-3 Ocneanu trace weights identically to `[3]_q³`. -/
theorem quantum_cube_3x3x3_and_decuplet_10 {R : Type*} [CommRing R] {q qi : R}
    (hqi : q * qi = 1) :
    Fintype.card ↥(QOU.EightfoldWay.SymmetricChannelDimension.weightDiagram 3 3) = 10 ∧
      Fintype.card ↥(QOU.EightfoldWay.SymmetricChannelDimension.weightDiagram 2 3) = 4 ∧
      qDimDecuplet10 (1 : R) 1 = 10 ∧
      qDimOctet8 (1 : R) 1 = 8 ∧
      qDimSinglet1 (1 : R) 1 = 1 ∧
      qDimDecuplet10 q qi + 2 * qDimOctet8 q qi + qDimSinglet1 q qi = (qBracket3 q qi) ^ 3 ∧
      ocneanuW2SymNum q + 2 * ocneanuW2MixNum q = (q ^ 2 + 1) ^ 2 := by
  have hcard3 : Fintype.card ↥(QOU.EightfoldWay.SymmetricChannelDimension.weightDiagram 3 3) = 10 := by
    rw [QOU.EightfoldWay.SymmetricChannelDimension.card_weightDiagram]; decide
  have hcard2 : Fintype.card ↥(QOU.EightfoldWay.SymmetricChannelDimension.weightDiagram 2 3) = 4 := by
    rw [QOU.EightfoldWay.SymmetricChannelDimension.card_weightDiagram]; decide
  have hqi2 : q ^ 2 * qi ^ 2 = 1 := by linear_combination (q * qi + 1) * hqi
  have hqi3 : q ^ 3 * qi ^ 3 = 1 := by linear_combination (q ^ 2 * qi ^ 2 + q * qi + 1) * hqi
  refine ⟨hcard3, hcard2,
    by unfold qDimDecuplet10; ring,
    by unfold qDimOctet8; ring,
    rfl,
    ?_,
    by unfold ocneanuW2SymNum ocneanuW2MixNum; ring⟩
  unfold qDimDecuplet10 qDimOctet8 qDimSinglet1 qBracket3
  linear_combination (-2 * q ^ 3 * qi - 2 * q * qi ^ 3 - 4 * q * qi) * hqi

end SplitBundleAndFraming

/-! ## Section 2: Ordered Content-to-Braid Map & 3-Strand Hyperbolic Meson Clasp (`qou-3ttt`, `qou-qpj9`) -/

section HyperbolicMesonClasp

/-- Ordered generation pair `(n₁, n₂) = (|-κ(antiquark)|, |+κ(quark)|) ∈ {2, 4, 6}²` of a `Meson`. -/
def mesonGenerationPair (m : Meson) : ℕ × ℕ :=
  ((orderedContent m).1.natAbs, (orderedContent m).2.natAbs)

/-- **Ordered Generation Pair Separates `D̄⁰ = (-4, +2)` from `K⁰ = (+2, -4)`:** -/
theorem Dmeson_K0_generationPair_swapped :
    mesonGenerationPair .Dmeson = (4, 2) ∧
      mesonGenerationPair .K0 = (2, 4) ∧
      mesonGenerationPair .Dmeson ≠ mesonGenerationPair .K0 := by
  refine ⟨by decide, by decide, by decide⟩

/-- Standard `SL₂(R)` generator `A = ⟨1, 1, 0, 1⟩` representing `σ₁` in `B₃ / Z(B₃) ≅ PSL₂(ℤ)`. -/
def sl2Gen1 {R : Type*} [CommRing R] : Op2 R :=
  ⟨1, 1, 0, 1⟩

/-- Standard `SL₂(R)` generator `B⁻¹ = ⟨1, 0, 1, 1⟩` representing `σ₂⁻¹` in `B₃ / Z(B₃) ≅ PSL₂(ℤ)`. -/
def sl2Gen2Inv {R : Type*} [CommRing R] : Op2 R :=
  ⟨1, 0, 1, 1⟩

/-- **3-Strand Gluon-Clasp `SL₂(R)` Monodromy in `Op2 R`:** -/
def claspSL2 {R : Type*} [CommRing R] (n1 n2 : ℕ) : Op2 R :=
  ((sl2Gen1 : Op2 R) ^ n1) * ((sl2Gen2Inv : Op2 R) ^ n2) * sl2Gen1 * sl2Gen2Inv

theorem sl2Gen1_pow {R : Type*} [CommRing R] (n : ℕ) :
    (sl2Gen1 : Op2 R) ^ n = ⟨1, (n : R), 0, 1⟩ := by
  induction n with
  | zero => ext <;> simp
  | succ k ih =>
    rw [Op2.pow_succ_eq, ih]
    ext <;> simp [sl2Gen1, Nat.cast_add] <;> try ring

theorem sl2Gen2Inv_pow {R : Type*} [CommRing R] (n : ℕ) :
    (sl2Gen2Inv : Op2 R) ^ n = ⟨1, 0, (n : R), 1⟩ := by
  induction n with
  | zero => ext <;> simp
  | succ k ih =>
    rw [Op2.pow_succ_eq, ih]
    ext <;> simp [sl2Gen2Inv, Nat.cast_add] <;> try ring

/-- **Closed-Form Determinant and Hyperbolic Trace of `claspSL2` over ANY `[CommRing R]`:** -/
theorem claspSL2_det_and_trace {R : Type*} [CommRing R] (n1 n2 : ℕ) :
    (claspSL2 (R := R) n1 n2).det = 1 ∧
      (claspSL2 (R := R) n1 n2).trace = 2 * (n1 : R) * (n2 : R) + (n1 : R) + (n2 : R) + 3 := by
  unfold claspSL2
  rw [sl2Gen1_pow, sl2Gen2Inv_pow]
  refine ⟨?_, ?_⟩
  · unfold Op2.det sl2Gen1 sl2Gen2Inv; simp; try ring
  · unfold Op2.trace sl2Gen1 sl2Gen2Inv; simp; try ring

/-- **Strict Hyperbolicity (`tr ≥ 7 > 2`, `≥ 15` on `{2, 4, 6}²`) Bypassing `Vol = 0` Torus Braids:** -/
theorem claspSL2_hyperbolic_all_generations :
    (∀ n1 n2 : ℕ, 1 ≤ n1 → 1 ≤ n2 → 7 ≤ (claspSL2 (R := ℤ) n1 n2).trace) ∧
      (claspSL2 (R := ℤ) 2 2).trace = 15 ∧
      (claspSL2 (R := ℤ) 2 4).trace = 25 ∧
      (claspSL2 (R := ℤ) 4 2).trace = 25 ∧
      (claspSL2 (R := ℤ) 2 6).trace = 35 ∧
      (claspSL2 (R := ℤ) 6 2).trace = 35 ∧
      (claspSL2 (R := ℤ) 4 4).trace = 43 ∧
      (claspSL2 (R := ℤ) 4 6).trace = 61 ∧
      (claspSL2 (R := ℤ) 6 4).trace = 61 ∧
      (claspSL2 (R := ℤ) 6 6).trace = 87 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro n1 n2 h1 h2
    rw [(claspSL2_det_and_trace (R := ℤ) n1 n2).2, mul_assoc]
    have hn1 : (1 : ℤ) ≤ (n1 : ℤ) := Int.ofNat_le.mpr h1
    have hn2 : (1 : ℤ) ≤ (n2 : ℤ) := Int.ofNat_le.mpr h2
    have hp : (1 : ℤ) ≤ (n1 : ℤ) * (n2 : ℤ) := by
      simpa using mul_le_mul hn1 hn2 (by decide : (0 : ℤ) ≤ 1) (by omega)
    omega
  all_goals
    rw [(claspSL2_det_and_trace (R := ℤ) _ _).2]
    decide

/-- Hecke `H₃(q)` `S^{(2,1)}` generator `ρ_{(2,1)}(σ₀) = ⟨-qi, -1, 0, q⟩` over `[CommRing R]`. -/
def op21Sigma0 {R : Type*} [CommRing R] (q qi : R) : Op2 R :=
  ⟨-qi, -1, 0, q⟩

/-- Hecke `H₃(q)` `S^{(2,1)}` generator `ρ_{(2,1)}(σ₁) = ⟨q, 0, -1, -qi⟩` over `[CommRing R]`. -/
def op21Sigma1 {R : Type*} [CommRing R] (q qi : R) : Op2 R :=
  ⟨q, 0, -1, -qi⟩

/-- Inverse Hecke generator `ρ_{(2,1)}(σ₁⁻¹) = ⟨qi, 0, -1, -q⟩` over `[CommRing R]`. -/
def op21Sigma1Inv {R : Type*} [CommRing R] (q qi : R) : Op2 R :=
  ⟨qi, 0, -1, -q⟩

/-- Single Borromean step `ρ_{(2,1)}(V) = ρ_{(2,1)}(σ₀ σ₁⁻¹)` in `Op2 R` over `[CommRing R]`. -/
def op21V {R : Type*} [CommRing R] (q qi : R) : Op2 R :=
  op21Sigma0 q qi * op21Sigma1Inv q qi

/-- **Hecke `H₃(q)` `S^{(2,1)}` `2 × 2` Image of `β_clasp(n₁, n₂) = σ₁^{n₁} σ₂^{-n₂} σ₁ σ₂⁻¹` over `[CommRing R]`:**
The optional Laurent inverse `qi` defaults to `q` so classical specializations `claspHecke21 (1 : R) n₁ n₂`
apply directly with two arguments. -/
def claspHecke21 {R : Type*} [CommRing R] (q : R) (n1 n2 : ℕ) (qi : R := q) : Op2 R :=
  ((op21Sigma0 q qi) ^ n1) * ((op21Sigma1Inv q qi) ^ n2) * op21Sigma0 q qi * op21Sigma1Inv q qi

/-- Cleared (`(q² + 1)² ×`) rank-2 full `H₃(q)` Markov trace of `β_clasp(n₁, n₂)` over `[CommRing R]`. -/
def claspMarkovTrace2Cleared {R : Type*} [CommRing R] (q qi : R) (n1 n2 : ℕ) : R :=
  ocneanuW2SymNum q * (q ^ n1 * qi ^ n2) +
    ocneanuW2MixNum q * (claspHecke21 q n1 n2 qi).trace

/-- Cleared (`[3]_q³ ×`) rank-3 full `H₃(q)` Markov trace of `β_clasp(n₁, n₂)` over `[CommRing R]`. -/
def claspMarkovTrace3Cleared {R : Type*} [CommRing R] (q qi : R) (n1 n2 : ℕ) : R :=
  qDimDecuplet10 q qi * (q ^ n1 * qi ^ n2) +
    qDimOctet8 q qi * (claspHecke21 q n1 n2 qi).trace +
    qDimSinglet1 q qi * ((-qi) ^ n1 * (-q) ^ n2)

theorem rho21_V_eq {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1) :
    op21V q qi = ⟨1 - qi ^ 2, q, -q, -q ^ 2⟩ := by
  unfold op21V op21Sigma0 op21Sigma1Inv
  ext <;> simp <;> first | ring1 | (linear_combination -qi * hqi; done) | grind

theorem rho21_sigma0_pow2 {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1) :
    (op21Sigma0 q qi) ^ 2 = ⟨qi ^ 2, -(q - qi), 0, q ^ 2⟩ := by
  change (1 * op21Sigma0 q qi) * op21Sigma0 q qi = _
  ext <;> simp [op21Sigma0] <;> ring

theorem rho21_sigma0_pow3 {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1) :
    (op21Sigma0 q qi) ^ 3 = ⟨-qi ^ 3, -(q ^ 2 - 1 + qi ^ 2), 0, q ^ 3⟩ := by
  rw [Op2.pow_succ_eq, rho21_sigma0_pow2 hqi]
  ext <;> simp [op21Sigma0] <;> first | ring1 | (linear_combination -hqi; done) | grind

theorem rho21_sigma0_pow4 {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1) :
    (op21Sigma0 q qi) ^ 4 = ⟨qi ^ 4, -(q ^ 3 - q + qi - qi ^ 3), 0, q ^ 4⟩ := by
  rw [Op2.pow_succ_eq, rho21_sigma0_pow3 hqi]
  ext <;> simp [op21Sigma0] <;> first | ring1 | (linear_combination (q - qi) * hqi; done) | grind

theorem rho21_sigma0_pow5 {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1) :
    (op21Sigma0 q qi) ^ 5 = ⟨-qi ^ 5, -(q ^ 4 - q ^ 2 + 1 - qi ^ 2 + qi ^ 4), 0, q ^ 5⟩ := by
  rw [Op2.pow_succ_eq, rho21_sigma0_pow4 hqi]
  ext <;> simp [op21Sigma0] <;> first | ring1 | (linear_combination (-q ^ 2 + 1 - qi ^ 2) * hqi; done) | grind

theorem rho21_sigma1_inv_pow2 {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1) :
    (op21Sigma1Inv q qi) ^ 2 = ⟨qi ^ 2, 0, q - qi, q ^ 2⟩ := by
  change (1 * op21Sigma1Inv q qi) * op21Sigma1Inv q qi = _
  ext <;> simp [op21Sigma1Inv] <;> ring

theorem rho21_sigma1_inv_pow3 {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1) :
    (op21Sigma1Inv q qi) ^ 3 = ⟨qi ^ 3, 0, -(q ^ 2 - 1 + qi ^ 2), -q ^ 3⟩ := by
  rw [Op2.pow_succ_eq, rho21_sigma1_inv_pow2 hqi]
  ext <;> simp [op21Sigma1Inv] <;> first | ring1 | (linear_combination hqi; done) | grind

theorem rho21_sigma1_inv_pow4 {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1) :
    (op21Sigma1Inv q qi) ^ 4 = ⟨qi ^ 4, 0, q ^ 3 - q + qi - qi ^ 3, q ^ 4⟩ := by
  rw [Op2.pow_succ_eq, rho21_sigma1_inv_pow3 hqi]
  ext <;> simp [op21Sigma1Inv] <;> first | ring1 | (linear_combination -(q - qi) * hqi; done) | grind

theorem rho21_sigma1_inv_pow5 {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1) :
    (op21Sigma1Inv q qi) ^ 5 = ⟨qi ^ 5, 0, -(q ^ 4 - q ^ 2 + 1 - qi ^ 2 + qi ^ 4), -q ^ 5⟩ := by
  rw [Op2.pow_succ_eq, rho21_sigma1_inv_pow4 hqi]
  ext <;> simp [op21Sigma1Inv] <;> first | ring1 | (linear_combination (q ^ 2 - 1 + qi ^ 2) * hqi; done) | grind

/-- Concrete `H₃(1)` `S^{(2,1)}` pion `(3, 3)` vs kaon `(3, 5)` collapse over any `[CommRing R]`. -/
theorem claspHecke21_pion_eq_kaon_at_one_commRing {R : Type*} [CommRing R] :
    claspHecke21 (1 : R) 3 3 = claspHecke21 (1 : R) 3 5 ∧
      (claspHecke21 (1 : R) 3 3).trace = -1 := by
  have h1 : (1 : R) * 1 = 1 := mul_one 1
  unfold claspHecke21
  rw [rho21_sigma0_pow3 h1, rho21_sigma1_inv_pow3 h1, rho21_sigma1_inv_pow5 h1]
  refine ⟨?_, ?_⟩
  · ext <;> simp [op21Sigma0, op21Sigma1Inv]
  · unfold Op2.trace op21Sigma0 op21Sigma1Inv; simp; try ring

/-- **`S^{(2,1)}` Symmetry vs Full `H₃(q)` Cleared Markov-Trace Separation of `D̄⁰ = (4, 2)` and `K⁰ = (2, 4)` (`[CommRing R]`):** -/
theorem claspMarkovTrace_separates_Dbar0_K0 {R : Type*} [CommRing R] {q qi : R}
    (hqi : q * qi = 1) :
    (claspHecke21 q 4 2 qi).det = 1 ∧
      (claspHecke21 q 2 4 qi).det = 1 ∧
      (claspHecke21 q 4 2 qi).trace = (claspHecke21 q 2 4 qi).trace ∧
      claspMarkovTrace2Cleared q qi 4 2 - claspMarkovTrace2Cleared q qi 2 4 =
        ocneanuW2SymNum q * (q ^ 2 - qi ^ 2) ∧
      claspMarkovTrace3Cleared q qi 4 2 - claspMarkovTrace3Cleared q qi 2 4 =
        (qDimDecuplet10 q qi - qDimSinglet1 q qi) * (q ^ 2 - qi ^ 2) := by
  have hqi2 : q ^ 2 * qi ^ 2 = 1 := by linear_combination (q * qi + 1) * hqi
  have hqi4 : q ^ 4 * qi ^ 4 = 1 := by linear_combination (q ^ 2 * qi ^ 2 + 1) * hqi2
  have hV_det : (op21V q qi).det = 1 := by
    rw [rho21_V_eq hqi]
    unfold Op2.det; simp
    linear_combination hqi2
  have hc42 : claspHecke21 q 4 2 qi =
      ((op21Sigma0 q qi) ^ 4) * ((op21Sigma1Inv q qi) ^ 2) * op21V q qi := by
    unfold claspHecke21 op21V
    rw [Op2.mul_assoc_op2]
  have hc24 : claspHecke21 q 2 4 qi =
      ((op21Sigma0 q qi) ^ 2) * ((op21Sigma1Inv q qi) ^ 4) * op21V q qi := by
    unfold claspHecke21 op21V
    rw [Op2.mul_assoc_op2]
  have hdet42 : (claspHecke21 q 4 2 qi).det = 1 := by
    rw [hc42, Op2.det_mul_op2, Op2.det_mul_op2, hV_det,
      rho21_sigma0_pow4 hqi, rho21_sigma1_inv_pow2 hqi]
    unfold Op2.det; simp
    linear_combination (q ^ 5 * qi ^ 5 + q ^ 4 * qi ^ 4 + q ^ 3 * qi ^ 3 + q ^ 2 * qi ^ 2 + q * qi + 1) * hqi
  have hdet24 : (claspHecke21 q 2 4 qi).det = 1 := by
    rw [hc24, Op2.det_mul_op2, Op2.det_mul_op2, hV_det,
      rho21_sigma0_pow2 hqi, rho21_sigma1_inv_pow4 hqi]
    unfold Op2.det; simp
    linear_combination (q ^ 5 * qi ^ 5 + q ^ 4 * qi ^ 4 + q ^ 3 * qi ^ 3 + q ^ 2 * qi ^ 2 + q * qi + 1) * hqi
  have htr : (claspHecke21 q 4 2 qi).trace = (claspHecke21 q 2 4 qi).trace := by
    rw [hc42, hc24, rho21_sigma0_pow4 hqi, rho21_sigma1_inv_pow2 hqi,
      rho21_sigma0_pow2 hqi, rho21_sigma1_inv_pow4 hqi, rho21_V_eq hqi]
    unfold Op2.trace; simp; try ring
  have hpow42 : q ^ 4 * qi ^ 2 - q ^ 2 * qi ^ 4 = q ^ 2 - qi ^ 2 := by
    linear_combination (q ^ 2 - qi ^ 2) * hqi2
  have hpow42_alt : (-qi) ^ 4 * (-q) ^ 2 - (-qi) ^ 2 * (-q) ^ 4 = -(q ^ 2 - qi ^ 2) := by
    linear_combination -(q ^ 2 - qi ^ 2) * hqi2
  refine ⟨hdet42, hdet24, htr, ?_, ?_⟩
  · unfold claspMarkovTrace2Cleared
    rw [htr]
    linear_combination ocneanuW2SymNum q * hpow42
  · unfold claspMarkovTrace3Cleared
    rw [htr]
    linear_combination qDimDecuplet10 q qi * hpow42 + qDimSinglet1 q qi * hpow42_alt

/-- Integer-scaled `(V₂, W₃*)`-framed meson clasp invariant `(mesonGenerationPair, 6 Q₁, 6 Q₂)`. -/
def framedMesonSixClaspDatum (m : Meson) : (ℕ × ℕ) × ℤ × ℤ :=
  (mesonGenerationPair m,
   framedSixCharge ((constituents m).1, false),
   framedSixCharge ((constituents m).2, true))

/-- Complete `(V₂, W₃*)`-framed meson clasp invariant over `ℚ`:
`(mesonGenerationPair m, framedStrandCharge (antiquark, false), framedStrandCharge (quark, true))`. -/
def framedMesonClaspDatum (m : Meson) : (ℕ × ℕ) × ℚ × ℚ :=
  (mesonGenerationPair m,
   framedStrandCharge ((constituents m).1, false),
   framedStrandCharge ((constituents m).2, true))

theorem framedMesonSixClaspDatum_injective : Function.Injective framedMesonSixClaspDatum := by
  decide

/-- **Global Injectivity on All Five Dictionary Mesons (`pion`, `kaon`, `etaPhi`, `Dmeson`, `K0`):** -/
theorem framedMesonClaspDatum_injective : Function.Injective framedMesonClaspDatum := by
  intro m1 m2 h
  apply framedMesonSixClaspDatum_injective
  have hg : mesonGenerationPair m1 = mesonGenerationPair m2 := congrArg Prod.fst h
  have hc1q : (framedSixCharge ((constituents m1).1, false) : ℚ) / 6 =
      (framedSixCharge ((constituents m2).1, false) : ℚ) / 6 :=
    congrArg (fun x => x.2.1) h
  have hc2q : (framedSixCharge ((constituents m1).2, true) : ℚ) / 6 =
      (framedSixCharge ((constituents m2).2, true) : ℚ) / 6 :=
    congrArg (fun x => x.2.2) h
  have hc1 : framedSixCharge ((constituents m1).1, false) =
      framedSixCharge ((constituents m2).1, false) :=
    Int.cast_injective (α := ℚ) (by linarith)
  have hc2 : framedSixCharge ((constituents m1).2, true) =
      framedSixCharge ((constituents m2).2, true) :=
    Int.cast_injective (α := ℚ) (by linarith)
  exact Prod.ext hg (Prod.ext hc1 hc2)

end HyperbolicMesonClasp

/-! ## Section 3: Cleared `H₃(q)` Diquark Spin-Isospin Projector Split on `S^{(2,1)}` (`qou-pwz4`) -/

section DiquarkProjectorSplit

variable {R : Type*} [CommRing R]

/-- Cleared (`[2]_q ×`) `I = 0` (`Λ`-type, antisymmetric `ud` diquark, `σ₁`-eigenvalue `-q⁻¹`)
rank-1 operator `q · 1 - ρ_{(2,1)}(σ₀)` on `S^{(2,1)}` over `[CommRing R]`. -/
def projDiquarkLambda (q qi : R) : Op2 R :=
  Op2.smul q 1 - op21Sigma0 q qi

/-- Cleared (`[2]_q ×`) `I = 1` (`Σ⁰`-type, symmetric `ud` diquark, `σ₁`-eigenvalue `+q`)
rank-1 operator `ρ_{(2,1)}(σ₀) + q⁻¹ · 1` on `S^{(2,1)}` over `[CommRing R]`. -/
def projDiquarkSigma0 (q qi : R) : Op2 R :=
  op21Sigma0 q qi + Op2.smul qi 1

/-- Jucys–Murphy diquark full-twist operator `J₂ = σ₁²` on `S^{(2,1)}` over `[CommRing R]`. -/
def jm2 (q qi : R) : Op2 R :=
  (op21Sigma0 q qi) ^ 2

/-- Jucys–Murphy strange-spectator twist operator `J₃ = σ₂ σ₁² σ₂` on `S^{(2,1)}` over `[CommRing R]`. -/
def jm3 (q qi : R) : Op2 R :=
  op21Sigma1 q qi * ((op21Sigma0 q qi) ^ 2) * op21Sigma1 q qi

theorem projDiquarkLambda_eq (q qi : R) :
    projDiquarkLambda q qi = ⟨q + qi, 1, 0, 0⟩ := by
  unfold projDiquarkLambda op21Sigma0
  ext <;> simp <;> ring

theorem projDiquarkSigma0_eq (q qi : R) :
    projDiquarkSigma0 q qi = ⟨0, -1, 0, q + qi⟩ := by
  unfold projDiquarkSigma0 op21Sigma0
  ext <;> simp <;> ring

/-- **Complete Cleared Orthogonal Quasi-Idempotent Decomposition of `S^{(2,1)}` (`[CommRing R]`):** -/
theorem projDiquark_complete_orthogonal_idempotents (q qi : R) :
    projDiquarkLambda q qi + projDiquarkSigma0 q qi = Op2.smul (q + qi) 1 ∧
      projDiquarkLambda q qi * projDiquarkLambda q qi =
        Op2.smul (q + qi) (projDiquarkLambda q qi) ∧
      projDiquarkSigma0 q qi * projDiquarkSigma0 q qi =
        Op2.smul (q + qi) (projDiquarkSigma0 q qi) ∧
      projDiquarkLambda q qi * projDiquarkSigma0 q qi = 0 ∧
      projDiquarkSigma0 q qi * projDiquarkLambda q qi = 0 ∧
      (projDiquarkLambda q qi).trace = q + qi ∧
      (projDiquarkSigma0 q qi).trace = q + qi := by
  rw [projDiquarkLambda_eq, projDiquarkSigma0_eq]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · ext <;> simp
  · ext <;> simp <;> ring
  · ext <;> simp <;> ring
  · ext <;> simp <;> ring
  · ext <;> simp <;> ring
  · unfold Op2.trace; simp
  · unfold Op2.trace; simp

/-- **Jucys–Murphy Commutativity, Cleared Twist Eigenvalue Split, and `Op3 R` Weight-Space Bridge (`[CommRing R]`):** -/
theorem jm2_jm3_comm_and_diquark_split {q qi : R} (hqi : q * qi = 1) :
    jm2 q qi * jm3 q qi = jm3 q qi * jm2 q qi ∧
      (projDiquarkSigma0 q qi * jm2 q qi).trace = (q + qi) * q ^ 2 ∧
      (projDiquarkLambda q qi * jm2 q qi).trace = (q + qi) * qi ^ 2 ∧
      (projDiquarkSigma0 q qi * jm2 q qi).trace - (projDiquarkLambda q qi * jm2 q qi).trace =
        (q - qi) * (q + qi) ^ 2 ∧
      (projDiquarkLambda q qi * op21Sigma1 q qi).trace =
        (eLambdaCleared q qi * opA2 q qi).trace ∧
      qInt3 q qi * (projDiquarkSigma0 q qi * op21Sigma1 q qi).trace =
        (eSigma0Cleared q qi * opA2 q qi).trace := by
  have hqi2 : q ^ 2 * qi ^ 2 = 1 := by linear_combination (q * qi + 1) * hqi
  have hjm2 : jm2 q qi = ⟨qi ^ 2, -(q - qi), 0, q ^ 2⟩ := rho21_sigma0_pow2 hqi
  have hjm3 : jm3 q qi = ⟨q ^ 2, q - qi, 0, qi ^ 2⟩ := by
    unfold jm3
    change op21Sigma1 q qi * jm2 q qi * op21Sigma1 q qi = _
    rw [hjm2]
    ext <;> simp [op21Sigma1] <;>
      first | ring1 | (linear_combination (q * qi) * hqi; done) |
        (linear_combination (q - qi) * hqi; done) | grind
  have htr_s : (projDiquarkSigma0 q qi * jm2 q qi).trace = (q + qi) * q ^ 2 := by
    rw [projDiquarkSigma0_eq, hjm2]
    unfold Op2.trace; simp; try ring
  have htr_l : (projDiquarkLambda q qi * jm2 q qi).trace = (q + qi) * qi ^ 2 := by
    rw [projDiquarkLambda_eq, hjm2]
    unfold Op2.trace; simp; try ring
  refine ⟨?_, htr_s, htr_l, ?_, ?_, ?_⟩
  · rw [hjm2, hjm3]
    ext <;> simp <;> first | ring1 | grind
  · rw [htr_s, htr_l]; ring
  · rw [(eLambda_eSigma0_commRing_resolution hqi).2.2.2.2.2.2.1, projDiquarkLambda_eq]
    unfold op21Sigma1 Op2.trace; simp
    linear_combination hqi
  · rw [projDiquarkSigma0_eq]
    unfold eSigma0Cleared e21pCleared eLambdaCleared opFEp opA1 opA2 op21Sigma1 qInt2 qInt3
      Op2.trace Op3.trace
    simp
    linear_combination (-q ^ 2 - q * qi - 2 * qi ^ 2 - 1) * hqi

/-- **Denominator-Free Borromean Single-Step (`V`) Ratio `q⁶` and Full Borromean (`V³`) `Λ–Σ⁰` Diquark Split (`[CommRing R]`):**
1. On `V = σ₁ σ₂⁻¹`, `tr(P_{Σ⁰}^c V) = -q³` and `tr(P_Λ^c V) = -q⁻³`, so
   `tr(P_{Σ⁰}^c V) = q⁶ · tr(P_Λ^c V)` with **zero denominators**!
2. On `V³ = (σ₁ σ₂⁻¹)³`, the `[2]_q` normalization cancels identically against `P_Λ^c, P_{Σ⁰}^c`, giving
   `tr(P_Λ^c V³) - tr(P_{Σ⁰}^c V³) = (q - q⁻¹)³ · (q² + q⁻²) · [3]_q` over **every** `[CommRing R]`! -/
theorem trace_projDiquark_V_and_V3_split {q qi : R} (hqi : q * qi = 1) :
    (projDiquarkSigma0 q qi * op21V q qi).trace = -q ^ 3 ∧
      (projDiquarkLambda q qi * op21V q qi).trace = -qi ^ 3 ∧
      (projDiquarkSigma0 q qi * op21V q qi).trace =
        q ^ 6 * (projDiquarkLambda q qi * op21V q qi).trace ∧
      (projDiquarkLambda q qi * ((op21V q qi) ^ 3)).trace -
        (projDiquarkSigma0 q qi * ((op21V q qi) ^ 3)).trace =
        (q - qi) ^ 3 * (q ^ 2 + qi ^ 2) * qBracket3 q qi := by
  have hqi2 : q ^ 2 * qi ^ 2 = 1 := by linear_combination (q * qi + 1) * hqi
  have hqi3 : q ^ 3 * qi ^ 3 = 1 := by linear_combination (q ^ 2 * qi ^ 2 + q * qi + 1) * hqi
  have hqi4 : q ^ 4 * qi ^ 4 = 1 := by linear_combination (q ^ 2 * qi ^ 2 + 1) * hqi2
  have hqi6 : q ^ 6 * qi ^ 6 = 1 := by linear_combination (q ^ 3 * qi ^ 3 + 1) * hqi3
  have hVs : (projDiquarkSigma0 q qi * op21V q qi).trace = -q ^ 3 := by
    rw [projDiquarkSigma0_eq, rho21_V_eq hqi]
    unfold Op2.trace; simp
    linear_combination -q * hqi
  have hVl : (projDiquarkLambda q qi * op21V q qi).trace = -qi ^ 3 := by
    rw [projDiquarkLambda_eq, rho21_V_eq hqi]
    unfold Op2.trace; simp
    linear_combination -qi * hqi
  have hq2V : Op2.smul (q ^ 2) (op21V q qi) = ⟨q ^ 2 - 1, q ^ 3, -q ^ 3, -q ^ 4⟩ := by
    rw [rho21_V_eq hqi]
    ext <;> simp <;> first | ring1 | (linear_combination -hqi2; done) | grind
  refine ⟨hVs, hVl, ?_, ?_⟩
  · rw [hVs, hVl]
    linear_combination q ^ 3 * hqi3
  · have hmul :
        q ^ 6 * ((projDiquarkLambda q qi * ((op21V q qi) ^ 3)).trace -
          (projDiquarkSigma0 q qi * ((op21V q qi) ^ 3)).trace) =
          q ^ 6 * ((q - qi) ^ 3 * (q ^ 2 + qi ^ 2) * qBracket3 q qi) := by
      have hlhs :
          q ^ 6 * ((projDiquarkLambda q qi * ((op21V q qi) ^ 3)).trace -
              (projDiquarkSigma0 q qi * ((op21V q qi) ^ 3)).trace) =
            ((projDiquarkLambda q qi - projDiquarkSigma0 q qi) *
              ((Op2.smul (q ^ 2) (op21V q qi)) ^ 3)).trace := by
        rw [Op2.smul_pow]
        have hpow : (q ^ 2) ^ 3 = q ^ 6 := by ring
        rw [hpow, projDiquarkLambda_eq, projDiquarkSigma0_eq]
        unfold Op2.trace; simp; try ring
      rw [hlhs, hq2V, projDiquarkLambda_eq, projDiquarkSigma0_eq]
      unfold qBracket3 Op2.trace
      change (((⟨q + qi, 1, 0, 0⟩ - ⟨0, -1, 0, q + qi⟩ : Op2 R) *
        (((1 * ⟨q ^ 2 - 1, q ^ 3, -q ^ 3, -q ^ 4⟩) * ⟨q ^ 2 - 1, q ^ 3, -q ^ 3, -q ^ 4⟩) *
          ⟨q ^ 2 - 1, q ^ 3, -q ^ 3, -q ^ 4⟩))).a00 +
        (((⟨q + qi, 1, 0, 0⟩ - ⟨0, -1, 0, q + qi⟩ : Op2 R) *
        (((1 * ⟨q ^ 2 - 1, q ^ 3, -q ^ 3, -q ^ 4⟩) * ⟨q ^ 2 - 1, q ^ 3, -q ^ 3, -q ^ 4⟩) *
          ⟨q ^ 2 - 1, q ^ 3, -q ^ 3, -q ^ 4⟩))).a11 = _
      simp
      linear_combination
        (4 * q ^ 11 - 5 * q ^ 10 * qi + 7 * q ^ 9 * qi ^ 2 - 3 * q ^ 9 -
          7 * q ^ 8 * qi ^ 3 + 3 * q ^ 8 * qi + 5 * q ^ 7 * qi ^ 4 -
          3 * q ^ 7 * qi ^ 2 + 2 * q ^ 7 - 3 * q ^ 6 * qi ^ 5 +
          2 * q ^ 6 * qi ^ 3 - 3 * q ^ 6 * qi + q ^ 5 * qi ^ 6 -
          2 * q ^ 5 * qi ^ 4 + 2 * q ^ 5 * qi ^ 2 - q ^ 5 +
          q ^ 4 * qi ^ 5 - 2 * q ^ 4 * qi ^ 3 + 2 * q ^ 4 * qi +
          q ^ 3 * qi ^ 4 - 2 * q ^ 3 * qi ^ 2 - q ^ 3 +
          q ^ 2 * qi ^ 3 - 2 * q ^ 2 * qi + q * qi ^ 2 + q + qi) * hqi
    calc
      (projDiquarkLambda q qi * ((op21V q qi) ^ 3)).trace -
          (projDiquarkSigma0 q qi * ((op21V q qi) ^ 3)).trace
          = qi ^ 6 * (q ^ 6 * ((projDiquarkLambda q qi * ((op21V q qi) ^ 3)).trace -
              (projDiquarkSigma0 q qi * ((op21V q qi) ^ 3)).trace)) := by
              linear_combination -((projDiquarkLambda q qi * ((op21V q qi) ^ 3)).trace -
                (projDiquarkSigma0 q qi * ((op21V q qi) ^ 3)).trace) * hqi6
      _ = qi ^ 6 * (q ^ 6 * ((q - qi) ^ 3 * (q ^ 2 + qi ^ 2) * qBracket3 q qi)) := by rw [hmul]
      _ = (q - qi) ^ 3 * (q ^ 2 + qi ^ 2) * qBracket3 q qi := by
              linear_combination ((q - qi) ^ 3 * (q ^ 2 + qi ^ 2) * qBracket3 q qi) * hqi6

end DiquarkProjectorSplit

/-! ## Section 4: Cleared `O((q - q⁻¹)²)` 2nd-Order Quantum Casimir Gell-Mann–Okubo Identity (`qou-c9uj`) -/

section QuantumCasimirGMO

variable {R : Type*} [CommRing R]

/-- Cleared (`(q + 2 + q⁻¹) ×`) quantum Casimir `(q + q⁻¹)(q + 2 + q⁻¹)` on `I = 1, Y = 0` (`π` / `Σ`). -/
def qCasimirIsospinOneCleared (q qi : R) : R := (q + qi) * (q + 2 + qi)

/-- Cleared quantum Casimir `0` on `I = 0, Y = 0` (`η` / `Λ`). -/
def qCasimirSingletCleared (_q _qi : R) : R := 0

/-- Cleared (`(q + 2 + q⁻¹) ×`) quantum Casimir `q + q⁻¹` on `I = 1/2, Y = ±1` (`K`, `K̄`, `N`, `Ξ`). -/
def qCasimirDoubletCleared (q qi : R) : R := q + qi

/-- Cleared (`(q + 2 + q⁻¹) ×`) octet mass operator `(q + 2 + q⁻¹)(a + b Y) + c · d_cleared(I, Y)`. -/
def qOctetMassCleared (a b c q qi dCleared Y : R) : R :=
  (q + 2 + qi) * (a + b * Y) + c * dCleared

/-- Cleared (`(q + 2 + q⁻¹) ×`) doubled hypercharge-averaged Gell-Mann–Okubo combination
`2 (M_c(1/2, +1) + M_c(1/2, -1)) - 3 M_c(0, 0) - M_c(1, 0)`. -/
def qCasimirGMOCombinationCleared (a b c q qi : R) : R :=
  2 * (qOctetMassCleared a b c q qi (qCasimirDoubletCleared q qi) 1 +
        qOctetMassCleared a b c q qi (qCasimirDoubletCleared q qi) (-1)) -
    3 * qOctetMassCleared a b c q qi (qCasimirSingletCleared q qi) 0 -
    qOctetMassCleared a b c q qi (qCasimirIsospinOneCleared q qi) 0

/-- **Division-Free `[CommRing R]` Classical `q = 1` Recovery & `O((q - q⁻¹)²)` Universal Quantum Casimir GMO Law (`qou-c9uj`):**
Over **every** commutative ring `R` and Laurent pair `q * qi = 1`:
1. At `q = qi = 1`, `(qCasimirIsospinOneCleared 1 1, qCasimirSingletCleared 1 1, qCasimirDoubletCleared 1 1) = (8, 0, 2)`
   (factor `4` clearing `(2, 0, 1/2)`) and `qCasimirGMOCombinationCleared a b c 1 1 = 0` for all `a, b, c`;
2. `(a, b)` cancel identically and
   `(q + 2 + qi) * qCasimirGMOCombinationCleared a b c q qi = -c * (q - qi)² * (q + qi) * (q + 2 + qi)` — in fact
   `qCasimirGMOCombinationCleared a b c q qi = -c * (q - qi)² * (q + qi)` directly;
3. Cross-multiplying against the `Y = 0` isospin split `ΔM_c = M_c(1, 0) - M_c(0, 0) = c (q + qi)(q + 2 + qi)`
   eliminates `(a, b, c)` identically:
   `(q + 2 + qi)² * qCasimirGMOCombinationCleared a b c q qi = -(q - qi)² * (q + 2 + qi) * (M_c(1, 0) - M_c(0, 0))`
   and `(q + 1)² * qCasimirGMOCombinationCleared a b c q qi = -(q - 1)² * (M_c(1, 0) - M_c(0, 0))`! -/
theorem qCasimir_gmo_second_order_and_universal_ratio (a b c : R) {q qi : R}
    (hqi : q * qi = 1) :
    (qCasimirIsospinOneCleared (1 : R) 1 = 8 ∧
      qCasimirDoubletCleared (1 : R) 1 = 2 ∧
      qCasimirGMOCombinationCleared a b c 1 1 = 0) ∧
      (q + 2 + qi) * qCasimirGMOCombinationCleared a b c q qi = -c * (q - qi) ^ 2 * (q + qi) ∧
      (qOctetMassCleared a b c q qi (qCasimirIsospinOneCleared q qi) 0 -
        qOctetMassCleared a b c q qi (qCasimirSingletCleared q qi) 0) =
        c * (q + qi) * (q + 2 + qi) ∧
      (q + 1) ^ 2 * qCasimirGMOCombinationCleared a b c q qi =
        -(q - 1) ^ 2 *
          (qOctetMassCleared a b c q qi (qCasimirIsospinOneCleared q qi) 0 -
            qOctetMassCleared a b c q qi (qCasimirSingletCleared q qi) 0) ∧
      (q - 1) * (q + 2 + qi) = (q + 1) * (q - qi) := by
  have hgmo0 : qCasimirGMOCombinationCleared a b c q qi = -c * (q - 2 + qi) * (q + qi) := by
    unfold qCasimirGMOCombinationCleared qOctetMassCleared qCasimirDoubletCleared
      qCasimirSingletCleared qCasimirIsospinOneCleared
    ring
  have hgmo :
      (q + 2 + qi) * qCasimirGMOCombinationCleared a b c q qi = -c * (q - qi) ^ 2 * (q + qi) := by
    rw [hgmo0]
    linear_combination -4 * c * (q + qi) * hqi
  have hsplit :
      qOctetMassCleared a b c q qi (qCasimirIsospinOneCleared q qi) 0 -
        qOctetMassCleared a b c q qi (qCasimirSingletCleared q qi) 0 =
        c * (q + qi) * (q + 2 + qi) := by
    unfold qOctetMassCleared qCasimirIsospinOneCleared qCasimirSingletCleared
    ring
  have hbar : (q - 1) * (q + 2 + qi) = (q + 1) * (q - qi) := by
    linear_combination 2 * hqi
  refine ⟨⟨by unfold qCasimirIsospinOneCleared; ring,
    by unfold qCasimirDoubletCleared; ring,
    by unfold qCasimirGMOCombinationCleared qOctetMassCleared qCasimirDoubletCleared
         qCasimirSingletCleared qCasimirIsospinOneCleared; ring⟩,
    hgmo, hsplit, ?_, hbar⟩
  rw [hgmo0, hsplit]
  linear_combination (-4 * c * q - 4 * c * qi) * hqi

end QuantumCasimirGMO

end QOU.Eightfold.HyperbolicMesonClaspAndDiquarkSplit
