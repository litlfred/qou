import QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm
import QOU.EightfoldWay.ColemanGlashowIdentity
import QOU.EightfoldWay.OctetWeightDegeneracy

/-!
# Eightfold Way U-Spin Charge Invariance, Microscopic Coleman–Glashow Borromean `V³` QED Identity, and `Λ–Σ⁰` `e_{(2,1)}` Sub-Projector Resolution (Stage `T2` `[CommRing R]`)

Stage-`T2` pre-fibre `[CommRing R]` formalization (`0 Matrix`, `0 [Field]`, `0 field_simp`,
`0 Module`, `0 ℝ`, `0 sorry`) bridging `ColemanGlashowIdentity.lean` and
`OctetWeightDegeneracy.lean` to three-strand weight-space and Hecke-idempotent algebra:

1. **Three-Flavor (`u, d, s`) Cleared Third-Unit Charges & Exact U-Spin Charge Invariance:**
   Defines whole-number third-unit quark charges `tUp = 2`, `tDown = -1`, `tStrange = -1` (`3 Q_q`)
   over **every** `[CommRing R]`, proves exact U-spin charge invariance `tDown = tStrange` and
   charge neutrality `tUp + tDown + tStrange = 0`, and constructs the adjacent pairwise ninth-unit
   charge endomorphisms `opQ12*`, `opQ23*`, `opQAdj*` in `Op3 R` across all six outer baryon-octet
   states (`p = uud`, `Σ⁺ = uus`, `n = udd`, `Ξ⁰ = uss`, `Σ⁻ = dds`, `Ξ⁻ = dss`), proving
   `QAdjSigmaPlus = opQAdjp`, `QAdjXiZero = opQAdjn`, and
   `QAdjSigmaMinus = QAdjXiMinus = Op3.smul 2 1`.

2. **Microscopic Connected Borromean `V³` Realization of the Coleman–Glashow QED Relation (`[CommRing R]`):**
   Evaluates the connected fourth-order `(q - 1)⁴` Borromean braid `V³ = (σ₁ σ₂⁻¹)³`
   electromagnetic trace (cleared of `3`, `threeTrConnBor_*`) on all six outer octet baryons over
   `[CommRing R]` for any Laurent pair `(q, qi)` (`q * qi = 1`), proves the exact cleared closed-form
   polynomials `q⁶ · threeTrConnBor_*` for `p`, `Σ⁺`, `n`, `Ξ⁰`, `Σ⁻`, `Ξ⁻` and all three individual
   doublet splittings (`p - n`, `Σ⁺ - Σ⁻`, `Ξ⁰ - Ξ⁻`), witnesses non-vanishing of all three
   individual splittings over `ℚ` at `(q, qi) = (2, 1/2)`, and proves that their alternating
   Coleman–Glashow combination vanishes identically (`coleman_glashow_borromeanV3_connected`),
   bridging directly to `QOU.Eightfold.ColemanGlashowIdentity.cgCombination`.

3. **Cleared `[CommRing R]` Operator Resolution of the `Λ–Σ⁰` `(0, 0)` Weight Degeneracy Inside `e_{(2,1)}`:**
   Constructs the cleared `I = 0` (`eLambdaCleared`, scaled by `[2]_q = q + qi`) and `I = 1`
   (`eSigma0Cleared`, scaled by `[2]_q [3]_q`) Hecke sub-operators inside the mixed-symmetry octet
   operator `e21pCleared = [3]_q · 1 - opFEp`, proving exact `[2]_q`-orthogonal decomposition
   `[3]_q · eLambdaCleared + eSigma0Cleared = [2]_q · e21pCleared`, quasi-idempotency, mutual
   orthogonality `eLambdaCleared * eSigma0Cleared = 0 = eSigma0Cleared * eLambdaCleared`, rank-1
   cleared traces, opposite `A₁`-eigenvalues (`q` vs `-qi`), and cleared Convention-D `A₂` traces
   `(eLambdaCleared * opA2).trace = q²` (`(q² + 1) · tr = [2]_q · q³`, clearing `z_D = q³ / (q² + 1)`)
   and `q (q² + 1) · (eSigma0Cleared * opA2).trace = -[2]_q [3]_q`.

-- Ref: [colemanglashow1961] Coleman & Glashow, Phys. Rev. Lett. 6 (1961) 423.
-- Ref: [gellmann1962] Gell-Mann, Phys. Rev. 125 (1962) 1067.
-/

namespace QOU.Eightfold.USpinColemanGlashowLambdaSigma

open QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm (Q12p Q23p Q12n Q23n)
open QOU.Eightfold.ColemanGlashowIdentity
open QOU.Eightfold.OctetWeightDegeneracy

/-! ## Section 0: Stage-`T2` Endomorphism Carriers `Op2 R` and `Op3 R` -/

/-- Explicit `2 × 2` endomorphism carrier over `[CommRing R]` (`Stage T2`). -/
@[ext]
structure Op2 (R : Type*) where
  a00 : R
  a01 : R
  a10 : R
  a11 : R
  deriving DecidableEq

namespace Op2

section RingOps

variable {R : Type*} [CommRing R]

instance : Zero (Op2 R) := ⟨⟨0, 0, 0, 0⟩⟩
instance : One (Op2 R) := ⟨⟨1, 0, 0, 1⟩⟩
instance : Add (Op2 R) := ⟨fun X Y => ⟨X.a00 + Y.a00, X.a01 + Y.a01, X.a10 + Y.a10, X.a11 + Y.a11⟩⟩
instance : Neg (Op2 R) := ⟨fun X => ⟨-X.a00, -X.a01, -X.a10, -X.a11⟩⟩
instance : Sub (Op2 R) := ⟨fun X Y => ⟨X.a00 - Y.a00, X.a01 - Y.a01, X.a10 - Y.a10, X.a11 - Y.a11⟩⟩
instance : Mul (Op2 R) := ⟨fun X Y =>
  ⟨X.a00 * Y.a00 + X.a01 * Y.a10, X.a00 * Y.a01 + X.a01 * Y.a11,
   X.a10 * Y.a00 + X.a11 * Y.a10, X.a10 * Y.a01 + X.a11 * Y.a11⟩⟩

/-- Scalar action `c · X` on `Op2 R`. -/
def smul (c : R) (X : Op2 R) : Op2 R :=
  ⟨c * X.a00, c * X.a01, c * X.a10, c * X.a11⟩

/-- Diagonal `2 × 2` endomorphism `diag(d₀, d₁)`. -/
def diag (d0 d1 : R) : Op2 R := ⟨d0, 0, 0, d1⟩

/-- Trace `a₀₀ + a₁₁` on `Op2 R`. -/
def trace (X : Op2 R) : R := X.a00 + X.a11

/-- Determinant `a₀₀ a₁₁ - a₀₁ a₁₀` on `Op2 R`. -/
def det (X : Op2 R) : R := X.a00 * X.a11 - X.a01 * X.a10

/-- Natural power `X ^ n` on `Op2 R`. -/
def npowRec : ℕ → Op2 R → Op2 R
  | 0, _ => 1
  | n + 1, X => npowRec n X * X

instance : Pow (Op2 R) ℕ := ⟨fun X n => npowRec n X⟩

@[simp] theorem zero_a00 : (0 : Op2 R).a00 = 0 := rfl
@[simp] theorem zero_a01 : (0 : Op2 R).a01 = 0 := rfl
@[simp] theorem zero_a10 : (0 : Op2 R).a10 = 0 := rfl
@[simp] theorem zero_a11 : (0 : Op2 R).a11 = 0 := rfl

@[simp] theorem one_a00 : (1 : Op2 R).a00 = 1 := rfl
@[simp] theorem one_a01 : (1 : Op2 R).a01 = 0 := rfl
@[simp] theorem one_a10 : (1 : Op2 R).a10 = 0 := rfl
@[simp] theorem one_a11 : (1 : Op2 R).a11 = 1 := rfl

@[simp] theorem add_a00 (X Y : Op2 R) : (X + Y).a00 = X.a00 + Y.a00 := rfl
@[simp] theorem add_a01 (X Y : Op2 R) : (X + Y).a01 = X.a01 + Y.a01 := rfl
@[simp] theorem add_a10 (X Y : Op2 R) : (X + Y).a10 = X.a10 + Y.a10 := rfl
@[simp] theorem add_a11 (X Y : Op2 R) : (X + Y).a11 = X.a11 + Y.a11 := rfl

@[simp] theorem neg_a00 (X : Op2 R) : (-X).a00 = -X.a00 := rfl
@[simp] theorem neg_a01 (X : Op2 R) : (-X).a01 = -X.a01 := rfl
@[simp] theorem neg_a10 (X : Op2 R) : (-X).a10 = -X.a10 := rfl
@[simp] theorem neg_a11 (X : Op2 R) : (-X).a11 = -X.a11 := rfl

@[simp] theorem sub_a00 (X Y : Op2 R) : (X - Y).a00 = X.a00 - Y.a00 := rfl
@[simp] theorem sub_a01 (X Y : Op2 R) : (X - Y).a01 = X.a01 - Y.a01 := rfl
@[simp] theorem sub_a10 (X Y : Op2 R) : (X - Y).a10 = X.a10 - Y.a10 := rfl
@[simp] theorem sub_a11 (X Y : Op2 R) : (X - Y).a11 = X.a11 - Y.a11 := rfl

@[simp] theorem mul_a00 (X Y : Op2 R) : (X * Y).a00 = X.a00 * Y.a00 + X.a01 * Y.a10 := rfl
@[simp] theorem mul_a01 (X Y : Op2 R) : (X * Y).a01 = X.a00 * Y.a01 + X.a01 * Y.a11 := rfl
@[simp] theorem mul_a10 (X Y : Op2 R) : (X * Y).a10 = X.a10 * Y.a00 + X.a11 * Y.a10 := rfl
@[simp] theorem mul_a11 (X Y : Op2 R) : (X * Y).a11 = X.a10 * Y.a01 + X.a11 * Y.a11 := rfl

@[simp] theorem smul_a00 (c : R) (X : Op2 R) : (smul c X).a00 = c * X.a00 := rfl
@[simp] theorem smul_a01 (c : R) (X : Op2 R) : (smul c X).a01 = c * X.a01 := rfl
@[simp] theorem smul_a10 (c : R) (X : Op2 R) : (smul c X).a10 = c * X.a10 := rfl
@[simp] theorem smul_a11 (c : R) (X : Op2 R) : (smul c X).a11 = c * X.a11 := rfl

@[simp] theorem pow_zero_eq (X : Op2 R) : X ^ (0 : ℕ) = 1 := rfl
@[simp] theorem pow_succ_eq (X : Op2 R) (n : ℕ) : X ^ (n + 1) = (X ^ n) * X := rfl

theorem mul_assoc_op2 (X Y Z : Op2 R) : X * Y * Z = X * (Y * Z) := by
  ext <;> simp <;> ring

theorem smul_mul_smul (a b : R) (X Y : Op2 R) :
    smul a X * smul b Y = smul (a * b) (X * Y) := by
  ext <;> simp <;> ring

theorem smul_pow (c : R) (X : Op2 R) (n : ℕ) :
    (smul c X) ^ n = smul (c ^ n) (X ^ n) := by
  induction n with
  | zero => ext <;> simp
  | succ k ih =>
    change (smul c X) ^ k * smul c X = smul (c ^ (k + 1)) ((X ^ k) * X)
    rw [ih, smul_mul_smul, pow_succ]

theorem trace_smul (c : R) (X : Op2 R) : (smul c X).trace = c * X.trace := by
  unfold trace; simp; ring

theorem det_mul_op2 (X Y : Op2 R) : (X * Y).det = X.det * Y.det := by
  unfold det; simp; ring

end RingOps

end Op2

/-- Explicit `3 × 3` endomorphism carrier over `[CommRing R]` (`Stage T2`). -/
@[ext]
structure Op3 (R : Type*) where
  a00 : R
  a01 : R
  a02 : R
  a10 : R
  a11 : R
  a12 : R
  a20 : R
  a21 : R
  a22 : R
  deriving DecidableEq

namespace Op3

section RingOps

variable {R : Type*} [CommRing R]

instance : Zero (Op3 R) := ⟨⟨0, 0, 0, 0, 0, 0, 0, 0, 0⟩⟩
instance : One (Op3 R) := ⟨⟨1, 0, 0, 0, 1, 0, 0, 0, 1⟩⟩
instance : Add (Op3 R) := ⟨fun X Y =>
  ⟨X.a00 + Y.a00, X.a01 + Y.a01, X.a02 + Y.a02,
   X.a10 + Y.a10, X.a11 + Y.a11, X.a12 + Y.a12,
   X.a20 + Y.a20, X.a21 + Y.a21, X.a22 + Y.a22⟩⟩
instance : Neg (Op3 R) := ⟨fun X =>
  ⟨-X.a00, -X.a01, -X.a02, -X.a10, -X.a11, -X.a12, -X.a20, -X.a21, -X.a22⟩⟩
instance : Sub (Op3 R) := ⟨fun X Y =>
  ⟨X.a00 - Y.a00, X.a01 - Y.a01, X.a02 - Y.a02,
   X.a10 - Y.a10, X.a11 - Y.a11, X.a12 - Y.a12,
   X.a20 - Y.a20, X.a21 - Y.a21, X.a22 - Y.a22⟩⟩
instance : Mul (Op3 R) := ⟨fun X Y =>
  ⟨X.a00 * Y.a00 + X.a01 * Y.a10 + X.a02 * Y.a20,
   X.a00 * Y.a01 + X.a01 * Y.a11 + X.a02 * Y.a21,
   X.a00 * Y.a02 + X.a01 * Y.a12 + X.a02 * Y.a22,
   X.a10 * Y.a00 + X.a11 * Y.a10 + X.a12 * Y.a20,
   X.a10 * Y.a01 + X.a11 * Y.a11 + X.a12 * Y.a21,
   X.a10 * Y.a02 + X.a11 * Y.a12 + X.a12 * Y.a22,
   X.a20 * Y.a00 + X.a21 * Y.a10 + X.a22 * Y.a20,
   X.a20 * Y.a01 + X.a21 * Y.a11 + X.a22 * Y.a21,
   X.a20 * Y.a02 + X.a21 * Y.a12 + X.a22 * Y.a22⟩⟩

/-- Scalar action `c · X` on `Op3 R`. -/
def smul (c : R) (X : Op3 R) : Op3 R :=
  ⟨c * X.a00, c * X.a01, c * X.a02,
   c * X.a10, c * X.a11, c * X.a12,
   c * X.a20, c * X.a21, c * X.a22⟩

/-- Diagonal `3 × 3` endomorphism `diag(d₀, d₁, d₂)`. -/
def diag (d0 d1 d2 : R) : Op3 R :=
  ⟨d0, 0, 0, 0, d1, 0, 0, 0, d2⟩

/-- Trace `a₀₀ + a₁₁ + a₂₂` on `Op3 R`. -/
def trace (X : Op3 R) : R := X.a00 + X.a11 + X.a22

@[simp] theorem zero_a00 : (0 : Op3 R).a00 = 0 := rfl
@[simp] theorem zero_a01 : (0 : Op3 R).a01 = 0 := rfl
@[simp] theorem zero_a02 : (0 : Op3 R).a02 = 0 := rfl
@[simp] theorem zero_a10 : (0 : Op3 R).a10 = 0 := rfl
@[simp] theorem zero_a11 : (0 : Op3 R).a11 = 0 := rfl
@[simp] theorem zero_a12 : (0 : Op3 R).a12 = 0 := rfl
@[simp] theorem zero_a20 : (0 : Op3 R).a20 = 0 := rfl
@[simp] theorem zero_a21 : (0 : Op3 R).a21 = 0 := rfl
@[simp] theorem zero_a22 : (0 : Op3 R).a22 = 0 := rfl

@[simp] theorem one_a00 : (1 : Op3 R).a00 = 1 := rfl
@[simp] theorem one_a01 : (1 : Op3 R).a01 = 0 := rfl
@[simp] theorem one_a02 : (1 : Op3 R).a02 = 0 := rfl
@[simp] theorem one_a10 : (1 : Op3 R).a10 = 0 := rfl
@[simp] theorem one_a11 : (1 : Op3 R).a11 = 1 := rfl
@[simp] theorem one_a12 : (1 : Op3 R).a12 = 0 := rfl
@[simp] theorem one_a20 : (1 : Op3 R).a20 = 0 := rfl
@[simp] theorem one_a21 : (1 : Op3 R).a21 = 0 := rfl
@[simp] theorem one_a22 : (1 : Op3 R).a22 = 1 := rfl

@[simp] theorem add_a00 (X Y : Op3 R) : (X + Y).a00 = X.a00 + Y.a00 := rfl
@[simp] theorem add_a01 (X Y : Op3 R) : (X + Y).a01 = X.a01 + Y.a01 := rfl
@[simp] theorem add_a02 (X Y : Op3 R) : (X + Y).a02 = X.a02 + Y.a02 := rfl
@[simp] theorem add_a10 (X Y : Op3 R) : (X + Y).a10 = X.a10 + Y.a10 := rfl
@[simp] theorem add_a11 (X Y : Op3 R) : (X + Y).a11 = X.a11 + Y.a11 := rfl
@[simp] theorem add_a12 (X Y : Op3 R) : (X + Y).a12 = X.a12 + Y.a12 := rfl
@[simp] theorem add_a20 (X Y : Op3 R) : (X + Y).a20 = X.a20 + Y.a20 := rfl
@[simp] theorem add_a21 (X Y : Op3 R) : (X + Y).a21 = X.a21 + Y.a21 := rfl
@[simp] theorem add_a22 (X Y : Op3 R) : (X + Y).a22 = X.a22 + Y.a22 := rfl

@[simp] theorem sub_a00 (X Y : Op3 R) : (X - Y).a00 = X.a00 - Y.a00 := rfl
@[simp] theorem sub_a01 (X Y : Op3 R) : (X - Y).a01 = X.a01 - Y.a01 := rfl
@[simp] theorem sub_a02 (X Y : Op3 R) : (X - Y).a02 = X.a02 - Y.a02 := rfl
@[simp] theorem sub_a10 (X Y : Op3 R) : (X - Y).a10 = X.a10 - Y.a10 := rfl
@[simp] theorem sub_a11 (X Y : Op3 R) : (X - Y).a11 = X.a11 - Y.a11 := rfl
@[simp] theorem sub_a12 (X Y : Op3 R) : (X - Y).a12 = X.a12 - Y.a12 := rfl
@[simp] theorem sub_a20 (X Y : Op3 R) : (X - Y).a20 = X.a20 - Y.a20 := rfl
@[simp] theorem sub_a21 (X Y : Op3 R) : (X - Y).a21 = X.a21 - Y.a21 := rfl
@[simp] theorem sub_a22 (X Y : Op3 R) : (X - Y).a22 = X.a22 - Y.a22 := rfl

@[simp] theorem mul_a00 (X Y : Op3 R) : (X * Y).a00 = X.a00 * Y.a00 + X.a01 * Y.a10 + X.a02 * Y.a20 := rfl
@[simp] theorem mul_a01 (X Y : Op3 R) : (X * Y).a01 = X.a00 * Y.a01 + X.a01 * Y.a11 + X.a02 * Y.a21 := rfl
@[simp] theorem mul_a02 (X Y : Op3 R) : (X * Y).a02 = X.a00 * Y.a02 + X.a01 * Y.a12 + X.a02 * Y.a22 := rfl
@[simp] theorem mul_a10 (X Y : Op3 R) : (X * Y).a10 = X.a10 * Y.a00 + X.a11 * Y.a10 + X.a12 * Y.a20 := rfl
@[simp] theorem mul_a11 (X Y : Op3 R) : (X * Y).a11 = X.a10 * Y.a01 + X.a11 * Y.a11 + X.a12 * Y.a21 := rfl
@[simp] theorem mul_a12 (X Y : Op3 R) : (X * Y).a12 = X.a10 * Y.a02 + X.a11 * Y.a12 + X.a12 * Y.a22 := rfl
@[simp] theorem mul_a20 (X Y : Op3 R) : (X * Y).a20 = X.a20 * Y.a00 + X.a21 * Y.a10 + X.a22 * Y.a20 := rfl
@[simp] theorem mul_a21 (X Y : Op3 R) : (X * Y).a21 = X.a20 * Y.a01 + X.a21 * Y.a11 + X.a22 * Y.a21 := rfl
@[simp] theorem mul_a22 (X Y : Op3 R) : (X * Y).a22 = X.a20 * Y.a02 + X.a21 * Y.a12 + X.a22 * Y.a22 := rfl

@[simp] theorem smul_a00 (c : R) (X : Op3 R) : (smul c X).a00 = c * X.a00 := rfl
@[simp] theorem smul_a01 (c : R) (X : Op3 R) : (smul c X).a01 = c * X.a01 := rfl
@[simp] theorem smul_a02 (c : R) (X : Op3 R) : (smul c X).a02 = c * X.a02 := rfl
@[simp] theorem smul_a10 (c : R) (X : Op3 R) : (smul c X).a10 = c * X.a10 := rfl
@[simp] theorem smul_a11 (c : R) (X : Op3 R) : (smul c X).a11 = c * X.a11 := rfl
@[simp] theorem smul_a12 (c : R) (X : Op3 R) : (smul c X).a12 = c * X.a12 := rfl
@[simp] theorem smul_a20 (c : R) (X : Op3 R) : (smul c X).a20 = c * X.a20 := rfl
@[simp] theorem smul_a21 (c : R) (X : Op3 R) : (smul c X).a21 = c * X.a21 := rfl
@[simp] theorem smul_a22 (c : R) (X : Op3 R) : (smul c X).a22 = c * X.a22 := rfl

@[simp] theorem diag_a00 (d0 d1 d2 : R) : (diag d0 d1 d2).a00 = d0 := rfl
@[simp] theorem diag_a01 (d0 d1 d2 : R) : (diag d0 d1 d2).a01 = 0 := rfl
@[simp] theorem diag_a02 (d0 d1 d2 : R) : (diag d0 d1 d2).a02 = 0 := rfl
@[simp] theorem diag_a10 (d0 d1 d2 : R) : (diag d0 d1 d2).a10 = 0 := rfl
@[simp] theorem diag_a11 (d0 d1 d2 : R) : (diag d0 d1 d2).a11 = d1 := rfl
@[simp] theorem diag_a12 (d0 d1 d2 : R) : (diag d0 d1 d2).a12 = 0 := rfl
@[simp] theorem diag_a20 (d0 d1 d2 : R) : (diag d0 d1 d2).a20 = 0 := rfl
@[simp] theorem diag_a21 (d0 d1 d2 : R) : (diag d0 d1 d2).a21 = 0 := rfl
@[simp] theorem diag_a22 (d0 d1 d2 : R) : (diag d0 d1 d2).a22 = d2 := rfl

theorem smul_mul_smul (a b : R) (X Y : Op3 R) :
    smul a X * smul b Y = smul (a * b) (X * Y) := by
  ext <;> simp <;> ring

theorem mul_smul_right (c : R) (X Y : Op3 R) :
    X * smul c Y = smul c (X * Y) := by
  ext <;> simp <;> ring

theorem smul_mul_left (c : R) (X Y : Op3 R) :
    smul c X * Y = smul c (X * Y) := by
  ext <;> simp <;> ring

theorem trace_smul (c : R) (X : Op3 R) : (smul c X).trace = c * X.trace := by
  unfold trace; simp; ring

theorem trace_add (X Y : Op3 R) : (X + Y).trace = X.trace + Y.trace := by
  unfold trace; simp; ring

theorem trace_sub (X Y : Op3 R) : (X - Y).trace = X.trace - Y.trace := by
  unfold trace; simp; ring

end RingOps

end Op3

/-! ## Section 1: 3-Flavor (`u, d, s`) Cleared Third-Unit Charges & Exact U-Spin Charge Invariance -/

/-- Up-quark charge in third-units `3 · Q_u = +2` over any `[CommRing R]`. -/
def tUp (R : Type*) [CommRing R] : R := 2

/-- Down-quark charge in third-units `3 · Q_d = -1` over any `[CommRing R]`. -/
def tDown (R : Type*) [CommRing R] : R := -1

/-- Strange-quark charge in third-units `3 · Q_s = -1` over any `[CommRing R]`. -/
def tStrange (R : Type*) [CommRing R] : R := -1

/-- Rational up-quark charge `+2/3` over `ℚ` (for exact rational specializations). -/
def qUpRat : ℚ := 2 / 3

/-- Rational down-quark charge `-1/3` over `ℚ`. -/
def qDownRat : ℚ := -(1 / 3)

/-- Rational strange-quark charge `-1/3` over `ℚ`. -/
def qStrangeRat : ℚ := -(1 / 3)

/-- **Exact U-spin electric charge invariance (`d ↔ s`)** in third-units over `[CommRing R]`. -/
theorem uSpin_charge_invariance (R : Type*) [CommRing R] : tDown R = tStrange R := rfl

/-- Alias retaining legacy theorem name `uSpin_charge_invariance_t`. -/
theorem uSpin_charge_invariance_t {R : Type*} [CommRing R] : tDown R = tStrange R := rfl

/-- Sum of the three fundamental quark charges vanishes (`3 Q_u + 3 Q_d + 3 Q_s = 0`). -/
theorem sum_three_flavor_charges_eq_zero (R : Type*) [CommRing R] :
    tUp R + tDown R + tStrange R = 0 := by
  unfold tUp tDown tStrange
  ring

/-- Compatibility proton ninth-unit charge sum `Q12p + Q23p` for external callers (`HopfFramingAndHirzebruchDefect`). -/
noncomputable def QAdjp {R : Type*} [CommRing R] :=
  Q12p (R := R) + Q23p (R := R)

/-- Compatibility neutron ninth-unit charge sum `Q12n + Q23n` for external callers (`HopfFramingAndHirzebruchDefect`). -/
noncomputable def QAdjn {R : Type*} [CommRing R] :=
  Q12n (R := R) + Q23n (R := R)

section OuterOctetAndLambdaSigma

variable {R : Type*} [CommRing R]

/-- Proton `p = (u, u, d)` `(1, 2)` ninth-unit pairwise charge operator in `Op3 R`. -/
def opQ12p : Op3 R := Op3.diag (tUp R * tUp R) (tUp R * tDown R) (tDown R * tUp R)

/-- Proton `p = (u, u, d)` `(2, 3)` ninth-unit pairwise charge operator in `Op3 R`. -/
def opQ23p : Op3 R := Op3.diag (tUp R * tDown R) (tDown R * tUp R) (tUp R * tUp R)

/-- Proton `p = (u, u, d)` adjacent pairwise charge sum `opQ12p + opQ23p` in `Op3 R`. -/
def opQAdjp : Op3 R := opQ12p + opQ23p

/-- Neutron `n = (u, d, d)` `(1, 2)` ninth-unit pairwise charge operator in `Op3 R`. -/
def opQ12n : Op3 R := Op3.diag (tUp R * tDown R) (tDown R * tUp R) (tDown R * tDown R)

/-- Neutron `n = (u, d, d)` `(2, 3)` ninth-unit pairwise charge operator in `Op3 R`. -/
def opQ23n : Op3 R := Op3.diag (tDown R * tDown R) (tUp R * tDown R) (tDown R * tUp R)

/-- Neutron `n = (u, d, d)` adjacent pairwise charge sum `opQ12n + opQ23n` in `Op3 R`. -/
def opQAdjn : Op3 R := opQ12n + opQ23n

/-- `Σ⁺ = (u, u, s)` `(1, 2)` ninth-unit pairwise charge operator in `Op3 R`. -/
def Q12SigmaPlus : Op3 R := Op3.diag (tUp R * tUp R) (tUp R * tStrange R) (tStrange R * tUp R)

/-- `Σ⁺ = (u, u, s)` `(2, 3)` ninth-unit pairwise charge operator in `Op3 R`. -/
def Q23SigmaPlus : Op3 R := Op3.diag (tUp R * tStrange R) (tStrange R * tUp R) (tUp R * tUp R)

/-- `Σ⁺ = (u, u, s)` adjacent pairwise charge sum in `Op3 R`. -/
def QAdjSigmaPlus : Op3 R := Q12SigmaPlus + Q23SigmaPlus

/-- `Ξ⁰ = (u, s, s)` `(1, 2)` ninth-unit pairwise charge operator in `Op3 R`. -/
def Q12XiZero : Op3 R := Op3.diag (tUp R * tStrange R) (tStrange R * tUp R) (tStrange R * tStrange R)

/-- `Ξ⁰ = (u, s, s)` `(2, 3)` ninth-unit pairwise charge operator in `Op3 R`. -/
def Q23XiZero : Op3 R := Op3.diag (tStrange R * tStrange R) (tUp R * tStrange R) (tStrange R * tUp R)

/-- `Ξ⁰ = (u, s, s)` adjacent pairwise charge sum in `Op3 R`. -/
def QAdjXiZero : Op3 R := Q12XiZero + Q23XiZero

/-- `Σ⁻ = (d, d, s)` `(1, 2)` ninth-unit pairwise charge operator in `Op3 R`. -/
def Q12SigmaMinus : Op3 R := Op3.diag (tDown R * tDown R) (tDown R * tStrange R) (tStrange R * tDown R)

/-- `Σ⁻ = (d, d, s)` `(2, 3)` ninth-unit pairwise charge operator in `Op3 R`. -/
def Q23SigmaMinus : Op3 R := Op3.diag (tDown R * tStrange R) (tStrange R * tDown R) (tDown R * tDown R)

/-- `Σ⁻ = (d, d, s)` adjacent pairwise charge sum in `Op3 R`. -/
def QAdjSigmaMinus : Op3 R := Q12SigmaMinus + Q23SigmaMinus

/-- `Ξ⁻ = (d, s, s)` `(1, 2)` ninth-unit pairwise charge operator in `Op3 R`. -/
def Q12XiMinus : Op3 R := Op3.diag (tDown R * tStrange R) (tStrange R * tDown R) (tStrange R * tStrange R)

/-- `Ξ⁻ = (d, s, s)` `(2, 3)` ninth-unit pairwise charge operator in `Op3 R`. -/
def Q23XiMinus : Op3 R := Op3.diag (tStrange R * tStrange R) (tDown R * tStrange R) (tStrange R * tDown R)

/-- `Ξ⁻ = (d, s, s)` adjacent pairwise charge sum in `Op3 R`. -/
def QAdjXiMinus : Op3 R := Q12XiMinus + Q23XiMinus

theorem Q12SigmaPlus_eq_Q12p : (Q12SigmaPlus : Op3 R) = opQ12p := rfl
theorem Q23SigmaPlus_eq_Q23p : (Q23SigmaPlus : Op3 R) = opQ23p := rfl

/-- **U-spin doublet `p ↔ Σ⁺` (`Q = +1`) operator equality**: `QAdjSigmaPlus = opQAdjp`. -/
theorem QAdjSigmaPlus_eq_QAdjp : (QAdjSigmaPlus : Op3 R) = opQAdjp := rfl

theorem Q12XiZero_eq_Q12n : (Q12XiZero : Op3 R) = opQ12n := rfl
theorem Q23XiZero_eq_Q23n : (Q23XiZero : Op3 R) = opQ23n := rfl

/-- **U-spin doublet `n ↔ Ξ⁰` (`Q = 0`) operator equality**: `QAdjXiZero = opQAdjn`. -/
theorem QAdjXiZero_eq_QAdjn : (QAdjXiZero : Op3 R) = opQAdjn := rfl

/-- **U-spin doublet `Σ⁻ ↔ Ξ⁻` (`Q = -1`) operator equality**: `QAdjSigmaMinus = QAdjXiMinus`. -/
theorem QAdjSigmaMinus_eq_QAdjXiMinus : (QAdjSigmaMinus : Op3 R) = QAdjXiMinus := by
  ext <;> simp [QAdjSigmaMinus, QAdjXiMinus, Q12SigmaMinus, Q23SigmaMinus, Q12XiMinus, Q23XiMinus,
    tDown, tStrange]

/-- On `Σ⁻ = (d, d, s)`, `QAdjSigmaMinus` is the scalar operator `2 · 1` in ninth-units. -/
theorem QAdjSigmaMinus_eq_two_smul_one : (QAdjSigmaMinus : Op3 R) = Op3.smul 2 1 := by
  ext <;> simp [QAdjSigmaMinus, Q12SigmaMinus, Q23SigmaMinus, tDown, tStrange] <;> ring

/-- On `Ξ⁻ = (d, s, s)`, `QAdjXiMinus` is likewise the scalar operator `2 · 1` in ninth-units. -/
theorem QAdjXiMinus_eq_two_smul_one : (QAdjXiMinus : Op3 R) = Op3.smul 2 1 := by
  rw [← QAdjSigmaMinus_eq_QAdjXiMinus, QAdjSigmaMinus_eq_two_smul_one]

/-! ## Section 2: Microscopic Connected Borromean `V³` Realization of Coleman–Glashow (`[CommRing R]`) -/

/-- `σ₁` on the `(2, 1)` weight space (`p`, `Σ⁺`, `Σ⁻`) over `[CommRing R]`. -/
def opA1 (q qi : R) : Op3 R :=
  ⟨q, 0, 0, 0, 0, 1, 0, 1, q - qi⟩

/-- `σ₂` on the `(2, 1)` weight space (`p`, `Σ⁺`, `Σ⁻`) over `[CommRing R]`. -/
def opA2 (q qi : R) : Op3 R :=
  ⟨0, 1, 0, 1, q - qi, 0, 0, 0, q⟩

/-- `σ₂⁻¹` on the `(2, 1)` weight space over `[CommRing R]`. -/
def opA2Inv (q qi : R) : Op3 R :=
  ⟨-(q - qi), 1, 0, 1, 0, 0, 0, 0, qi⟩

/-- `σ₁` on the `(1, 2)` weight space (`n`, `Ξ⁰`, `Ξ⁻`) over `[CommRing R]`. -/
def opB1 (q qi : R) : Op3 R :=
  ⟨0, 1, 0, 1, q - qi, 0, 0, 0, q⟩

/-- `σ₂⁻¹` on the `(1, 2)` weight space over `[CommRing R]`. -/
def opB2Inv (q qi : R) : Op3 R :=
  ⟨qi, 0, 0, 0, -(q - qi), 1, 0, 1, 0⟩

/-- Single Borromean step `V = σ₁ σ₂⁻¹` on `(2, 1)`. -/
def opBorromeanVA (q qi : R) : Op3 R := opA1 q qi * opA2Inv q qi

/-- Single Borromean step `V = σ₁ σ₂⁻¹` on `(1, 2)`. -/
def opBorromeanVB (q qi : R) : Op3 R := opB1 q qi * opB2Inv q qi

/-- Full Borromean 3-braid `V³ = (σ₁ σ₂⁻¹)³` on `(2, 1)`. -/
def opBorromeanV3A (q qi : R) : Op3 R := opBorromeanVA q qi * opBorromeanVA q qi * opBorromeanVA q qi

/-- Full Borromean 3-braid `V³ = (σ₁ σ₂⁻¹)³` on `(1, 2)`. -/
def opBorromeanV3B (q qi : R) : Op3 R := opBorromeanVB q qi * opBorromeanVB q qi * opBorromeanVB q qi

/-- Cleared (`3 ×`) connected Borromean `V³` electromagnetic trace for `p = (u, u, d)`. -/
def threeTrConnBor_p (q qi : R) : R :=
  (opQAdjp * opBorromeanV3A q qi).trace

/-- Cleared (`3 ×`) connected Borromean `V³` electromagnetic trace for `Σ⁺ = (u, u, s)`. -/
def threeTrConnBor_SigmaPlus (q qi : R) : R :=
  (QAdjSigmaPlus * opBorromeanV3A q qi).trace

/-- Cleared (`3 ×`) connected Borromean `V³` electromagnetic trace for `n = (u, d, d)`
(with static background `-2 I₃` subtracted). -/
def threeTrConnBor_n (q qi : R) : R :=
  (opQAdjn * opBorromeanV3B q qi).trace + 2 * (opBorromeanV3B q qi).trace

/-- Cleared (`3 ×`) connected Borromean `V³` electromagnetic trace for `Ξ⁰ = (u, s, s)`. -/
def threeTrConnBor_XiZero (q qi : R) : R :=
  (QAdjXiZero * opBorromeanV3B q qi).trace + 2 * (opBorromeanV3B q qi).trace

/-- Cleared (`3 ×`) connected Borromean `V³` electromagnetic trace for `Σ⁻ = (d, d, s)`
(with static background `+2 I₃` subtracted). -/
def threeTrConnBor_SigmaMinus (q qi : R) : R :=
  (QAdjSigmaMinus * opBorromeanV3A q qi).trace - 2 * (opBorromeanV3A q qi).trace

/-- Cleared (`3 ×`) connected Borromean `V³` electromagnetic trace for `Ξ⁻ = (d, s, s)`. -/
def threeTrConnBor_XiMinus (q qi : R) : R :=
  (QAdjXiMinus * opBorromeanV3A q qi).trace - 2 * (opBorromeanV3A q qi).trace

theorem trConnBor_SigmaPlus_eq_p (q qi : R) :
    threeTrConnBor_SigmaPlus q qi = threeTrConnBor_p q qi := rfl

theorem trConnBor_XiZero_eq_n (q qi : R) :
    threeTrConnBor_XiZero q qi = threeTrConnBor_n q qi := rfl

theorem trConnBor_SigmaMinus_eq_XiMinus (q qi : R) :
    threeTrConnBor_SigmaMinus q qi = threeTrConnBor_XiMinus q qi := by
  unfold threeTrConnBor_SigmaMinus threeTrConnBor_XiMinus
  rw [QAdjSigmaMinus_eq_QAdjXiMinus]

theorem trConnBor_SigmaMinus_eq_zero (q qi : R) :
    threeTrConnBor_SigmaMinus q qi = 0 := by
  unfold threeTrConnBor_SigmaMinus
  rw [QAdjSigmaMinus_eq_two_smul_one]
  unfold Op3.trace; simp; ring

theorem trConnBor_XiMinus_eq_zero (q qi : R) :
    threeTrConnBor_XiMinus q qi = 0 := by
  rw [← trConnBor_SigmaMinus_eq_XiMinus, trConnBor_SigmaMinus_eq_zero]

lemma q2_smul_opBorromeanVA {q qi : R} (hqi : q * qi = 1) :
    Op3.smul (q ^ 2) (opBorromeanVA q qi) =
      ⟨-(q ^ 2) * (q ^ 2 - 1), q ^ 3, 0,
       0, 0, q,
       q ^ 2, 0, q ^ 2 - 1⟩ := by
  have h1 : Op3.smul q (opA1 q qi) = ⟨q ^ 2, 0, 0, 0, 0, q, 0, q, q ^ 2 - 1⟩ := by
    ext <;> simp [opA1] <;> first | ring1 | (linear_combination -hqi; done) | grind
  have h2 : Op3.smul q (opA2Inv q qi) = ⟨-(q ^ 2 - 1), q, 0, q, 0, 0, 0, 0, 1⟩ := by
    ext <;> simp [opA2Inv] <;> first | ring1 | (linear_combination hqi; done) | grind
  have hmul : Op3.smul (q ^ 2) (opBorromeanVA q qi) =
      Op3.smul q (opA1 q qi) * Op3.smul q (opA2Inv q qi) := by
    unfold opBorromeanVA
    rw [Op3.smul_mul_smul, ← sq]
  rw [hmul, h1, h2]
  ext <;> simp <;> ring

lemma q2_smul_opBorromeanVB {q qi : R} (hqi : q * qi = 1) :
    Op3.smul (q ^ 2) (opBorromeanVB q qi) =
      ⟨0, -(q * (q ^ 2 - 1)), q ^ 2,
       q, -(q ^ 2 - 1) ^ 2, q * (q ^ 2 - 1),
       0, q ^ 3, 0⟩ := by
  have h1 : Op3.smul q (opB1 q qi) = ⟨0, q, 0, q, q ^ 2 - 1, 0, 0, 0, q ^ 2⟩ := by
    ext <;> simp [opB1] <;> first | ring1 | (linear_combination -hqi; done) | grind
  have h2 : Op3.smul q (opB2Inv q qi) = ⟨1, 0, 0, 0, -(q ^ 2 - 1), q, 0, q, 0⟩ := by
    ext <;> simp [opB2Inv] <;> first | ring1 | (linear_combination hqi; done) | grind
  have hmul : Op3.smul (q ^ 2) (opBorromeanVB q qi) =
      Op3.smul q (opB1 q qi) * Op3.smul q (opB2Inv q qi) := by
    unfold opBorromeanVB
    rw [Op3.smul_mul_smul, ← sq]
  rw [hmul, h1, h2]
  ext <;> simp <;> ring

/-- Cleared closed-form connected Borromean `V³` trace for `p = (u, u, d)` over `[CommRing R]`. -/
theorem trConnBor_p_closed {q qi : R} (hqi : q * qi = 1) :
    q ^ 6 * threeTrConnBor_p q qi =
      -2 * (q - 1) ^ 4 * (q + 1) ^ 4 * (q ^ 4 + q ^ 2 + 1) := by
  unfold threeTrConnBor_p
  rw [← Op3.trace_smul, ← Op3.mul_smul_right]
  have hV3 : Op3.smul (q ^ 6) (opBorromeanV3A q qi) =
      (Op3.smul (q ^ 2) (opBorromeanVA q qi)) *
        (Op3.smul (q ^ 2) (opBorromeanVA q qi)) *
        (Op3.smul (q ^ 2) (opBorromeanVA q qi)) := by
    unfold opBorromeanV3A
    rw [Op3.smul_mul_smul, Op3.smul_mul_smul]
    congr 1; ring
  rw [hV3, q2_smul_opBorromeanVA hqi]
  unfold opQAdjp opQ12p opQ23p tUp tDown Op3.trace
  simp; try ring

/-- Cleared closed-form connected Borromean `V³` trace for `Σ⁺ = (u, u, s)` over `[CommRing R]`. -/
theorem trConnBor_SigmaPlus_closed {q qi : R} (hqi : q * qi = 1) :
    q ^ 6 * threeTrConnBor_SigmaPlus q qi =
      -2 * (q - 1) ^ 4 * (q + 1) ^ 4 * (q ^ 4 + q ^ 2 + 1) := by
  rw [trConnBor_SigmaPlus_eq_p, trConnBor_p_closed hqi]

/-- Cleared closed-form connected Borromean `V³` trace for `n = (u, d, d)` over `[CommRing R]`. -/
theorem trConnBor_n_closed {q qi : R} (hqi : q * qi = 1) :
    q ^ 6 * threeTrConnBor_n q qi =
      (q - 1) ^ 4 * (q + 1) ^ 4 * (2 * q ^ 4 - q ^ 2 + 2) := by
  unfold threeTrConnBor_n
  have hlin :
      q ^ 6 * ((opQAdjn * opBorromeanV3B q qi).trace + 2 * (opBorromeanV3B q qi).trace) =
        (opQAdjn * Op3.smul (q ^ 6) (opBorromeanV3B q qi)).trace +
          2 * (Op3.smul (q ^ 6) (opBorromeanV3B q qi)).trace := by
    rw [Op3.mul_smul_right, Op3.trace_smul, Op3.trace_smul]; ring
  rw [hlin]
  have hV3 : Op3.smul (q ^ 6) (opBorromeanV3B q qi) =
      (Op3.smul (q ^ 2) (opBorromeanVB q qi)) *
        (Op3.smul (q ^ 2) (opBorromeanVB q qi)) *
        (Op3.smul (q ^ 2) (opBorromeanVB q qi)) := by
    unfold opBorromeanV3B
    rw [Op3.smul_mul_smul, Op3.smul_mul_smul]
    congr 1; ring
  rw [hV3, q2_smul_opBorromeanVB hqi]
  unfold opQAdjn opQ12n opQ23n tUp tDown Op3.trace
  simp; try ring

/-- Cleared closed-form connected Borromean `V³` trace for `Ξ⁰ = (u, s, s)` over `[CommRing R]`. -/
theorem trConnBor_XiZero_closed {q qi : R} (hqi : q * qi = 1) :
    q ^ 6 * threeTrConnBor_XiZero q qi =
      (q - 1) ^ 4 * (q + 1) ^ 4 * (2 * q ^ 4 - q ^ 2 + 2) := by
  rw [trConnBor_XiZero_eq_n, trConnBor_n_closed hqi]

/-- **Nucleon doublet (`p - n`) cleared connected Borromean `V³` electromagnetic splitting:** -/
theorem trConnBor_p_sub_n {q qi : R} (hqi : q * qi = 1) :
    q ^ 6 * (threeTrConnBor_p q qi - threeTrConnBor_n q qi) =
      -(q - 1) ^ 4 * (q + 1) ^ 4 * (4 * q ^ 4 + q ^ 2 + 4) := by
  rw [mul_sub, trConnBor_p_closed hqi, trConnBor_n_closed hqi]; ring

/-- **Sigma doublet (`Σ⁺ - Σ⁻`) cleared connected Borromean `V³` electromagnetic splitting:** -/
theorem trConnBor_SigmaPlus_sub_SigmaMinus {q qi : R} (hqi : q * qi = 1) :
    q ^ 6 * (threeTrConnBor_SigmaPlus q qi - threeTrConnBor_SigmaMinus q qi) =
      -2 * (q - 1) ^ 4 * (q + 1) ^ 4 * (q ^ 4 + q ^ 2 + 1) := by
  rw [trConnBor_SigmaMinus_eq_zero, sub_zero, trConnBor_SigmaPlus_closed hqi]

/-- **Cascade doublet (`Ξ⁰ - Ξ⁻`) cleared connected Borromean `V³` electromagnetic splitting:** -/
theorem trConnBor_XiZero_sub_XiMinus {q qi : R} (hqi : q * qi = 1) :
    q ^ 6 * (threeTrConnBor_XiZero q qi - threeTrConnBor_XiMinus q qi) =
      (q - 1) ^ 4 * (q + 1) ^ 4 * (2 * q ^ 4 - q ^ 2 + 2) := by
  rw [trConnBor_XiMinus_eq_zero, sub_zero, trConnBor_XiZero_closed hqi]

/-- **Microscopic Connected Borromean `V³` Coleman–Glashow QED Identity (`[CommRing R]`):**
Although each individual doublet splitting (`p - n`, `Σ⁺ - Σ⁻`, `Ξ⁰ - Ξ⁻`) is non-zero with
distinct polynomial numerator, their alternating Coleman–Glashow combination vanishes identically. -/
theorem coleman_glashow_borromeanV3_connected (q qi : R) :
    (threeTrConnBor_p q qi - threeTrConnBor_n q qi) -
      (threeTrConnBor_SigmaPlus q qi - threeTrConnBor_SigmaMinus q qi) +
      (threeTrConnBor_XiZero q qi - threeTrConnBor_XiMinus q qi) = 0 := by
  rw [trConnBor_SigmaPlus_eq_p, trConnBor_XiZero_eq_n, trConnBor_SigmaMinus_eq_XiMinus]
  ring

/-- Bridge from microscopic connected Borromean `V³` traces to `ColemanGlashowIdentity.cgCombination`. -/
theorem coleman_glashow_borromeanV3_via_cgCombination (N S X q qi : R) :
    cgCombination N S X (threeTrConnBor_p q qi) (threeTrConnBor_n q qi)
        (threeTrConnBor_SigmaMinus q qi) =
      (threeTrConnBor_p q qi - threeTrConnBor_n q qi) -
        (threeTrConnBor_SigmaPlus q qi - threeTrConnBor_SigmaMinus q qi) +
        (threeTrConnBor_XiZero q qi - threeTrConnBor_XiMinus q qi) := by
  rw [coleman_glashow_identity, coleman_glashow_borromeanV3_connected]

/-! ## Section 3: Cleared `[CommRing R]` Operator Resolution of `Λ–Σ⁰` `(0, 0)` Weight Degeneracy -/

/-- Balanced quantum integer `[2]_q = q + q⁻¹` over `[CommRing R]`. -/
def qInt2 (q qi : R) : R := q + qi

/-- Balanced quantum integer `[3]_q = q² + 1 + q⁻²` over `[CommRing R]`. -/
def qInt3 (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- Decuplet symmetric operator `FE` on `(2, 1)` in `Op3 R` (`opFEp² = [3]_q · opFEp`). -/
def opFEp (q qi : R) : Op3 R :=
  ⟨qi ^ 2, qi, 1,
   qi, 1, q,
   1, q, q ^ 2⟩

/-- Cleared (`[2]_q ×`) `I = 0` (`Λ`-like) sub-idempotent `q · 1 - opA1` on `(2, 1)`. -/
def eLambdaCleared (q qi : R) : Op3 R :=
  Op3.smul q 1 - opA1 q qi

/-- Cleared (`[3]_q ×`) mixed-symmetry octet operator `[3]_q · 1 - opFEp` on `(2, 1)`. -/
def e21pCleared (q qi : R) : Op3 R :=
  Op3.smul (qInt3 q qi) 1 - opFEp q qi

/-- Cleared (`[2]_q [3]_q ×`) `I = 1` (`Σ⁰`-like) sub-idempotent inside `e21pCleared`:
`[2]_q · e21pCleared - [3]_q · eLambdaCleared`. -/
def eSigma0Cleared (q qi : R) : Op3 R :=
  Op3.smul (qInt2 q qi) (e21pCleared q qi) - Op3.smul (qInt3 q qi) (eLambdaCleared q qi)

/-- Exact cleared decomposition `[3]_q · eLambdaCleared + eSigma0Cleared = [2]_q · e21pCleared`. -/
theorem eLambda_add_eSigma0_cleared (q qi : R) :
    Op3.smul (qInt3 q qi) (eLambdaCleared q qi) + eSigma0Cleared q qi =
      Op3.smul (qInt2 q qi) (e21pCleared q qi) := by
  ext <;> simp [eSigma0Cleared] <;> ring

/-- Quasi-idempotency of `eLambdaCleared`: `eLambdaCleared² = [2]_q · eLambdaCleared`. -/
theorem eLambdaCleared_mul_self {q qi : R} (hqi : q * qi = 1) :
    eLambdaCleared q qi * eLambdaCleared q qi = Op3.smul (qInt2 q qi) (eLambdaCleared q qi) := by
  ext <;> simp [eLambdaCleared, opA1, qInt2] <;> first | ring1 | (linear_combination -hqi; done) | grind

/-- Cleared rank-1 trace `(eLambdaCleared).trace = [2]_q`. -/
theorem trace_eLambdaCleared (q qi : R) :
    (eLambdaCleared q qi).trace = qInt2 q qi := by
  unfold eLambdaCleared opA1 qInt2 Op3.trace
  simp; try ring

/-- Orthogonality of `opFEp` and `eLambdaCleared` in both orders over `[CommRing R]`. -/
theorem opFEp_orthogonal_eLambdaCleared {q qi : R} (hqi : q * qi = 1) :
    opFEp q qi * eLambdaCleared q qi = 0 ∧
      eLambdaCleared q qi * opFEp q qi = 0 := by
  constructor
  · ext <;> simp [opFEp, eLambdaCleared, opA1] <;>
      first | ring1 | (linear_combination qi * hqi; done) | (linear_combination hqi; done) |
        (linear_combination q * hqi; done) | grind
  · ext <;> simp [opFEp, eLambdaCleared, opA1] <;>
      first | ring1 | (linear_combination qi * hqi; done) | (linear_combination hqi; done) |
        (linear_combination q * hqi; done) | grind

/-- Quasi-idempotency of `opFEp`: `opFEp² = [3]_q · opFEp`. -/
theorem opFEp_mul_self {q qi : R} (hqi : q * qi = 1) :
    opFEp q qi * opFEp q qi = Op3.smul (qInt3 q qi) (opFEp q qi) := by
  have hqi2 : q ^ 2 * qi ^ 2 = 1 := by linear_combination (q * qi + 1) * hqi
  ext <;> simp [opFEp, qInt3] <;>
    first | ring1 | (linear_combination (qi ^ 2 - 1) * hqi2 - qi ^ 2 * hqi; done) |
      (linear_combination -qi * hqi2 - qi * hqi; done) |
      (linear_combination -hqi2 - hqi; done) |
      (linear_combination -q * hqi2 - q * hqi; done) |
      (linear_combination (q ^ 2 - 1) * hqi2 - q ^ 2 * hqi; done) | grind

/-- **Complete Cleared `[CommRing R]` `Λ–Σ⁰` Sub-Projector Resolution (`eLambda_eSigma0_commRing_resolution`):**
Over every `[CommRing R]` with `q * qi = 1`:
1. Mutual orthogonality: `eLambdaCleared * eSigma0Cleared = 0` and `eSigma0Cleared * eLambdaCleared = 0`;
2. Quasi-idempotency: `eSigma0Cleared² = ([2]_q [3]_q) · eSigma0Cleared`;
3. Cleared rank-1 trace: `(eSigma0Cleared).trace = [2]_q [3]_q`;
4. Opposite `(1, 2)` crossing eigenvalues on `opA1`:
   `eLambdaCleared * opA1 = (-qi) · eLambdaCleared` and `eSigma0Cleared * opA1 = q · eSigma0Cleared`;
5. Cleared Convention-D `A₂` traces (`z_D = q³ / (q² + 1)` and `-1 / (q (q² + 1))`):
   `(eLambdaCleared * opA2).trace = q²` (so `(q² + 1) · (eLambdaCleared * opA2).trace = [2]_q · q³`)
   and `q² * (eSigma0Cleared * opA2).trace = -qInt3 q qi`! -/
theorem eLambda_eSigma0_commRing_resolution {q qi : R} (hqi : q * qi = 1) :
    eLambdaCleared q qi * eSigma0Cleared q qi = 0 ∧
      eSigma0Cleared q qi * eLambdaCleared q qi = 0 ∧
      eSigma0Cleared q qi * eSigma0Cleared q qi =
        Op3.smul (qInt2 q qi * qInt3 q qi) (eSigma0Cleared q qi) ∧
      (eSigma0Cleared q qi).trace = qInt2 q qi * qInt3 q qi ∧
      eLambdaCleared q qi * opA1 q qi = Op3.smul (-qi) (eLambdaCleared q qi) ∧
      eSigma0Cleared q qi * opA1 q qi = Op3.smul q (eSigma0Cleared q qi) ∧
      (eLambdaCleared q qi * opA2 q qi).trace = q ^ 2 ∧
      (q ^ 2 + 1) * (eLambdaCleared q qi * opA2 q qi).trace = qInt2 q qi * q ^ 3 ∧
      q ^ 2 * (eSigma0Cleared q qi * opA2 q qi).trace = -qInt3 q qi := by
  have hqi2 : q ^ 2 * qi ^ 2 = 1 := by linear_combination (q * qi + 1) * hqi
  have ⟨hfeL1, hfeL2⟩ := opFEp_orthogonal_eLambdaCleared hqi
  have hLsq := eLambdaCleared_mul_self hqi
  have hFEsq := opFEp_mul_self hqi
  have he21_L1 : e21pCleared q qi * eLambdaCleared q qi =
      Op3.smul (qInt3 q qi) (eLambdaCleared q qi) := by
    ext <;> simp [e21pCleared, eLambdaCleared, opFEp, opA1, qInt3] <;>
      first | ring1 | (linear_combination qi * hqi; done) | (linear_combination hqi; done) |
        (linear_combination q * hqi; done) | grind
  have he21_L2 : eLambdaCleared q qi * e21pCleared q qi =
      Op3.smul (qInt3 q qi) (eLambdaCleared q qi) := by
    ext <;> simp [e21pCleared, eLambdaCleared, opFEp, opA1, qInt3] <;>
      first | ring1 | (linear_combination qi * hqi; done) | (linear_combination hqi; done) |
        (linear_combination q * hqi; done) | grind
  have horth1 : eLambdaCleared q qi * eSigma0Cleared q qi = 0 := by
    unfold eSigma0Cleared
    have hsub :
        eLambdaCleared q qi *
            (Op3.smul (qInt2 q qi) (e21pCleared q qi) - Op3.smul (qInt3 q qi) (eLambdaCleared q qi)) =
          Op3.smul (qInt2 q qi) (eLambdaCleared q qi * e21pCleared q qi) -
            Op3.smul (qInt3 q qi) (eLambdaCleared q qi * eLambdaCleared q qi) := by
      ext <;> simp <;> ring
    rw [hsub, he21_L2, hLsq]
    ext <;> simp <;> ring
  have horth2 : eSigma0Cleared q qi * eLambdaCleared q qi = 0 := by
    unfold eSigma0Cleared
    have hsub :
        (Op3.smul (qInt2 q qi) (e21pCleared q qi) - Op3.smul (qInt3 q qi) (eLambdaCleared q qi)) *
            eLambdaCleared q qi =
          Op3.smul (qInt2 q qi) (e21pCleared q qi * eLambdaCleared q qi) -
            Op3.smul (qInt3 q qi) (eLambdaCleared q qi * eLambdaCleared q qi) := by
      ext <;> simp <;> ring
    rw [hsub, he21_L1, hLsq]
    ext <;> simp <;> ring
  have he21_sq : e21pCleared q qi * e21pCleared q qi =
      Op3.smul (qInt3 q qi) (e21pCleared q qi) := by
    have hexp :
        e21pCleared q qi * e21pCleared q qi =
          Op3.smul (qInt3 q qi * qInt3 q qi) 1 -
            Op3.smul (2 * qInt3 q qi) (opFEp q qi) +
            opFEp q qi * opFEp q qi := by
      unfold e21pCleared; ext <;> simp <;> ring
    rw [hexp, hFEsq]
    unfold e21pCleared; ext <;> simp <;> ring
  have hSsq :
      eSigma0Cleared q qi * eSigma0Cleared q qi =
        Op3.smul (qInt2 q qi * qInt3 q qi) (eSigma0Cleared q qi) := by
    have hexp :
        eSigma0Cleared q qi * eSigma0Cleared q qi =
          Op3.smul (qInt2 q qi) (eSigma0Cleared q qi * e21pCleared q qi) -
            Op3.smul (qInt3 q qi) (eSigma0Cleared q qi * eLambdaCleared q qi) := by
      conv_lhs => rhs; unfold eSigma0Cleared
      ext <;> simp <;> ring
    rw [hexp, horth2]
    have hexp2 :
        eSigma0Cleared q qi * e21pCleared q qi =
          Op3.smul (qInt2 q qi) (e21pCleared q qi * e21pCleared q qi) -
            Op3.smul (qInt3 q qi) (eLambdaCleared q qi * e21pCleared q qi) := by
      unfold eSigma0Cleared; ext <;> simp <;> ring
    rw [hexp2, he21_sq, he21_L2]
    unfold eSigma0Cleared; ext <;> simp <;> ring
  have htrS : (eSigma0Cleared q qi).trace = qInt2 q qi * qInt3 q qi := by
    unfold eSigma0Cleared e21pCleared eLambdaCleared opFEp opA1 qInt2 qInt3 Op3.trace
    simp; try ring
  have hLA1 : eLambdaCleared q qi * opA1 q qi = Op3.smul (-qi) (eLambdaCleared q qi) := by
    ext <;> simp [eLambdaCleared, opA1] <;> first | ring1 | (linear_combination hqi; done) | grind
  have hFEA1 : opFEp q qi * opA1 q qi = Op3.smul q (opFEp q qi) := by
    ext <;> simp [opFEp, opA1] <;>
      first | ring1 | (linear_combination -qi * hqi; done) | (linear_combination -hqi; done) |
        (linear_combination -q * hqi; done) | grind
  have hSA1 : eSigma0Cleared q qi * opA1 q qi = Op3.smul q (eSigma0Cleared q qi) := by
    have hdiff :
        eSigma0Cleared q qi * opA1 q qi - Op3.smul q (eSigma0Cleared q qi) =
          Op3.smul (qInt3 q qi)
            (Op3.smul (qInt2 q qi) (opA1 q qi) - Op3.smul (q * qInt2 q qi) 1 -
              eLambdaCleared q qi * opA1 q qi + Op3.smul q (eLambdaCleared q qi)) -
            Op3.smul (qInt2 q qi) (opFEp q qi * opA1 q qi - Op3.smul q (opFEp q qi)) := by
      unfold eSigma0Cleared e21pCleared; ext <;> simp <;> ring
    have hzero_fe : opFEp q qi * opA1 q qi - Op3.smul q (opFEp q qi) = 0 := by
      rw [hFEA1]; ext <;> simp
    have hzero_L :
        Op3.smul (qInt2 q qi) (opA1 q qi) - Op3.smul (q * qInt2 q qi) 1 -
            eLambdaCleared q qi * opA1 q qi + Op3.smul q (eLambdaCleared q qi) = 0 := by
      rw [hLA1]
      unfold eLambdaCleared qInt2
      ext <;> simp <;> ring
    rw [hzero_fe, hzero_L] at hdiff
    have hd0 : eSigma0Cleared q qi * opA1 q qi - Op3.smul q (eSigma0Cleared q qi) = 0 := by
      rw [hdiff]; ext <;> simp
    ext <;> [exact sub_eq_zero.mp (congrArg Op3.a00 hd0);
      exact sub_eq_zero.mp (congrArg Op3.a01 hd0);
      exact sub_eq_zero.mp (congrArg Op3.a02 hd0);
      exact sub_eq_zero.mp (congrArg Op3.a10 hd0);
      exact sub_eq_zero.mp (congrArg Op3.a11 hd0);
      exact sub_eq_zero.mp (congrArg Op3.a12 hd0);
      exact sub_eq_zero.mp (congrArg Op3.a20 hd0);
      exact sub_eq_zero.mp (congrArg Op3.a21 hd0);
      exact sub_eq_zero.mp (congrArg Op3.a22 hd0)]
  have hLA2 : (eLambdaCleared q qi * opA2 q qi).trace = q ^ 2 := by
    unfold eLambdaCleared opA1 opA2 Op3.trace
    simp; try ring
  have hLA2_zD : (q ^ 2 + 1) * (eLambdaCleared q qi * opA2 q qi).trace = qInt2 q qi * q ^ 3 := by
    rw [hLA2]
    unfold qInt2
    linear_combination -(q ^ 2) * hqi
  have hSA2 : q ^ 2 * (eSigma0Cleared q qi * opA2 q qi).trace = -qInt3 q qi := by
    unfold eSigma0Cleared e21pCleared eLambdaCleared opFEp opA1 opA2 qInt2 qInt3 Op3.trace
    simp
    linear_combination (q ^ 2 * qi ^ 2 - q ^ 2 - q * qi ^ 3 - q * qi - qi ^ 2 - 1) * hqi
  exact ⟨horth1, horth2, hSsq, htrS, hLA1, hSA1, hLA2, hLA2_zD, hSA2⟩

end OuterOctetAndLambdaSigma

/-- Non-degeneracy witness over `ℚ` at `(q, qi) = (2, 1/2)`: all three individual connected
Borromean `V³` doublet splittings (`p - n`, `Σ⁺ - Σ⁻`, `Ξ⁰ - Ξ⁻`) are strictly non-zero while
their alternating Coleman–Glashow sum vanishes identically. -/
theorem borromeanV3_all_three_doublet_splittings_nonzero_at_two :
    threeTrConnBor_p (2 : ℚ) (1 / 2) - threeTrConnBor_n (2 : ℚ) (1 / 2) ≠ 0 ∧
      threeTrConnBor_SigmaPlus (2 : ℚ) (1 / 2) - threeTrConnBor_SigmaMinus (2 : ℚ) (1 / 2) ≠ 0 ∧
      threeTrConnBor_XiZero (2 : ℚ) (1 / 2) - threeTrConnBor_XiMinus (2 : ℚ) (1 / 2) ≠ 0 := by
  have hqi : (2 : ℚ) * (1 / 2) = 1 := by norm_num
  have hp := trConnBor_p_sub_n hqi
  have hs := trConnBor_SigmaPlus_sub_SigmaMinus hqi
  have hx := trConnBor_XiZero_sub_XiMinus hqi
  refine ⟨?_, ?_, ?_⟩
  · intro h0; rw [h0, mul_zero] at hp; norm_num at hp
  · intro h0; rw [h0, mul_zero] at hs; norm_num at hs
  · intro h0; rw [h0, mul_zero] at hx; norm_num at hx

end QOU.Eightfold.USpinColemanGlashowLambdaSigma
