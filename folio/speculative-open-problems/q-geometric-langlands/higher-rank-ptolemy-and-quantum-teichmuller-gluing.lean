import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Ring.Basic
import Mathlib.Data.Matrix.Basic
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring

/-!
# Higher-Rank Ptolemy Coordinates and Quantum Torus Mutation

Division-free `[CommRing R]` formalization accompanying content block
`rem:higher-rank-ptolemy-and-quantum-teichmuller-gluing`.

Establishes four algebraic and combinatorial pillars underlying higher-rank
tetrahedral gluing and its quantum-torus quantization:

1. **Chekhov--Fock--Kashaev quantum torus Weyl pairs** (`ChekhovFockWeylPair`):
   for `U V = q^2 • (V U)` in any `R`-algebra `A` with `q : Rˣ`, proves the
   higher-power commutation laws and exact Gauss `q`-binomial mutation
   expansions for `(U + V)^2` and `(U + V)^3`, together with Frobenius folding
   `(U + V)^3 = U^3 + V^3` at roots satisfying `1 + q^2 + q^4 = 0`.
2. **Three-term Plücker--Ptolemy determinant relation**
   (`plucker_ptolemy_three_term`): proves over any `[CommRing R]` the
   homogeneous three-term relation `c₀₃ c₁₂ + c₀₁ c₂₃ = c₀₂ c₁₃` governing each
   subsimplex of the Garoufalidis--Thurston--Zickert Ptolemy variety `P_N(𝒯)`.
3. **Rank-1 (`N = 2`) versus rank-2 (`N = 3`) simplex combinatorics**: verifies
   the exact non-vertex face, edge, tetrahedron, subsimplex, and torus-cusped
   coordinate-relation duality counts (`6` vs `16 = 6 * 2 + 4 * 1` non-vertex
   tetrahedron coordinates, `3` vs `7 = 3 * 2 + 1` face coordinates, and `t` vs
   `4t` torus-cusped parameters).
4. **Explicit rank-3 noncommutative matrix realizations**: constructs both a
   universal `3 × 3` graded-shift realization over an arbitrary commutative
   ring `R` and a finite `3 × 3` invertible clock-and-shift realization over
   `ZMod 7` (`U * V ≠ V * U`, `U^3 = 1`, `V^3 = 1`).
-/

-- Ref: [garoufalidis-thurston-zickert2011] SL(n,C) Ptolemy varieties and 3-term relation
-- Ref: [garoufalidis-goerner-zickert2012] PGL(n,C) gluing equations and 3D coordinate-relation duality
-- Ref: [faddeev_kashaev1994] quantum dilogarithm and Weyl pair quantization
-- Ref: [dimofte-garoufalidis-2013] symplectic gluing equations and quantum torus operators

namespace QOU.QGeometricLanglands.HigherRankPtolemyGluing

section QuantumTorusWeylPair

/-- Division-free Chekhov--Fock--Kashaev quantum torus Weyl pair in an
`R`-algebra `A` with invertible parameter `q : Rˣ`, governed by the
`q`-Weyl commutation law `U * V = q^2 • (V * U)`. -/
structure ChekhovFockWeylPair (R : Type*) (A : Type*)
    [CommRing R] [Ring A] [Algebra R A] (q : Rˣ) where
  /-- First quantum-torus generator (logarithmic meridian / edge operator). -/
  U : A
  /-- Second quantum-torus generator (dual logarithmic longitude / face operator). -/
  V : A
  /-- Symplectic `q`-Weyl commutation relation `U V = q^2 V U`. -/
  weyl : U * V = ((q : R) ^ 2) • (V * U)

variable {R : Type*} {A : Type*} [CommRing R] [Ring A] [Algebra R A] {q : Rˣ}

/-- Rewrites the `q`-Weyl relation via `algebraMap R A`. -/
theorem ChekhovFockWeylPair.weyl_algebraMap (W : ChekhovFockWeylPair R A q) :
    W.U * W.V = algebraMap R A ((q : R) ^ 2) * (W.V * W.U) := by
  simpa [Algebra.smul_def] using W.weyl

/-- Commuting `U` past `V^2` scales by `q^4`. -/
theorem ChekhovFockWeylPair.mul_V_sq (W : ChekhovFockWeylPair R A q) :
    W.U * W.V ^ 2 = ((q : R) ^ 4) • (W.V ^ 2 * W.U) := by
  let c : A := algebraMap R A ((q : R) ^ 2)
  have hUV : W.U * W.V = c * (W.V * W.U) := W.weyl_algebraMap
  have hcV : c * W.V = W.V * c := Algebra.commutes ((q : R) ^ 2) W.V
  have hsmul : ((q : R) ^ 4) • (W.V ^ 2 * W.U) = c ^ 2 * (W.V ^ 2 * W.U) := by
    have hq4 : (q : R) ^ 4 = ((q : R) ^ 2) ^ 2 := by ring
    rw [Algebra.smul_def, hq4, map_pow]
  rw [hsmul]
  calc
    W.U * W.V ^ 2 = (W.U * W.V) * W.V := by noncomm_ring
    _ = (c * (W.V * W.U)) * W.V := by rw [hUV]
    _ = c * (W.V * (W.U * W.V)) := by noncomm_ring
    _ = c * (W.V * (c * (W.V * W.U))) := by rw [hUV]
    _ = c * ((W.V * c) * (W.V * W.U)) := by noncomm_ring
    _ = c * ((c * W.V) * (W.V * W.U)) := by rw [← hcV]
    _ = c ^ 2 * (W.V ^ 2 * W.U) := by noncomm_ring

/-- Commuting `U^2` past `V` scales by `q^4`. -/
theorem ChekhovFockWeylPair.U_sq_mul_V (W : ChekhovFockWeylPair R A q) :
    W.U ^ 2 * W.V = ((q : R) ^ 4) • (W.V * W.U ^ 2) := by
  let c : A := algebraMap R A ((q : R) ^ 2)
  have hUV : W.U * W.V = c * (W.V * W.U) := W.weyl_algebraMap
  have hcU : c * W.U = W.U * c := Algebra.commutes ((q : R) ^ 2) W.U
  have hsmul : ((q : R) ^ 4) • (W.V * W.U ^ 2) = c ^ 2 * (W.V * W.U ^ 2) := by
    have hq4 : (q : R) ^ 4 = ((q : R) ^ 2) ^ 2 := by ring
    rw [Algebra.smul_def, hq4, map_pow]
  rw [hsmul]
  calc
    W.U ^ 2 * W.V = W.U * (W.U * W.V) := by noncomm_ring
    _ = W.U * (c * (W.V * W.U)) := by rw [hUV]
    _ = (W.U * c) * (W.V * W.U) := by noncomm_ring
    _ = (c * W.U) * (W.V * W.U) := by rw [← hcU]
    _ = c * ((W.U * W.V) * W.U) := by noncomm_ring
    _ = c * ((c * (W.V * W.U)) * W.U) := by rw [hUV]
    _ = c ^ 2 * (W.V * W.U ^ 2) := by noncomm_ring

/-- Quadratic Gauss `q`-binomial expansion in a Chekhov--Fock quantum torus:
`(U + V)^2 = U^2 + (1 + q^2) • (V * U) + V^2`. -/
theorem ChekhovFockWeylPair.q_binomial_sq (W : ChekhovFockWeylPair R A q) :
    (W.U + W.V) ^ 2 = W.U ^ 2 + (1 + (q : R) ^ 2) • (W.V * W.U) + W.V ^ 2 := by
  let c : A := algebraMap R A ((q : R) ^ 2)
  have hUV : W.U * W.V = c * (W.V * W.U) := W.weyl_algebraMap
  have h1c : (1 + (q : R) ^ 2) • (W.V * W.U) = (1 + c) * (W.V * W.U) := by
    rw [Algebra.smul_def, map_add, map_one]
  rw [h1c]
  calc
    (W.U + W.V) ^ 2 = W.U ^ 2 + W.U * W.V + W.V * W.U + W.V ^ 2 := by noncomm_ring
    _ = W.U ^ 2 + c * (W.V * W.U) + W.V * W.U + W.V ^ 2 := by rw [hUV]
    _ = W.U ^ 2 + (1 + c) * (W.V * W.U) + W.V ^ 2 := by noncomm_ring

/-- Cubic Gauss `q`-binomial expansion in a Chekhov--Fock quantum torus:
`(U + V)^3 = U^3 + (1 + q^2 + q^4) • (V * U^2) + (1 + q^2 + q^4) • (V^2 * U) + V^3`. -/
theorem ChekhovFockWeylPair.q_binomial_cube (W : ChekhovFockWeylPair R A q) :
    (W.U + W.V) ^ 3 =
      W.U ^ 3 +
      (1 + (q : R) ^ 2 + (q : R) ^ 4) • (W.V * W.U ^ 2) +
      (1 + (q : R) ^ 2 + (q : R) ^ 4) • (W.V ^ 2 * W.U) +
      W.V ^ 3 := by
  let c : A := algebraMap R A ((q : R) ^ 2)
  have hUV : W.U * W.V = c * (W.V * W.U) := W.weyl_algebraMap
  have hcV : c * W.V = W.V * c := Algebra.commutes ((q : R) ^ 2) W.V
  have hU2V : W.U ^ 2 * W.V = c ^ 2 * (W.V * W.U ^ 2) := by
    have hq4 : (q : R) ^ 4 = ((q : R) ^ 2) ^ 2 := by ring
    simpa [c, Algebra.smul_def, hq4, map_pow] using W.U_sq_mul_V
  have hUV2 : W.U * W.V ^ 2 = c ^ 2 * (W.V ^ 2 * W.U) := by
    have hq4 : (q : R) ^ 4 = ((q : R) ^ 2) ^ 2 := by ring
    simpa [c, Algebra.smul_def, hq4, map_pow] using W.mul_V_sq
  have hUVU : W.U * W.V * W.U = c * (W.V * W.U ^ 2) := by
    calc
      W.U * W.V * W.U = (c * (W.V * W.U)) * W.U := by rw [hUV]
      _ = c * (W.V * W.U ^ 2) := by noncomm_ring
  have hVUV : W.V * W.U * W.V = c * (W.V ^ 2 * W.U) := by
    calc
      W.V * W.U * W.V = W.V * (W.U * W.V) := by noncomm_ring
      _ = W.V * (c * (W.V * W.U)) := by rw [hUV]
      _ = (W.V * c) * (W.V * W.U) := by noncomm_ring
      _ = (c * W.V) * (W.V * W.U) := by rw [← hcV]
      _ = c * (W.V ^ 2 * W.U) := by noncomm_ring
  have hcoef : ∀ x : A,
      (1 + (q : R) ^ 2 + (q : R) ^ 4) • x = (1 + c + c ^ 2) * x := by
    intro x
    have hq4 : (q : R) ^ 4 = (q : R) ^ 2 * (q : R) ^ 2 := by ring
    rw [Algebra.smul_def, hq4, map_add, map_add, map_one, map_mul, ← sq]
  rw [hcoef (W.V * W.U ^ 2), hcoef (W.V ^ 2 * W.U)]
  calc
    (W.U + W.V) ^ 3 =
        W.U ^ 3 + W.U ^ 2 * W.V + W.U * W.V * W.U + W.V * W.U ^ 2 +
        W.U * W.V ^ 2 + W.V * W.U * W.V + W.V ^ 2 * W.U + W.V ^ 3 := by
      noncomm_ring
    _ = W.U ^ 3 + c ^ 2 * (W.V * W.U ^ 2) + c * (W.V * W.U ^ 2) + W.V * W.U ^ 2 +
        c ^ 2 * (W.V ^ 2 * W.U) + c * (W.V ^ 2 * W.U) + W.V ^ 2 * W.U + W.V ^ 3 := by
      rw [hU2V, hUVU, hUV2, hVUV]
    _ = W.U ^ 3 + (1 + c + c ^ 2) * (W.V * W.U ^ 2) +
        (1 + c + c ^ 2) * (W.V ^ 2 * W.U) + W.V ^ 3 := by
      noncomm_ring

/-- Frobenius folding of the cubic quantum mutation sum when `q^2` is a root of
the third cyclotomic polynomial `1 + q^2 + q^4 = 0`. -/
theorem ChekhovFockWeylPair.q_binomial_cube_cyclotomic (W : ChekhovFockWeylPair R A q)
    (hq3 : 1 + (q : R) ^ 2 + (q : R) ^ 4 = 0) :
    (W.U + W.V) ^ 3 = W.U ^ 3 + W.V ^ 3 := by
  rw [W.q_binomial_cube, hq3, zero_smul, zero_smul]
  noncomm_ring

end QuantumTorusWeylPair

section PtolemyRelationsAndCombinatorics

/-- Standard `2 × 2` determinant pairing on `R²`, giving the Plücker edge
coordinate `det(u, v)` of a decorated ideal simplex. -/
def det2 {R : Type*} [CommRing R] (u v : Fin 2 → R) : R :=
  u 0 * v 1 - u 1 * v 0

/-- Homogeneous three-term Plücker--Ptolemy identity over an arbitrary
commutative ring: for any four vectors `v₀, v₁, v₂, v₃ ∈ R²`,
`det(v₀, v₃) det(v₁, v₂) + det(v₀, v₁) det(v₂, v₃) = det(v₀, v₂) det(v₁, v₃)`. -/
theorem plucker_ptolemy_three_term {R : Type*} [CommRing R]
    (v₀ v₁ v₂ v₃ : Fin 2 → R) :
    det2 v₀ v₃ * det2 v₁ v₂ + det2 v₀ v₁ * det2 v₂ v₃ =
      det2 v₀ v₂ * det2 v₁ v₃ := by
  simp only [det2]
  ring

/-- Oriented internal integral points per simplex edge for `SL(N)` / `PGL(N)`
Ptolemy coordinates (`N - 1`). -/
def ptolemyEdgeInternalCoords (N : ℕ) : ℕ :=
  N - 1

/-- Strict interior integral points on a triangular face `Δ²_N` (`C(N - 1, 2)`). -/
def ptolemyFaceInteriorCoords (N : ℕ) : ℕ :=
  Nat.choose (N - 1) 2

/-- Non-vertex integral points on a triangular face `Δ²_N` (`C(N + 2, 2) - 3`). -/
def ptolemyFaceNonVertexCoords (N : ℕ) : ℕ :=
  Nat.choose (N + 2) 2 - 3

/-- Strict interior integral points inside an ideal tetrahedron `Δ³_N`
(`C(N - 1, 3)`). -/
def ptolemyTetrahedronInteriorCoords (N : ℕ) : ℕ :=
  Nat.choose (N - 1) 3

/-- Non-vertex integral points on an ideal tetrahedron `Δ³_N`
(`C(N + 3, 3) - 4`). -/
def ptolemyTetrahedronNonVertexCoords (N : ℕ) : ℕ :=
  Nat.choose (N + 3) 3 - 4

/-- Number of overlapping subsimplices `Δ³_{N-2}(ℤ)` inside an ideal
tetrahedron `Δ³_N` (`C(N + 1, 3)`), indexing the three-term Ptolemy relations on
`P_N(𝒯)` and the dual shape parameters on `V_N(𝒯)`. -/
def ptolemySubsimplexCount (N : ℕ) : ℕ :=
  Nat.choose (N + 1) 3

/-- Common generator-and-relation count `C(N + 1, 3) * t` on a `t`-tetrahedron
triangulation of a torus-cusped 3-manifold under 3D `SL(N) ↔ PGL(N)`
coordinate-relation duality. -/
def torusCuspedDualityCount (N t : ℕ) : ℕ :=
  ptolemySubsimplexCount N * t

/-- Rank-1 (`N = 2`) Ptolemy simplex counts: `1` internal coordinate per edge,
`0` interior face coordinates, `3` non-vertex face coordinates, `6` non-vertex
tetrahedron coordinates (`C(5, 3) - 4 = 10 - 4 = 6`), and `1` subsimplex. -/
theorem ptolemy_counts_rank_one :
    ptolemyEdgeInternalCoords 2 = 1 ∧
    ptolemyFaceInteriorCoords 2 = 0 ∧
    ptolemyFaceNonVertexCoords 2 = 3 ∧
    ptolemyTetrahedronInteriorCoords 2 = 0 ∧
    ptolemyTetrahedronNonVertexCoords 2 = 6 ∧
    ptolemySubsimplexCount 2 = 1 := by
  decide

/-- Rank-2 (`N = 3`, `SL(3)` / `PGL(3)`) Ptolemy simplex counts: `2` internal
coordinates per edge, `1` interior face coordinate, `7 = 3 * 2 + 1` non-vertex
face coordinates (`C(5, 2) - 3 = 10 - 3 = 7`), `16 = 6 * 2 + 4 * 1` non-vertex
tetrahedron coordinates (`C(6, 3) - 4 = 20 - 4 = 16`), `0` strict interior
tetrahedron coordinates, and `4` overlapping subsimplices. -/
theorem ptolemy_counts_rank_two :
    ptolemyEdgeInternalCoords 3 = 2 ∧
    ptolemyFaceInteriorCoords 3 = 1 ∧
    ptolemyFaceNonVertexCoords 3 = 3 * ptolemyEdgeInternalCoords 3 + ptolemyFaceInteriorCoords 3 ∧
    ptolemyFaceNonVertexCoords 3 = 7 ∧
    ptolemyTetrahedronInteriorCoords 3 = 0 ∧
    ptolemyTetrahedronNonVertexCoords 3 =
      6 * ptolemyEdgeInternalCoords 3 + 4 * ptolemyFaceInteriorCoords 3 ∧
    ptolemyTetrahedronNonVertexCoords 3 = 16 ∧
    ptolemySubsimplexCount 3 = 4 := by
  decide

/-- Torus-cusped `SL(N) ↔ PGL(N)` coordinate-relation count scales from `t` at
`N = 2` (rank 1) to `4 * t` at `N = 3` (rank 2). -/
theorem torus_cusped_duality_rank_one_vs_two (t : ℕ) :
    torusCuspedDualityCount 2 t = t ∧ torusCuspedDualityCount 3 t = 4 * t := by
  simp [torusCuspedDualityCount, ptolemySubsimplexCount]

end PtolemyRelationsAndCombinatorics

section ExplicitRankThreeMatrixRealizations

/-- Invertible unit `q = 2` in `ZMod 7`, whose square `q^2 = 4` has exact
multiplicative order `3` (`1 + 4 + 16 = 21 ≡ 0 mod 7`). -/
def qUnitMod7 : (ZMod 7)ˣ :=
  ⟨2, 4, by decide, by decide⟩

/-- Diagonal `3 × 3` clock matrix `diag(1, 4, 2)` over `ZMod 7`. -/
def clockMat3 : Matrix (Fin 3) (Fin 3) (ZMod 7) :=
  Matrix.of fun i j =>
    match i, j with
    | ⟨0, _⟩, ⟨0, _⟩ => 1
    | ⟨1, _⟩, ⟨1, _⟩ => 4
    | ⟨2, _⟩, ⟨2, _⟩ => 2
    | _, _ => 0

/-- Cyclic `3 × 3` shift matrix over `ZMod 7` permuting basis indices by `+1`. -/
def shiftMat3 : Matrix (Fin 3) (Fin 3) (ZMod 7) :=
  Matrix.of fun i j =>
    match i, j with
    | ⟨1, _⟩, ⟨0, _⟩ => 1
    | ⟨2, _⟩, ⟨1, _⟩ => 1
    | ⟨0, _⟩, ⟨2, _⟩ => 1
    | _, _ => 0

/-- The `3 × 3` clock and shift matrices over `ZMod 7` satisfy the
Chekhov--Fock `q`-Weyl relation `U * V = q^2 • (V * U)` at `q = 2`. -/
theorem clock_shift_weyl_mod7 :
    clockMat3 * shiftMat3 = ((qUnitMod7 : ZMod 7) ^ 2) • (shiftMat3 * clockMat3) := by
  ext i j
  fin_cases i <;> fin_cases j <;> decide

/-- Canonical rank-3 finite-quantum-torus witness of `ChekhovFockWeylPair` over
`ZMod 7`. -/
def clockShiftWeylPairMod7 :
    ChekhovFockWeylPair (ZMod 7) (Matrix (Fin 3) (Fin 3) (ZMod 7)) qUnitMod7 where
  U := clockMat3
  V := shiftMat3
  weyl := clock_shift_weyl_mod7

/-- Noncommutativity witness: `clockMat3` and `shiftMat3` do not commute. -/
theorem clock_shift_noncomm_mod7 :
    clockMat3 * shiftMat3 ≠ shiftMat3 * clockMat3 := by
  intro h
  have h10 := congr_fun (congr_fun h ⟨1, by decide⟩) ⟨0, by decide⟩
  revert h10
  decide

/-- Cube-order and Frobenius-additivity identities for the `3 × 3` clock-shift
realization over `ZMod 7`. -/
theorem clock_shift_cubes_mod7 :
    clockMat3 ^ 3 = 1 ∧
    shiftMat3 ^ 3 = 1 ∧
    (clockMat3 + shiftMat3) ^ 3 = clockMat3 ^ 3 + shiftMat3 ^ 3 := by
  refine ⟨?_, ?_, ?_⟩
  · ext i j; fin_cases i <;> fin_cases j <;> decide
  · ext i j; fin_cases i <;> fin_cases j <;> decide
  · have hcyc : 1 + (qUnitMod7 : ZMod 7) ^ 2 + (qUnitMod7 : ZMod 7) ^ 4 = 0 := by decide
    exact clockShiftWeylPairMod7.q_binomial_cube_cyclotomic hcyc

/-- Universal `3 × 3` diagonal grading matrix `diag(1, q^2, q^4)` over an
arbitrary commutative ring `R`. -/
def gradedDiagMat3 (R : Type*) [CommRing R] (q : Rˣ) : Matrix (Fin 3) (Fin 3) R :=
  Matrix.of fun i j =>
    match i, j with
    | ⟨0, _⟩, ⟨0, _⟩ => 1
    | ⟨1, _⟩, ⟨1, _⟩ => (q : R) ^ 2
    | ⟨2, _⟩, ⟨2, _⟩ => (q : R) ^ 4
    | _, _ => 0

/-- Universal `3 × 3` subdiagonal lowering matrix over an arbitrary commutative
ring `R`. -/
def subdiagShiftMat3 (R : Type*) [CommRing R] : Matrix (Fin 3) (Fin 3) R :=
  Matrix.of fun i j =>
    match i, j with
    | ⟨1, _⟩, ⟨0, _⟩ => 1
    | ⟨2, _⟩, ⟨1, _⟩ => 1
    | _, _ => 0

private theorem gradedDiagMat3_apply (R : Type*) [CommRing R] (q : Rˣ) (i j : Fin 3) :
    gradedDiagMat3 R q i j = if i = j then (q : R) ^ (2 * (i : ℕ)) else 0 := by
  fin_cases i <;> fin_cases j <;> simp [gradedDiagMat3] <;> rfl

private theorem subdiagShiftMat3_apply (R : Type*) [CommRing R] (i j : Fin 3) :
    subdiagShiftMat3 R i j = if (i : ℕ) = (j : ℕ) + 1 then 1 else 0 := by
  fin_cases i <;> fin_cases j <;> simp [subdiagShiftMat3] <;> rfl

private theorem sum_fin3 {M : Type*} [AddCommMonoid M] (f : Fin 3 → M) :
    (∑ k : Fin 3, f k) = f 0 + f 1 + f 2 := by
  have huniv : (Finset.univ : Finset (Fin 3)) = {0, 1, 2} := by decide
  rw [huniv, Finset.sum_insert (by decide), Finset.sum_insert (by decide), Finset.sum_singleton]
  ac_rfl

/-- Over any commutative ring `R` and any unit `q : Rˣ`, `gradedDiagMat3 R q`
and `subdiagShiftMat3 R` form a `3 × 3` `ChekhovFockWeylPair` without any
root-of-unity assumption on `q`. -/
def gradedShiftWeylPair3 (R : Type*) [CommRing R] (q : Rˣ) :
    ChekhovFockWeylPair R (Matrix (Fin 3) (Fin 3) R) q where
  U := gradedDiagMat3 R q
  V := subdiagShiftMat3 R
  weyl := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      (simp [Matrix.mul_apply, sum_fin3, gradedDiagMat3_apply, subdiagShiftMat3_apply]; try ring)

end ExplicitRankThreeMatrixRealizations

end QOU.QGeometricLanglands.HigherRankPtolemyGluing
