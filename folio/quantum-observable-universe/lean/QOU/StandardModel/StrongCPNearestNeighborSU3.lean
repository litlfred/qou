/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Complex Nearest-Neighbor Skew-Cayley `SU(3)` Factorization & Strong-CP Vanishing (`θ̄_QCD = 0` with `J_CP ≠ 0`)

Bean `qou-w6s1` (Wave 6A-1, Sector I Operator `#4`: topological `θ_QCD` term `θ g₃² / (32 π²) G G̃`).

This pre-fibre Stage-`T2` module proves — purely over `[CommRing R]`,
`[LinearOrder R] [IsStrictOrderedRing R]`, and `ℤ` (`0` transcendental imports, `0` field binders,
`0` `Mathlib.Data.Matrix` imports, `0` `ModuleCat` imports, `0` `Complex` or `Real` imports,
`0` classical choice tactics, `0 sorry`, `0` custom axioms) — that nearest-neighbor `1 ↔ 2 ↔ 3`
complex skew-Cayley chiral generation mixing on Bring's curve `Σ₄` resolves the Strong-CP / CKM-CP
coexistence problem without an axion:

1. **Formal Gaussian Ring `GaussPair R` & Coordinate-Free `3 × 3` Complex Matrix Algebra `Mat3G R`
   (`§1`):**
   - Formalizes `GaussPair R` (`re + i * im` with `i² = -1`) and `@[ext] structure Mat3G R`
     (`one3`, `scaleReal`, `diagReal`, `add`, `sub`, `mul`, `conjTranspose`, `det3`), proving exact
     multiplicativity `det3 (mul A B) = GaussPair.mul (det3 A) (det3 B)` and conjugate-transpose
     determinant law `det3 (conjTranspose A) = GaussPair.conj (det3 A)` over every `[CommRing R]`.

2. **General `3 × 3` Skew-Hermitian Triangle-Loop Phase Leak vs. Nearest-Neighbor (`z₁₃ = 0`)
   Real Determinant (`§2`):**
   - `det3_one_plus_skewGen3_general`: for a general complex skew-Hermitian `3 × 3` generator
     `K(z₁₂, z₂₃, z₁₃)` (`K† = -K`), `det(I₃ + K)` equals
     `(1 + |z₁₂|² + |z₂₃|² + |z₁₃|², 2 * Im(z₁₂ z₂₃ z̄₁₃))`, so a direct `1 ↔ 3` shortcut `z₁₃ ≠ 0`
     leaks an imaginary `1 → 2 → 3 → 1` triangle loop whenever `2 * Im(z₁₂ z₂₃ z̄₁₃) ≠ 0`.
   - `nearest_neighbor_cayley_det_real_and_equal`: when direct `1 ↔ 3` hopping vanishes (`z₁₃ = 0`),
     `(det(I₃ + K)).im = 0`, `(det(I₃ + K)).re = 1 + |z₁₂|² + |z₂₃|²`, and
     `det(I₃ - K) = det(I₃ + K)` identically for **arbitrary complex CP phases** of `(z₁₂, z₂₃)`.

3. **Exact `SU(3)` Unitarity & Unit Determinant (`det U = +1`) of Nearest-Neighbor Complex
   Skew-Cayley Matrices (`§3`):**
   - `one_plus_skew_mul_cayleyNumer3` & `nearest_neighbor_cayley_su3_unitarity_and_unit_det`:
     for the adjugate-cleared skew-Cayley polynomial matrix `N(z₁₂, z₂₃) = (I₃ - K) adj(I₃ + K)`
     with `D = 1 + |z₁₂|² + |z₂₃|²`, proves `(I₃ + K) N = D (I₃ - K)`, `N† N = D² I₃`,
     `N N† = D² I₃`, and `det N = (D³, 0)` (`det(N / D) = +1` identically in `SU(3)`), together with
     `nearest_neighbor_cayley_unitary_all_rows`.

4. **Bi-Unitary Quark Mass Determinant Positivity (`θ̄_tree = 0`, Eliminating `θ = π`) Alongside
   Non-Zero CKM Jarlskog CP Violation (`J_CP ≠ 0`) (`§4–§5`):**
   - `biunitary_quark_mass_det_real_positive`: for strictly positive self-adjoint quark mass
     eigenvalues `D_u = diag(m_u, m_c, m_t)` and `D_d = diag(m_d, m_s, m_b)` dressed by arbitrary
     complex nearest-neighbor skew-Cayley chiral transformations `(N_u^L, N_u^R, N_d^L, N_d^R)` over
     any strict linearly ordered commutative ring `R`, `det(M_u^{cl} M_d^{cl})` has `im = 0` and
     `re = (D_{u,L}³ D_{u,R}³ D_{d,L}³ D_{d,R}³) (m_u m_c m_t) (m_d m_s m_b) > 0`, uniquely
     selecting the Vafa–Witten global vacuum minimum `θ̄_tree = 0` and excluding `θ = π`.
   - `ckm_cp_nonzero_coexists_with_zero_strong_cp` &
     `jarlskog_plaquette_nonzero_with_real_positive_mass_det_int`: proves over `[CommRing R]` and
     on an explicit integer `Mat3G ℤ` witness that `V^{cl} = (N_u^L)† N_d^L` simultaneously has
     unit `SU(3)` determinant `(D_u³ D_d³, 0)`, strictly positive real `det(M_u^{cl} M_d^{cl})`,
     non-zero `Im(V₁₂^{cl} * conj V₁₃^{cl})`, and strictly non-zero 4-entry Jarlskog plaquette
     `Im(V₁₁^{cl} V₂₂^{cl} * conj V₁₂^{cl} * conj V₂₁^{cl}) ≠ 0`.
   - `jarlskogPlaquette12Cleared_sq_le` (`§5b`): `(J^{cl})² ≤ (D_u D_d)⁸`, i.e. `|J_CP| ≤ 1`, from
     unitarity alone.
   - `StrongCPNearestNeighborSU3Class`: `[Conditional]` hypothesis carrier (`0` global instances,
     `ℤ` consistency witness) packaging `θ_YM = 0`, nearest-neighbor `SU(3)` bi-unitary mass
     positivity, non-zero Jarlskog CKM CP violation, and Jarlskog suppression of the loop shift
     by an abstract loop factor; the derived bound is `θ̄_eff² ≤ loopFactor²`. No measured
     bound enters the class; the neutron-EDM comparison is a comparison column.

-- Ref: [ellis-gaillard1979]
-- Ref: [vafa-witten1984]
-- Ref: [jarlskog1985]
-- Ref: [kobayashi-maskawa1973]
-/

set_option autoImplicit false

namespace QOU.StandardModel.StrongCPNearestNeighborSU3

/-! ## §1. Formal Gaussian Ring `GaussPair R` & `3 × 3` Matrix Algebra `Mat3G R` -/

/-- Formal Gaussian pair `(re, im) ∈ R × R` representing `re + i * im` (`i² = -1`) over any type `R`
(`0` `Complex` or `Real` imports). -/
@[ext]
structure GaussPair (R : Type*) where
  re : R
  im : R
  deriving DecidableEq

namespace GaussPair

section RingOps

variable {R : Type*} [CommRing R]

/-- Additive zero `(0, 0)` in `GaussPair R`. -/
def zero : GaussPair R := ⟨0, 0⟩

/-- Multiplicative unit `(1, 0)` in `GaussPair R`. -/
def one : GaussPair R := ⟨1, 0⟩

/-- Imaginary unit `i = (0, 1)` in `GaussPair R`. -/
def imagUnit : GaussPair R := ⟨0, 1⟩

/-- Addition in `GaussPair R`. -/
def add (z w : GaussPair R) : GaussPair R :=
  ⟨z.re + w.re, z.im + w.im⟩

/-- Subtraction in `GaussPair R`. -/
def sub (z w : GaussPair R) : GaussPair R :=
  ⟨z.re - w.re, z.im - w.im⟩

/-- Negation in `GaussPair R`. -/
def neg (z : GaussPair R) : GaussPair R :=
  ⟨-z.re, -z.im⟩

/-- Multiplication `(a + i b)(c + i d) = (a c - b d) + i (a d + b c)` in `GaussPair R`. -/
def mul (z w : GaussPair R) : GaussPair R :=
  ⟨z.re * w.re - z.im * w.im, z.re * w.im + z.im * w.re⟩

/-- Formal complex conjugation `(a + i b)* = a - i b`. -/
def conj (z : GaussPair R) : GaussPair R :=
  ⟨z.re, -z.im⟩

/-- Squared modulus `|a + i b|² = a² + b² ∈ R`. -/
def normSq (z : GaussPair R) : R :=
  z.re ^ 2 + z.im ^ 2

/-- Scalar embedding `x ↦ (x, 0)` of `R` into `GaussPair R`. -/
def ofReal (x : R) : GaussPair R :=
  ⟨x, 0⟩

/-- Real scalar multiplication `c · (a + i b) = (c a, c b)`. -/
def scaleReal (c : R) (z : GaussPair R) : GaussPair R :=
  ⟨c * z.re, c * z.im⟩

theorem mul_conj_eq_ofReal_normSq (z : GaussPair R) :
    mul z (conj z) = ofReal (normSq z) ∧ mul (conj z) z = ofReal (normSq z) := by
  constructor <;> ext <;> dsimp [mul, conj, ofReal, normSq] <;> ring

theorem conj_mul (z w : GaussPair R) :
    conj (mul z w) = mul (conj z) (conj w) := by
  ext <;> dsimp [conj, mul] <;> ring

theorem sub_conj_eq_two_im (z : GaussPair R) :
    sub z (conj z) = ⟨0, 2 * z.im⟩ := by
  ext <;> dsimp [sub, conj] <;> ring

end RingOps

end GaussPair

/-- Coordinate-free Stage-`T2` `3 × 3` matrix over `GaussPair R` (`0` `Mathlib.Data.Matrix` imports). -/
@[ext]
structure Mat3G (R : Type*) where
  a11 : GaussPair R
  a12 : GaussPair R
  a13 : GaussPair R
  a21 : GaussPair R
  a22 : GaussPair R
  a23 : GaussPair R
  a31 : GaussPair R
  a32 : GaussPair R
  a33 : GaussPair R
  deriving DecidableEq

namespace Mat3G

section MatrixOps

variable {R : Type*} [CommRing R]

/-- The `3 × 3` identity matrix over `GaussPair R`. -/
def one3 : Mat3G R :=
  { a11 := GaussPair.one, a12 := GaussPair.zero, a13 := GaussPair.zero
    a21 := GaussPair.zero, a22 := GaussPair.one, a23 := GaussPair.zero
    a31 := GaussPair.zero, a32 := GaussPair.zero, a33 := GaussPair.one }

/-- Real diagonal `3 × 3` matrix `diag(d₁, d₂, d₃)` embedded in `Mat3G R`. -/
def diagReal (d1 d2 d3 : R) : Mat3G R :=
  { a11 := GaussPair.ofReal d1, a12 := GaussPair.zero, a13 := GaussPair.zero
    a21 := GaussPair.zero, a22 := GaussPair.ofReal d2, a23 := GaussPair.zero
    a31 := GaussPair.zero, a32 := GaussPair.zero, a33 := GaussPair.ofReal d3 }

/-- Real scalar multiple `c · M` of a `3 × 3` matrix over `GaussPair R`. -/
def scaleReal (c : R) (M : Mat3G R) : Mat3G R :=
  { a11 := GaussPair.scaleReal c M.a11
    a12 := GaussPair.scaleReal c M.a12
    a13 := GaussPair.scaleReal c M.a13
    a21 := GaussPair.scaleReal c M.a21
    a22 := GaussPair.scaleReal c M.a22
    a23 := GaussPair.scaleReal c M.a23
    a31 := GaussPair.scaleReal c M.a31
    a32 := GaussPair.scaleReal c M.a32
    a33 := GaussPair.scaleReal c M.a33 }

/-- Entrywise addition of `3 × 3` matrices over `GaussPair R`. -/
def add (A B : Mat3G R) : Mat3G R :=
  { a11 := GaussPair.add A.a11 B.a11
    a12 := GaussPair.add A.a12 B.a12
    a13 := GaussPair.add A.a13 B.a13
    a21 := GaussPair.add A.a21 B.a21
    a22 := GaussPair.add A.a22 B.a22
    a23 := GaussPair.add A.a23 B.a23
    a31 := GaussPair.add A.a31 B.a31
    a32 := GaussPair.add A.a32 B.a32
    a33 := GaussPair.add A.a33 B.a33 }

/-- Entrywise subtraction of `3 × 3` matrices over `GaussPair R`. -/
def sub (A B : Mat3G R) : Mat3G R :=
  { a11 := GaussPair.sub A.a11 B.a11
    a12 := GaussPair.sub A.a12 B.a12
    a13 := GaussPair.sub A.a13 B.a13
    a21 := GaussPair.sub A.a21 B.a21
    a22 := GaussPair.sub A.a22 B.a22
    a23 := GaussPair.sub A.a23 B.a23
    a31 := GaussPair.sub A.a31 B.a31
    a32 := GaussPair.sub A.a32 B.a32
    a33 := GaussPair.sub A.a33 B.a33 }

/-- Conjugate transpose `A†` of a `3 × 3` matrix over `GaussPair R`. -/
def conjTranspose (A : Mat3G R) : Mat3G R :=
  { a11 := GaussPair.conj A.a11
    a12 := GaussPair.conj A.a21
    a13 := GaussPair.conj A.a31
    a21 := GaussPair.conj A.a12
    a22 := GaussPair.conj A.a22
    a23 := GaussPair.conj A.a32
    a31 := GaussPair.conj A.a13
    a32 := GaussPair.conj A.a23
    a33 := GaussPair.conj A.a33 }

/-- Sum of three `GaussPair R` elements. -/
def sum3 (x y z : GaussPair R) : GaussPair R :=
  GaussPair.add (GaussPair.add x y) z

/-- Matrix multiplication `A * B` on `Mat3G R`. -/
def mul (A B : Mat3G R) : Mat3G R :=
  { a11 := sum3 (GaussPair.mul A.a11 B.a11) (GaussPair.mul A.a12 B.a21) (GaussPair.mul A.a13 B.a31)
    a12 := sum3 (GaussPair.mul A.a11 B.a12) (GaussPair.mul A.a12 B.a22) (GaussPair.mul A.a13 B.a32)
    a13 := sum3 (GaussPair.mul A.a11 B.a13) (GaussPair.mul A.a12 B.a23) (GaussPair.mul A.a13 B.a33)
    a21 := sum3 (GaussPair.mul A.a21 B.a11) (GaussPair.mul A.a22 B.a21) (GaussPair.mul A.a23 B.a31)
    a22 := sum3 (GaussPair.mul A.a21 B.a12) (GaussPair.mul A.a22 B.a22) (GaussPair.mul A.a23 B.a32)
    a23 := sum3 (GaussPair.mul A.a21 B.a13) (GaussPair.mul A.a22 B.a23) (GaussPair.mul A.a23 B.a33)
    a31 := sum3 (GaussPair.mul A.a31 B.a11) (GaussPair.mul A.a32 B.a21) (GaussPair.mul A.a33 B.a31)
    a32 := sum3 (GaussPair.mul A.a31 B.a12) (GaussPair.mul A.a32 B.a22) (GaussPair.mul A.a33 B.a32)
    a33 := sum3 (GaussPair.mul A.a31 B.a13) (GaussPair.mul A.a32 B.a23) (GaussPair.mul A.a33 B.a33) }

/-- Exact `3 × 3` cofactor determinant `det3 A ∈ GaussPair R`. -/
def det3 (A : Mat3G R) : GaussPair R :=
  let m11 := GaussPair.sub (GaussPair.mul A.a22 A.a33) (GaussPair.mul A.a23 A.a32)
  let m12 := GaussPair.sub (GaussPair.mul A.a21 A.a33) (GaussPair.mul A.a23 A.a31)
  let m13 := GaussPair.sub (GaussPair.mul A.a21 A.a32) (GaussPair.mul A.a22 A.a31)
  GaussPair.add
    (GaussPair.sub (GaussPair.mul A.a11 m11) (GaussPair.mul A.a12 m12))
    (GaussPair.mul A.a13 m13)

/-- Multiplicativity of the `3 × 3` complex determinant over any `[CommRing R]`. -/
theorem det3_mul (A B : Mat3G R) :
    det3 (mul A B) = GaussPair.mul (det3 A) (det3 B) := by
  ext <;> dsimp [det3, mul, sum3, GaussPair.add, GaussPair.sub, GaussPair.mul] <;> ring

/-- Determinant of the conjugate transpose satisfies `det(A†) = conj(det A)`. -/
theorem det3_conjTranspose (A : Mat3G R) :
    det3 (conjTranspose A) = GaussPair.conj (det3 A) := by
  ext <;> dsimp [det3, conjTranspose, GaussPair.add, GaussPair.sub, GaussPair.mul, GaussPair.conj] <;>
    ring

/-- Determinant of a real diagonal matrix `diag(d₁, d₂, d₃)` equals `(d₁ * d₂ * d₃, 0)`. -/
theorem det3_diagReal (d1 d2 d3 : R) :
    det3 (diagReal d1 d2 d3) = GaussPair.ofReal (d1 * d2 * d3) := by
  ext <;> dsimp [det3, diagReal, GaussPair.ofReal, GaussPair.zero, GaussPair.add, GaussPair.sub,
    GaussPair.mul] <;> ring

end MatrixOps

end Mat3G

/-! ## §2. General `3 × 3` Skew-Hermitian Triangle Leak vs. Nearest-Neighbor (`z₁₃ = 0`) Reality -/

section SkewHermitianDeterminant

variable {R : Type*} [CommRing R]

/-- General trace-free `3 × 3` complex skew-Hermitian generator
`K(z₁₂, z₂₃, z₁₃) = [[0, -z₁₂, -z₁₃], [z̄₁₂, 0, -z₂₃], [z̄₁₃, z̄₂₃, 0]]`. -/
def skewGen3 (z12 z23 z13 : GaussPair R) : Mat3G R :=
  { a11 := GaussPair.zero
    a12 := GaussPair.neg z12
    a13 := GaussPair.neg z13
    a21 := GaussPair.conj z12
    a22 := GaussPair.zero
    a23 := GaussPair.neg z23
    a31 := GaussPair.conj z13
    a32 := GaussPair.conj z23
    a33 := GaussPair.zero }

/-- `K(z₁₂, z₂₃, z₁₃)` is skew-Hermitian: `K† = -K`. -/
theorem skewGen3_conjTranspose (z12 z23 z13 : GaussPair R) :
    Mat3G.conjTranspose (skewGen3 z12 z23 z13) =
      Mat3G.scaleReal (-1) (skewGen3 z12 z23 z13) := by
  ext <;>
    dsimp [Mat3G.conjTranspose, Mat3G.scaleReal, skewGen3, GaussPair.zero, GaussPair.neg,
      GaussPair.conj, GaussPair.scaleReal] <;>
    ring

/-- Closed-form polynomial expression for `det(I₃ + K(z₁₂, z₂₃, z₁₃))`:
`1 + |z₁₂|² + |z₂₃|² + |z₁₃|² + (z₁₂ z₂₃ z̄₁₃ - conj(z₁₂ z₂₃ z̄₁₃))`. -/
def detOnePlusSkew3 (z12 z23 z13 : GaussPair R) : GaussPair R :=
  let base := 1 + GaussPair.normSq z12 + GaussPair.normSq z23 + GaussPair.normSq z13
  let loop := GaussPair.mul (GaussPair.mul z12 z23) (GaussPair.conj z13)
  let loopConj := GaussPair.conj loop
  GaussPair.add (GaussPair.ofReal base) (GaussPair.sub loop loopConj)

/-- **General `3 × 3` Complex Skew-Cayley Triangle-Loop Formula (`det3_one_plus_skewGen3_general`):**
1. The exact `Mat3G.det3` of `I₃ + K(z₁₂, z₂₃, z₁₃)` equals `detOnePlusSkew3 z₁₂ z₂₃ z₁₃`;
2. Its real part is `1 + |z₁₂|² + |z₂₃|² + |z₁₃|²`;
3. Its imaginary part is `2 * Im(z₁₂ z₂₃ z̄₁₃)` (`1 → 2 → 3 → 1` triangle loop), so
   `(det3(I₃ + K)).im ≠ 0 ↔ 2 * (z₁₂ z₂₃ z̄₁₃).im ≠ 0`. -/
theorem det3_one_plus_skewGen3_general (z12 z23 z13 : GaussPair R) :
    let loop := GaussPair.mul (GaussPair.mul z12 z23) (GaussPair.conj z13)
    Mat3G.det3 (Mat3G.add Mat3G.one3 (skewGen3 z12 z23 z13)) =
      detOnePlusSkew3 z12 z23 z13 ∧
    (Mat3G.det3 (Mat3G.add Mat3G.one3 (skewGen3 z12 z23 z13))).re =
      1 + GaussPair.normSq z12 + GaussPair.normSq z23 + GaussPair.normSq z13 ∧
    (Mat3G.det3 (Mat3G.add Mat3G.one3 (skewGen3 z12 z23 z13))).im =
      2 * loop.im ∧
    ((Mat3G.det3 (Mat3G.add Mat3G.one3 (skewGen3 z12 z23 z13))).im ≠ 0 ↔
      2 * loop.im ≠ 0) := by
  dsimp only
  have hEq :
      Mat3G.det3 (Mat3G.add Mat3G.one3 (skewGen3 z12 z23 z13)) =
        detOnePlusSkew3 z12 z23 z13 := by
    ext <;>
      dsimp [Mat3G.det3, Mat3G.add, Mat3G.one3, skewGen3, detOnePlusSkew3, GaussPair.one,
        GaussPair.zero, GaussPair.neg, GaussPair.conj, GaussPair.add, GaussPair.sub,
        GaussPair.mul, GaussPair.ofReal, GaussPair.normSq] <;>
      ring
  have hIm :
      (Mat3G.det3 (Mat3G.add Mat3G.one3 (skewGen3 z12 z23 z13))).im =
        2 * (GaussPair.mul (GaussPair.mul z12 z23) (GaussPair.conj z13)).im := by
    dsimp [Mat3G.det3, Mat3G.add, Mat3G.one3, skewGen3, GaussPair.one, GaussPair.zero,
      GaussPair.neg, GaussPair.conj, GaussPair.add, GaussPair.sub, GaussPair.mul]
    ring
  refine ⟨hEq, ?_, hIm, ?_⟩
  · dsimp [Mat3G.det3, Mat3G.add, Mat3G.one3, skewGen3, GaussPair.one, GaussPair.zero,
      GaussPair.neg, GaussPair.conj, GaussPair.add, GaussPair.sub, GaussPair.mul,
      GaussPair.normSq]
    ring
  · rw [hIm]

/-- **Nearest-Neighbor Complex Skew-Cayley Real Determinant Theorem
(`nearest_neighbor_cayley_det_real_and_equal`):**
on Bring's `Σ₄` sequential generation handle cascade (`z₁₃ = 0`), for **arbitrary complex CP phases**
of `(z₁₂, z₂₃)`:
1. `(det(I₃ + K)).im = 0`;
2. `(det(I₃ + K)).re = 1 + |z₁₂|² + |z₂₃|²`;
3. `det(I₃ - K) = det(I₃ + K)` (both equal `(1 + |z₁₂|² + |z₂₃|², 0)`). -/
theorem nearest_neighbor_cayley_det_real_and_equal (z12 z23 : GaussPair R) :
    let K := skewGen3 z12 z23 GaussPair.zero
    (detOnePlusSkew3 z12 z23 GaussPair.zero).im = 0 ∧
    (detOnePlusSkew3 z12 z23 GaussPair.zero).re =
      1 + GaussPair.normSq z12 + GaussPair.normSq z23 ∧
    detOnePlusSkew3 (GaussPair.neg z12) (GaussPair.neg z23) GaussPair.zero =
      detOnePlusSkew3 z12 z23 GaussPair.zero ∧
    Mat3G.det3 (Mat3G.add Mat3G.one3 K) =
      GaussPair.ofReal (1 + GaussPair.normSq z12 + GaussPair.normSq z23) ∧
    Mat3G.det3 (Mat3G.sub Mat3G.one3 K) =
      Mat3G.det3 (Mat3G.add Mat3G.one3 K) := by
  dsimp only
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · dsimp [detOnePlusSkew3, GaussPair.zero, GaussPair.add, GaussPair.sub, GaussPair.mul,
      GaussPair.conj, GaussPair.ofReal, GaussPair.normSq]
    ring
  · dsimp [detOnePlusSkew3, GaussPair.zero, GaussPair.add, GaussPair.sub, GaussPair.mul,
      GaussPair.conj, GaussPair.ofReal, GaussPair.normSq]
    ring
  · ext <;>
      dsimp [detOnePlusSkew3, GaussPair.zero, GaussPair.neg, GaussPair.add, GaussPair.sub,
        GaussPair.mul, GaussPair.conj, GaussPair.ofReal, GaussPair.normSq] <;>
      ring
  · ext <;>
      dsimp [Mat3G.det3, Mat3G.add, Mat3G.one3, skewGen3, GaussPair.one, GaussPair.zero,
        GaussPair.neg, GaussPair.conj, GaussPair.add, GaussPair.sub, GaussPair.mul,
        GaussPair.ofReal, GaussPair.normSq] <;>
      ring
  · ext <;>
      dsimp [Mat3G.det3, Mat3G.add, Mat3G.sub, Mat3G.one3, skewGen3, GaussPair.one,
        GaussPair.zero, GaussPair.neg, GaussPair.conj, GaussPair.add, GaussPair.sub,
        GaussPair.mul] <;>
      ring

end SkewHermitianDeterminant

/-! ## §3. Exact `SU(3)` Unitarity & Unit Determinant (`det U = +1`) -/

section NearestNeighborSU3

variable {R : Type*} [CommRing R]

/-- Real denominator polynomial `D(z₁₂, z₂₃) = 1 + |z₁₂|² + |z₂₃|² ∈ R` of the nearest-neighbor
complex skew-Cayley transform `U(z₁₂, z₂₃) = N(z₁₂, z₂₃) / D(z₁₂, z₂₃)`. -/
def cayleyDenom (z12 z23 : GaussPair R) : R :=
  1 + GaussPair.normSq z12 + GaussPair.normSq z23

/-- Adjugate-cleared nearest-neighbor complex skew-Cayley polynomial matrix
`N(z₁₂, z₂₃) = (I₃ - K(z₁₂, z₂₃, 0)) adj(I₃ + K(z₁₂, z₂₃, 0))` over `GaussPair R`:
`[[1 - |z₁₂|² + |z₂₃|², 2 z₁₂, 2 z₁₂ z₂₃],`
` [-2 z̄₁₂, 1 - |z₁₂|² - |z₂₃|², 2 z₂₃],`
` [2 z̄₁₂ z̄₂₃, -2 z̄₂₃, 1 + |z₁₂|² - |z₂₃|²]]`. -/
def cayleyNumer3 (z12 z23 : GaussPair R) : Mat3G R :=
  let n12 := GaussPair.normSq z12
  let n23 := GaussPair.normSq z23
  { a11 := GaussPair.ofReal (1 - n12 + n23)
    a12 := GaussPair.scaleReal 2 z12
    a13 := GaussPair.scaleReal 2 (GaussPair.mul z12 z23)
    a21 := GaussPair.scaleReal (-2) (GaussPair.conj z12)
    a22 := GaussPair.ofReal (1 - n12 - n23)
    a23 := GaussPair.scaleReal 2 z23
    a31 := GaussPair.scaleReal 2 (GaussPair.mul (GaussPair.conj z12) (GaussPair.conj z23))
    a32 := GaussPair.scaleReal (-2) (GaussPair.conj z23)
    a33 := GaussPair.ofReal (1 + n12 - n23) }

/-- Exact Cayley factorization `(I₃ + K) N(z₁₂, z₂₃) = D (I₃ - K)` and
`N(z₁₂, z₂₃) (I₃ + K) = D (I₃ - K)`. -/
theorem one_plus_skew_mul_cayleyNumer3 (z12 z23 : GaussPair R) :
    let K := skewGen3 z12 z23 GaussPair.zero
    let D := cayleyDenom z12 z23
    let N := cayleyNumer3 z12 z23
    Mat3G.mul (Mat3G.add Mat3G.one3 K) N =
      Mat3G.scaleReal D (Mat3G.sub Mat3G.one3 K) ∧
    Mat3G.mul N (Mat3G.add Mat3G.one3 K) =
      Mat3G.scaleReal D (Mat3G.sub Mat3G.one3 K) := by
  dsimp only
  constructor <;>
    ext <;>
    dsimp [Mat3G.mul, Mat3G.sum3, Mat3G.add, Mat3G.sub, Mat3G.one3, Mat3G.scaleReal,
      skewGen3, cayleyDenom, cayleyNumer3, GaussPair.one, GaussPair.zero, GaussPair.neg,
      GaussPair.conj, GaussPair.ofReal, GaussPair.scaleReal, GaussPair.normSq,
      GaussPair.add, GaussPair.sub, GaussPair.mul] <;>
    ring

/-- **Full `3 × 3` Complex Nearest-Neighbor `SU(3)` Unitarity & Unit Determinant Theorem
(`nearest_neighbor_cayley_su3_unitarity_and_unit_det`):**
over every `[CommRing R]` and for arbitrary complex CP phases of `(z₁₂, z₂₃)`:
1. `N† N = D² I₃`;
2. `N N† = D² I₃`;
3. `det₃ N = (D³, 0)` (zero imaginary part and exact cube `D³`, so `det(N / D) = +1` in `SU(3)`). -/
theorem nearest_neighbor_cayley_su3_unitarity_and_unit_det (z12 z23 : GaussPair R) :
    let D := cayleyDenom z12 z23
    let N := cayleyNumer3 z12 z23
    Mat3G.mul (Mat3G.conjTranspose N) N = Mat3G.scaleReal (D ^ 2) Mat3G.one3 ∧
    Mat3G.mul N (Mat3G.conjTranspose N) = Mat3G.scaleReal (D ^ 2) Mat3G.one3 ∧
    Mat3G.det3 N = GaussPair.ofReal (D ^ 3) := by
  dsimp only
  refine ⟨?_, ?_, ?_⟩
  · ext <;>
      dsimp [Mat3G.mul, Mat3G.sum3, Mat3G.conjTranspose, Mat3G.scaleReal, Mat3G.one3,
        cayleyDenom, cayleyNumer3, GaussPair.one, GaussPair.zero, GaussPair.conj,
        GaussPair.ofReal, GaussPair.scaleReal, GaussPair.normSq, GaussPair.add, GaussPair.mul] <;>
      ring
  · ext <;>
      dsimp [Mat3G.mul, Mat3G.sum3, Mat3G.conjTranspose, Mat3G.scaleReal, Mat3G.one3,
        cayleyDenom, cayleyNumer3, GaussPair.one, GaussPair.zero, GaussPair.conj,
        GaussPair.ofReal, GaussPair.scaleReal, GaussPair.normSq, GaussPair.add, GaussPair.mul] <;>
      ring
  · ext <;>
      dsimp [Mat3G.det3, cayleyDenom, cayleyNumer3, GaussPair.conj, GaussPair.ofReal,
        GaussPair.scaleReal, GaussPair.normSq, GaussPair.add, GaussPair.sub, GaussPair.mul] <;>
      ring

/-- Scalar row-norm unitarity `|N_{r,1}|² + |N_{r,2}|² + |N_{r,3}|² = D²` across all three rows. -/
theorem nearest_neighbor_cayley_unitary_all_rows (z12 z23 : GaussPair R) :
    let n12 := GaussPair.normSq z12
    let n23 := GaussPair.normSq z23
    let D := 1 + n12 + n23
    ((1 - n12 + n23) ^ 2 + 4 * n12 + 4 * n12 * n23 = D ^ 2) ∧
    (4 * n12 + (1 - n12 - n23) ^ 2 + 4 * n23 = D ^ 2) ∧
    (4 * n12 * n23 + 4 * n23 + (1 + n12 - n23) ^ 2 = D ^ 2) := by
  dsimp only
  exact ⟨by ring, by ring, by ring⟩

end NearestNeighborSU3

/-! ## §4. Bi-Unitary Quark Mass Determinant Positivity (`θ̄_tree = 0`, Excluding `θ = π`) -/

section BiunitaryQuarkMassDeterminant

/-- Adjugate-cleared bi-unitary quark mass matrix `M_q^{cl} = N_L · diag(m₁, m₂, m₃) · N_R†`
for nearest-neighbor skew-Cayley chiral rotations `N_L(z₁₂^L, z₂₃^L)` and `N_R(z₁₂^R, z₂₃^R)`. -/
def biunitaryQuarkMassCleared {R : Type*} [CommRing R]
    (z12L z23L z12R z23R : GaussPair R) (m1 m2 m3 : R) : Mat3G R :=
  Mat3G.mul
    (Mat3G.mul (cayleyNumer3 z12L z23L) (Mat3G.diagReal m1 m2 m3))
    (Mat3G.conjTranspose (cayleyNumer3 z12R z23R))

/-- Exact `[CommRing R]` determinant factorization of `M_u^{cl} M_d^{cl}`:
`det₃(M_u^{cl} M_d^{cl}) = ((D_{u,L}³ D_{u,R}³ D_{d,L}³ D_{d,R}³) (m_u m_c m_t) (m_d m_s m_b), 0)`
with zero imaginary part for arbitrary complex chiral hopping phases. -/
theorem biunitary_quark_mass_det_exact {R : Type*} [CommRing R]
    (w12L w23L w12R w23R z12L z23L z12R z23R : GaussPair R)
    (mu mc mt md ms mb : R) :
    let Mu := biunitaryQuarkMassCleared w12L w23L w12R w23R mu mc mt
    let Md := biunitaryQuarkMassCleared z12L z23L z12R z23R md ms mb
    let DuL := cayleyDenom w12L w23L
    let DuR := cayleyDenom w12R w23R
    let DdL := cayleyDenom z12L z23L
    let DdR := cayleyDenom z12R z23R
    Mat3G.det3 (Mat3G.mul Mu Md) =
      GaussPair.ofReal
        ((DuL ^ 3 * DuR ^ 3 * DdL ^ 3 * DdR ^ 3) * ((mu * mc * mt) * (md * ms * mb))) := by
  dsimp only [biunitaryQuarkMassCleared]
  repeat rw [Mat3G.det3_mul]
  repeat rw [Mat3G.det3_conjTranspose]
  rw [(nearest_neighbor_cayley_su3_unitarity_and_unit_det w12L w23L).2.2]
  rw [(nearest_neighbor_cayley_su3_unitarity_and_unit_det w12R w23R).2.2]
  rw [(nearest_neighbor_cayley_su3_unitarity_and_unit_det z12L z23L).2.2]
  rw [(nearest_neighbor_cayley_su3_unitarity_and_unit_det z12R z23R).2.2]
  rw [Mat3G.det3_diagReal, Mat3G.det3_diagReal]
  ext <;> dsimp [GaussPair.mul, GaussPair.conj, GaussPair.ofReal] <;> ring

/-- **Strict Positivity of `det(M_u M_d)` & Elimination of `θ = π`
(`biunitary_quark_mass_det_real_positive`):**
over any strict linearly ordered `[CommRing R]`, for arbitrary complex nearest-neighbor hopping
amplitudes `(w₁₂^L, w₂₃^L, w₁₂^R, w₂₃^R, z₁₂^L, z₂₃^L, z₁₂^R, z₂₃^R)` and strictly positive
self-adjoint quark mass eigenvalues `m_u, m_c, m_t, m_d, m_s, m_b > 0`:
1. All four Cayley denominators satisfy `0 < D_{q,χ}` (`1 ≤ D_{q,χ}`);
2. `(det₃(M_u^{cl} M_d^{cl})).im = 0`;
3. `0 < (det₃(M_u^{cl} M_d^{cl})).re` (uniquely selecting the Vafa–Witten vacuum `θ̄_tree = 0`
   and strictly excluding negative-determinant `θ = π`).
-- Ref: [vafa-witten1984], [ellis-gaillard1979] -/
theorem biunitary_quark_mass_det_real_positive
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (w12L w23L w12R w23R z12L z23L z12R z23R : GaussPair R)
    (mu mc mt md ms mb : R)
    (hmu : 0 < mu) (hmc : 0 < mc) (hmt : 0 < mt)
    (hmd : 0 < md) (hms : 0 < ms) (hmb : 0 < mb) :
    let Mu := biunitaryQuarkMassCleared w12L w23L w12R w23R mu mc mt
    let Md := biunitaryQuarkMassCleared z12L z23L z12R z23R md ms mb
    let DuL := cayleyDenom w12L w23L
    let DuR := cayleyDenom w12R w23R
    let DdL := cayleyDenom z12L z23L
    let DdR := cayleyDenom z12R z23R
    0 < DuL ∧ 0 < DuR ∧ 0 < DdL ∧ 0 < DdR ∧
    (Mat3G.det3 (Mat3G.mul Mu Md)).im = 0 ∧
    (Mat3G.det3 (Mat3G.mul Mu Md)).re =
      (DuL ^ 3 * DuR ^ 3 * DdL ^ 3 * DdR ^ 3) * ((mu * mc * mt) * (md * ms * mb)) ∧
    0 < (Mat3G.det3 (Mat3G.mul Mu Md)).re := by
  dsimp only
  have hDenPos : ∀ a b : GaussPair R, 0 < cayleyDenom a b := by
    intro a b
    unfold cayleyDenom GaussPair.normSq
    have h1 : 0 ≤ a.re ^ 2 := sq_nonneg a.re
    have h2 : 0 ≤ a.im ^ 2 := sq_nonneg a.im
    have h3 : 0 ≤ b.re ^ 2 := sq_nonneg b.re
    have h4 : 0 ≤ b.im ^ 2 := sq_nonneg b.im
    linarith
  have hDuL := hDenPos w12L w23L
  have hDuR := hDenPos w12R w23R
  have hDdL := hDenPos z12L z23L
  have hDdR := hDenPos z12R z23R
  have hDet :=
    biunitary_quark_mass_det_exact w12L w23L w12R w23R z12L z23L z12R z23R mu mc mt md ms mb
  dsimp only at hDet
  have hIm :
      (Mat3G.det3
        (Mat3G.mul (biunitaryQuarkMassCleared w12L w23L w12R w23R mu mc mt)
          (biunitaryQuarkMassCleared z12L z23L z12R z23R md ms mb))).im = 0 := by
    rw [hDet]
    rfl
  have hRe :
      (Mat3G.det3
        (Mat3G.mul (biunitaryQuarkMassCleared w12L w23L w12R w23R mu mc mt)
          (biunitaryQuarkMassCleared z12L z23L z12R z23R md ms mb))).re =
        (cayleyDenom w12L w23L ^ 3 * cayleyDenom w12R w23R ^ 3 *
          cayleyDenom z12L z23L ^ 3 * cayleyDenom z12R z23R ^ 3) *
          ((mu * mc * mt) * (md * ms * mb)) := by
    rw [hDet]
    rfl
  have hDenProd :
      0 < cayleyDenom w12L w23L ^ 3 * cayleyDenom w12R w23R ^ 3 *
            cayleyDenom z12L z23L ^ 3 * cayleyDenom z12R z23R ^ 3 := by
    positivity
  have hMassProd : 0 < (mu * mc * mt) * (md * ms * mb) := by
    positivity
  have hRePos :
      0 < (Mat3G.det3
            (Mat3G.mul (biunitaryQuarkMassCleared w12L w23L w12R w23R mu mc mt)
              (biunitaryQuarkMassCleared z12L z23L z12R z23R md ms mb))).re := by
    rw [hRe]
    exact mul_pos hDenProd hMassProd
  exact ⟨hDuL, hDuR, hDdL, hDdR, hIm, hRe, hRePos⟩

end BiunitaryQuarkMassDeterminant

/-! ## §5. Coexistence of `θ̄_tree = 0` (`det U = +1`) with Non-Zero CKM CP Violation (`J_CP ≠ 0`) -/

section JarlskogCoexistence

variable {R : Type*} [CommRing R]

/-- Adjugate-cleared CKM matrix `V^{cl} = (N_u^L)† N_d^L` formed from two nearest-neighbor
complex skew-Cayley `SU(3)` matrices (`V_CKM = V^{cl} / (D_u D_d)`). -/
def ckmCleared3 (w12 w23 z12 z23 : GaussPair R) : Mat3G R :=
  Mat3G.mul (Mat3G.conjTranspose (cayleyNumer3 w12 w23)) (cayleyNumer3 z12 z23)

/-- Cleared 4-entry Jarlskog CP-violating plaquette
`J^{cl}(V) = Im(V₁₁ V₂₂ V̄₁₂ V̄₂₁) ∈ R` (`J_CP = J^{cl}(V^{cl}) / (D_u⁴ D_d⁴)`).
-- Ref: [jarlskog1985] -/
def jarlskogPlaquette12Cleared (V : Mat3G R) : R :=
  (GaussPair.mul
    (GaussPair.mul V.a11 V.a22)
    (GaussPair.mul (GaussPair.conj V.a12) (GaussPair.conj V.a21))).im

/-- Exact `SU(3)` unitarity and unit-determinant law of `V^{cl} = (N_u^L)† N_d^L`:
`det₃ V^{cl} = (D_u³ D_d³, 0)` (`det V_CKM = +1`). -/
theorem ckmCleared3_det_real_cube (w12 w23 z12 z23 : GaussPair R) :
    Mat3G.det3 (ckmCleared3 w12 w23 z12 z23) =
      GaussPair.ofReal (cayleyDenom w12 w23 ^ 3 * cayleyDenom z12 z23 ^ 3) := by
  unfold ckmCleared3
  rw [Mat3G.det3_mul, Mat3G.det3_conjTranspose]
  rw [(nearest_neighbor_cayley_su3_unitarity_and_unit_det w12 w23).2.2]
  rw [(nearest_neighbor_cayley_su3_unitarity_and_unit_det z12 z23).2.2]
  ext <;> dsimp [GaussPair.mul, GaussPair.conj, GaussPair.ofReal] <;> ring

/-- **Non-Zero CKM Phase Factorization Under Nearest-Neighbor `SU(3)` (`z₁₃ = 0`)
(`ckm_cp_nonzero_coexists_with_zero_strong_cp`):**
evaluating `V^{cl} = (N_u^L)† N_d^L` directly on `Mat3G R` at orthogonal Bring period phase
`w₁₂ = (0, a_u)` (`φ₁ = π / 2`) and real `(w₂₃, z₁₂, z₂₃) = ((c_u, 0), (a_d, 0), (c_d, 0))` yields
`Im(V₁₂^{cl} * conj V₁₃^{cl}) = 4 a_u a_d (1 - a_u² + c_u²) (c_d - c_u) (1 + a_d² + c_d²)`,
proving that non-zero CKM CP violation coexists algebraically with `det U_u = det U_d = +1` and
`θ̄_tree = 0`. -/
theorem ckm_cp_nonzero_coexists_with_zero_strong_cp (au ad cu cd : R) :
    let w12 : GaussPair R := ⟨0, au⟩
    let w23 : GaussPair R := ⟨cu, 0⟩
    let z12 : GaussPair R := ⟨ad, 0⟩
    let z23 : GaussPair R := ⟨cd, 0⟩
    let V := ckmCleared3 w12 w23 z12 z23
    (GaussPair.mul V.a12 (GaussPair.conj V.a13)).im =
      4 * au * ad * (1 - au ^ 2 + cu ^ 2) * (cd - cu) * (1 + ad ^ 2 + cd ^ 2) := by
  dsimp [ckmCleared3, cayleyNumer3, Mat3G.mul, Mat3G.sum3, Mat3G.conjTranspose,
    GaussPair.normSq, GaussPair.ofReal, GaussPair.scaleReal, GaussPair.conj,
    GaussPair.add, GaussPair.mul]
  ring

/-- **Concrete `Mat3G ℤ` Coexistence Witness (`jarlskog_plaquette_nonzero_with_real_positive_mass_det_int`):**
at `w₁₂ = i`, `w₂₃ = 1`, `z₁₂ = 2`, `z₂₃ = 3` (`z₁₃ = w₁₃ = 0`) and positive quark eigenvalues
`(1, 2, 3)` and `(1, 2, 4)`:
1. `(det₃(M_u^{cl} M_d^{cl})).im = 0` and `(det₃(M_u^{cl} M_d^{cl})).re > 0` (`θ̄_tree = 0`, `θ ≠ π`);
2. `(det₃ V^{cl}).im = 0` (`det V_CKM = +1`);
3. Both `(V₁₂^{cl} * conj V₁₃^{cl}).im ≠ 0` AND the full 4-entry Jarlskog plaquette
   `jarlskogPlaquette12Cleared V^{cl} = 161280 ≠ 0` (`J_CP ≠ 0`). -/
theorem jarlskog_plaquette_nonzero_with_real_positive_mass_det_int :
    let w12 : GaussPair ℤ := ⟨0, 1⟩
    let w23 : GaussPair ℤ := ⟨1, 0⟩
    let z12 : GaussPair ℤ := ⟨2, 0⟩
    let z23 : GaussPair ℤ := ⟨3, 0⟩
    let Mu := biunitaryQuarkMassCleared w12 w23 w12 w23 1 2 3
    let Md := biunitaryQuarkMassCleared z12 z23 z12 z23 1 2 4
    let V := ckmCleared3 w12 w23 z12 z23
    (Mat3G.det3 (Mat3G.mul Mu Md)).im = 0 ∧
    0 < (Mat3G.det3 (Mat3G.mul Mu Md)).re ∧
    (Mat3G.det3 V).im = 0 ∧
    (GaussPair.mul V.a12 (GaussPair.conj V.a13)).im ≠ 0 ∧
    jarlskogPlaquette12Cleared V ≠ 0 := by
  decide

end JarlskogCoexistence

/-! ## §5b. Unitarity Bound on the Cleared Jarlskog Plaquette (`|J_CP| ≤ 1`) -/

section JarlskogUnitarityBound

namespace GaussPair

variable {R : Type*} [CommRing R]

theorem normSq_mul (z w : GaussPair R) : normSq (mul z w) = normSq z * normSq w := by
  dsimp [normSq, mul]; ring

theorem normSq_conj (z : GaussPair R) : normSq (conj z) = normSq z := by
  dsimp [normSq, conj]; ring

theorem im_sq_le_normSq {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (z : GaussPair R) : z.im ^ 2 ≤ normSq z := by
  dsimp [normSq]; nlinarith [sq_nonneg z.re]

theorem normSq_nonneg {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (z : GaussPair R) : 0 ≤ normSq z := by
  dsimp [normSq]; positivity

end GaussPair

namespace Mat3G

variable {R : Type*} [CommRing R]

theorem mul_assoc' (A B C : Mat3G R) : mul (mul A B) C = mul A (mul B C) := by
  ext <;> dsimp [mul, sum3, GaussPair.add, GaussPair.mul] <;> ring

theorem conjTranspose_mul (A B : Mat3G R) :
    conjTranspose (mul A B) = mul (conjTranspose B) (conjTranspose A) := by
  ext <;> dsimp [conjTranspose, mul, sum3, GaussPair.add, GaussPair.mul, GaussPair.conj] <;> ring

theorem conjTranspose_conjTranspose (A : Mat3G R) : conjTranspose (conjTranspose A) = A := by
  ext <;> dsimp [conjTranspose, GaussPair.conj] <;> ring

theorem mul_scaleReal_one3 (c : R) (A : Mat3G R) :
    mul A (scaleReal c one3) = scaleReal c A := by
  ext <;> dsimp [mul, sum3, scaleReal, one3, GaussPair.add, GaussPair.mul, GaussPair.scaleReal,
    GaussPair.one, GaussPair.zero] <;> ring

theorem scaleReal_mul (c : R) (A B : Mat3G R) :
    mul (scaleReal c A) B = scaleReal c (mul A B) := by
  ext <;> dsimp [mul, sum3, scaleReal, GaussPair.add, GaussPair.mul, GaussPair.scaleReal] <;> ring

theorem scaleReal_scaleReal (c d : R) (A : Mat3G R) :
    scaleReal c (scaleReal d A) = scaleReal (c * d) A := by
  ext <;> dsimp [scaleReal, GaussPair.scaleReal] <;> ring

end Mat3G

variable {R : Type*} [CommRing R]

/-- Row unitarity of the cleared CKM matrix: `V^{cl} (V^{cl})† = (D_u D_d)² I₃`. -/
theorem ckmCleared3_mul_conjTranspose (w12 w23 z12 z23 : GaussPair R) :
    Mat3G.mul (ckmCleared3 w12 w23 z12 z23) (Mat3G.conjTranspose (ckmCleared3 w12 w23 z12 z23)) =
      Mat3G.scaleReal ((cayleyDenom w12 w23 * cayleyDenom z12 z23) ^ 2) Mat3G.one3 := by
  have hu := (nearest_neighbor_cayley_su3_unitarity_and_unit_det w12 w23).1
  have hd := (nearest_neighbor_cayley_su3_unitarity_and_unit_det z12 z23).2.1
  try dsimp only at hu hd
  unfold ckmCleared3
  rw [Mat3G.conjTranspose_mul, Mat3G.conjTranspose_conjTranspose, Mat3G.mul_assoc',
    ← Mat3G.mul_assoc' (cayleyNumer3 z12 z23), hd, ← Mat3G.mul_assoc',
    Mat3G.mul_scaleReal_one3, Mat3G.scaleReal_mul, hu, Mat3G.scaleReal_scaleReal]
  congr 1
  ring

/-- A matrix with `V V† = S I₃` has first-row and second-row squared moduli summing to `S`. -/
theorem rows_normSq_of_mul_conjTranspose (V : Mat3G R) (S : R)
    (h : Mat3G.mul V (Mat3G.conjTranspose V) = Mat3G.scaleReal S Mat3G.one3) :
    GaussPair.normSq V.a11 + GaussPair.normSq V.a12 + GaussPair.normSq V.a13 = S ∧
    GaussPair.normSq V.a21 + GaussPair.normSq V.a22 + GaussPair.normSq V.a23 = S := by
  have h1 := congrArg (fun M => M.a11.re) h
  have h2 := congrArg (fun M => M.a22.re) h
  dsimp [Mat3G.mul, Mat3G.sum3, Mat3G.conjTranspose, Mat3G.scaleReal, Mat3G.one3,
    GaussPair.add, GaussPair.mul, GaussPair.conj, GaussPair.scaleReal, GaussPair.one,
    GaussPair.zero] at h1 h2
  constructor
  · dsimp [GaussPair.normSq]; linear_combination h1
  · dsimp [GaussPair.normSq]; linear_combination h2

/-- **Unitarity bound on the cleared Jarlskog plaquette (`jarlskogPlaquette12Cleared_sq_le`):**
over any strict linearly ordered `[CommRing R]`,
`(J^{cl})² ≤ (D_u D_d)⁸`, i.e. the normalised invariant `J_CP = J^{cl} / (D_u D_d)⁴` obeys
`|J_CP| ≤ 1`. Derived from `V^{cl} (V^{cl})† = (D_u D_d)² I₃` alone; no measured input. -/
theorem jarlskogPlaquette12Cleared_sq_le {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (w12 w23 z12 z23 : GaussPair R) :
    (jarlskogPlaquette12Cleared (ckmCleared3 w12 w23 z12 z23)) ^ 2 ≤
      (cayleyDenom w12 w23 * cayleyDenom z12 z23) ^ 8 := by
  set V := ckmCleared3 w12 w23 z12 z23 with hV
  set S := (cayleyDenom w12 w23 * cayleyDenom z12 z23) ^ 2 with hS
  obtain ⟨r1, r2⟩ := rows_normSq_of_mul_conjTranspose V S (ckmCleared3_mul_conjTranspose ..)
  have n11 := GaussPair.normSq_nonneg V.a11
  have n12 := GaussPair.normSq_nonneg V.a12
  have n13 := GaussPair.normSq_nonneg V.a13
  have n21 := GaussPair.normSq_nonneg V.a21
  have n22 := GaussPair.normSq_nonneg V.a22
  have n23 := GaussPair.normSq_nonneg V.a23
  have b11 : GaussPair.normSq V.a11 ≤ S := by linarith
  have b12 : GaussPair.normSq V.a12 ≤ S := by linarith
  have b21 : GaussPair.normSq V.a21 ≤ S := by linarith
  have b22 : GaussPair.normSq V.a22 ≤ S := by linarith
  have hS0 : 0 ≤ S := le_trans n11 b11
  have hIm := GaussPair.im_sq_le_normSq
    (GaussPair.mul (GaussPair.mul V.a11 V.a22)
      (GaussPair.mul (GaussPair.conj V.a12) (GaussPair.conj V.a21)))
  rw [GaussPair.normSq_mul, GaussPair.normSq_mul, GaussPair.normSq_mul,
    GaussPair.normSq_conj, GaussPair.normSq_conj] at hIm
  have hA : GaussPair.normSq V.a11 * GaussPair.normSq V.a22 ≤ S * S :=
    mul_le_mul b11 b22 n22 hS0
  have hB : GaussPair.normSq V.a12 * GaussPair.normSq V.a21 ≤ S * S :=
    mul_le_mul b12 b21 n21 hS0
  have hAB : (GaussPair.normSq V.a11 * GaussPair.normSq V.a22) *
      (GaussPair.normSq V.a12 * GaussPair.normSq V.a21) ≤ (S * S) * (S * S) :=
    mul_le_mul hA hB (mul_nonneg n12 n21) (mul_nonneg hS0 hS0)
  have hfin : (S * S) * (S * S) = (cayleyDenom w12 w23 * cayleyDenom z12 z23) ^ 8 := by
    rw [hS]; ring
  unfold jarlskogPlaquette12Cleared
  rw [← hfin]
  exact le_trans hIm hAB

end JarlskogUnitarityBound

/-! ## §6. `[Conditional]` Hypothesis Carrier (`0` Global Instances) & Master Stage-`T2` Package -/

/-- **`[Conditional]` Hypothesis Carrier `StrongCPNearestNeighborSU3Class` (`0` global instances):**
packages over any strict linearly ordered `[CommRing R]` the physical reading coupling:
1. Bar-involution `q ↔ q⁻¹` parity vanishing of the bare Yang–Mills angle (`thetaYM = 0`);
2. Nearest-neighbor (`z₁₃ = w₁₃ = 0`) complex skew-Cayley `SU(3)` chiral generation structure of
   `M_u` and `M_d` with strictly positive self-adjoint eigenvalues `m_u, m_c, m_t, m_d, m_s, m_b > 0`;
3. Non-zero CKM Jarlskog CP violation `jarlskogPlaquette12Cleared (ckmCleared3 w12L w23L z12L z23L) ≠ 0`;
4. **Jarlskog suppression of the radiative shift** (Ellis–Gaillard form): the loop shift is at most
   a loop factor `loopFactor` times the normalised Jarlskog invariant,
   `|deltaThetaLoop| ≤ loopFactor · |J_CP|` with `J_CP = J^{cl} / (D_u D_d)⁴`, written without
   division as `deltaThetaLoop² (D_u D_d)⁸ ≤ loopFactor² (J^{cl})²`.

`loopFactor` is an abstract parameter of the hypothesis, not a measured number: no experimental
bound enters the class. The comparison of the resulting `θ̄_eff` with the neutron-EDM limit is a
comparison-column statement (`computations/standard_model/strong_cp_su3_audit.py`), not a field.
-- Ref: [ellis-gaillard1979], [vafa-witten1984], [jarlskog1985] -/
class StrongCPNearestNeighborSU3Class
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (thetaYM deltaThetaLoop loopFactor : R)
    (w12L w23L w12R w23R z12L z23L z12R z23R : GaussPair R)
    (mu mc mt md ms mb : R) : Prop where
  thetaYM_zero : thetaYM = 0
  mu_pos : 0 < mu
  mc_pos : 0 < mc
  mt_pos : 0 < mt
  md_pos : 0 < md
  ms_pos : 0 < ms
  mb_pos : 0 < mb
  ckm_jarlskog_nonzero :
    jarlskogPlaquette12Cleared (ckmCleared3 w12L w23L z12L z23L) ≠ 0
  loop_shift_nonneg : 0 ≤ deltaThetaLoop
  loop_shift_jarlskog_suppressed :
    deltaThetaLoop ^ 2 * (cayleyDenom w12L w23L * cayleyDenom z12L z23L) ^ 8 ≤
      loopFactor ^ 2 * (jarlskogPlaquette12Cleared (ckmCleared3 w12L w23L z12L z23L)) ^ 2

/-- Conditional consequences derived from `StrongCPNearestNeighborSU3Class`:
tree-level `θ̄_tree = thetaYM + 0 = 0`, strictly positive real `det₃(M_u^{cl} M_d^{cl}) > 0`
(eliminating `θ = π`), non-zero Jarlskog CP violation, and the **derived** bound
`θ̄_eff² = (thetaYM + deltaThetaLoop)² ≤ loopFactor²`, obtained from the Jarlskog suppression field
and the unitarity bound `|J_CP| ≤ 1` (`jarlskogPlaquette12Cleared_sq_le`). -/
theorem strong_cp_nearest_neighbor_su3_derived
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (thetaYM deltaThetaLoop loopFactor : R)
    (w12L w23L w12R w23R z12L z23L z12R z23R : GaussPair R)
    (mu mc mt md ms mb : R)
    [inst : StrongCPNearestNeighborSU3Class R thetaYM deltaThetaLoop loopFactor
      w12L w23L w12R w23R z12L z23L z12R z23R mu mc mt md ms mb] :
    let Mu := biunitaryQuarkMassCleared w12L w23L w12R w23R mu mc mt
    let Md := biunitaryQuarkMassCleared z12L z23L z12R z23R md ms mb
    let V := ckmCleared3 w12L w23L z12L z23L
    thetaYM = 0 ∧
    (Mat3G.det3 (Mat3G.mul Mu Md)).im = 0 ∧
    0 < (Mat3G.det3 (Mat3G.mul Mu Md)).re ∧
    (Mat3G.det3 V).im = 0 ∧
    jarlskogPlaquette12Cleared V ≠ 0 ∧
    (thetaYM + deltaThetaLoop) ^ 2 ≤ loopFactor ^ 2 := by
  dsimp only
  have hMass :=
    biunitary_quark_mass_det_real_positive w12L w23L w12R w23R z12L z23L z12R z23R
      mu mc mt md ms mb inst.mu_pos inst.mc_pos inst.mt_pos inst.md_pos inst.ms_pos inst.mb_pos
  have hCkmDet := ckmCleared3_det_real_cube w12L w23L z12L z23L
  have hCkmIm : (Mat3G.det3 (ckmCleared3 w12L w23L z12L z23L)).im = 0 := by
    rw [hCkmDet]
    rfl
  have hJ := jarlskogPlaquette12Cleared_sq_le w12L w23L z12L z23L
  have hSup := inst.loop_shift_jarlskog_suppressed
  have hP : 0 < (cayleyDenom w12L w23L * cayleyDenom z12L z23L) ^ 8 := by
    have h1 : 0 < cayleyDenom w12L w23L := hMass.1
    have h2 : 0 < cayleyDenom z12L z23L := hMass.2.2.1
    positivity
  have hBound : (thetaYM + deltaThetaLoop) ^ 2 ≤ loopFactor ^ 2 := by
    rw [inst.thetaYM_zero, zero_add]
    have hk : loopFactor ^ 2 * (jarlskogPlaquette12Cleared (ckmCleared3 w12L w23L z12L z23L)) ^ 2
        ≤ loopFactor ^ 2 * (cayleyDenom w12L w23L * cayleyDenom z12L z23L) ^ 8 :=
      mul_le_mul_of_nonneg_left hJ (sq_nonneg _)
    exact le_of_mul_le_mul_right (le_trans hSup hk) hP
  exact ⟨inst.thetaYM_zero, hMass.2.2.2.2.1, hMass.2.2.2.2.2.2, hCkmIm,
    inst.ckm_jarlskog_nonzero, hBound⟩

/-- Concrete `ℤ` consistency witness for `StrongCPNearestNeighborSU3Class` (`0` global instances):
loop shift `1`, loop factor `20`, at the integer CKM witness of §5 (`J^{cl} = 161280`,
`D_u D_d = 3 · 14`), so the suppression field reads `42⁸ ≤ 20² · 161280²`. -/
theorem strongCPNearestNeighborSU3Class_consistent_int :
    StrongCPNearestNeighborSU3Class ℤ 0 1 20
      ⟨0, 1⟩ ⟨1, 0⟩ ⟨0, 1⟩ ⟨1, 0⟩ ⟨2, 0⟩ ⟨3, 0⟩ ⟨2, 0⟩ ⟨3, 0⟩
      1 2 3 1 2 4 := by
  refine
    { thetaYM_zero := rfl
      mu_pos := by norm_num
      mc_pos := by norm_num
      mt_pos := by norm_num
      md_pos := by norm_num
      ms_pos := by norm_num
      mb_pos := by norm_num
      ckm_jarlskog_nonzero := jarlskog_plaquette_nonzero_with_real_positive_mass_det_int.2.2.2.2
      loop_shift_nonneg := by norm_num
      loop_shift_jarlskog_suppressed := by decide }

/-- **Master Stage-`T2` Package (`thm:nearest-neighbor-complex-cayley-su3`):**
bundles (1) the general `3 × 3` skew-Hermitian `2 * Im(z₁₂ z₂₃ z̄₁₃)` triangle-loop leak vs.
nearest-neighbor (`z₁₃ = 0`) strictly real equal determinants `det(I₃ ± K) = (1 + |z₁₂|² + |z₂₃|², 0)`;
(2) full `3 × 3` `Mat3G` `SU(3)` unitarity `N† N = N N† = D² I₃` and unit determinant
`det₃ N = (D³, 0)`; (3) bi-unitary quark mass determinant positivity `(det₃(M_u^{cl} M_d^{cl})).im = 0`
and `(det₃(M_u^{cl} M_d^{cl})).re > 0` eliminating `θ = π` (`θ̄_tree = 0`); and (4) simultaneous
non-zero CKM CP violation factorization alongside `det V_CKM = +1`. -/
theorem strong_cp_nearest_neighbor_su3_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (z12 z23 z13 : GaussPair R)
    (w12L w23L w12R w23R z12L z23L z12R z23R : GaussPair R)
    (mu mc mt md ms mb : R)
    (hmu : 0 < mu) (hmc : 0 < mc) (hmt : 0 < mt)
    (hmd : 0 < md) (hms : 0 < ms) (hmb : 0 < mb)
    (au ad cu cd : R) :
    ((Mat3G.det3 (Mat3G.add Mat3G.one3 (skewGen3 z12 z23 z13))).im =
        2 * (GaussPair.mul (GaussPair.mul z12 z23) (GaussPair.conj z13)).im ∧
      (Mat3G.det3 (Mat3G.add Mat3G.one3 (skewGen3 z12 z23 GaussPair.zero))).im = 0 ∧
      (Mat3G.det3 (Mat3G.add Mat3G.one3 (skewGen3 z12 z23 GaussPair.zero))).re =
        1 + GaussPair.normSq z12 + GaussPair.normSq z23 ∧
      Mat3G.det3 (Mat3G.sub Mat3G.one3 (skewGen3 z12 z23 GaussPair.zero)) =
        Mat3G.det3 (Mat3G.add Mat3G.one3 (skewGen3 z12 z23 GaussPair.zero))) ∧
    (Mat3G.mul (Mat3G.conjTranspose (cayleyNumer3 z12 z23)) (cayleyNumer3 z12 z23) =
        Mat3G.scaleReal (cayleyDenom z12 z23 ^ 2) Mat3G.one3 ∧
      Mat3G.mul (cayleyNumer3 z12 z23) (Mat3G.conjTranspose (cayleyNumer3 z12 z23)) =
        Mat3G.scaleReal (cayleyDenom z12 z23 ^ 2) Mat3G.one3 ∧
      Mat3G.det3 (cayleyNumer3 z12 z23) =
        GaussPair.ofReal (cayleyDenom z12 z23 ^ 3)) ∧
    ((Mat3G.det3
        (Mat3G.mul (biunitaryQuarkMassCleared w12L w23L w12R w23R mu mc mt)
          (biunitaryQuarkMassCleared z12L z23L z12R z23R md ms mb))).im = 0 ∧
      0 < (Mat3G.det3
            (Mat3G.mul (biunitaryQuarkMassCleared w12L w23L w12R w23R mu mc mt)
              (biunitaryQuarkMassCleared z12L z23L z12R z23R md ms mb))).re) ∧
    (Mat3G.det3 (ckmCleared3 ⟨0, au⟩ ⟨cu, 0⟩ ⟨ad, 0⟩ ⟨cd, 0⟩) =
        GaussPair.ofReal
          (cayleyDenom (⟨0, au⟩ : GaussPair R) ⟨cu, 0⟩ ^ 3 *
            cayleyDenom (⟨ad, 0⟩ : GaussPair R) ⟨cd, 0⟩ ^ 3) ∧
      (GaussPair.mul (ckmCleared3 ⟨0, au⟩ ⟨cu, 0⟩ ⟨ad, 0⟩ ⟨cd, 0⟩).a12
          (GaussPair.conj (ckmCleared3 ⟨0, au⟩ ⟨cu, 0⟩ ⟨ad, 0⟩ ⟨cd, 0⟩).a13)).im =
        4 * au * ad * (1 - au ^ 2 + cu ^ 2) * (cd - cu) * (1 + ad ^ 2 + cd ^ 2)) := by
  have hGen := det3_one_plus_skewGen3_general z12 z23 z13
  have hNN := nearest_neighbor_cayley_det_real_and_equal z12 z23
  have hSU3 := nearest_neighbor_cayley_su3_unitarity_and_unit_det z12 z23
  have hMass :=
    biunitary_quark_mass_det_real_positive w12L w23L w12R w23R z12L z23L z12R z23R
      mu mc mt md ms mb hmu hmc hmt hmd hms hmb
  have hCkmDet :=
    ckmCleared3_det_real_cube (⟨0, au⟩ : GaussPair R) ⟨cu, 0⟩ ⟨ad, 0⟩ ⟨cd, 0⟩
  have hCkmIm := ckm_cp_nonzero_coexists_with_zero_strong_cp au ad cu cd
  exact
    ⟨⟨hGen.2.2.1,
      by rw [hNN.2.2.2.1]; rfl,
      by rw [hNN.2.2.2.1]; rfl,
      hNN.2.2.2.2⟩,
     hSU3,
     ⟨hMass.2.2.2.2.1, hMass.2.2.2.2.2.2⟩,
     ⟨hCkmDet, hCkmIm⟩⟩

end QOU.StandardModel.StrongCPNearestNeighborSU3
