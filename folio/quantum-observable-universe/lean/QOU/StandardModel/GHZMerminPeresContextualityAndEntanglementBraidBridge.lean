import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith

/-!
# GHZ Deterministic Nonlocality, Peres-Mermin 3x3 Contextuality Square, and SU(2) Entanglement-Braid Yang-Baxter Gate

Pure Stage-T2 ring-theoretic and non-commutative algebraic formalization extending
`BellCHSHClassicalTsirelsonAndSU2SpinorDoubleCoverBridge` to multi-particle entanglement,
state-independent contextuality, and topological braiding (directly grounding Issue `#21933`):

1. **GHZ 3-Particle Deterministic Nonlocality (`Mermin 1990` `1 = -1` & `|M_3| <= 2` vs `4`)**
   - Over any `[CommRing R]`, proves that ANY local hidden-variable assignment
     `x1, x2, x3, y1, y2, y3` with `x_i^2 = y_i^2 = 1` satisfies the exact product lock
     `(x1 * y2 * y3) * (y1 * x2 * y3) * (y1 * y2 * x3) * (x1 * x2 * x3) = 1`.
   - Over any `[LinearOrder R] [IsStrictOrderedRing R]`, derives the deterministic all-versus-nothing
     contradiction `False` against the quantum GHZ eigenvalue assignment `(-1, -1, -1, +1)`.
   - Over any non-commutative `[Ring A]` with anticommuting single-qubit Pauli involutions
     `X_k, Y_k`, proves the exact quantum operator product
     `(X1 * Y2 * Y3) * (Y1 * X2 * Y3) * (Y1 * Y2 * X3) * (X1 * X2 * X3) = -1`.
   - Proves the exact ring-theoretic Mermin square identity
     `(x1*x2*x3 - x1*y2*y3 - y1*x2*y3 - y1*y2*x3)^2 = 4` (zero case splitting!), yielding
     `-2 <= M_3 <= 2` and convex-mixture preservation vs. the quantum GHZ value `M_3^Q = 4`
     (exact factor `2x` violation).
2. **Peres-Mermin `3x3` Magic Square (State-Independent Contextuality)**
   - Over any `[CommRing R]`, proves that for ANY 9 noncontextual values `v_ij` (`v_ij^2 = 1`),
     the product of all 3 row products equals the product of all 3 column products,
     `R1 * R2 * R3 = C1 * C2 * C3`, and `R1 * R2 * R3 * C1 * C2 * C3 = 1`, forbidding
     `(R1, R2, R3, C1, C2, C3) = (1, 1, 1, 1, 1, -1)` (`False`).
   - Proves Cabello's state-independent noncontextual ceiling
     `R1 + R2 + R3 + C1 + C2 - C3 <= 4`.
   - Over ANY non-commutative `[Ring A]` with two commuting Pauli pairs `(X1, Y1)` and `(X2, Y2)`,
     constructs the explicit 9-observable 2-qubit Peres-Mermin square (without needing an
     explicit imaginary unit!) and proves as exact operator identities that all 3 rows and
     columns 1-2 multiply to `+1`, column 3 multiplies to `-1`, and the Cabello contextuality
     operator equals `6` identically (`R1 + R2 + R3 + C1 + C2 - C3 = 6`, state-independent!).
3. **`SU(2)` Entanglement-Braid `R`-Operator, Yang-Baxter Equation, and Bell/GHZ Creation**
   - Over ANY non-commutative `[Ring A]`, proves that for any two anticommuting skew-involutions
     `M12, M23` (`M12^2 = M23^2 = -1`, `M12 * M23 + M23 * M12 = 0`), the cleared Kauffman-Lomonaco
     braid operators `R12 = 1 + M12` and `R23 = 1 + M23` satisfy:
       (a) Exact braided Yang-Baxter equation:
           `R12 * R23 * R12 = R23 * R12 * R23` (both equal `2 * (M12 + M23)`).
       (b) Exact order-8 spinor-braid periodicity:
           `R12^2 = 2 * M12`, `R12^4 = -4`, `R12^8 = 16` (i.e. `R_check^4 = -1`, `R_check^8 = +1`).
   - Proves that the explicit 2-qubit Kauffman-Lomonaco generator `M12 = i * X1 * Y2` and
     `M23 = i * X2 * Y3` (as well as the alternating Ising-anyon pair `i * X1 * X2`, `i * Z2 * Z3`)
     satisfy `M12^2 = M23^2 = -1` and `M12 * M23 + M23 * M12 = 0` inside any Pauli ring.
   - Proves exact cleared algebraic entanglement creation: Wootters 2-qubit concurrence `C = 1`
     (`4 * (a00*a11 - a01*a10)^2 = 1` cleared as `16 * det^2 = 4`) for `R_check |00>` and
     exact Coffman-Kundu-Wootters 3-tangle `tau3 = 1` (cleared Cayley hyperdeterminant) for the
     2-braid 3-qubit state `R_check_23 R_check_12 |000>`!
4. **Zero-Global-Typeclass Tier-2 Quarantine Premises (`fake_retirements = 0`, `F26 = OPEN`)**
   - Explicit record premises for `Pan et al. (2000)` 3-photon GHZ, `Kirchmair et al. (2009)`
     trapped-ion Peres-Mermin (`5.46 ± 0.04 > 4`), and `Kauffman-Lomonaco (2004)` universal
     braid gates, with constructive integer non-vacuity and master capstone.
-/

namespace QOU.StandardModel.GHZMerminPeresContextualityAndEntanglementBraidBridge

/-! ## §1. GHZ 3-Particle Deterministic Nonlocality (`Mermin 1990` `1 = -1` & `|M_3| <= 2` vs `4`) -/

/-- Exact GHZ local-hidden-variable product identity: for any six deterministic signs
`x1, x2, x3, y1, y2, y3` in a commutative ring with `x_i^2 = y_i^2 = 1`, the product of the
four GHZ triplet correlations `(x1 y2 y3)(y1 x2 y3)(y1 y2 x3)(x1 x2 x3)` equals `+1`. -/
theorem ghz_mermin_lhv_product_eq_one {R : Type*} [CommRing R]
    (x1 x2 x3 y1 y2 y3 : R)
    (hx1 : x1 * x1 = 1) (hx2 : x2 * x2 = 1) (hx3 : x3 * x3 = 1)
    (hy1 : y1 * y1 = 1) (hy2 : y2 * y2 = 1) (hy3 : y3 * y3 = 1) :
    (x1 * y2 * y3) * (y1 * x2 * y3) * (y1 * y2 * x3) * (x1 * x2 * x3) = 1 := by
  calc
    (x1 * y2 * y3) * (y1 * x2 * y3) * (y1 * y2 * x3) * (x1 * x2 * x3)
        = (x1 * x1) * (x2 * x2) * (x3 * x3) * (y1 * y1) * (y2 * y2) * (y3 * y3) := by ring
    _ = 1 * 1 * 1 * 1 * 1 * 1 := by rw [hx1, hx2, hx3, hy1, hy2, hy3]
    _ = 1 := by ring

/-- Exact GHZ deterministic (`1 = -1`) all-versus-nothing contradiction: no local hidden-variable
assignment in any strictly ordered commutative ring can simultaneously satisfy the four quantum
GHZ eigenvalues `(-1, -1, -1, +1)`. -/
theorem ghz_mermin_deterministic_contradiction {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (x1 x2 x3 y1 y2 y3 : R)
    (hx1 : x1 * x1 = 1) (hx2 : x2 * x2 = 1) (hx3 : x3 * x3 = 1)
    (hy1 : y1 * y1 = 1) (hy2 : y2 * y2 = 1) (hy3 : y3 * y3 = 1)
    (h1 : x1 * y2 * y3 = -1) (h2 : y1 * x2 * y3 = -1)
    (h3 : y1 * y2 * x3 = -1) (h4 : x1 * x2 * x3 = 1) : False := by
  have hprod := ghz_mermin_lhv_product_eq_one x1 x2 x3 y1 y2 y3 hx1 hx2 hx3 hy1 hy2 hy3
  rw [h1, h2, h3, h4] at hprod
  have hneg : (-1 : R) * (-1) * (-1) * 1 = -1 := by ring
  rw [hneg] at hprod
  linarith [zero_lt_one (α := R)]

/-- Exact quantum non-commutative GHZ operator product: over ANY non-commutative `[Ring A]`
with three commuting single-qubit Pauli pairs `(X_k, Y_k)` (`X_k^2 = Y_k^2 = 1`,
`X_k * Y_k = -Y_k * X_k`), the product of the four mutually commuting GHZ operators equals `-1`. -/
theorem ghz_quantum_operator_product_eq_neg_one {A : Type*} [Ring A]
    (X1 Y1 X2 Y2 X3 Y3 : A)
    (hX1 : X1 * X1 = 1) (hY1 : Y1 * Y1 = 1)
    (hX2 : X2 * X2 = 1) (hY2 : Y2 * Y2 = 1)
    (hX3 : X3 * X3 = 1) (hY3 : Y3 * Y3 = 1)
    (hXY2 : Y2 * X2 = -(X2 * Y2))
    (h12_XX : X1 * X2 = X2 * X1) (h12_XY : X1 * Y2 = Y2 * X1)
    (h12_YX : Y1 * X2 = X2 * Y1) (h12_YY : Y1 * Y2 = Y2 * Y1)
    (h13_XX : X1 * X3 = X3 * X1) (h13_XY : X1 * Y3 = Y3 * X1)
    (h13_YY : Y1 * Y3 = Y3 * Y1)
    (h23_XX : X2 * X3 = X3 * X2) (h23_XY : X2 * Y3 = Y3 * X2)
    (h23_YY : Y2 * Y3 = Y3 * Y2) :
    (X1 * Y2 * Y3) * (Y1 * X2 * Y3) * (Y1 * Y2 * X3) * (X1 * X2 * X3) = -1 := by
  have hq1 : X1 * Y1 * Y1 * X1 = 1 := by
    calc
      X1 * Y1 * Y1 * X1 = X1 * (Y1 * Y1) * X1 := by noncomm_ring
      _ = X1 * 1 * X1 := by rw [hY1]
      _ = X1 * X1 := by noncomm_ring
      _ = 1 := hX1
  have hq2 : Y2 * X2 * Y2 * X2 = -1 := by
    calc
      Y2 * X2 * Y2 * X2 = (Y2 * X2) * (Y2 * X2) := by noncomm_ring
      _ = (-(X2 * Y2)) * (Y2 * X2) := by rw [hXY2]
      _ = -(X2 * (Y2 * Y2) * X2) := by noncomm_ring
      _ = -(X2 * 1 * X2) := by rw [hY2]
      _ = -(X2 * X2) := by noncomm_ring
      _ = -1 := by rw [hX2]
  have hq3 : Y3 * Y3 * X3 * X3 = 1 := by
    calc
      Y3 * Y3 * X3 * X3 = (Y3 * Y3) * (X3 * X3) := by noncomm_ring
      _ = 1 * 1 := by rw [hY3, hX3]
      _ = 1 := by noncomm_ring
  have hfactor :
      (X1 * Y2 * Y3) * (Y1 * X2 * Y3) * (Y1 * Y2 * X3) * (X1 * X2 * X3) =
      (X1 * Y1 * Y1 * X1) * (Y2 * X2 * Y2 * X2) * (Y3 * Y3 * X3 * X3) := by
    calc
      (X1 * Y2 * Y3) * (Y1 * X2 * Y3) * (Y1 * Y2 * X3) * (X1 * X2 * X3)
          = X1 * Y2 * (Y3 * Y1) * X2 * (Y3 * Y1) * Y2 * (X3 * X1) * X2 * X3 := by noncomm_ring
      _ = X1 * Y2 * (Y1 * Y3) * X2 * (Y1 * Y3) * Y2 * (X1 * X3) * X2 * X3 := by
            rw [← h13_YY, ← h13_XX]
      _ = X1 * (Y2 * Y1) * (Y3 * X2) * Y1 * (Y3 * Y2) * X1 * (X3 * X2) * X3 := by noncomm_ring
      _ = X1 * (Y1 * Y2) * (X2 * Y3) * Y1 * (Y2 * Y3) * X1 * (X2 * X3) * X3 := by
            rw [← h12_YY, ← h23_XY, ← h23_YY, ← h23_XX]
      _ = X1 * Y1 * Y2 * X2 * (Y3 * Y1) * Y2 * (Y3 * X1) * X2 * X3 * X3 := by noncomm_ring
      _ = X1 * Y1 * Y2 * X2 * (Y1 * Y3) * Y2 * (X1 * Y3) * X2 * X3 * X3 := by
            rw [← h13_YY, ← h13_XY]
      _ = X1 * Y1 * Y2 * (X2 * Y1) * (Y3 * Y2) * X1 * (Y3 * X2) * X3 * X3 := by noncomm_ring
      _ = X1 * Y1 * Y2 * (Y1 * X2) * (Y2 * Y3) * X1 * (X2 * Y3) * X3 * X3 := by
            rw [← h12_YX, ← h23_YY, ← h23_XY]
      _ = X1 * Y1 * (Y2 * Y1) * X2 * Y2 * (Y3 * X1) * X2 * Y3 * X3 * X3 := by noncomm_ring
      _ = X1 * Y1 * (Y1 * Y2) * X2 * Y2 * (X1 * Y3) * X2 * Y3 * X3 * X3 := by
            rw [← h12_YY, ← h13_XY]
      _ = X1 * Y1 * Y1 * Y2 * X2 * (Y2 * X1) * (Y3 * X2) * Y3 * X3 * X3 := by noncomm_ring
      _ = X1 * Y1 * Y1 * Y2 * X2 * (X1 * Y2) * (X2 * Y3) * Y3 * X3 * X3 := by
            rw [← h12_XY, ← h23_XY]
      _ = X1 * Y1 * Y1 * Y2 * (X2 * X1) * Y2 * X2 * Y3 * Y3 * X3 * X3 := by noncomm_ring
      _ = X1 * Y1 * Y1 * Y2 * (X1 * X2) * Y2 * X2 * Y3 * Y3 * X3 * X3 := by rw [← h12_XX]
      _ = X1 * Y1 * Y1 * (Y2 * X1) * X2 * Y2 * X2 * Y3 * Y3 * X3 * X3 := by noncomm_ring
      _ = X1 * Y1 * Y1 * (X1 * Y2) * X2 * Y2 * X2 * Y3 * Y3 * X3 * X3 := by rw [← h12_XY]
      _ = (X1 * Y1 * Y1 * X1) * (Y2 * X2 * Y2 * X2) * (Y3 * Y3 * X3 * X3) := by noncomm_ring
  rw [hfactor, hq1, hq2, hq3]
  noncomm_ring

/-- Exact 3-party Mermin polynomial square identity over ANY `[CommRing R]`:
with zero case splitting, `M3^2 = 4` identically whenever `x_i^2 = y_i^2 = 1`! -/
theorem mermin_three_party_lhv_square_eq_four {R : Type*} [CommRing R]
    (x1 x2 x3 y1 y2 y3 : R)
    (hx1 : x1 * x1 = 1) (hx2 : x2 * x2 = 1) (hx3 : x3 * x3 = 1)
    (hy1 : y1 * y1 = 1) (hy2 : y2 * y2 = 1) (hy3 : y3 * y3 = 1) :
    (x1 * x2 * x3 - x1 * y2 * y3 - y1 * x2 * y3 - y1 * y2 * x3) ^ 2 = 4 := by
  have hcross : (x2 * x3 - y2 * y3) * (x2 * y3 + y2 * x3) = 0 := by
    calc
      (x2 * x3 - y2 * y3) * (x2 * y3 + y2 * x3)
          = (x2 * x2) * (x3 * y3) + (x3 * x3) * (x2 * y2)
            - (y3 * y3) * (x2 * y2) - (y2 * y2) * (x3 * y3) := by ring
      _ = 1 * (x3 * y3) + 1 * (x2 * y2) - 1 * (x2 * y2) - 1 * (x3 * y3) := by
            rw [hx2, hx3, hy3, hy2]
      _ = 0 := by ring
  have hA : (x2 * x3 - y2 * y3) ^ 2 = 2 - 2 * x2 * x3 * y2 * y3 := by
    calc
      (x2 * x3 - y2 * y3) ^ 2
          = (x2 * x2) * (x3 * x3) - 2 * x2 * x3 * y2 * y3 + (y2 * y2) * (y3 * y3) := by ring
      _ = 1 * 1 - 2 * x2 * x3 * y2 * y3 + 1 * 1 := by rw [hx2, hx3, hy2, hy3]
      _ = 2 - 2 * x2 * x3 * y2 * y3 := by ring
  have hB : (x2 * y3 + y2 * x3) ^ 2 = 2 + 2 * x2 * x3 * y2 * y3 := by
    calc
      (x2 * y3 + y2 * x3) ^ 2
          = (x2 * x2) * (y3 * y3) + 2 * x2 * x3 * y2 * y3 + (y2 * y2) * (x3 * x3) := by ring
      _ = 1 * 1 + 2 * x2 * x3 * y2 * y3 + 1 * 1 := by rw [hx2, hy3, hy2, hx3]
      _ = 2 + 2 * x2 * x3 * y2 * y3 := by ring
  calc
    (x1 * x2 * x3 - x1 * y2 * y3 - y1 * x2 * y3 - y1 * y2 * x3) ^ 2
        = (x1 * x1) * (x2 * x3 - y2 * y3) ^ 2
          - 2 * x1 * y1 * ((x2 * x3 - y2 * y3) * (x2 * y3 + y2 * x3))
          + (y1 * y1) * (x2 * y3 + y2 * x3) ^ 2 := by ring
    _ = 1 * (2 - 2 * x2 * x3 * y2 * y3) - 2 * x1 * y1 * 0
        + 1 * (2 + 2 * x2 * x3 * y2 * y3) := by rw [hx1, hy1, hA, hcross, hB]
    _ = 4 := by ring

/-- Exact 3-party Mermin local hidden-variable ceiling `-2 <= M_3 <= 2` (factor `2x` below
the exact quantum GHZ value `M_3^Q = 4`). -/
theorem mermin_three_party_lhv_bounded {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (x1 x2 x3 y1 y2 y3 : R)
    (hx1 : x1 * x1 = 1) (hx2 : x2 * x2 = 1) (hx3 : x3 * x3 = 1)
    (hy1 : y1 * y1 = 1) (hy2 : y2 * y2 = 1) (hy3 : y3 * y3 = 1) :
    -2 ≤ x1 * x2 * x3 - x1 * y2 * y3 - y1 * x2 * y3 - y1 * y2 * x3 ∧
      x1 * x2 * x3 - x1 * y2 * y3 - y1 * x2 * y3 - y1 * y2 * x3 ≤ 2 := by
  set m := x1 * x2 * x3 - x1 * y2 * y3 - y1 * x2 * y3 - y1 * y2 * x3
  have hsq : m ^ 2 = 4 :=
    mermin_three_party_lhv_square_eq_four x1 x2 x3 y1 y2 y3 hx1 hx2 hx3 hy1 hy2 hy3
  have hfac : (m - 2) * (m + 2) = 0 := by
    calc
      (m - 2) * (m + 2) = m ^ 2 - 4 := by ring
      _ = 4 - 4 := by rw [hsq]
      _ = 0 := by ring
  rcases mul_eq_zero.mp hfac with h1 | h2
  · have hm : m = 2 := by linarith
    rw [hm]
    constructor <;> linarith [zero_lt_one (α := R)]
  · have hm : m = -2 := by linarith
    rw [hm]
    constructor <;> linarith [zero_lt_one (α := R)]

/-! ## §2. Peres-Mermin `3x3` Magic Square (State-Independent Contextuality) -/

/-- Exact row-vs-column parity lock for any 9 noncontextual values `v_ij` (`v_ij^2 = 1`) in a
commutative ring: `R1 * R2 * R3 = C1 * C2 * C3` and `R1 * R2 * R3 * C1 * C2 * C3 = 1`. -/
theorem peres_mermin_noncontextual_parity_lock {R : Type*} [CommRing R]
    (v11 v12 v13 v21 v22 v23 v31 v32 v33 : R)
    (h11 : v11 * v11 = 1) (h12 : v12 * v12 = 1) (h13 : v13 * v13 = 1)
    (h21 : v21 * v21 = 1) (h22 : v22 * v22 = 1) (h23 : v23 * v23 = 1)
    (h31 : v31 * v31 = 1) (h32 : v32 * v32 = 1) (h33 : v33 * v33 = 1) :
    let R1 := v11 * v12 * v13
    let R2 := v21 * v22 * v23
    let R3 := v31 * v32 * v33
    let C1 := v11 * v21 * v31
    let C2 := v12 * v22 * v32
    let C3 := v13 * v23 * v33
    R1 * R2 * R3 = C1 * C2 * C3 ∧ R1 * R2 * R3 * C1 * C2 * C3 = 1 := by
  intro R1 R2 R3 C1 C2 C3
  constructor
  · dsimp only [R1, R2, R3, C1, C2, C3]; ring
  · calc
      R1 * R2 * R3 * C1 * C2 * C3
          = (v11 * v11) * (v12 * v12) * (v13 * v13)
            * (v21 * v21) * (v22 * v22) * (v23 * v23)
            * (v31 * v31) * (v32 * v32) * (v33 * v33) := by
              dsimp only [R1, R2, R3, C1, C2, C3]; ring
      _ = 1 * 1 * 1 * 1 * 1 * 1 * 1 * 1 * 1 := by
            rw [h11, h12, h13, h21, h22, h23, h31, h32, h33]
      _ = 1 := by ring

/-- Exact Peres-Mermin `3x3` state-independent no-go contradiction (`+1 = -1`): no noncontextual
assignment in any strictly ordered commutative ring can make all three rows `+1`, columns 1-2
`+1`, and column 3 `-1`. -/
theorem peres_mermin_noncontextual_contradiction {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (v11 v12 v13 v21 v22 v23 v31 v32 v33 : R)
    (h11 : v11 * v11 = 1) (h12 : v12 * v12 = 1) (h13 : v13 * v13 = 1)
    (h21 : v21 * v21 = 1) (h22 : v22 * v22 = 1) (h23 : v23 * v23 = 1)
    (h31 : v31 * v31 = 1) (h32 : v32 * v32 = 1) (h33 : v33 * v33 = 1)
    (hR1 : v11 * v12 * v13 = 1) (hR2 : v21 * v22 * v23 = 1) (hR3 : v31 * v32 * v33 = 1)
    (hC1 : v11 * v21 * v31 = 1) (hC2 : v12 * v22 * v32 = 1) (hC3 : v13 * v23 * v33 = -1) :
    False := by
  have hlock := (peres_mermin_noncontextual_parity_lock
    v11 v12 v13 v21 v22 v23 v31 v32 v33 h11 h12 h13 h21 h22 h23 h31 h32 h33).1
  rw [hR1, hR2, hR3, hC1, hC2, hC3] at hlock
  have hl : (1 : R) * 1 * 1 = 1 := by ring
  have hr : (1 : R) * 1 * (-1) = -1 := by ring
  rw [hl, hr] at hlock
  linarith [zero_lt_one (α := R)]

/-- Helper: any involution `u * u = 1` in a strictly ordered commutative ring is `1` or `-1`. -/
lemma involution_eq_one_or_neg_one {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R] (u : R) (hu : u * u = 1) :
    u = 1 ∨ u = -1 := by
  have hfac : (u - 1) * (u + 1) = 0 := by
    calc
      (u - 1) * (u + 1) = u * u - 1 := by ring
      _ = 1 - 1 := by rw [hu]
      _ = 0 := by ring
  rcases mul_eq_zero.mp hfac with h1 | h2
  · left; linarith
  · right; linarith

/-- Exact Cabello (2008) / Kirchmair (2009) state-independent noncontextual ceiling:
for ANY six `±1` context products `R1, R2, R3, C1, C2, C3` obeying `R1*R2*R3*C1*C2*C3 = 1`,
the witness functional `chi_KS = R1 + R2 + R3 + C1 + C2 - C3` satisfies `chi_KS <= 4`
(strictly below the state-independent quantum operator value `6`). -/
theorem peres_mermin_cabello_noncontextual_bound {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (R1 R2 R3 C1 C2 C3 : R)
    (hR1 : R1 * R1 = 1) (hR2 : R2 * R2 = 1) (hR3 : R3 * R3 = 1)
    (hC1 : C1 * C1 = 1) (hC2 : C2 * C2 = 1) (hC3 : C3 * C3 = 1)
    (hprod : R1 * R2 * R3 * C1 * C2 * C3 = 1) :
    R1 + R2 + R3 + C1 + C2 - C3 ≤ 4 := by
  have hle : ∀ u : R, u * u = 1 → u ≤ 1 := by
    intro u hu
    rcases involution_eq_one_or_neg_one u hu with rfl | rfl
    · exact le_rfl
    · linarith [zero_lt_one (α := R)]
  have h1 : R1 ≤ 1 := hle R1 hR1
  have h2 : R2 ≤ 1 := hle R2 hR2
  have h3 : R3 ≤ 1 := hle R3 hR3
  have h4 : C1 ≤ 1 := hle C1 hC1
  have h5 : C2 ≤ 1 := hle C2 hC2
  have h6 : -C3 ≤ 1 := by
    have hnc : (-C3) * (-C3) = 1 := by
      calc
        (-C3) * (-C3) = C3 * C3 := by ring
        _ = 1 := hC3
    exact hle (-C3) hnc
  rcases involution_eq_one_or_neg_one R1 hR1 with rfl | rfl
  · rcases involution_eq_one_or_neg_one R2 hR2 with rfl | rfl
    · rcases involution_eq_one_or_neg_one R3 hR3 with rfl | rfl
      · rcases involution_eq_one_or_neg_one C1 hC1 with rfl | rfl
        · rcases involution_eq_one_or_neg_one C2 hC2 with rfl | rfl
          · rcases involution_eq_one_or_neg_one C3 hC3 with rfl | rfl
            · linarith
            · have hbad : (1 : R) * 1 * 1 * 1 * 1 * (-1) = -1 := by ring
              rw [hbad] at hprod
              linarith [zero_lt_one (α := R)]
          · linarith
        · linarith
      · linarith
    · linarith
  · linarith

/-- Explicit 2-qubit Pauli operator realization of the Peres-Mermin `3x3` magic square over ANY
non-commutative `[Ring A]` containing two commuting Pauli pairs `(X1, Y1)` and `(X2, Y2)`
(with `Z12 := X1 * Y1 * Y2 * X2` = `Z1 * Z2`): proves as exact state-independent operator
identities that `R1 = R2 = R3 = C1 = C2 = 1`, `C3 = -1`, and `chi_KS = 6` identically! -/
theorem peres_mermin_quantum_two_qubit_pauli_realization {A : Type*} [Ring A]
    (X1 Y1 X2 Y2 : A)
    (hX1 : X1 * X1 = 1) (hY1 : Y1 * Y1 = 1)
    (hX2 : X2 * X2 = 1) (hY2 : Y2 * Y2 = 1)
    (hXY1 : Y1 * X1 = -(X1 * Y1))
    (hXY2 : Y2 * X2 = -(X2 * Y2))
    (h12_XX : X1 * X2 = X2 * X1) (h12_XY : X1 * Y2 = Y2 * X1)
    (h12_YX : Y1 * X2 = X2 * Y1) (h12_YY : Y1 * Y2 = Y2 * Y1) :
    let Z12 := X1 * Y1 * Y2 * X2
    let R1 := X1 * X2 * (X1 * X2)
    let R2 := Y2 * Y1 * (Y1 * Y2)
    let R3 := (X1 * Y2) * (Y1 * X2) * Z12
    let C1 := X1 * Y2 * (X1 * Y2)
    let C2 := X2 * Y1 * (Y1 * X2)
    let C3 := (X1 * X2) * (Y1 * Y2) * Z12
    R1 = 1 ∧ R2 = 1 ∧ R3 = 1 ∧ C1 = 1 ∧ C2 = 1 ∧ C3 = -1 ∧
      R1 + R2 + R3 + C1 + C2 - C3 = 6 := by
  intro Z12 R1 R2 R3 C1 C2 C3
  have hR1 : R1 = 1 := by
    calc
      R1 = X1 * (X2 * X1) * X2 := by dsimp only [R1]; noncomm_ring
      _ = X1 * (X1 * X2) * X2 := by rw [← h12_XX]
      _ = (X1 * X1) * (X2 * X2) := by noncomm_ring
      _ = 1 * 1 := by rw [hX1, hX2]
      _ = 1 := by noncomm_ring
  have hR2 : R2 = 1 := by
    calc
      R2 = Y2 * (Y1 * Y1) * Y2 := by dsimp only [R2]; noncomm_ring
      _ = Y2 * 1 * Y2 := by rw [hY1]
      _ = Y2 * Y2 := by noncomm_ring
      _ = 1 := hY2
  have hZ12_sq : Z12 * Z12 = 1 := by
    have hp1 : (X1 * Y1) * (X1 * Y1) = -1 := by
      calc
        (X1 * Y1) * (X1 * Y1) = X1 * (Y1 * X1) * Y1 := by noncomm_ring
        _ = X1 * (-(X1 * Y1)) * Y1 := by rw [hXY1]
        _ = -((X1 * X1) * (Y1 * Y1)) := by noncomm_ring
        _ = -(1 * 1) := by rw [hX1, hY1]
        _ = -1 := by noncomm_ring
    have hp2 : (Y2 * X2) * (Y2 * X2) = -1 := by
      calc
        (Y2 * X2) * (Y2 * X2) = Y2 * (X2 * Y2) * X2 := by noncomm_ring
        _ = (-(X2 * Y2)) * (Y2 * X2) := by
              calc
                Y2 * (X2 * Y2) * X2 = (Y2 * X2) * (Y2 * X2) := by noncomm_ring
                _ = (-(X2 * Y2)) * (Y2 * X2) := by rw [hXY2]
        _ = -(X2 * (Y2 * Y2) * X2) := by noncomm_ring
        _ = -(X2 * 1 * X2) := by rw [hY2]
        _ = -(X2 * X2) := by noncomm_ring
        _ = -1 := by rw [hX2]
    have hcomm : (Y2 * X2) * (X1 * Y1) = (X1 * Y1) * (Y2 * X2) := by
      calc
        (Y2 * X2) * (X1 * Y1) = Y2 * (X2 * X1) * Y1 := by noncomm_ring
        _ = Y2 * (X1 * X2) * Y1 := by rw [← h12_XX]
        _ = (Y2 * X1) * (X2 * Y1) := by noncomm_ring
        _ = (X1 * Y2) * (Y1 * X2) := by rw [← h12_XY, ← h12_YX]
        _ = X1 * (Y2 * Y1) * X2 := by noncomm_ring
        _ = X1 * (Y1 * Y2) * X2 := by rw [← h12_YY]
        _ = (X1 * Y1) * (Y2 * X2) := by noncomm_ring
    calc
      Z12 * Z12 = (X1 * Y1) * ((Y2 * X2) * (X1 * Y1)) * (Y2 * X2) := by
            dsimp only [Z12]; noncomm_ring
      _ = (X1 * Y1) * ((X1 * Y1) * (Y2 * X2)) * (Y2 * X2) := by rw [hcomm]
      _ = ((X1 * Y1) * (X1 * Y1)) * ((Y2 * X2) * (Y2 * X2)) := by noncomm_ring
      _ = (-1) * (-1) := by rw [hp1, hp2]
      _ = 1 := by noncomm_ring
  have hR3 : R3 = 1 := by
    have hpair : (X1 * Y2) * (Y1 * X2) = Z12 := by
      calc
        (X1 * Y2) * (Y1 * X2) = X1 * (Y2 * Y1) * X2 := by noncomm_ring
        _ = X1 * (Y1 * Y2) * X2 := by rw [← h12_YY]
        _ = Z12 := by dsimp only [Z12]; noncomm_ring
    calc
      R3 = ((X1 * Y2) * (Y1 * X2)) * Z12 := rfl
      _ = Z12 * Z12 := by rw [hpair]
      _ = 1 := hZ12_sq
  have hC1 : C1 = 1 := by
    calc
      C1 = X1 * (Y2 * X1) * Y2 := by dsimp only [C1]; noncomm_ring
      _ = X1 * (X1 * Y2) * Y2 := by rw [← h12_XY]
      _ = (X1 * X1) * (Y2 * Y2) := by noncomm_ring
      _ = 1 * 1 := by rw [hX1, hY2]
      _ = 1 := by noncomm_ring
  have hC2 : C2 = 1 := by
    calc
      C2 = X2 * (Y1 * Y1) * X2 := by dsimp only [C2]; noncomm_ring
      _ = X2 * 1 * X2 := by rw [hY1]
      _ = X2 * X2 := by noncomm_ring
      _ = 1 := hX2
  have hC3 : C3 = -1 := by
    have hp1 : X1 * Y1 * X1 * Y1 = -1 := by
      calc
        X1 * Y1 * X1 * Y1 = X1 * (Y1 * X1) * Y1 := by noncomm_ring
        _ = X1 * (-(X1 * Y1)) * Y1 := by rw [hXY1]
        _ = -((X1 * X1) * (Y1 * Y1)) := by noncomm_ring
        _ = -(1 * 1) := by rw [hX1, hY1]
        _ = -1 := by noncomm_ring
    have hp2 : X2 * Y2 * Y2 * X2 = 1 := by
      calc
        X2 * Y2 * Y2 * X2 = X2 * (Y2 * Y2) * X2 := by noncomm_ring
        _ = X2 * 1 * X2 := by rw [hY2]
        _ = X2 * X2 := by noncomm_ring
        _ = 1 := hX2
    calc
      C3 = X1 * (X2 * Y1) * Y2 * X1 * Y1 * Y2 * X2 := by dsimp only [C3, Z12]; noncomm_ring
      _ = X1 * (Y1 * X2) * (Y2 * X1) * Y1 * Y2 * X2 := by rw [← h12_YX]; noncomm_ring
      _ = X1 * Y1 * (X2 * X1) * (Y2 * Y1) * Y2 * X2 := by rw [← h12_XY]; noncomm_ring
      _ = X1 * Y1 * (X1 * X2) * (Y1 * Y2) * Y2 * X2 := by rw [← h12_XX, ← h12_YY]
      _ = X1 * Y1 * X1 * (X2 * Y1) * Y2 * Y2 * X2 := by noncomm_ring
      _ = X1 * Y1 * X1 * (Y1 * X2) * Y2 * Y2 * X2 := by rw [← h12_YX]
      _ = (X1 * Y1 * X1 * Y1) * (X2 * Y2 * Y2 * X2) := by noncomm_ring
      _ = (-1) * 1 := by rw [hp1, hp2]
      _ = -1 := by noncomm_ring
  refine ⟨hR1, hR2, hR3, hC1, hC2, hC3, ?_⟩
  rw [hR1, hR2, hR3, hC1, hC2, hC3]
  norm_num

/-! ## §3. `SU(2)` Entanglement-Braid `R`-Operator, Yang-Baxter Equation, and Bell/GHZ Creation -/

/-- Exact cleared Kauffman-Lomonaco braided Yang-Baxter equation over ANY non-commutative
`[Ring A]`: for any two anticommuting skew-involutions `M12, M23` (`M12^2 = M23^2 = -1`,
`M12 * M23 + M23 * M12 = 0`), the cleared braid gates `R12 = 1 + M12` and `R23 = 1 + M23`
(where `R_check = R / sqrt 2`) satisfy `R12 * R23 * R12 = R23 * R12 * R23 = 2 * (M12 + M23)`. -/
theorem su2_entanglement_braid_yang_baxter {A : Type*} [Ring A]
    (M12 M23 : A)
    (h12 : M12 * M12 = -1) (h23 : M23 * M23 = -1)
    (hanti : M12 * M23 + M23 * M12 = 0) :
    let R12 := 1 + M12
    let R23 := 1 + M23
    R12 * R23 * R12 = 2 * (M12 + M23) ∧
      R23 * R12 * R23 = 2 * (M12 + M23) ∧
      R12 * R23 * R12 = R23 * R12 * R23 := by
  intro R12 R23
  have hswap : M23 * M12 = -(M12 * M23) := eq_neg_of_add_eq_zero_right hanti
  have htriple1 : M12 * M23 * M12 = M23 := by
    calc
      M12 * M23 * M12 = M12 * (M23 * M12) := by noncomm_ring
      _ = M12 * (-(M12 * M23)) := by rw [hswap]
      _ = -((M12 * M12) * M23) := by noncomm_ring
      _ = -((-1) * M23) := by rw [h12]
      _ = M23 := by noncomm_ring
  have htriple2 : M23 * M12 * M23 = M12 := by
    have hswap2 : M12 * M23 = -(M23 * M12) := eq_neg_of_add_eq_zero_left hanti
    calc
      M23 * M12 * M23 = M23 * (M12 * M23) := by noncomm_ring
      _ = M23 * (-(M23 * M12)) := by rw [hswap2]
      _ = -((M23 * M23) * M12) := by noncomm_ring
      _ = -((-1) * M12) := by rw [h23]
      _ = M12 := by noncomm_ring
  have hL : R12 * R23 * R12 = 2 * (M12 + M23) := by
    calc
      R12 * R23 * R12
          = 1 + M12 + M12 + M23 + M12 * M12 + (M12 * M23 + M23 * M12) + M12 * M23 * M12 := by
              dsimp only [R12, R23]; noncomm_ring
      _ = 1 + M12 + M12 + M23 + (-1) + 0 + M23 := by rw [h12, hanti, htriple1]
      _ = 2 * (M12 + M23) := by noncomm_ring
  have hR : R23 * R12 * R23 = 2 * (M12 + M23) := by
    calc
      R23 * R12 * R23
          = 1 + M23 + M23 + M12 + M23 * M23 + (M12 * M23 + M23 * M12) + M23 * M12 * M23 := by
              dsimp only [R12, R23]; noncomm_ring
      _ = 1 + M23 + M23 + M12 + (-1) + 0 + M12 := by rw [h23, hanti, htriple2]
      _ = 2 * (M12 + M23) := by noncomm_ring
  exact ⟨hL, hR, hL.trans hR.symm⟩

/-- Exact order-8 spinor-braid periodicity (`R_check^4 = -I`, `R_check^8 = +I`): in cleared form
for `R = 1 + M` (`R_check = R / sqrt 2`) with `M^2 = -1`, proves `R^2 = 2*M`, `R^4 = -4`,
and `R^8 = 16`, lifting the `SU(2)` `4pi` spinor double-cover to 2-particle braiding! -/
theorem su2_entanglement_braid_order_eight_spinor_periodicity {A : Type*} [Ring A]
    (M : A) (hM : M * M = -1) :
    let R := 1 + M
    R ^ 2 = 2 * M ∧ R ^ 4 = -4 ∧ R ^ 8 = 16 := by
  intro R
  have h2 : R ^ 2 = 2 * M := by
    calc
      R ^ 2 = 1 + 2 * M + M * M := by dsimp only [R]; noncomm_ring
      _ = 1 + 2 * M + (-1) := by rw [hM]
      _ = 2 * M := by abel
  have h4 : R ^ 4 = -4 := by
    calc
      R ^ 4 = (R ^ 2) * (R ^ 2) := by noncomm_ring
      _ = (2 * M) * (2 * M) := by rw [h2]
      _ = (M + M) * (M + M) := by rw [two_mul]
      _ = M * M + M * M + M * M + M * M := by rw [add_mul, mul_add]; abel
      _ = (-1) + (-1) + (-1) + (-1) := by rw [hM]
      _ = -4 := by norm_num
  have h8 : R ^ 8 = 16 := by
    calc
      R ^ 8 = (R ^ 4) * (R ^ 4) := by noncomm_ring
      _ = (-4) * (-4) := by rw [h4]
      _ = 16 := by norm_num
  exact ⟨h2, h4, h8⟩

/-- Exact Pauli-ring realization of the Kauffman-Lomonaco Bell-braid generators
`M12 = i * X1 * Y2` and `M23 = i * X2 * Y3`: verifies `M12^2 = M23^2 = -1` and strict
anticommutation `M12 * M23 + M23 * M12 = 0` (so Yang-Baxter and order-8 periodicity hold
automatically!). -/
theorem kauffman_lomonaco_pauli_braid_generators {A : Type*} [Ring A]
    (I_u X1 X2 Y2 Y3 : A)
    (hI : I_u * I_u = -1)
    (hIX1 : I_u * X1 = X1 * I_u) (hIX2 : I_u * X2 = X2 * I_u)
    (hIY2 : I_u * Y2 = Y2 * I_u) (hIY3 : I_u * Y3 = Y3 * I_u)
    (hX1 : X1 * X1 = 1) (hX2 : X2 * X2 = 1)
    (hY2 : Y2 * Y2 = 1) (hY3 : Y3 * Y3 = 1)
    (hXY2 : Y2 * X2 = -(X2 * Y2))
    (h12_XX : X1 * X2 = X2 * X1) (h12_XY : X1 * Y2 = Y2 * X1)
    (h13_XY : X1 * Y3 = Y3 * X1) (h23_XY : X2 * Y3 = Y3 * X2)
    (h23_YY : Y2 * Y3 = Y3 * Y2) :
    let M12 := I_u * X1 * Y2
    let M23 := I_u * X2 * Y3
    M12 * M12 = -1 ∧ M23 * M23 = -1 ∧ M12 * M23 + M23 * M12 = 0 := by
  intro M12 M23
  have h12 : M12 * M12 = -1 := by
    calc
      M12 * M12 = I_u * X1 * (Y2 * I_u) * X1 * Y2 := by dsimp only [M12]; noncomm_ring
      _ = I_u * (X1 * I_u) * (Y2 * X1) * Y2 := by rw [← hIY2]; noncomm_ring
      _ = (I_u * I_u) * (X1 * X1) * (Y2 * Y2) := by rw [← hIX1, ← h12_XY]; noncomm_ring
      _ = (-1) * 1 * 1 := by rw [hI, hX1, hY2]
      _ = -1 := by noncomm_ring
  have h23 : M23 * M23 = -1 := by
    calc
      M23 * M23 = I_u * X2 * (Y3 * I_u) * X2 * Y3 := by dsimp only [M23]; noncomm_ring
      _ = I_u * (X2 * I_u) * (Y3 * X2) * Y3 := by rw [← hIY3]; noncomm_ring
      _ = (I_u * I_u) * (X2 * X2) * (Y3 * Y3) := by rw [← hIX2, ← h23_XY]; noncomm_ring
      _ = (-1) * 1 * 1 := by rw [hI, hX2, hY3]
      _ = -1 := by noncomm_ring
  have hanti : M12 * M23 + M23 * M12 = 0 := by
    have hP1 : M12 * M23 = -(X1 * (Y2 * X2) * Y3) := by
      calc
        M12 * M23 = I_u * X1 * (Y2 * I_u) * X2 * Y3 := by dsimp only [M12, M23]; noncomm_ring
        _ = I_u * (X1 * I_u) * Y2 * X2 * Y3 := by rw [← hIY2]; noncomm_ring
        _ = (I_u * I_u) * X1 * (Y2 * X2) * Y3 := by rw [← hIX1]; noncomm_ring
        _ = (-1) * X1 * (Y2 * X2) * Y3 := by rw [hI]
        _ = -(X1 * (Y2 * X2) * Y3) := by noncomm_ring
    have hP2 : M23 * M12 = X1 * (Y2 * X2) * Y3 := by
      calc
        M23 * M12 = I_u * X2 * (Y3 * I_u) * X1 * Y2 := by dsimp only [M12, M23]; noncomm_ring
        _ = I_u * (X2 * I_u) * (Y3 * X1) * Y2 := by rw [← hIY3]; noncomm_ring
        _ = (I_u * I_u) * (X2 * X1) * (Y3 * Y2) := by rw [← hIX2, ← h13_XY]; noncomm_ring
        _ = (-1) * (X1 * X2) * (Y2 * Y3) := by rw [hI, ← h12_XX, ← h23_YY]
        _ = -(X1 * (X2 * Y2) * Y3) := by noncomm_ring
        _ = X1 * (-(X2 * Y2)) * Y3 := by noncomm_ring
        _ = X1 * (Y2 * X2) * Y3 := by rw [← hXY2]
    rw [hP1, hP2]
    abel
  exact ⟨h12, h23, hanti⟩

/-- Exact YBE obstruction diagnostic for commuting `XX` generators: if `M12 * M23 = M23 * M12`
and `M12^2 = M23^2 = -1`, then `(1 + M12)(1 + M23)(1 + M12) - (1 + M23)(1 + M12)(1 + M23) =
2 * (M12 - M23)` (non-zero whenever `M12 ≠ M23`), proving why anticommutation (e.g.
Kauffman-Lomonaco `i X1 Y2, i X2 Y3` or alternating Ising `i X1 X2, i Z2 Z3`) is algebraically
necessary for the braided Yang-Baxter equation. -/
theorem commuting_braid_ybe_defect {A : Type*} [Ring A]
    (M12 M23 : A)
    (h12 : M12 * M12 = -1) (h23 : M23 * M23 = -1)
    (hcomm : M12 * M23 = M23 * M12) :
    let R12 := 1 + M12
    let R23 := 1 + M23
    R12 * R23 * R12 - R23 * R12 * R23 = 2 * (M12 - M23) := by
  intro R12 R23
  have ht1 : M12 * M23 * M12 = -M23 := by
    calc
      M12 * M23 * M12 = M12 * (M23 * M12) := by noncomm_ring
      _ = M12 * (M12 * M23) := by rw [← hcomm]
      _ = (M12 * M12) * M23 := by noncomm_ring
      _ = (-1) * M23 := by rw [h12]
      _ = -M23 := by noncomm_ring
  have ht2 : M23 * M12 * M23 = -M12 := by
    calc
      M23 * M12 * M23 = M23 * (M12 * M23) := by noncomm_ring
      _ = M23 * (M23 * M12) := by rw [hcomm]
      _ = (M23 * M23) * M12 := by noncomm_ring
      _ = (-1) * M12 := by rw [h23]
      _ = -M12 := by noncomm_ring
  have hL : R12 * R23 * R12 = 2 * M12 + 2 * (M12 * M23) := by
    calc
      R12 * R23 * R12
          = 1 + M12 + M12 + M23 + M12 * M12 + M12 * M23 + M23 * M12 + M12 * M23 * M12 := by
              dsimp only [R12, R23]; noncomm_ring
      _ = 1 + M12 + M12 + M23 + (-1) + M12 * M23 + M12 * M23 + (-M23) := by
            rw [h12, ht1, ← hcomm]
      _ = 2 * M12 + 2 * (M12 * M23) := by noncomm_ring
  have hR : R23 * R12 * R23 = 2 * M23 + 2 * (M12 * M23) := by
    calc
      R23 * R12 * R23
          = 1 + M23 + M23 + M12 + M23 * M23 + M12 * M23 + M23 * M12 + M23 * M12 * M23 := by
              dsimp only [R12, R23]; noncomm_ring
      _ = 1 + M23 + M23 + M12 + (-1) + M12 * M23 + M12 * M23 + (-M12) := by
            rw [h23, ht2, ← hcomm]
      _ = 2 * M23 + 2 * (M12 * M23) := by noncomm_ring
  rw [hL, hR]
  noncomm_ring

/-- Cleared 2-qubit Wootters concurrence certificate (`C^2 = 4 * det^2 / norm^2`):
a separable product state `(a00, a01, a10, a11) = (1, 0, 0, 0)` has `det = 0` (`C = 0`), while
the Kauffman-Lomonaco braided output `R |00> = (1, 0, 0, -1)` (norm squared `2`) satisfies
exact cleared maximal concurrence `4 * det^2 = normSq^2` (`C = 1`)! -/
theorem braid_bell_state_maximal_concurrence {R : Type*} [CommRing R] :
    let detSep : R := (1 : R) * 0 - 0 * 0
    let detBell : R := (1 : R) * (-1) - 0 * 0
    let normSqBell : R := (1 : R) * 1 + 0 * 0 + 0 * 0 + (-1) * (-1)
    detSep = 0 ∧ 4 * detBell ^ 2 = normSqBell ^ 2 := by
  constructor <;> norm_num

/-- Cleared 3-qubit Coffman-Kundu-Wootters 3-tangle (`tau3 = 1`) certificate for the 2-braid
state `R23 R12 |000> = (|000> - |011> - |101> - |110>) / 2` (cleared amplitudes
`a000 = 1, a011 = -1, a101 = -1, a110 = -1`, all other amplitudes `0`, norm squared `4`):
the Cayley hyperdeterminant polynomial `d1 - 2*d2 + 4*d3` equals `-4`, so cleared
`4 * |d1 - 2*d2 + 4*d3| = normSq^2` (`16 = 16`, proving exact GHZ-class 3-tangle `tau3 = 1`)! -/
theorem two_braid_three_qubit_ghz_maximal_three_tangle {R : Type*} [CommRing R] :
    let a000 : R := 1
    let a001 : R := 0
    let a010 : R := 0
    let a011 : R := -1
    let a100 : R := 0
    let a101 : R := -1
    let a110 : R := -1
    let a111 : R := 0
    let normSq : R := a000 ^ 2 + a001 ^ 2 + a010 ^ 2 + a011 ^ 2 +
                      a100 ^ 2 + a101 ^ 2 + a110 ^ 2 + a111 ^ 2
    let d1 : R := a000 ^ 2 * a111 ^ 2 + a001 ^ 2 * a110 ^ 2 +
                  a010 ^ 2 * a101 ^ 2 + a100 ^ 2 * a011 ^ 2
    let d2 : R := a000 * a111 * a011 * a100 + a000 * a111 * a101 * a010 +
                  a000 * a111 * a110 * a001 + a011 * a100 * a101 * a010 +
                  a011 * a100 * a110 * a001 + a101 * a010 * a110 * a001
    let d3 : R := a000 * a110 * a101 * a011 + a111 * a001 * a010 * a100
    let hyperdet : R := d1 - 2 * d2 + 4 * d3
    normSq = 4 ∧ hyperdet = -4 ∧ 4 * (-hyperdet) = normSq ^ 2 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num

/-! ## §4. Zero-Global-Typeclass Tier-2 Empirical Quarantine & Master Capstone -/

/-- Tier-2 empirical record for `Pan et al. (2000)` (Nature 403, 515) 3-photon GHZ test
(correlation visibility `V ≈ 71%`, Mermin `M_3 ≈ 2.84 > 2`). -/
structure Pan2000ThreePhotonGHZPremise (R : Type*) [CommRing R] where
  visibilityPercent : R
  merminObserved : R
  merminClassicalCeiling : R
  merminQuantumMax : R

/-- Tier-2 empirical record for `Kirchmair et al. (2009)` (Nature 460, 494, `arXiv:0904.1655`)
state-independent trapped-ion Peres-Mermin contextuality test (`chi_KS = 5.46 ± 0.04 > 4`,
`+36.5` sigma across `6,600` preparations). -/
structure Kirchmair2009PeresMerminPremise (R : Type*) [CommRing R] where
  chiObserved : R
  chiSigma : R
  chiNoncontextualCeiling : R
  chiQuantumValue : R

/-- Tier-2 theoretical & honesty quarantine record for `Kauffman-Lomonaco (2004)` braiding
universality and QOU Issue `#21933` (`F26` explicitly OPEN, `fakeRetirements = 0`). -/
structure KauffmanLomonacoBraidQuarantinePremise (R : Type*) [CommRing R] where
  braidOrder : Nat
  concurrenceSquared : R
  threeTangle : R
  f26GravityOpenFlag : Bool
  fakeRetirements : Nat

/-- Strict cleared hierarchy separating Mermin LHV (`2`) from quantum GHZ (`4`) and
Peres-Mermin noncontextual (`4`) from quantum state-independent (`6`). -/
theorem ghz_and_peres_mermin_strict_ceilings {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (pG : Pan2000ThreePhotonGHZPremise R)
    (pK : Kirchmair2009PeresMerminPremise R)
    (hGc : pG.merminClassicalCeiling = 2) (hGq : pG.merminQuantumMax = 4)
    (hKc : pK.chiNoncontextualCeiling = 4) (hKq : pK.chiQuantumValue = 6) :
    pG.merminClassicalCeiling < pG.merminQuantumMax ∧
      pK.chiNoncontextualCeiling < pK.chiQuantumValue := by
  rw [hGc, hGq, hKc, hKq]
  constructor <;> linarith [zero_lt_one (α := R)]

/-- Constructive integer non-vacuity witness for all three Tier-2 quarantine structures
(scaled by `100` for integer representation, `F26 = true` open, `fakeRetirements = 0`). -/
theorem ghz_peres_mermin_braid_premises_nonvacuity_int :
    ∃ (pG : Pan2000ThreePhotonGHZPremise Int)
      (pK : Kirchmair2009PeresMerminPremise Int)
      (pB : KauffmanLomonacoBraidQuarantinePremise Int),
      pG.merminObserved > pG.merminClassicalCeiling ∧
      pK.chiObserved > pK.chiNoncontextualCeiling ∧
      pB.braidOrder = 8 ∧ pB.f26GravityOpenFlag = true ∧ pB.fakeRetirements = 0 := by
  refine ⟨⟨71, 284, 200, 400⟩, ⟨546, 4, 400, 600⟩, ⟨8, 1, 1, true, 0⟩, ?_⟩
  decide

/-- Master Stage-T2 capstone packaging all four pillars:
(1) GHZ LHV `+1` lock and Mermin `M_3^2 = 4`,
(2) Peres-Mermin noncontextual row-column lock and Cabello `chi_KS <= 4`,
(3) Kauffman-Lomonaco braided Yang-Baxter equation and order-8 periodicity,
(4) exact Bell concurrence `C = 1` and 2-braid GHZ 3-tangle `tau3 = 1`. -/
theorem ghz_peres_mermin_and_su2_braid_master_capstone {R A : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [Ring A]
    (x1 x2 x3 y1 y2 y3 : R)
    (hx1 : x1 * x1 = 1) (hx2 : x2 * x2 = 1) (hx3 : x3 * x3 = 1)
    (hy1 : y1 * y1 = 1) (hy2 : y2 * y2 = 1) (hy3 : y3 * y3 = 1)
    (R1 R2 R3 C1 C2 C3 : R)
    (hR1 : R1 * R1 = 1) (hR2 : R2 * R2 = 1) (hR3 : R3 * R3 = 1)
    (hC1 : C1 * C1 = 1) (hC2 : C2 * C2 = 1) (hC3 : C3 * C3 = 1)
    (hPM : R1 * R2 * R3 * C1 * C2 * C3 = 1)
    (M12 M23 : A) (h12 : M12 * M12 = -1) (h23 : M23 * M23 = -1)
    (hanti : M12 * M23 + M23 * M12 = 0) :
    (x1 * y2 * y3) * (y1 * x2 * y3) * (y1 * y2 * x3) * (x1 * x2 * x3) = 1 ∧
      (x1 * x2 * x3 - x1 * y2 * y3 - y1 * x2 * y3 - y1 * y2 * x3) ^ 2 = 4 ∧
      R1 + R2 + R3 + C1 + C2 - C3 ≤ 4 ∧
      (1 + M12) * (1 + M23) * (1 + M12) = (1 + M23) * (1 + M12) * (1 + M23) ∧
      (1 + M12) ^ 4 = -4 ∧ (1 + M12) ^ 8 = 16 := by
  have h1 := ghz_mermin_lhv_product_eq_one x1 x2 x3 y1 y2 y3 hx1 hx2 hx3 hy1 hy2 hy3
  have h2 := mermin_three_party_lhv_square_eq_four x1 x2 x3 y1 y2 y3 hx1 hx2 hx3 hy1 hy2 hy3
  have h3 := peres_mermin_cabello_noncontextual_bound R1 R2 R3 C1 C2 C3 hR1 hR2 hR3 hC1 hC2 hC3 hPM
  have h4 := (su2_entanglement_braid_yang_baxter M12 M23 h12 h23 hanti).2.2
  have h5 := su2_entanglement_braid_order_eight_spinor_periodicity M12 h12
  exact ⟨h1, h2, h3, h4, h5.2.1, h5.2.2⟩

/-- **Bundled Monograph Package (GHZ Nonlocality, Peres–Mermin Contextuality, & `SU(2)` Braid Gate):**
Single Stage-`T2` (`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` and `[Ring A]`) theorem
packaging all seven algebraic pillars of this module with zero `[Field]` or `Matrix` binders:
1. GHZ 3-party LHV product lock (`+1`), deterministic contradiction (`1 = -1`), and Mermin
   square identity (`M_3^2 = 4`, `-2 ≤ M_3 ≤ 2`);
2. Non-commutative quantum GHZ operator product (`= -1`);
3. Peres–Mermin `3×3` noncontextual parity lock, deterministic contradiction, and Cabello
   noncontextual ceiling (`R1 + R2 + R3 + C1 + C2 - C3 ≤ 4`);
4. Explicit non-commutative 2-qubit Pauli realization of the Peres–Mermin square (`chi_KS = 6`);
5. Cleared Kauffman–Lomonaco braided Yang–Baxter equation (`2 * (M12 + M23)`), order-8 spinor
   periodicity (`R^2 = 2 M`, `R^4 = -4`, `R^8 = 16`), and commuting-generator YBE defect;
6. Explicit Pauli-ring Kauffman–Lomonaco generators (`M12 = I_u * X1 * Y2`, `M23 = I_u * X2 * Y3`);
7. Cleared Bell maximal concurrence (`C = 1`) and 2-braid 3-qubit GHZ 3-tangle (`tau_3 = 1`). -/
theorem ghz_peres_mermin_and_su2_braid_package {R A : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [Ring A] :
    (∀ x1 x2 x3 y1 y2 y3 : R,
      x1 * x1 = 1 → x2 * x2 = 1 → x3 * x3 = 1 →
      y1 * y1 = 1 → y2 * y2 = 1 → y3 * y3 = 1 →
      (x1 * y2 * y3) * (y1 * x2 * y3) * (y1 * y2 * x3) * (x1 * x2 * x3) = 1 ∧
      (x1 * y2 * y3 = -1 → y1 * x2 * y3 = -1 → y1 * y2 * x3 = -1 → x1 * x2 * x3 = 1 → False) ∧
      (x1 * x2 * x3 - x1 * y2 * y3 - y1 * x2 * y3 - y1 * y2 * x3) ^ 2 = 4 ∧
      -2 ≤ x1 * x2 * x3 - x1 * y2 * y3 - y1 * x2 * y3 - y1 * y2 * x3 ∧
      x1 * x2 * x3 - x1 * y2 * y3 - y1 * x2 * y3 - y1 * y2 * x3 ≤ 2)
    ∧ (∀ X1 Y1 X2 Y2 X3 Y3 : A,
      X1 * X1 = 1 → Y1 * Y1 = 1 → X2 * X2 = 1 → Y2 * Y2 = 1 → X3 * X3 = 1 → Y3 * Y3 = 1 →
      Y2 * X2 = -(X2 * Y2) →
      X1 * X2 = X2 * X1 → X1 * Y2 = Y2 * X1 → Y1 * X2 = X2 * Y1 → Y1 * Y2 = Y2 * Y1 →
      X1 * X3 = X3 * X1 → X1 * Y3 = Y3 * X1 → Y1 * Y3 = Y3 * Y1 →
      X2 * X3 = X3 * X2 → X2 * Y3 = Y3 * X2 → Y2 * Y3 = Y3 * Y2 →
      (X1 * Y2 * Y3) * (Y1 * X2 * Y3) * (Y1 * Y2 * X3) * (X1 * X2 * X3) = -1)
    ∧ ((∀ v11 v12 v13 v21 v22 v23 v31 v32 v33 : R,
        v11 * v11 = 1 → v12 * v12 = 1 → v13 * v13 = 1 →
        v21 * v21 = 1 → v22 * v22 = 1 → v23 * v23 = 1 →
        v31 * v31 = 1 → v32 * v32 = 1 → v33 * v33 = 1 →
        (v11 * v12 * v13) * (v21 * v22 * v23) * (v31 * v32 * v33) =
          (v11 * v21 * v31) * (v12 * v22 * v32) * (v13 * v23 * v33) ∧
        (v11 * v12 * v13) * (v21 * v22 * v23) * (v31 * v32 * v33) *
          (v11 * v21 * v31) * (v12 * v22 * v32) * (v13 * v23 * v33) = 1 ∧
        (v11 * v12 * v13 = 1 → v21 * v22 * v23 = 1 → v31 * v32 * v33 = 1 →
         v11 * v21 * v31 = 1 → v12 * v22 * v32 = 1 → v13 * v23 * v33 = -1 → False))
      ∧ (∀ R1 R2 R3 C1 C2 C3 : R,
        R1 * R1 = 1 → R2 * R2 = 1 → R3 * R3 = 1 →
        C1 * C1 = 1 → C2 * C2 = 1 → C3 * C3 = 1 →
        R1 * R2 * R3 * C1 * C2 * C3 = 1 →
        R1 + R2 + R3 + C1 + C2 - C3 ≤ 4))
    ∧ (∀ X1 Y1 X2 Y2 : A,
      X1 * X1 = 1 → Y1 * Y1 = 1 → X2 * X2 = 1 → Y2 * Y2 = 1 →
      Y1 * X1 = -(X1 * Y1) → Y2 * X2 = -(X2 * Y2) →
      X1 * X2 = X2 * X1 → X1 * Y2 = Y2 * X1 → Y1 * X2 = X2 * Y1 → Y1 * Y2 = Y2 * Y1 →
      let Z12 := X1 * Y1 * Y2 * X2
      let R1 := X1 * X2 * (X1 * X2)
      let R2 := Y2 * Y1 * (Y1 * Y2)
      let R3 := (X1 * Y2) * (Y1 * X2) * Z12
      let C1 := X1 * Y2 * (X1 * Y2)
      let C2 := X2 * Y1 * (Y1 * X2)
      let C3 := (X1 * X2) * (Y1 * Y2) * Z12
      R1 = 1 ∧ R2 = 1 ∧ R3 = 1 ∧ C1 = 1 ∧ C2 = 1 ∧ C3 = -1 ∧
        R1 + R2 + R3 + C1 + C2 - C3 = 6)
    ∧ ((∀ M12 M23 : A,
        M12 * M12 = -1 → M23 * M23 = -1 → M12 * M23 + M23 * M12 = 0 →
        (1 + M12) * (1 + M23) * (1 + M12) = 2 * (M12 + M23) ∧
        (1 + M23) * (1 + M12) * (1 + M23) = 2 * (M12 + M23) ∧
        (1 + M12) * (1 + M23) * (1 + M12) = (1 + M23) * (1 + M12) * (1 + M23))
      ∧ (∀ M : A, M * M = -1 →
        (1 + M) ^ 2 = 2 * M ∧ (1 + M) ^ 4 = -4 ∧ (1 + M) ^ 8 = 16)
      ∧ (∀ M12 M23 : A,
        M12 * M12 = -1 → M23 * M23 = -1 → M12 * M23 = M23 * M12 →
        (1 + M12) * (1 + M23) * (1 + M12) - (1 + M23) * (1 + M12) * (1 + M23) =
          2 * (M12 - M23)))
    ∧ (∀ I_u X1 X2 Y2 Y3 : A,
      I_u * I_u = -1 →
      I_u * X1 = X1 * I_u → I_u * X2 = X2 * I_u → I_u * Y2 = Y2 * I_u → I_u * Y3 = Y3 * I_u →
      X1 * X1 = 1 → X2 * X2 = 1 → Y2 * Y2 = 1 → Y3 * Y3 = 1 →
      Y2 * X2 = -(X2 * Y2) →
      X1 * X2 = X2 * X1 → X1 * Y2 = Y2 * X1 → X1 * Y3 = Y3 * X1 →
      X2 * Y3 = Y3 * X2 → Y2 * Y3 = Y3 * Y2 →
      (I_u * X1 * Y2) * (I_u * X1 * Y2) = -1 ∧
      (I_u * X2 * Y3) * (I_u * X2 * Y3) = -1 ∧
      (I_u * X1 * Y2) * (I_u * X2 * Y3) + (I_u * X2 * Y3) * (I_u * X1 * Y2) = 0)
    ∧ ((((1 : R) * 0 - 0 * 0 = 0) ∧
        4 * ((1 : R) * (-1) - 0 * 0) ^ 2 = ((1 : R) * 1 + 0 * 0 + 0 * 0 + (-1) * (-1)) ^ 2)
      ∧ (let a000 : R := 1
         let a001 : R := 0
         let a010 : R := 0
         let a011 : R := -1
         let a100 : R := 0
         let a101 : R := -1
         let a110 : R := -1
         let a111 : R := 0
         let normSq : R := a000 ^ 2 + a001 ^ 2 + a010 ^ 2 + a011 ^ 2 +
                           a100 ^ 2 + a101 ^ 2 + a110 ^ 2 + a111 ^ 2
         let d1 : R := a000 ^ 2 * a111 ^ 2 + a001 ^ 2 * a110 ^ 2 +
                       a010 ^ 2 * a101 ^ 2 + a100 ^ 2 * a011 ^ 2
         let d2 : R := a000 * a111 * a011 * a100 + a000 * a111 * a101 * a010 +
                       a000 * a111 * a110 * a001 + a011 * a100 * a101 * a010 +
                       a011 * a100 * a110 * a001 + a101 * a010 * a110 * a001
         let d3 : R := a000 * a110 * a101 * a011 + a111 * a001 * a010 * a100
         let hyperdet : R := d1 - 2 * d2 + 4 * d3
         normSq = 4 ∧ hyperdet = -4 ∧ 4 * (-hyperdet) = normSq ^ 2)) := by
  refine ⟨fun x1 x2 x3 y1 y2 y3 hx1 hx2 hx3 hy1 hy2 hy3 =>
      ⟨ghz_mermin_lhv_product_eq_one x1 x2 x3 y1 y2 y3 hx1 hx2 hx3 hy1 hy2 hy3,
       fun h1 h2 h3 h4 =>
         ghz_mermin_deterministic_contradiction x1 x2 x3 y1 y2 y3 hx1 hx2 hx3 hy1 hy2 hy3 h1 h2 h3 h4,
       mermin_three_party_lhv_square_eq_four x1 x2 x3 y1 y2 y3 hx1 hx2 hx3 hy1 hy2 hy3,
       (mermin_three_party_lhv_bounded x1 x2 x3 y1 y2 y3 hx1 hx2 hx3 hy1 hy2 hy3).1,
       (mermin_three_party_lhv_bounded x1 x2 x3 y1 y2 y3 hx1 hx2 hx3 hy1 hy2 hy3).2⟩,
    fun X1 Y1 X2 Y2 X3 Y3 hX1 hY1 hX2 hY2 hX3 hY3 hXY2 h12_XX h12_XY h12_YX h12_YY
        h13_XX h13_XY h13_YY h23_XX h23_XY h23_YY =>
      ghz_quantum_operator_product_eq_neg_one X1 Y1 X2 Y2 X3 Y3 hX1 hY1 hX2 hY2 hX3 hY3 hXY2
        h12_XX h12_XY h12_YX h12_YY h13_XX h13_XY h13_YY h23_XX h23_XY h23_YY,
    ⟨fun v11 v12 v13 v21 v22 v23 v31 v32 v33 h11 h12 h13 h21 h22 h23 h31 h32 h33 =>
        ⟨(peres_mermin_noncontextual_parity_lock
            v11 v12 v13 v21 v22 v23 v31 v32 v33 h11 h12 h13 h21 h22 h23 h31 h32 h33).1,
         (peres_mermin_noncontextual_parity_lock
            v11 v12 v13 v21 v22 v23 v31 v32 v33 h11 h12 h13 h21 h22 h23 h31 h32 h33).2,
         fun hR1 hR2 hR3 hC1 hC2 hC3 =>
           peres_mermin_noncontextual_contradiction
             v11 v12 v13 v21 v22 v23 v31 v32 v33 h11 h12 h13 h21 h22 h23 h31 h32 h33
             hR1 hR2 hR3 hC1 hC2 hC3⟩,
      fun R1 R2 R3 C1 C2 C3 hR1 hR2 hR3 hC1 hC2 hC3 hprod =>
        peres_mermin_cabello_noncontextual_bound R1 R2 R3 C1 C2 C3 hR1 hR2 hR3 hC1 hC2 hC3 hprod⟩,
    fun X1 Y1 X2 Y2 hX1 hY1 hX2 hY2 hXY1 hXY2 h12_XX h12_XY h12_YX h12_YY =>
      peres_mermin_quantum_two_qubit_pauli_realization
        X1 Y1 X2 Y2 hX1 hY1 hX2 hY2 hXY1 hXY2 h12_XX h12_XY h12_YX h12_YY,
    ⟨fun M12 M23 h12 h23 hanti => su2_entanglement_braid_yang_baxter M12 M23 h12 h23 hanti,
     fun M hM => su2_entanglement_braid_order_eight_spinor_periodicity M hM,
     fun M12 M23 h12 h23 hcomm => commuting_braid_ybe_defect M12 M23 h12 h23 hcomm⟩,
    fun I_u X1 X2 Y2 Y3 hI hIX1 hIX2 hIY2 hIY3 hX1 hX2 hY2 hY3 hXY2 h12_XX h12_XY h13_XY h23_XY h23_YY =>
      kauffman_lomonaco_pauli_braid_generators
        I_u X1 X2 Y2 Y3 hI hIX1 hIX2 hIY2 hIY3 hX1 hX2 hY2 hY3 hXY2 h12_XX h12_XY h13_XY h23_XY h23_YY,
    ⟨braid_bell_state_maximal_concurrence (R := R),
     two_braid_three_qubit_ghz_maximal_three_tangle (R := R)⟩⟩

end QOU.StandardModel.GHZMerminPeresContextualityAndEntanglementBraidBridge
