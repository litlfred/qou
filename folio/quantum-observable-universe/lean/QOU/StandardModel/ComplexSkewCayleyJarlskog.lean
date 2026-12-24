/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Full 3-Generation CKM Matrix, `|V_{ub}|` Interference, & Jarlskog `J_CP` from Nearest-Neighbor Complex Skew-Cayley `SU(3)`

Bean `qou-w6s5` (Wave 6B-2, Sector V Operators `#19–#24` / `#25–#26B`: full `3 × 3` CKM mixing matrix
`V_CKM = U_u† U_d ∈ SU(3)`, heavy mixing moduli `|V_{cb}|, |V_{ub}|`, CP phase `δ_CKM`, and Jarlskog
invariant `J_CP` coexisting with `θ̄_QCD = 0`).

This self-contained pre-fibre Stage-`T2` module proves — purely over `[CommRing R]`,
`[LinearOrder R] [IsStrictOrderedRing R]`, and `ℤ` (`0` transcendental imports, `0` field binders,
`0` `Mathlib.Data.Matrix` imports, `0` `ModuleCat` imports, `0` `Complex` or `Real` imports,
`0` classical choice tactics, `0 sorry`, `0` custom axioms) — four algebraic results governing the
two-sector nearest-neighbor complex skew-Cayley product `V_CKM = U_u† U_d`:

1. **Exact Two-Sector Nearest-Neighbor Skew-Cayley `SU(3)` Product (`§1–§2`):**
   - Formalizes self-contained `CkmGauss R` (`R × R` with `i² = -1`) and `CkmMat3 R` (`3 × 3`
     matrices over `CkmGauss R`).
   - For nearest-neighbor skew-Hermitian generators `K_u(w₁₂, w₂₃), K_d(z₁₂, z₂₃)` (`z₁₃^{(u)} =
     z₁₃^{(d)} = 0`) with `U_{u,d} = (I₃ + K_{u,d})(I₃ - K_{u,d})⁻¹ = N_{u,d} / D_{u,d}`, proves on
     the adjugate-cleared product `V = N_u† N_d` (`two_sector_ckm_unitarity_and_real_cube_det`):
     * `(I₃ - K_u) N_u = D_u (I₃ + K_u)` and `(I₃ - K_d) N_d = D_d (I₃ + K_d)`,
     * `V† V = (D_u² D_d²) I₃` and `V V† = (D_u² D_d²) I₃`,
     * `det₃ V = (D_u³ D_d³, 0)` (zero imaginary part and strictly positive real cube over any
       strict linearly ordered ring for **every** relative up–down phase `(φ₁, φ₂)`, keeping
       `θ̄_tree = 0` identically across the entire complex phase manifold).

2. **Exact Cleared `V_{us}` & `V_{ub}` Interference Laws & Orthogonal Quadrature at `φ₁ = π / 2`
   (`§3`):**
   - `ckm_v12_and_v13_exact_entries`: proves the exact complex formulas for `V₁₂ = (N_u† N_d)₁₂`
     and `V₁₃ = (N_u† N_d)₁₃` over `[CommRing R]`.
   - `ckm_v12_v13_phase_interference_and_quadrature`: for `w₁₂ = (a_u c₁, a_u s₁)` on the algebraic
     unit circle `c₁² + s₁² = 1` (`c₁ = cos φ₁, s₁ = sin φ₁`) and real `(w₂₃, z₁₂, z₂₃) =
     (c_u, a_d, c_d)`, proves `|V₁₂|² = A₁₂² + B₁₂² + 2 A₁₂ B₁₂ c₁` and
     `|V₁₃|² = C₁₃² + D₁₃² + 2 C₁₃ D₁₃ c₁`, collapsing at the canonical `J² = -I` Bring / reflection
     complex structure `(c₁, s₁) = (0, 1)` (`φ₁ = π / 2`) to pure orthogonal quadrature
     (`|a_d - i a_u|² = a_d² + a_u²`, `|V₁₂|² = A₁₂² + B₁₂²`, `|V₁₃|² = C₁₃² + D₁₃²`), together with
     the general two-phase `(c₂, s₂)` decomposition of `(V₁₃, V₂₃)` at `φ₁ = π / 2`.

3. **Cleared Jarlskog Plaquette `sin φ₁` Linearity & Strict Maximization at `φ₁ = π / 2` (`§4`):**
   - `jarlskog_plaquette_subblock_equality`: proves universal equality of the cleared 4-entry
     Jarlskog plaquettes `Im(V₁₁ V₂₂ V̄₁₂ V̄₂₁) = Im(V₁₂ V₂₃ V̄₁₃ V̄₂₂)` for all `(w₁₂, w₂₃, z₁₂, z₂₃)`.
   - `ckm_offdiag_and_jarlskog_linear_in_sin_phi1`: proves for arbitrary `(c₁, s₁)` with
     `c₁² + s₁² = 1` that `Im(V₁₂ V̄₁₃) = 4 s₁ a_u a_d (1 - a_u² + c_u²)(c_d - c_u)(1 + a_d² + c_d²)`
     and (in the single-`23`-angle gauge `c_u = 0`)
     `Im(V₁₁ V₂₂ V̄₁₂ V̄₂₁) = 8 s₁ a_u a_d c_d² (1 - a_u²)(1 + a_u²)² (1 + a_d² - c_d²)(1 + a_d² + c_d²)`
     — linear in `s₁ = sin φ₁`, vanishing identically at `s₁ = 0` (`φ₁ ∈ {0, π}`), and achieving its
     strict global maximum over `c₁² + s₁² = 1` at `(c₁, s₁) = (0, 1)` (`φ₁ = π / 2`,
     `jarlskog_strict_max_at_orthogonal_complex_structure`).

4. **`[Conditional]` Hypothesis Carrier (`0` Global Instances) & Master Package (`§5`):**
   - `ComplexSkewCayleyJarlskogClass`, `complex_skew_cayley_jarlskog_derived`,
     `complexSkewCayleyJarlskogClass_consistent_int`, and `complex_skew_cayley_jarlskog_package`.

-- Ref: [cabibbo1963]
-- Ref: [kobayashi-maskawa1973]
-- Ref: [wolfenstein1983]
-- Ref: [fritzsch-xing1995]
-- Ref: [fritzsch-xing2000]
-/

set_option autoImplicit false

namespace QOU.StandardModel.ComplexSkewCayleyJarlskog

/-! ## §1. Self-Contained Formal Gaussian Ring `CkmGauss R` & `3 × 3` Matrix Algebra `CkmMat3 R` -/

/-- Formal Gaussian pair `(re, im) ∈ R × R` representing `re + i * im` (`i² = -1`) over any type `R`
(`0` `Complex` or `Real` imports). -/
@[ext]
structure CkmGauss (R : Type*) where
  re : R
  im : R
  deriving DecidableEq

namespace CkmGauss

section Ops

variable {R : Type*} [CommRing R]

/-- Additive zero `(0, 0)` in `CkmGauss R`. -/
def zero : CkmGauss R := ⟨0, 0⟩

/-- Multiplicative unit `(1, 0)` in `CkmGauss R`. -/
def one : CkmGauss R := ⟨1, 0⟩

/-- Addition in `CkmGauss R`. -/
def add (z w : CkmGauss R) : CkmGauss R :=
  ⟨z.re + w.re, z.im + w.im⟩

/-- Subtraction in `CkmGauss R`. -/
def sub (z w : CkmGauss R) : CkmGauss R :=
  ⟨z.re - w.re, z.im - w.im⟩

/-- Negation in `CkmGauss R`. -/
def neg (z : CkmGauss R) : CkmGauss R :=
  ⟨-z.re, -z.im⟩

/-- Multiplication `(a + i b)(c + i d) = (a c - b d) + i (a d + b c)` in `CkmGauss R`. -/
def mul (z w : CkmGauss R) : CkmGauss R :=
  ⟨z.re * w.re - z.im * w.im, z.re * w.im + z.im * w.re⟩

/-- Formal complex conjugation `(a + i b)* = a - i b`. -/
def conj (z : CkmGauss R) : CkmGauss R :=
  ⟨z.re, -z.im⟩

/-- Squared modulus `|a + i b|² = a² + b² ∈ R`. -/
def normSq (z : CkmGauss R) : R :=
  z.re ^ 2 + z.im ^ 2

/-- Scalar embedding `x ↦ (x, 0)` of `R` into `CkmGauss R`. -/
def ofReal (x : R) : CkmGauss R :=
  ⟨x, 0⟩

/-- Real scalar multiplication `c · (a + i b) = (c a, c b)`. -/
def scaleReal (c : R) (z : CkmGauss R) : CkmGauss R :=
  ⟨c * z.re, c * z.im⟩

end Ops

end CkmGauss

/-- Coordinate-free Stage-`T2` `3 × 3` matrix over `CkmGauss R` (`0` `Mathlib.Data.Matrix` imports). -/
@[ext]
structure CkmMat3 (R : Type*) where
  a11 : CkmGauss R
  a12 : CkmGauss R
  a13 : CkmGauss R
  a21 : CkmGauss R
  a22 : CkmGauss R
  a23 : CkmGauss R
  a31 : CkmGauss R
  a32 : CkmGauss R
  a33 : CkmGauss R
  deriving DecidableEq

namespace CkmMat3

section MatrixOps

variable {R : Type*} [CommRing R]

/-- The `3 × 3` identity matrix over `CkmGauss R`. -/
def one3 : CkmMat3 R :=
  { a11 := CkmGauss.one, a12 := CkmGauss.zero, a13 := CkmGauss.zero
    a21 := CkmGauss.zero, a22 := CkmGauss.one, a23 := CkmGauss.zero
    a31 := CkmGauss.zero, a32 := CkmGauss.zero, a33 := CkmGauss.one }

/-- Real scalar multiple `c · M` of a `3 × 3` matrix over `CkmGauss R`. -/
def scaleReal (c : R) (M : CkmMat3 R) : CkmMat3 R :=
  { a11 := CkmGauss.scaleReal c M.a11
    a12 := CkmGauss.scaleReal c M.a12
    a13 := CkmGauss.scaleReal c M.a13
    a21 := CkmGauss.scaleReal c M.a21
    a22 := CkmGauss.scaleReal c M.a22
    a23 := CkmGauss.scaleReal c M.a23
    a31 := CkmGauss.scaleReal c M.a31
    a32 := CkmGauss.scaleReal c M.a32
    a33 := CkmGauss.scaleReal c M.a33 }

/-- Entrywise addition on `CkmMat3 R`. -/
def add (A B : CkmMat3 R) : CkmMat3 R :=
  { a11 := CkmGauss.add A.a11 B.a11
    a12 := CkmGauss.add A.a12 B.a12
    a13 := CkmGauss.add A.a13 B.a13
    a21 := CkmGauss.add A.a21 B.a21
    a22 := CkmGauss.add A.a22 B.a22
    a23 := CkmGauss.add A.a23 B.a23
    a31 := CkmGauss.add A.a31 B.a31
    a32 := CkmGauss.add A.a32 B.a32
    a33 := CkmGauss.add A.a33 B.a33 }

/-- Entrywise subtraction on `CkmMat3 R`. -/
def sub (A B : CkmMat3 R) : CkmMat3 R :=
  { a11 := CkmGauss.sub A.a11 B.a11
    a12 := CkmGauss.sub A.a12 B.a12
    a13 := CkmGauss.sub A.a13 B.a13
    a21 := CkmGauss.sub A.a21 B.a21
    a22 := CkmGauss.sub A.a22 B.a22
    a23 := CkmGauss.sub A.a23 B.a23
    a31 := CkmGauss.sub A.a31 B.a31
    a32 := CkmGauss.sub A.a32 B.a32
    a33 := CkmGauss.sub A.a33 B.a33 }

/-- Conjugate transpose `A†` on `CkmMat3 R`. -/
def conjTranspose (A : CkmMat3 R) : CkmMat3 R :=
  { a11 := CkmGauss.conj A.a11
    a12 := CkmGauss.conj A.a21
    a13 := CkmGauss.conj A.a31
    a21 := CkmGauss.conj A.a12
    a22 := CkmGauss.conj A.a22
    a23 := CkmGauss.conj A.a32
    a31 := CkmGauss.conj A.a13
    a32 := CkmGauss.conj A.a23
    a33 := CkmGauss.conj A.a33 }

/-- Sum of three `CkmGauss R` elements. -/
def sum3 (x y z : CkmGauss R) : CkmGauss R :=
  CkmGauss.add (CkmGauss.add x y) z

/-- Matrix multiplication `A * B` on `CkmMat3 R`. -/
def mul (A B : CkmMat3 R) : CkmMat3 R :=
  { a11 := sum3 (CkmGauss.mul A.a11 B.a11) (CkmGauss.mul A.a12 B.a21) (CkmGauss.mul A.a13 B.a31)
    a12 := sum3 (CkmGauss.mul A.a11 B.a12) (CkmGauss.mul A.a12 B.a22) (CkmGauss.mul A.a13 B.a32)
    a13 := sum3 (CkmGauss.mul A.a11 B.a13) (CkmGauss.mul A.a12 B.a23) (CkmGauss.mul A.a13 B.a33)
    a21 := sum3 (CkmGauss.mul A.a21 B.a11) (CkmGauss.mul A.a22 B.a21) (CkmGauss.mul A.a23 B.a31)
    a22 := sum3 (CkmGauss.mul A.a21 B.a12) (CkmGauss.mul A.a22 B.a22) (CkmGauss.mul A.a23 B.a32)
    a23 := sum3 (CkmGauss.mul A.a21 B.a13) (CkmGauss.mul A.a22 B.a23) (CkmGauss.mul A.a23 B.a33)
    a31 := sum3 (CkmGauss.mul A.a31 B.a11) (CkmGauss.mul A.a32 B.a21) (CkmGauss.mul A.a33 B.a31)
    a32 := sum3 (CkmGauss.mul A.a31 B.a12) (CkmGauss.mul A.a32 B.a22) (CkmGauss.mul A.a33 B.a32)
    a33 := sum3 (CkmGauss.mul A.a31 B.a13) (CkmGauss.mul A.a32 B.a23) (CkmGauss.mul A.a33 B.a33) }

/-- Exact `3 × 3` cofactor determinant `det3 A ∈ CkmGauss R`. -/
def det3 (A : CkmMat3 R) : CkmGauss R :=
  let m11 := CkmGauss.sub (CkmGauss.mul A.a22 A.a33) (CkmGauss.mul A.a23 A.a32)
  let m12 := CkmGauss.sub (CkmGauss.mul A.a21 A.a33) (CkmGauss.mul A.a23 A.a31)
  let m13 := CkmGauss.sub (CkmGauss.mul A.a21 A.a32) (CkmGauss.mul A.a22 A.a31)
  CkmGauss.add
    (CkmGauss.sub (CkmGauss.mul A.a11 m11) (CkmGauss.mul A.a12 m12))
    (CkmGauss.mul A.a13 m13)

/-- Multiplicativity of `det3` over `[CommRing R]`. -/
theorem det3_mul (A B : CkmMat3 R) :
    det3 (mul A B) = CkmGauss.mul (det3 A) (det3 B) := by
  ext <;> dsimp [det3, mul, sum3, CkmGauss.add, CkmGauss.sub, CkmGauss.mul] <;> ring

/-- Conjugate-transpose determinant law `det(A†) = conj(det A)`. -/
theorem det3_conjTranspose (A : CkmMat3 R) :
    det3 (conjTranspose A) = CkmGauss.conj (det3 A) := by
  ext <;>
    dsimp [det3, conjTranspose, CkmGauss.add, CkmGauss.sub, CkmGauss.mul, CkmGauss.conj] <;>
    ring

end MatrixOps

end CkmMat3

/-! ## §2. Exact Two-Sector Nearest-Neighbor Skew-Cayley `SU(3)` Product `V = U_u† U_d` -/

section TwoSectorSkewCayley

variable {R : Type*} [CommRing R]

/-- Nearest-neighbor complex skew-Hermitian generator `K(z₁₂, z₂₃)` (`z₁₃ = 0`, `K† = -K`):
`[[0, z₁₂, 0], [-z̄₁₂, 0, z₂₃], [0, -z̄₂₃, 0]]`, realizing `U = (I₃ + K)(I₃ - K)⁻¹`. -/
def skewNearest3 (z12 z23 : CkmGauss R) : CkmMat3 R :=
  { a11 := CkmGauss.zero
    a12 := z12
    a13 := CkmGauss.zero
    a21 := CkmGauss.neg (CkmGauss.conj z12)
    a22 := CkmGauss.zero
    a23 := z23
    a31 := CkmGauss.zero
    a32 := CkmGauss.neg (CkmGauss.conj z23)
    a33 := CkmGauss.zero }

/-- Real denominator `D(z₁₂, z₂₃) = 1 + |z₁₂|² + |z₂₃|² ∈ R` of `U = (I₃ + K)(I₃ - K)⁻¹`. -/
def cayleySectorDenom (z12 z23 : CkmGauss R) : R :=
  1 + CkmGauss.normSq z12 + CkmGauss.normSq z23

/-- Adjugate-cleared skew-Cayley numerator `N(z₁₂, z₂₃)` satisfying `(I₃ - K) N = D (I₃ + K)`. -/
def cayleySectorNumer (z12 z23 : CkmGauss R) : CkmMat3 R :=
  let n12 := CkmGauss.normSq z12
  let n23 := CkmGauss.normSq z23
  { a11 := CkmGauss.ofReal (1 - n12 + n23)
    a12 := CkmGauss.scaleReal 2 z12
    a13 := CkmGauss.scaleReal 2 (CkmGauss.mul z12 z23)
    a21 := CkmGauss.scaleReal (-2) (CkmGauss.conj z12)
    a22 := CkmGauss.ofReal (1 - n12 - n23)
    a23 := CkmGauss.scaleReal 2 z23
    a31 := CkmGauss.scaleReal 2 (CkmGauss.mul (CkmGauss.conj z12) (CkmGauss.conj z23))
    a32 := CkmGauss.scaleReal (-2) (CkmGauss.conj z23)
    a33 := CkmGauss.ofReal (1 + n12 - n23) }

/-- Adjugate-cleared two-sector CKM matrix `V^{cl} = N_u(w₁₂, w₂₃)† N_d(z₁₂, z₂₃)`
(`V_CKM = V^{cl} / (D_u D_d)`). -/
def ckmTwoSectorNumer (w12 w23 z12 z23 : CkmGauss R) : CkmMat3 R :=
  CkmMat3.mul
    (CkmMat3.conjTranspose (cayleySectorNumer w12 w23))
    (cayleySectorNumer z12 z23)

/-- Single-sector `SU(3)` Cayley relation, unitarity, and unit-determinant cube law. -/
theorem cayleySectorNumer_su3_laws (z12 z23 : CkmGauss R) :
    let K := skewNearest3 z12 z23
    let D := cayleySectorDenom z12 z23
    let N := cayleySectorNumer z12 z23
    CkmMat3.mul (CkmMat3.sub CkmMat3.one3 K) N =
      CkmMat3.scaleReal D (CkmMat3.add CkmMat3.one3 K) ∧
    CkmMat3.mul (CkmMat3.conjTranspose N) N = CkmMat3.scaleReal (D ^ 2) CkmMat3.one3 ∧
    CkmMat3.mul N (CkmMat3.conjTranspose N) = CkmMat3.scaleReal (D ^ 2) CkmMat3.one3 ∧
    CkmMat3.det3 N = CkmGauss.ofReal (D ^ 3) := by
  dsimp only
  refine ⟨?_, ?_, ?_, ?_⟩
  · ext <;>
      dsimp [CkmMat3.mul, CkmMat3.sum3, CkmMat3.add, CkmMat3.sub, CkmMat3.one3,
        CkmMat3.scaleReal, skewNearest3, cayleySectorDenom, cayleySectorNumer,
        CkmGauss.one, CkmGauss.zero, CkmGauss.neg, CkmGauss.conj, CkmGauss.ofReal,
        CkmGauss.scaleReal, CkmGauss.normSq, CkmGauss.add, CkmGauss.sub, CkmGauss.mul] <;>
      ring
  · ext <;>
      dsimp [CkmMat3.mul, CkmMat3.sum3, CkmMat3.conjTranspose, CkmMat3.scaleReal, CkmMat3.one3,
        cayleySectorDenom, cayleySectorNumer, CkmGauss.one, CkmGauss.zero, CkmGauss.conj,
        CkmGauss.ofReal, CkmGauss.scaleReal, CkmGauss.normSq, CkmGauss.add, CkmGauss.mul] <;>
      ring
  · ext <;>
      dsimp [CkmMat3.mul, CkmMat3.sum3, CkmMat3.conjTranspose, CkmMat3.scaleReal, CkmMat3.one3,
        cayleySectorDenom, cayleySectorNumer, CkmGauss.one, CkmGauss.zero, CkmGauss.conj,
        CkmGauss.ofReal, CkmGauss.scaleReal, CkmGauss.normSq, CkmGauss.add, CkmGauss.mul] <;>
      ring
  · ext <;>
      dsimp [CkmMat3.det3, cayleySectorDenom, cayleySectorNumer, CkmGauss.conj,
        CkmGauss.ofReal, CkmGauss.scaleReal, CkmGauss.normSq, CkmGauss.add, CkmGauss.sub,
        CkmGauss.mul] <;>
      ring

/-- Associativity of `3 × 3` matrix multiplication on `CkmMat3 R`. -/
theorem ckmMat3_mul_assoc (A B C : CkmMat3 R) :
    CkmMat3.mul (CkmMat3.mul A B) C = CkmMat3.mul A (CkmMat3.mul B C) := by
  ext <;> dsimp [CkmMat3.mul, CkmMat3.sum3, CkmGauss.add, CkmGauss.mul] <;> ring

/-- Conjugate transpose of a product reverses order: `(A B)† = B† A†`. -/
theorem ckmMat3_conjTranspose_mul (A B : CkmMat3 R) :
    CkmMat3.conjTranspose (CkmMat3.mul A B) =
      CkmMat3.mul (CkmMat3.conjTranspose B) (CkmMat3.conjTranspose A) := by
  ext <;>
    dsimp [CkmMat3.conjTranspose, CkmMat3.mul, CkmMat3.sum3, CkmGauss.conj, CkmGauss.add,
      CkmGauss.mul] <;>
    ring

/-- Involution `(A†)† = A` on `CkmMat3 R`. -/
theorem ckmMat3_conjTranspose_involutive (A : CkmMat3 R) :
    CkmMat3.conjTranspose (CkmMat3.conjTranspose A) = A := by
  ext <;> dsimp [CkmMat3.conjTranspose, CkmGauss.conj] <;> ring

/-- Real scalar multiplication laws on `CkmMat3 R`. -/
theorem ckmMat3_scaleReal_mul_laws (A B : CkmMat3 R) (c d : R) :
    CkmMat3.mul (CkmMat3.scaleReal c CkmMat3.one3) A = CkmMat3.scaleReal c A ∧
    CkmMat3.mul (CkmMat3.scaleReal c A) B = CkmMat3.scaleReal c (CkmMat3.mul A B) ∧
    CkmMat3.scaleReal c (CkmMat3.scaleReal d A) = CkmMat3.scaleReal (c * d) A := by
  refine ⟨?_, ?_, ?_⟩
  · ext <;>
      dsimp [CkmMat3.mul, CkmMat3.sum3, CkmMat3.scaleReal, CkmMat3.one3, CkmGauss.one,
        CkmGauss.zero, CkmGauss.scaleReal, CkmGauss.add, CkmGauss.mul] <;>
      ring
  · ext <;>
      dsimp [CkmMat3.mul, CkmMat3.sum3, CkmMat3.scaleReal, CkmGauss.scaleReal, CkmGauss.add,
        CkmGauss.mul] <;>
      ring
  · ext <;> dsimp [CkmMat3.scaleReal, CkmGauss.scaleReal] <;> ring

/-- **Two-Sector Nearest-Neighbor Complex Skew-Cayley `SU(3)` Unitarity & Real Determinant Theorem
(`two_sector_ckm_unitarity_and_real_cube_det`):**
over every `[CommRing R]` and for **arbitrary complex hopping amplitudes** `(w₁₂, w₂₃)` and
`(z₁₂, z₂₃)` (`z₁₃^{(u)} = z₁₃^{(d)} = 0`):
1. `(I₃ - K_u) N_u = D_u (I₃ + K_u)` and `(I₃ - K_d) N_d = D_d (I₃ + K_d)`;
2. `V† V = (D_u² D_d²) I₃` and `V V† = (D_u² D_d²) I₃` for `V = N_u† N_d`;
3. `det₃ V = (D_u³ D_d³, 0)` (zero imaginary part for *all* relative phases `(φ₁, φ₂)`, keeping
   `θ̄_tree = 0` identically).
-- Ref: [kobayashi-maskawa1973], [fritzsch-xing2000] -/
theorem two_sector_ckm_unitarity_and_real_cube_det (w12 w23 z12 z23 : CkmGauss R) :
    let Du := cayleySectorDenom w12 w23
    let Dd := cayleySectorDenom z12 z23
    let V := ckmTwoSectorNumer w12 w23 z12 z23
    CkmMat3.mul (CkmMat3.sub CkmMat3.one3 (skewNearest3 w12 w23)) (cayleySectorNumer w12 w23) =
      CkmMat3.scaleReal Du (CkmMat3.add CkmMat3.one3 (skewNearest3 w12 w23)) ∧
    CkmMat3.mul (CkmMat3.sub CkmMat3.one3 (skewNearest3 z12 z23)) (cayleySectorNumer z12 z23) =
      CkmMat3.scaleReal Dd (CkmMat3.add CkmMat3.one3 (skewNearest3 z12 z23)) ∧
    CkmMat3.mul (CkmMat3.conjTranspose V) V =
      CkmMat3.scaleReal (Du ^ 2 * Dd ^ 2) CkmMat3.one3 ∧
    CkmMat3.mul V (CkmMat3.conjTranspose V) =
      CkmMat3.scaleReal (Du ^ 2 * Dd ^ 2) CkmMat3.one3 ∧
    CkmMat3.det3 V = CkmGauss.ofReal (Du ^ 3 * Dd ^ 3) := by
  dsimp only
  have hu := cayleySectorNumer_su3_laws w12 w23
  have hd := cayleySectorNumer_su3_laws z12 z23
  refine ⟨hu.1, hd.1, ?_, ?_, ?_⟩
  · unfold ckmTwoSectorNumer
    rw [ckmMat3_conjTranspose_mul, ckmMat3_conjTranspose_involutive]
    rw [ckmMat3_mul_assoc (CkmMat3.conjTranspose (cayleySectorNumer z12 z23))]
    rw [← ckmMat3_mul_assoc (cayleySectorNumer w12 w23)]
    rw [hu.2.2.1]
    rw [(ckmMat3_scaleReal_mul_laws (cayleySectorNumer z12 z23) CkmMat3.one3
      (cayleySectorDenom w12 w23 ^ 2) 1).1]
    rw [show CkmMat3.mul (CkmMat3.conjTranspose (cayleySectorNumer z12 z23))
          (CkmMat3.scaleReal (cayleySectorDenom w12 w23 ^ 2) (cayleySectorNumer z12 z23)) =
        CkmMat3.scaleReal (cayleySectorDenom w12 w23 ^ 2)
          (CkmMat3.mul (CkmMat3.conjTranspose (cayleySectorNumer z12 z23))
            (cayleySectorNumer z12 z23)) by
        ext <;>
          dsimp [CkmMat3.mul, CkmMat3.sum3, CkmMat3.scaleReal, CkmGauss.scaleReal,
            CkmGauss.add, CkmGauss.mul] <;>
          ring]
    rw [hd.2.1]
    ext <;>
      dsimp [CkmMat3.scaleReal, CkmMat3.one3, CkmGauss.one, CkmGauss.zero, CkmGauss.scaleReal] <;>
      ring
  · unfold ckmTwoSectorNumer
    rw [ckmMat3_conjTranspose_mul, ckmMat3_conjTranspose_involutive]
    rw [ckmMat3_mul_assoc (CkmMat3.conjTranspose (cayleySectorNumer w12 w23))]
    rw [← ckmMat3_mul_assoc (cayleySectorNumer z12 z23)]
    rw [hd.2.2.1]
    rw [(ckmMat3_scaleReal_mul_laws (cayleySectorNumer w12 w23) CkmMat3.one3
      (cayleySectorDenom z12 z23 ^ 2) 1).1]
    rw [show CkmMat3.mul (CkmMat3.conjTranspose (cayleySectorNumer w12 w23))
          (CkmMat3.scaleReal (cayleySectorDenom z12 z23 ^ 2) (cayleySectorNumer w12 w23)) =
        CkmMat3.scaleReal (cayleySectorDenom z12 z23 ^ 2)
          (CkmMat3.mul (CkmMat3.conjTranspose (cayleySectorNumer w12 w23))
            (cayleySectorNumer w12 w23)) by
        ext <;>
          dsimp [CkmMat3.mul, CkmMat3.sum3, CkmMat3.scaleReal, CkmGauss.scaleReal,
            CkmGauss.add, CkmGauss.mul] <;>
          ring]
    rw [hu.2.1]
    ext <;>
      dsimp [CkmMat3.scaleReal, CkmMat3.one3, CkmGauss.one, CkmGauss.zero, CkmGauss.scaleReal] <;>
      ring
  · unfold ckmTwoSectorNumer
    rw [CkmMat3.det3_mul, CkmMat3.det3_conjTranspose, hu.2.2.2, hd.2.2.2]
    ext <;> dsimp [CkmGauss.conj, CkmGauss.mul, CkmGauss.ofReal] <;> ring

end TwoSectorSkewCayley

/-! ## §3. Exact Cleared `V_{us}` & `V_{ub}` Interference Laws & `φ₁ = π / 2` Orthogonal Quadrature -/

section OffDiagonalInterference

variable {R : Type*} [CommRing R]

/-- **Exact General Complex Cleared `(1, 2)` (`V_{us}`) and `(1, 3)` (`V_{ub}`) Formulas
(`ckm_v12_and_v13_exact_entries`):**
for arbitrary complex nearest-neighbor hopping amplitudes `(w₁₂, w₂₃, z₁₂, z₂₃)` over `[CommRing R]`,
1. `V₁₂ = 2 (1 - |w₁₂|² + |w₂₃|²) z₁₂ - 2 (1 - |z₁₂|² - |z₂₃|²) w₁₂ - 4 w₁₂ w₂₃ z̄₂₃`;
2. `V₁₃ = 2 (1 - |w₁₂|² + |w₂₃|²) z₁₂ z₂₃ - 4 w₁₂ z₂₃ + 2 (1 + |z₁₂|² - |z₂₃|²) w₁₂ w₂₃`.
-- Ref: [fritzsch-xing1995], [fritzsch-xing2000] -/
theorem ckm_v12_and_v13_exact_entries (w12 w23 z12 z23 : CkmGauss R) :
    let V := ckmTwoSectorNumer w12 w23 z12 z23
    let nw12 := CkmGauss.normSq w12
    let nw23 := CkmGauss.normSq w23
    let nz12 := CkmGauss.normSq z12
    let nz23 := CkmGauss.normSq z23
    V.a12 =
      CkmGauss.sub
        (CkmGauss.sub
          (CkmGauss.scaleReal (2 * (1 - nw12 + nw23)) z12)
          (CkmGauss.scaleReal (2 * (1 - nz12 - nz23)) w12))
        (CkmGauss.scaleReal 4 (CkmGauss.mul (CkmGauss.mul w12 w23) (CkmGauss.conj z23))) ∧
    V.a13 =
      CkmGauss.add
        (CkmGauss.sub
          (CkmGauss.scaleReal (2 * (1 - nw12 + nw23)) (CkmGauss.mul z12 z23))
          (CkmGauss.scaleReal 4 (CkmGauss.mul w12 z23)))
        (CkmGauss.scaleReal (2 * (1 + nz12 - nz23)) (CkmGauss.mul w12 w23)) := by
  dsimp only
  constructor <;>
    ext <;>
    dsimp [ckmTwoSectorNumer, cayleySectorNumer, CkmMat3.mul, CkmMat3.sum3,
      CkmMat3.conjTranspose, CkmGauss.normSq, CkmGauss.ofReal, CkmGauss.scaleReal,
      CkmGauss.conj, CkmGauss.add, CkmGauss.sub, CkmGauss.mul] <;>
    ring

/-- **Relative-Phase `φ₁` Interference & Canonical `φ₁ = π / 2` Orthogonal Quadrature
(`ckm_v12_v13_phase_interference_and_quadrature`):**
for `w₁₂ = (a_u c₁, a_u s₁)` with `c₁² + s₁² = 1` (`c₁ = cos φ₁, s₁ = sin φ₁`) and real
`(w₂₃, z₁₂, z₂₃) = ((c_u, 0), (a_d, 0), (c_d, 0))`:
1. Leading Cabibbo quadrature: `|(a_d, -a_u)|² = a_d² + a_u²` vs. general phase
   `|(a_d - a_u c₁, -a_u s₁)|² = a_d² + a_u² - 2 a_u a_d c₁`;
2. Exact cleared `|V₁₂|²` (`V_{us}`) and `|V₁₃|²` (`V_{ub}`) phase-interference laws:
   `|V₁₂|² = A₁₂² + B₁₂² + 2 A₁₂ B₁₂ c₁` and `|V₁₃|² = C₁₃² + D₁₃² + 2 C₁₃ D₁₃ c₁`,
   where `A₁₂ = 2 a_d (1 - a_u² + c_u²)`, `B₁₂ = -2 a_u (1 - a_d² - c_d² + 2 c_u c_d)`,
   `C₁₃ = 2 a_d c_d (1 - a_u² + c_u²)`, and `D₁₃ = 2 a_u (-2 c_d + c_u (1 + a_d² - c_d²))`;
3. At the canonical `J² = -I` orthogonal complex structure `(c₁, s₁) = (0, 1)` (`φ₁ = π / 2`),
   both `cos φ₁` cross-terms vanish identically: `|V₁₂|² = A₁₂² + B₁₂²` and `|V₁₃|² = C₁₃² + D₁₃²`;
4. With a general `2–3` relative phase `w₂₃ = (c_u c₂, c_u s₂)` (`c₂² + s₂² = 1`) at `φ₁ = π / 2`,
   `V₁₃ = (2 a_d c_d (1 - a_u² + c_u²) - 2 a_u c_u s₂ (1 + a_d² - c_d²), 2 a_u (-2 c_d + c₂ c_u (1 + a_d² - c_d²)))`.
-- Ref: [cabibbo1963], [fritzsch-xing1995], [fritzsch-xing2000] -/
theorem ckm_v12_v13_phase_interference_and_quadrature
    (au ad cu cd c1 s1 c2 s2 : R) (hc1 : c1 ^ 2 + s1 ^ 2 = 1) (hc2 : c2 ^ 2 + s2 ^ 2 = 1) :
    let A12 := 2 * ad * (1 - au ^ 2 + cu ^ 2)
    let B12 := -2 * au * (1 - ad ^ 2 - cd ^ 2 + 2 * cu * cd)
    let C13 := 2 * ad * cd * (1 - au ^ 2 + cu ^ 2)
    let D13 := 2 * au * (-2 * cd + cu * (1 + ad ^ 2 - cd ^ 2))
    let Vgen := ckmTwoSectorNumer ⟨au * c1, au * s1⟩ ⟨cu, 0⟩ ⟨ad, 0⟩ ⟨cd, 0⟩
    let Vorth := ckmTwoSectorNumer ⟨0, au⟩ ⟨cu, 0⟩ ⟨ad, 0⟩ ⟨cd, 0⟩
    let Vtwo := ckmTwoSectorNumer ⟨0, au⟩ ⟨cu * c2, cu * s2⟩ ⟨ad, 0⟩ ⟨cd, 0⟩
    (CkmGauss.normSq ⟨ad, -au⟩ = ad ^ 2 + au ^ 2 ∧
      CkmGauss.normSq ⟨ad - au * c1, -au * s1⟩ = ad ^ 2 + au ^ 2 - 2 * au * ad * c1) ∧
    (CkmGauss.normSq Vgen.a12 = A12 ^ 2 + B12 ^ 2 + 2 * A12 * B12 * c1 ∧
      CkmGauss.normSq Vgen.a13 = C13 ^ 2 + D13 ^ 2 + 2 * C13 * D13 * c1) ∧
    (CkmGauss.normSq Vorth.a12 = A12 ^ 2 + B12 ^ 2 ∧
      CkmGauss.normSq Vorth.a13 = C13 ^ 2 + D13 ^ 2) ∧
    Vtwo.a13 =
      ⟨2 * ad * cd * (1 - au ^ 2 + cu ^ 2) - 2 * au * cu * s2 * (1 + ad ^ 2 - cd ^ 2),
       2 * au * (-2 * cd + c2 * cu * (1 + ad ^ 2 - cd ^ 2))⟩ := by
  dsimp only
  have hn1 : (au * c1) ^ 2 + (au * s1) ^ 2 = au ^ 2 := by
    linear_combination au ^ 2 * hc1
  have hn2 : (cu * c2) ^ 2 + (cu * s2) ^ 2 = cu ^ 2 := by
    linear_combination cu ^ 2 * hc2
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_⟩
  · dsimp [CkmGauss.normSq]; ring
  · dsimp [CkmGauss.normSq]
    linear_combination au ^ 2 * hc1
  · dsimp [ckmTwoSectorNumer, cayleySectorNumer, CkmMat3.mul, CkmMat3.sum3,
      CkmMat3.conjTranspose, CkmGauss.normSq, CkmGauss.ofReal, CkmGauss.scaleReal,
      CkmGauss.conj, CkmGauss.add, CkmGauss.mul]
    rw [hn1]
    linear_combination (4 * au ^ 2 * (1 - ad ^ 2 - cd ^ 2 + 2 * cu * cd) ^ 2) * hc1
  · dsimp [ckmTwoSectorNumer, cayleySectorNumer, CkmMat3.mul, CkmMat3.sum3,
      CkmMat3.conjTranspose, CkmGauss.normSq, CkmGauss.ofReal, CkmGauss.scaleReal,
      CkmGauss.conj, CkmGauss.add, CkmGauss.mul]
    rw [hn1]
    linear_combination (4 * au ^ 2 * (-2 * cd + cu * (1 + ad ^ 2 - cd ^ 2)) ^ 2) * hc1
  · dsimp [ckmTwoSectorNumer, cayleySectorNumer, CkmMat3.mul, CkmMat3.sum3,
      CkmMat3.conjTranspose, CkmGauss.normSq, CkmGauss.ofReal, CkmGauss.scaleReal,
      CkmGauss.conj, CkmGauss.add, CkmGauss.mul]
    ring
  · dsimp [ckmTwoSectorNumer, cayleySectorNumer, CkmMat3.mul, CkmMat3.sum3,
      CkmMat3.conjTranspose, CkmGauss.normSq, CkmGauss.ofReal, CkmGauss.scaleReal,
      CkmGauss.conj, CkmGauss.add, CkmGauss.mul]
    ring
  · ext <;>
      dsimp [ckmTwoSectorNumer, cayleySectorNumer, CkmMat3.mul, CkmMat3.sum3,
        CkmMat3.conjTranspose, CkmGauss.normSq, CkmGauss.ofReal, CkmGauss.scaleReal,
        CkmGauss.conj, CkmGauss.add, CkmGauss.mul] <;>
      rw [hn2] <;>
      ring

end OffDiagonalInterference

/-! ## §4. Cleared Jarlskog Plaquette `sin φ₁` Linearity & Strict Maximization at `φ₁ = π / 2` -/

section JarlskogLinearity

variable {R : Type*} [CommRing R]

/-- Cleared `(1, 2; 1, 2)` 4-entry Jarlskog CP-violating plaquette
`J₁₂^{cl}(V) = Im(V₁₁ V₂₂ V̄₁₂ V̄₂₁) ∈ R` (`J_CP = J₁₂^{cl}(V^{cl}) / (D_u⁴ D_d⁴)`). -/
def jarlskogPlaquette1122 (V : CkmMat3 R) : R :=
  (CkmGauss.mul
    (CkmGauss.mul V.a11 V.a22)
    (CkmGauss.mul (CkmGauss.conj V.a12) (CkmGauss.conj V.a21))).im

/-- Cleared `(1, 2; 2, 3)` 4-entry Jarlskog CP-violating plaquette
`J₂₃^{cl}(V) = Im(V₁₂ V₂₃ V̄₁₃ V̄₂₂) ∈ R`. -/
def jarlskogPlaquette1223 (V : CkmMat3 R) : R :=
  (CkmGauss.mul
    (CkmGauss.mul V.a12 V.a23)
    (CkmGauss.mul (CkmGauss.conj V.a13) (CkmGauss.conj V.a22))).im

/-- **Universal Equality of the `(1,2;1,2)` and `(1,2;2,3)` Jarlskog Plaquettes
(`jarlskog_plaquette_subblock_equality`):**
for all complex nearest-neighbor hopping amplitudes `(w₁₂, w₂₃, z₁₂, z₂₃)` over `[CommRing R]`,
`Im(V₁₁ V₂₂ V̄₁₂ V̄₂₁) = Im(V₁₂ V₂₃ V̄₁₃ V̄₂₂)` holds identically without division, following
directly from row-1/row-2 orthogonality `(V V†)₁₂ = 0`. -/
theorem jarlskog_plaquette_subblock_equality (w12 w23 z12 z23 : CkmGauss R) :
    let V := ckmTwoSectorNumer w12 w23 z12 z23
    jarlskogPlaquette1122 V = jarlskogPlaquette1223 V := by
  dsimp only
  set V := ckmTwoSectorNumer w12 w23 z12 z23
  have hVVd := (two_sector_ckm_unitarity_and_real_cube_det w12 w23 z12 z23).2.2.2.1
  have h12 : (CkmMat3.mul V (CkmMat3.conjTranspose V)).a12 = ⟨0, 0⟩ := by
    rw [hVVd]
    simp [CkmMat3.scaleReal, CkmMat3.one3, CkmGauss.scaleReal, CkmGauss.zero]
  have hRe : ((CkmMat3.mul V (CkmMat3.conjTranspose V)).a12).re = 0 := by
    rw [h12]
  have hIm : ((CkmMat3.mul V (CkmMat3.conjTranspose V)).a12).im = 0 := by
    rw [h12]
  dsimp [CkmMat3.mul, CkmMat3.sum3, CkmMat3.conjTranspose, CkmGauss.add, CkmGauss.mul,
    CkmGauss.conj] at hRe hIm
  dsimp [jarlskogPlaquette1122, jarlskogPlaquette1223, CkmGauss.mul, CkmGauss.conj]
  linear_combination
    (V.a22.im * V.a12.re - V.a22.re * V.a12.im) * hRe +
      (V.a22.re * V.a12.re + V.a22.im * V.a12.im) * hIm

/-- **Linearity of CKM CP Violation in `s₁ = sin φ₁` & Exact Vanishing at `φ₁ ∈ {0, π}`
(`ckm_offdiag_and_jarlskog_linear_in_sin_phi1`):**
for `w₁₂ = (a_u c₁, a_u s₁)` on the algebraic unit circle `c₁² + s₁² = 1`:
1. For arbitrary `(a_u, a_d, c_u, c_d)`, the off-diagonal CKM phase invariant factors purely linearly
   in `s₁ = sin φ₁` (independent of `c₁ = cos φ₁`):
   `Im(V₁₂ V̄₁₃) = 4 s₁ a_u a_d (1 - a_u² + c_u²)(c_d - c_u)(1 + a_d² + c_d²)`;
2. In the single-`23`-angle gauge (`c_u = 0`, absorbing the `2–3` rotation into `c_d`), the full
   4-entry Jarlskog plaquette factors purely linearly in `s₁ = sin φ₁` (independent of `c₁ = cos φ₁`):
   `Im(V₁₁ V₂₂ V̄₁₂ V̄₂₁) = 8 s₁ a_u a_d c_d² (1 - a_u²)(1 + a_u²)² (1 + a_d² - c_d²)(1 + a_d² + c_d²)`;
3. At `s₁ = 0` (`c₁ = ±1`, corresponding to `φ₁ ∈ {0, π}`), both `Im(V₁₂ V̄₁₃)` and
   `Im(V₁₁ V₂₂ V̄₁₂ V̄₂₁)` vanish identically (even for arbitrary non-zero `c_u`).
-- Ref: [kobayashi-maskawa1973], [fritzsch-xing1995], [fritzsch-xing2000] -/
theorem ckm_offdiag_and_jarlskog_linear_in_sin_phi1
    (au ad cu cd c1 s1 : R) (hc1 : c1 ^ 2 + s1 ^ 2 = 1) :
    let V := ckmTwoSectorNumer ⟨au * c1, au * s1⟩ ⟨cu, 0⟩ ⟨ad, 0⟩ ⟨cd, 0⟩
    let V0 := ckmTwoSectorNumer ⟨au * c1, au * s1⟩ ⟨0, 0⟩ ⟨ad, 0⟩ ⟨cd, 0⟩
    let Vreal := ckmTwoSectorNumer ⟨au * c1, 0⟩ ⟨cu, 0⟩ ⟨ad, 0⟩ ⟨cd, 0⟩
    (CkmGauss.mul V.a12 (CkmGauss.conj V.a13)).im =
      4 * s1 * au * ad * (1 - au ^ 2 + cu ^ 2) * (cd - cu) * (1 + ad ^ 2 + cd ^ 2) ∧
    jarlskogPlaquette1122 V0 =
      8 * s1 * au * ad * cd ^ 2 * (1 - au ^ 2) * (1 + au ^ 2) ^ 2 *
        (1 + ad ^ 2 - cd ^ 2) * (1 + ad ^ 2 + cd ^ 2) ∧
    ((CkmGauss.mul Vreal.a12 (CkmGauss.conj Vreal.a13)).im = 0 ∧
      jarlskogPlaquette1122 Vreal = 0) := by
  dsimp only
  have hn1 : (au * c1) ^ 2 + (au * s1) ^ 2 = au ^ 2 := by
    linear_combination au ^ 2 * hc1
  refine ⟨?_, ?_, ⟨?_, ?_⟩⟩
  · dsimp [ckmTwoSectorNumer, cayleySectorNumer, CkmMat3.mul, CkmMat3.sum3,
      CkmMat3.conjTranspose, CkmGauss.normSq, CkmGauss.ofReal, CkmGauss.scaleReal,
      CkmGauss.conj, CkmGauss.add, CkmGauss.mul]
    rw [hn1]
    ring
  · dsimp [ckmTwoSectorNumer, cayleySectorNumer, jarlskogPlaquette1122, CkmMat3.mul,
      CkmMat3.sum3, CkmMat3.conjTranspose, CkmGauss.normSq, CkmGauss.ofReal,
      CkmGauss.scaleReal, CkmGauss.conj, CkmGauss.add, CkmGauss.mul]
    linear_combination
      (-8 * ad * au ^ 3 * cd ^ 2 * s1 * (ad ^ 2 - cd ^ 2 + 1) * (ad ^ 2 + cd ^ 2 + 1) *
        (au ^ 4 * (c1 ^ 2 + s1 ^ 2) ^ 2 + au ^ 4 * (c1 ^ 2 + s1 ^ 2) + au ^ 4 +
          au ^ 2 * (c1 ^ 2 + s1 ^ 2) + au ^ 2 - 1)) * hc1
  · dsimp [ckmTwoSectorNumer, cayleySectorNumer, CkmMat3.mul, CkmMat3.sum3,
      CkmMat3.conjTranspose, CkmGauss.normSq, CkmGauss.ofReal, CkmGauss.scaleReal,
      CkmGauss.conj, CkmGauss.add, CkmGauss.mul]
    ring
  · dsimp [ckmTwoSectorNumer, cayleySectorNumer, jarlskogPlaquette1122, CkmMat3.mul,
      CkmMat3.sum3, CkmMat3.conjTranspose, CkmGauss.normSq, CkmGauss.ofReal,
      CkmGauss.scaleReal, CkmGauss.conj, CkmGauss.add, CkmGauss.mul]
    ring

end JarlskogLinearity

section OrderedJarlskogMax

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Global Maximization of Jarlskog CP Violation at the Canonical `J² = -I` Complex
Structure (`φ₁ = π / 2`, `(c₁, s₁) = (0, 1)`) (`jarlskog_strict_max_at_orthogonal_complex_structure`):**
over any strict linearly ordered `[CommRing R]`, in the hierarchical regime `0 < au`, `au² < 1`,
`0 < ad`, `0 < cd`, `cd² < 1 + ad²`:
1. At `(c₁, s₁) = (0, 1)` (`φ₁ = π / 2`), `0 < jarlskogPlaquette1122 V(0, 1)`;
2. For every point `(c₁, s₁)` on the unit circle `c₁² + s₁² = 1`,
   `jarlskogPlaquette1122 V(c₁, s₁) ≤ jarlskogPlaquette1122 V(0, 1)`;
3. Whenever `s₁ ≠ 1` (any phase away from `φ₁ = π / 2`), the inequality is strict:
   `jarlskogPlaquette1122 V(c₁, s₁) < jarlskogPlaquette1122 V(0, 1)`. -/
theorem jarlskog_strict_max_at_orthogonal_complex_structure
    (au ad cd c1 s1 : R)
    (hc1 : c1 ^ 2 + s1 ^ 2 = 1)
    (hauPos : 0 < au) (hauLt1 : au ^ 2 < 1)
    (hadPos : 0 < ad) (hcdPos : 0 < cd) (hcdBound : cd ^ 2 < 1 + ad ^ 2) :
    let Vorth := ckmTwoSectorNumer ⟨0, au⟩ ⟨0, 0⟩ ⟨ad, 0⟩ ⟨cd, 0⟩
    let Vgen := ckmTwoSectorNumer ⟨au * c1, au * s1⟩ ⟨0, 0⟩ ⟨ad, 0⟩ ⟨cd, 0⟩
    0 < jarlskogPlaquette1122 Vorth ∧
    jarlskogPlaquette1122 Vgen ≤ jarlskogPlaquette1122 Vorth ∧
    (s1 ≠ 1 → jarlskogPlaquette1122 Vgen < jarlskogPlaquette1122 Vorth) := by
  dsimp only
  set K : R :=
    8 * au * ad * cd ^ 2 * (1 - au ^ 2) * (1 + au ^ 2) ^ 2 *
      (1 + ad ^ 2 - cd ^ 2) * (1 + ad ^ 2 + cd ^ 2)
  have h1mau : 0 < 1 - au ^ 2 := by linarith
  have h1pau : 0 < 1 + au ^ 2 := by
    have hsq : 0 ≤ au ^ 2 := sq_nonneg au
    linarith
  have h1mad : 0 < 1 + ad ^ 2 - cd ^ 2 := by linarith
  have h1pad : 0 < 1 + ad ^ 2 + cd ^ 2 := by
    have h1 : 0 ≤ ad ^ 2 := sq_nonneg ad
    have h2 : 0 ≤ cd ^ 2 := sq_nonneg cd
    linarith
  have hcd2 : 0 < cd ^ 2 := sq_pos_of_ne_zero (ne_of_gt hcdPos)
  have hKPos : 0 < K := by
    dsimp [K]
    positivity
  have hGenEq :
      jarlskogPlaquette1122 (ckmTwoSectorNumer ⟨au * c1, au * s1⟩ ⟨0, 0⟩ ⟨ad, 0⟩ ⟨cd, 0⟩) =
        s1 * K := by
    have hLin := (ckm_offdiag_and_jarlskog_linear_in_sin_phi1 au ad 0 cd c1 s1 hc1).2.1
    rw [hLin]
    dsimp [K]
    ring
  have hOrthEq :
      jarlskogPlaquette1122 (ckmTwoSectorNumer ⟨0, au⟩ ⟨0, 0⟩ ⟨ad, 0⟩ ⟨cd, 0⟩) = K := by
    have hc01 : (0 : R) ^ 2 + (1 : R) ^ 2 = 1 := by norm_num
    have hLin01 := (ckm_offdiag_and_jarlskog_linear_in_sin_phi1 au ad 0 cd 0 1 hc01).2.1
    have hArgEq :
        ckmTwoSectorNumer (⟨au * 0, au * 1⟩ : CkmGauss R) ⟨0, 0⟩ ⟨ad, 0⟩ ⟨cd, 0⟩ =
          ckmTwoSectorNumer ⟨0, au⟩ ⟨0, 0⟩ ⟨ad, 0⟩ ⟨cd, 0⟩ := by
      congr 1 <;> ext <;> ring
    rw [← hArgEq, hLin01]
    dsimp [K]
    ring
  have hs1SqLe1 : s1 ^ 2 ≤ 1 := by
    have hcSq : 0 ≤ c1 ^ 2 := sq_nonneg c1
    linarith
  have hs1Le1 : s1 ≤ 1 := by
    by_contra hgt
    push_neg at hgt
    have hsub : 0 < s1 - 1 := by linarith
    have hsum : 0 < s1 + 1 := by linarith
    have hprod : 0 < (s1 - 1) * (s1 + 1) := mul_pos hsub hsum
    have hexp : (s1 - 1) * (s1 + 1) = s1 ^ 2 - 1 := by ring
    linarith
  have hDiff : K - s1 * K = (1 - s1) * K := by ring
  have hLe : s1 * K ≤ K := by
    have hNonneg : 0 ≤ (1 - s1) * K := mul_nonneg (by linarith) hKPos.le
    linarith
  refine ⟨by rw [hOrthEq]; exact hKPos, by rw [hGenEq, hOrthEq]; exact hLe, ?_⟩
  intro hne
  have hs1Lt1 : s1 < 1 := lt_of_le_of_ne hs1Le1 hne
  have hPosDiff : 0 < (1 - s1) * K := mul_pos (by linarith) hKPos
  rw [hGenEq, hOrthEq]
  linarith

end OrderedJarlskogMax

/-! ## §5. `[Conditional]` Hypothesis Carrier (`0` Global Instances) & Master Stage-`T2` Package -/

/-- **`[Conditional]` Hypothesis Carrier `ComplexSkewCayleyJarlskogClass` (`0` global instances):**
packages over any strict linearly ordered `[CommRing R]` the common-scale two-sector nearest-neighbor
complex skew-Cayley CKM model (`V_CKM = U_u† U_d` with canonical orthogonal `φ₁ = π / 2` phase
`w₁₂ = (0, a_u)`, two-sector `2–3` parameters `(w₂₃, z₂₃)`, and `z₁₃^{(u)} = z₁₃^{(d)} = 0`).
-- Ref: [kobayashi-maskawa1973], [wolfenstein1983], [fritzsch-xing1995], [fritzsch-xing2000] -/
class ComplexSkewCayleyJarlskogClass
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (au ad : R) (w23 : CkmGauss R) (cd : R) : Prop where
  au_pos : 0 < au
  ad_pos : 0 < ad
  cd_pos : 0 < cd
  jarlskog_plaquette_nonzero :
    jarlskogPlaquette1122 (ckmTwoSectorNumer ⟨0, au⟩ w23 ⟨ad, 0⟩ ⟨cd, 0⟩) ≠ 0

/-- Conditional consequences derived from `ComplexSkewCayleyJarlskogClass`:
exact `3 × 3` unitarity `V† V = (D_u² D_d²) I₃`, strictly positive real determinant
`(det₃ V).re = D_u³ D_d³ > 0` with `(det₃ V).im = 0` (`θ̄_tree = 0`), subblock plaquette equality
`J₁₂^{cl} = J₂₃^{cl}`, and non-zero CKM Jarlskog CP violation. -/
theorem complex_skew_cayley_jarlskog_derived
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (au ad : R) (w23 : CkmGauss R) (cd : R)
    [inst : ComplexSkewCayleyJarlskogClass R au ad w23 cd] :
    let V := ckmTwoSectorNumer (⟨0, au⟩ : CkmGauss R) w23 ⟨ad, 0⟩ ⟨cd, 0⟩
    let Du := cayleySectorDenom (⟨0, au⟩ : CkmGauss R) w23
    let Dd := cayleySectorDenom (⟨ad, 0⟩ : CkmGauss R) ⟨cd, 0⟩
    CkmMat3.mul (CkmMat3.conjTranspose V) V =
      CkmMat3.scaleReal (Du ^ 2 * Dd ^ 2) CkmMat3.one3 ∧
    (CkmMat3.det3 V).im = 0 ∧
    0 < (CkmMat3.det3 V).re ∧
    jarlskogPlaquette1122 V = jarlskogPlaquette1223 V ∧
    jarlskogPlaquette1122 V ≠ 0 := by
  dsimp only
  have hU := two_sector_ckm_unitarity_and_real_cube_det (⟨0, au⟩ : CkmGauss R) w23 ⟨ad, 0⟩ ⟨cd, 0⟩
  have hSub := jarlskog_plaquette_subblock_equality (⟨0, au⟩ : CkmGauss R) w23 ⟨ad, 0⟩ ⟨cd, 0⟩
  have hDuPos : 0 < cayleySectorDenom (⟨0, au⟩ : CkmGauss R) w23 := by
    unfold cayleySectorDenom CkmGauss.normSq
    have h1 : 0 ≤ au ^ 2 := sq_nonneg au
    have h2 : 0 ≤ w23.re ^ 2 := sq_nonneg w23.re
    have h3 : 0 ≤ w23.im ^ 2 := sq_nonneg w23.im
    linarith
  have hDdPos : 0 < cayleySectorDenom (⟨ad, 0⟩ : CkmGauss R) ⟨cd, 0⟩ := by
    unfold cayleySectorDenom CkmGauss.normSq
    have h1 : 0 ≤ ad ^ 2 := sq_nonneg ad
    have h2 : 0 ≤ cd ^ 2 := sq_nonneg cd
    linarith
  have hIm : (CkmMat3.det3 (ckmTwoSectorNumer (⟨0, au⟩ : CkmGauss R) w23 ⟨ad, 0⟩ ⟨cd, 0⟩)).im = 0 := by
    rw [hU.2.2.2.2]
    rfl
  have hRePos :
      0 < (CkmMat3.det3 (ckmTwoSectorNumer (⟨0, au⟩ : CkmGauss R) w23 ⟨ad, 0⟩ ⟨cd, 0⟩)).re := by
    rw [hU.2.2.2.2]
    dsimp [CkmGauss.ofReal]
    positivity
  exact ⟨hU.2.2.1, hIm, hRePos, hSub, inst.jarlskog_plaquette_nonzero⟩

/-- Concrete `ℤ` consistency witness for `ComplexSkewCayleyJarlskogClass` (`0` global instances):
at `au = 1, ad = 2, w23 = (1, 0), cd = 3`, `jarlskogPlaquette1122 V = 161280 ≠ 0`. -/
theorem complexSkewCayleyJarlskogClass_consistent_int :
    ComplexSkewCayleyJarlskogClass ℤ 1 2 ⟨1, 0⟩ 3 := by
  refine
    { au_pos := by norm_num
      ad_pos := by norm_num
      cd_pos := by norm_num
      jarlskog_plaquette_nonzero := by decide }

/-- **Master Stage-`T2` Package (`thm:complex-skew-cayley-full-ckm-jarlskog`):**
bundles (1) exact two-sector nearest-neighbor complex skew-Cayley `SU(3)` unitarity
`V† V = V V† = (D_u² D_d²) I₃` and phase-independent real cube determinant `det₃ V = (D_u³ D_d³, 0)`
(`θ̄_tree = 0`); (2) exact cleared `V_{us}` and `V_{ub}` relative-phase `φ₁` interference and
canonical `φ₁ = π / 2` orthogonal quadrature; and (3) subblock Jarlskog plaquette equality
`J₁₂^{cl} = J₂₃^{cl}`, exact `sin φ₁` linearity (vanishing at `φ₁ ∈ {0, π}`), and strict global
maximization over `c₁² + s₁² = 1` at `(c₁, s₁) = (0, 1)` (`φ₁ = π / 2`). -/
theorem complex_skew_cayley_jarlskog_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (w12 w23 z12 z23 : CkmGauss R)
    (au ad cu cd c1 s1 : R)
    (hc1 : c1 ^ 2 + s1 ^ 2 = 1)
    (hauPos : 0 < au) (hauLt1 : au ^ 2 < 1)
    (hadPos : 0 < ad) (hcdPos : 0 < cd) (hcdBound : cd ^ 2 < 1 + ad ^ 2) :
    let V := ckmTwoSectorNumer w12 w23 z12 z23
    let Du := cayleySectorDenom w12 w23
    let Dd := cayleySectorDenom z12 z23
    let Vgen := ckmTwoSectorNumer ⟨au * c1, au * s1⟩ ⟨cu, 0⟩ ⟨ad, 0⟩ ⟨cd, 0⟩
    let Vorth := ckmTwoSectorNumer ⟨0, au⟩ ⟨cu, 0⟩ ⟨ad, 0⟩ ⟨cd, 0⟩
    let V0gen := ckmTwoSectorNumer ⟨au * c1, au * s1⟩ ⟨0, 0⟩ ⟨ad, 0⟩ ⟨cd, 0⟩
    let V0orth := ckmTwoSectorNumer ⟨0, au⟩ ⟨0, 0⟩ ⟨ad, 0⟩ ⟨cd, 0⟩
    let A12 := 2 * ad * (1 - au ^ 2 + cu ^ 2)
    let B12 := -2 * au * (1 - ad ^ 2 - cd ^ 2 + 2 * cu * cd)
    let C13 := 2 * ad * cd * (1 - au ^ 2 + cu ^ 2)
    let D13 := 2 * au * (-2 * cd + cu * (1 + ad ^ 2 - cd ^ 2))
    (CkmMat3.mul (CkmMat3.conjTranspose V) V =
        CkmMat3.scaleReal (Du ^ 2 * Dd ^ 2) CkmMat3.one3 ∧
      CkmMat3.mul V (CkmMat3.conjTranspose V) =
        CkmMat3.scaleReal (Du ^ 2 * Dd ^ 2) CkmMat3.one3 ∧
      CkmMat3.det3 V = CkmGauss.ofReal (Du ^ 3 * Dd ^ 3)) ∧
    (CkmGauss.normSq Vgen.a12 = A12 ^ 2 + B12 ^ 2 + 2 * A12 * B12 * c1 ∧
      CkmGauss.normSq Vgen.a13 = C13 ^ 2 + D13 ^ 2 + 2 * C13 * D13 * c1 ∧
      CkmGauss.normSq Vorth.a12 = A12 ^ 2 + B12 ^ 2 ∧
      CkmGauss.normSq Vorth.a13 = C13 ^ 2 + D13 ^ 2) ∧
    (jarlskogPlaquette1122 V = jarlskogPlaquette1223 V ∧
      (CkmGauss.mul Vgen.a12 (CkmGauss.conj Vgen.a13)).im =
        4 * s1 * au * ad * (1 - au ^ 2 + cu ^ 2) * (cd - cu) * (1 + ad ^ 2 + cd ^ 2) ∧
      jarlskogPlaquette1122 V0gen =
        8 * s1 * au * ad * cd ^ 2 * (1 - au ^ 2) * (1 + au ^ 2) ^ 2 *
          (1 + ad ^ 2 - cd ^ 2) * (1 + ad ^ 2 + cd ^ 2) ∧
      0 < jarlskogPlaquette1122 V0orth ∧
      jarlskogPlaquette1122 V0gen ≤ jarlskogPlaquette1122 V0orth ∧
      (s1 ≠ 1 → jarlskogPlaquette1122 V0gen < jarlskogPlaquette1122 V0orth)) := by
  have hU := two_sector_ckm_unitarity_and_real_cube_det w12 w23 z12 z23
  have hc01 : (1 : R) ^ 2 + (0 : R) ^ 2 = 1 := by norm_num
  have hQ := ckm_v12_v13_phase_interference_and_quadrature au ad cu cd c1 s1 1 0 hc1 hc01
  have hSub := jarlskog_plaquette_subblock_equality w12 w23 z12 z23
  have hLin := ckm_offdiag_and_jarlskog_linear_in_sin_phi1 au ad cu cd c1 s1 hc1
  have hMax :=
    jarlskog_strict_max_at_orthogonal_complex_structure au ad cd c1 s1 hc1
      hauPos hauLt1 hadPos hcdPos hcdBound
  exact
    ⟨⟨hU.2.2.1, hU.2.2.2.1, hU.2.2.2.2⟩,
     ⟨hQ.2.1.1, hQ.2.1.2, hQ.2.2.1.1, hQ.2.2.1.2⟩,
     ⟨hSub, hLin.1, hLin.2.1, hMax.1, hMax.2.1, hMax.2.2⟩⟩

end QOU.StandardModel.ComplexSkewCayleyJarlskog
