/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.MassTheory.MTower.SpectralLoopCurrentBridge
import Mathlib.Data.Finset.Basic
import Mathlib.Data.Fintype.Basic
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

/-!
# Tetrahedron 2-Complex Plaquette Dichotomy, Non-Abelian Stokes Hinge-Fold & Spectral Binding Bridge

Pure algebraic, combinatorial, and ordered-ring formalisation (`0 sorry`, `0` `ℝ`/`ℂ` imports,
`0` square roots, generic `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` throughout) connecting Child Bean G
(`qou-rmkn`, parent epic `qou-ijm3`) to `QOU.MassTheory.MTower.SpectralLoopCurrentBridge`:

1. **Simplicial Cohomology & Hinge-Fold Stiffening Dichotomy (`A = 3` vs `A = 4`):**
   * On `K₃ = Δ²` (`V = 3, E = 3, F = 1`), `β₁(K₃) = E + 1 - V = 1 = F`, so `F / β₁ = 1`.
   * On `K₄ = ∂Δ³` (`V = 4, E = 6, F = 4`), `V - E + F = 2` (`S²` Euler characteristic) and
     `β₁(K₄) = 3` while `F = 4`, so `F / β₁ = 4 / 3` — identically equal to the effective wing
     conductance stiffening factor `G_{[1,2,2]}(c) / G_{K_4}(c) = (8c / 3) / (2c) = 4 / 3` under
     the `q`-tetrahedron hinge-fold `Δ³ --e₁₂--> Δ²`, while Kron elimination of apex `v₀` yields
     harmonic frustration weight `κ_{K_4} = 1 / 4` per base edge (`3 / 4` across `∂Δ²`).
2. **Non-Abelian Yekutieli Stokes Hinge-Fold Identity & Quadratic `Guard 1` Lower Bound:**
   * Over **any `[CommRing R]`** and `n × n` matrix connection `U_{ba}` (`U_{ba} * U_{ab} = 1`),
     proves `H₁ = K_L⁻¹ * K_R^(v₁) * H₂` and `H₁ * H₂⁻¹ = K_L⁻¹ * K_R^(v₁)`.
   * Over **any strict ordered commutative ring `R`** with `2` invertible (`0` square roots), proves orthogonal invariance of the
     squared Frobenius norm `frobSq (Qᵀ * X) = frobSq X`, the matrix parallelogram bound
     `frobSq (A + B) ≤ 2 * (frobSq A + frobSq B)`, and the exact `Guard 1` hinge frustration bound
     `(1 / 4) * frobSq (1 - K_Lᵀ * K_R^(v₁)) ≤ (1 / 2) * (frobSq (1 - K_L) + frobSq (1 - K_R^(v₁)))`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.TetrahedronPlaquetteAndSpectralBinding

open Finset Matrix QOU.MassTheory.MTower.SpectralLoopCurrent

/-! ## §1. Simplicial Dichotomy (`K₃` vs `K₄ = ∂Δ³`), Kron Apex Weights & `[1,2,2]` Hinge-Fold -/

/-- Vertex count `V(A) = A` of the `(A - 1)`-simplex on `Fin A`. -/
def simplexVertices (A : ℕ) : ℕ :=
  (Finset.univ : Finset (Fin A)).card

/-- Unoriented edge count `E(A) = C(A, 2)` on `Fin A`. -/
def simplexEdges (A : ℕ) : ℕ :=
  ((Finset.univ : Finset (Fin A × Fin A)).filter (fun e => e.1 < e.2)).card

/-- Unoriented triangular 2-facet count `F(A) = C(A, 3)` on `Fin A`. -/
def simplexTriangles (A : ℕ) : ℕ :=
  ((Finset.univ : Finset (Fin A × Fin A × Fin A)).filter
    (fun t => t.1 < t.2.1 ∧ t.2.1 < t.2.2)).card

/-- Connected 1-skeleton cycle rank `β₁(K_A) = E(A) + 1 - V(A)` for `A ≥ 1`. -/
def cycleRank1 (A : ℕ) : ℕ :=
  simplexEdges A + 1 - simplexVertices A

/-- Exact simplex counts for `K₂`, `K₃ = Δ²`, and `K₄ = ∂Δ³`. -/
theorem simplex_counts_A2_A3_A4 :
    (simplexVertices 2 = 2 ∧ simplexEdges 2 = 1 ∧ simplexTriangles 2 = 0 ∧ cycleRank1 2 = 0) ∧
    (simplexVertices 3 = 3 ∧ simplexEdges 3 = 3 ∧ simplexTriangles 3 = 1 ∧ cycleRank1 3 = 1) ∧
    (simplexVertices 4 = 4 ∧ simplexEdges 4 = 6 ∧ simplexTriangles 4 = 4 ∧ cycleRank1 4 = 3) ∧
    simplexVertices 4 + simplexTriangles 4 = simplexEdges 4 + 2 := by
  decide

private theorem ring_inverse_eq_of_mul {R : Type*} [CommRing R] {a b : R} (h : a * b = 1) :
    Ring.inverse a = b := by
  have hu : IsUnit a := ⟨⟨a, b, h, mul_comm a b ▸ h⟩, rfl⟩
  calc Ring.inverse a = Ring.inverse a * (a * b) := by rw [h, mul_one]
    _ = b := by rw [← mul_assoc, Ring.inverse_mul_cancel a hu, one_mul]

/-- **Simplicial Facet-to-Cycle Dichotomy (`k3_vs_k4_facet_cycle_dichotomy`).**
On `K₃ = Δ²`, `F / β₁ = 1`; on `K₄ = ∂Δ³`, `F / β₁ = 4 / 3` (capturing the 4th closed-surface
`π₂(∂Δ³)` facet missed by a 3-loop 1-skeleton spanning-tree basis). Stated over `[CommRing R]`
with `3` invertible via `Ring.inverse`. -/
theorem k3_vs_k4_facet_cycle_dichotomy {R : Type*} [CommRing R] (h3 : IsUnit (3 : R)) :
    (simplexTriangles 3 : R) * Ring.inverse (cycleRank1 3 : R) = 1 ∧
    (simplexTriangles 4 : R) * Ring.inverse (cycleRank1 4 : R) = 4 * Ring.inverse 3 := by
  have h3t : simplexTriangles 3 = 1 := by decide
  have h3c : cycleRank1 3 = 1 := by decide
  have h4t : simplexTriangles 4 = 4 := by decide
  have h4c : cycleRank1 4 = 3 := by decide
  have _ := h3
  rw [h3t, h3c, h4t, h4c]
  simp [Ring.inverse_one]

/-- Effective 2-terminal conductance across an edge of uniform conductance-`c` `K₄`
(direct edge `c` in parallel with two 2-step paths `c / 2` each):
`G_{K_4}(c) = c + c / 2 + c / 2 = 2c` (when `2` is invertible). -/
noncomputable def k4EdgeConductance {R : Type*} [CommRing R] (c : R) : R :=
  c + c * Ring.inverse 2 + c * Ring.inverse 2

/-- Effective wing conductance across `(v₁, v_{03})` of the hinge-folded `[1, 2, 2]` triangle
(double edge `2c` in parallel with series path `(c, 2c)` of conductance `c · 2c / (c + 2c)`):
`G_{[1,2,2]}(c) = 2c + (c · 2c) / (c + 2c) = 8c / 3` (when `c` and `3` are invertible). -/
noncomputable def hingeFold122WingConductance {R : Type*} [CommRing R] (c : R) : R :=
  2 * c + (c * (2 * c)) * Ring.inverse (c + 2 * c)

/-- Parallel harmonic frustration weight `κ(g₁, g₂) = (g₁ · g₂) / (g₁ + g₂)` of two parallel
channels over `[CommRing R]`. -/
noncomputable def parallelFrustrationWeight {R : Type*} [CommRing R] (g1 g2 : R) : R :=
  (g1 * g2) * Ring.inverse (g1 + g2)

/-- **Kron Apex-Elimination & `[1, 2, 2]` Hinge-Fold Identities (`kron_and_hinge_fold_identities`).**
Over any `[CommRing R]` with `c`, `2`, and `3` invertible:
1. Apex Schur complement: `(c * c) / (3 * c) = c / 3` (genuine cancellation of unit `c`).
2. `K₄` base harmonic frustration weight `κ_{K_4}(c) = parallelFrustrationWeight c (c / 3) = c / 4`.
3. Boundary sum: `3 * parallelFrustrationWeight 1 (1 / 3) = 3 / 4`.
4. Wing merger frustration weight `parallelFrustrationWeight c c = c / 2`.
5. `k4EdgeConductance c = 2 * c`.
6. `hingeFold122WingConductance c = (8 / 3) * c`.
7. Exact ratio equality `G_{[1,2,2]}(c) / G_{K_4}(c) = F(Δ³) / β₁(K₄) = 4 / 3`. -/
theorem kron_and_hinge_fold_identities {R : Type*} [CommRing R] {c : R}
    (hc : IsUnit c) (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R)) :
    (c * c) * Ring.inverse (3 * c) = c * Ring.inverse 3 ∧
    parallelFrustrationWeight c (c * Ring.inverse 3) = Ring.inverse 4 * c ∧
    3 * parallelFrustrationWeight (1 : R) (Ring.inverse 3) = 3 * Ring.inverse 4 ∧
    parallelFrustrationWeight c c = Ring.inverse 2 * c ∧
    k4EdgeConductance c = 2 * c ∧
    hingeFold122WingConductance c = (8 * Ring.inverse 3) * c ∧
    hingeFold122WingConductance c * Ring.inverse (k4EdgeConductance c) =
      (simplexTriangles 4 : R) * Ring.inverse (cycleRank1 4 : R) := by
  have h4t : simplexTriangles 4 = 4 := by decide
  have h4c : cycleRank1 4 = 3 := by decide
  have hcinv : c * Ring.inverse c = 1 := Ring.mul_inverse_cancel c hc
  have h2inv : (2 : R) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel 2 h2
  have h3inv : (3 : R) * Ring.inverse 3 = 1 := Ring.mul_inverse_cancel 3 h3
  have hr4 : Ring.inverse (4 : R) = Ring.inverse 2 * Ring.inverse 2 :=
    ring_inverse_eq_of_mul (by linear_combination (2 * Ring.inverse 2 + 1) * h2inv)
  have h4inv : (4 : R) * Ring.inverse 4 = 1 := by
    rw [hr4]; linear_combination (2 * Ring.inverse 2 + 1) * h2inv
  have hr3c : Ring.inverse (3 * c) = Ring.inverse 3 * Ring.inverse c :=
    ring_inverse_eq_of_mul (by linear_combination (c * Ring.inverse c) * h3inv + hcinv)
  have hr2c : Ring.inverse (2 * c) = Ring.inverse 2 * Ring.inverse c :=
    ring_inverse_eq_of_mul (by linear_combination (c * Ring.inverse c) * h2inv + hcinv)
  have hrcc : Ring.inverse (c + c) = Ring.inverse 2 * Ring.inverse c := by
    rw [show c + c = 2 * c by ring, hr2c]
  have hrc2c : Ring.inverse (c + 2 * c) = Ring.inverse 3 * Ring.inverse c := by
    rw [show c + 2 * c = 3 * c by ring, hr3c]
  have hr13 : Ring.inverse (1 + Ring.inverse (3 : R)) = 3 * Ring.inverse 4 :=
    ring_inverse_eq_of_mul (by linear_combination Ring.inverse 4 * h3inv + h4inv)
  have hrc3 : Ring.inverse (c + c * Ring.inverse 3) = 3 * Ring.inverse 4 * Ring.inverse c :=
    ring_inverse_eq_of_mul
      (by linear_combination
            (c * Ring.inverse c * Ring.inverse 4) * h3inv +
            (c * Ring.inverse c) * h4inv + hcinv)
  have hk4 : k4EdgeConductance c = 2 * c := by
    unfold k4EdgeConductance
    linear_combination c * h2inv
  have hhinge : hingeFold122WingConductance c = (8 * Ring.inverse 3) * c := by
    unfold hingeFold122WingConductance
    rw [hrc2c]
    linear_combination (2 * c * Ring.inverse 3) * hcinv - (2 * c) * h3inv
  unfold parallelFrustrationWeight
  rw [h4t, h4c]
  refine ⟨?_, ?_, ?_, ?_, hk4, hhinge, ?_⟩
  · rw [hr3c]; linear_combination (c * Ring.inverse 3) * hcinv
  · rw [hrc3]
    linear_combination (c * Ring.inverse 4 * (c * Ring.inverse c)) * h3inv +
      (c * Ring.inverse 4) * hcinv
  · rw [hr13]; linear_combination (3 * Ring.inverse 4) * h3inv
  · rw [hrcc]; linear_combination (c * Ring.inverse 2) * hcinv
  · rw [hk4, hhinge, hr2c]
    push_cast
    linear_combination
      (4 * Ring.inverse 3) * hcinv +
      (4 * Ring.inverse 3 * (c * Ring.inverse c)) * h2inv

/-! ## §2. Non-Abelian Yekutieli Stokes Hinge-Fold Factorization & Quadratic `Guard 1` Bound -/

section NonAbelianHingeStokes

/-- **Exact Non-Abelian Yekutieli Stokes Hinge-Fold Factorization
(`yekutieli_hinge_stokes_factorization`).**
Over **every `[CommRing R]`**, for any `n × n` edge-transport matrices `U_{ba}` with two-sided
inverses `U_{ab}` (`U_{ba} * U_{ab} = 1`), the basepointed facet holonomies
`H₁ = U₁₀ U₀₂ U₂₁` and `H₂ = U₁₃ U₃₂ U₂₁` and cheek holonomies `K_L = U₁₃ U₃₀ U₀₁`
(`K_L⁻¹ = U₁₀ U₀₃ U₃₁`), `K_R^(v₁) = U₁₃ (U₃₀ U₀₂ U₂₃) U₃₁` satisfy:
1. `H₂ * H₂⁻¹ = 1` and `K_L * K_L⁻¹ = 1`,
2. `H₁ = K_L⁻¹ * K_R^(v₁) * H₂`, and
3. `H₁ * H₂⁻¹ = K_L⁻¹ * K_R^(v₁)`. -/
theorem yekutieli_hinge_stokes_factorization {R : Type*} [CommRing R] {n : ℕ}
    (U10 U01 U20 U02 U30 U03 U21 U12 U31 U13 U32 U23 : Matrix (Fin n) (Fin n) R)
    (_h10 : U10 * U01 = 1) (h01 : U01 * U10 = 1)
    (_h20 : U20 * U02 = 1) (_h02 : U02 * U20 = 1)
    (h30 : U30 * U03 = 1) (h03 : U03 * U30 = 1)
    (h21 : U21 * U12 = 1) (_h12 : U12 * U21 = 1)
    (h31 : U31 * U13 = 1) (h13 : U13 * U31 = 1)
    (h32 : U32 * U23 = 1) (h23 : U23 * U32 = 1) :
    let H1 := U10 * U02 * U21
    let H2 := U13 * U32 * U21
    let H2_inv := U12 * U23 * U31
    let KL := U13 * U30 * U01
    let KL_inv := U10 * U03 * U31
    let KR_v1 := U13 * (U30 * U02 * U23) * U31
    H2 * H2_inv = 1 ∧
    KL * KL_inv = 1 ∧
    H1 = KL_inv * KR_v1 * H2 ∧
    H1 * H2_inv = KL_inv * KR_v1 := by
  dsimp only
  have h2_id : (U13 * U32 * U21) * (U12 * U23 * U31) = 1 := by
    calc (U13 * U32 * U21) * (U12 * U23 * U31)
        = U13 * U32 * (U21 * U12) * U23 * U31 := by simp only [Matrix.mul_assoc]
      _ = U13 * (U32 * U23) * U31 := by rw [h21, Matrix.mul_one]; simp only [Matrix.mul_assoc]
      _ = U13 * U31 := by rw [h32, Matrix.mul_one]
      _ = 1 := h13
  have hkl_id : (U13 * U30 * U01) * (U10 * U03 * U31) = 1 := by
    calc (U13 * U30 * U01) * (U10 * U03 * U31)
        = U13 * U30 * (U01 * U10) * U03 * U31 := by simp only [Matrix.mul_assoc]
      _ = U13 * (U30 * U03) * U31 := by rw [h01, Matrix.mul_one]; simp only [Matrix.mul_assoc]
      _ = U13 * U31 := by rw [h30, Matrix.mul_one]
      _ = 1 := h13
  have h3_eq : U10 * U02 * U21 =
      (U10 * U03 * U31) * (U13 * (U30 * U02 * U23) * U31) * (U13 * U32 * U21) := by
    symm
    calc (U10 * U03 * U31) * (U13 * (U30 * U02 * U23) * U31) * (U13 * U32 * U21)
        = U10 * U03 * (U31 * U13) * U30 * U02 * U23 * (U31 * U13) * U32 * U21 := by
            simp only [Matrix.mul_assoc]
      _ = U10 * (U03 * U30) * U02 * (U23 * U32) * U21 := by
            rw [h31, Matrix.mul_one, Matrix.mul_one]; simp only [Matrix.mul_assoc]
      _ = U10 * U02 * U21 := by
            rw [h03, h23, Matrix.mul_one, Matrix.mul_one]
  refine ⟨h2_id, hkl_id, h3_eq, ?_⟩
  calc (U10 * U02 * U21) * (U12 * U23 * U31)
      = ((U10 * U03 * U31) * (U13 * (U30 * U02 * U23) * U31) * (U13 * U32 * U21)) *
          (U12 * U23 * U31) := by rw [h3_eq]
    _ = (U10 * U03 * U31) * (U13 * (U30 * U02 * U23) * U31) *
          ((U13 * U32 * U21) * (U12 * U23 * U31)) := by simp only [Matrix.mul_assoc]
    _ = (U10 * U03 * U31) * (U13 * (U30 * U02 * U23) * U31) := by rw [h2_id, Matrix.mul_one]

/-- Squared Frobenius norm `‖M‖_F² = ∑_{i,j} (M i j)² = tr(Mᵀ M)` over `[CommRing R]`. -/
def frobSq {R : Type*} [CommRing R] {n : ℕ} (M : Matrix (Fin n) (Fin n) R) : R :=
  ∑ i : Fin n, ∑ j : Fin n, (M i j) ^ 2

/-- Trace representation `frobSq M = Matrix.trace (Mᵀ * M)` over `[CommRing R]`. -/
theorem frobSq_eq_trace_transpose_mul {R : Type*} [CommRing R] {n : ℕ}
    (M : Matrix (Fin n) (Fin n) R) :
    frobSq M = Matrix.trace (Mᵀ * M) := by
  unfold frobSq Matrix.trace Matrix.diag
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => ?_
  simp only [Matrix.transpose_apply]
  ring

/-- Left orthogonal invariance: if `Q * Qᵀ = 1` (so `Qᵀ` is isometric: `(Qᵀ)ᵀ * Qᵀ = Q * Qᵀ = 1`),
then `frobSq (Qᵀ * X) = frobSq X` over any `[CommRing R]`. -/
theorem frobSq_transpose_mul_of_mul_transpose_eq_one {R : Type*} [CommRing R] {n : ℕ}
    {Q : Matrix (Fin n) (Fin n) R} (hQ : Q * Qᵀ = 1) (X : Matrix (Fin n) (Fin n) R) :
    frobSq (Qᵀ * X) = frobSq X := by
  rw [frobSq_eq_trace_transpose_mul, frobSq_eq_trace_transpose_mul]
  have htr : (Qᵀ * X)ᵀ * (Qᵀ * X) = Xᵀ * X := by
    rw [Matrix.transpose_mul, Matrix.transpose_transpose]
    calc Xᵀ * Q * (Qᵀ * X)
        = Xᵀ * (Q * Qᵀ) * X := by simp only [Matrix.mul_assoc]
      _ = Xᵀ * X := by rw [hQ, Matrix.mul_one]
  rw [htr]

/-- Matrix parallelogram / Cauchy–Schwarz inequality `frobSq (A + B) ≤ 2 * (frobSq A + frobSq B)`
over any strict ordered ring (`0` square roots). -/
theorem frobSq_add_le_two_mul {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {n : ℕ} (A B : Matrix (Fin n) (Fin n) K) :
    frobSq (A + B) ≤ 2 * (frobSq A + frobSq B) := by
  unfold frobSq
  rw [mul_add, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_le_sum fun i _ => ?_
  rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_le_sum fun j _ => ?_
  simp only [Matrix.add_apply]
  have hsq : 0 ≤ (A i j - B i j) ^ 2 := sq_nonneg _
  linarith

/-- **Quadratic `Guard 1` Hinge-Fold Frustration Lower Bound (`hinge_frob_frustration_lower_bound`).**
For any orthogonal cheek transport `K_L` (`K_L * K_Lᵀ = 1`, so `K_L⁻¹ = K_Lᵀ`) and whiskered
right cheek `K_R_v1` over any strict ordered commutative ring `R` with `2` invertible, the
dihedral mismatch `H₁ H₂⁻¹ = K_Lᵀ K_R_v1` obeys:
`(1 / 4) * ‖I - K_Lᵀ K_R_v1‖_F² ≤ (1 / 2) * (‖I - K_L‖_F² + ‖I - K_R_v1‖_F²)`. -/
theorem hinge_frob_frustration_lower_bound
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {n : ℕ}
    (h2 : IsUnit (2 : R))
    {KL KR_v1 : Matrix (Fin n) (Fin n) R} (hKL : KL * KLᵀ = 1) :
    Ring.inverse 4 * frobSq (1 - KLᵀ * KR_v1) ≤
      Ring.inverse 2 * (frobSq (1 - KL) + frobSq (1 - KR_v1)) := by
  have hKLt : KLᵀ * KL = 1 := mul_eq_one_comm.mpr hKL
  have hrewrite : (1 : Matrix (Fin n) (Fin n) R) - KLᵀ * KR_v1 =
      KLᵀ * ((KL - 1) + (1 - KR_v1)) := by
    rw [Matrix.mul_add, Matrix.mul_sub, Matrix.mul_sub, Matrix.mul_one, hKLt]
    abel
  have hneg : frobSq (KL - 1) = frobSq (1 - KL) := by
    unfold frobSq
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    simp only [Matrix.sub_apply]
    ring
  rw [hrewrite, frobSq_transpose_mul_of_mul_transpose_eq_one hKL]
  have hpar := frobSq_add_le_two_mul (KL - 1) (1 - KR_v1)
  rw [hneg] at hpar
  have h2inv : (2 : R) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel 2 h2
  have hr4 : Ring.inverse (4 : R) = Ring.inverse 2 * Ring.inverse 2 :=
    ring_inverse_eq_of_mul (by linear_combination (2 * Ring.inverse 2 + 1) * h2inv)
  have hr4_nonneg : (0 : R) ≤ Ring.inverse 4 := by
    rw [hr4, ← sq]; exact sq_nonneg _
  have hscaled := mul_le_mul_of_nonneg_left hpar hr4_nonneg
  have hrhs : Ring.inverse (4 : R) * (2 * (frobSq (1 - KL) + frobSq (1 - KR_v1))) =
      Ring.inverse 2 * (frobSq (1 - KL) + frobSq (1 - KR_v1)) := by
    rw [hr4]
    linear_combination (Ring.inverse 2 * (frobSq (1 - KL) + frobSq (1 - KR_v1))) * h2inv
  rw [hrhs] at hscaled
  exact hscaled

end NonAbelianHingeStokes

-- The numerical enclosures of this section (`spectral_deuteron_scale_enclosures`,
-- `k4_plaquette_and_hinge_enclosures`, `k2_colour_tower_shape_dichotomy`), which took measured
-- binding ratios as hypotheses, are retired to the Recycle Bin: fsh-guts/deprecated/lean-q0-window-2026-12-07
-- and fsh-guts/retired-lean/q0-windows-main-2026-12-26 (owner ruling 2026-12-11). The comparison is
-- the remark `rem:tetrahedron-loop-routing-numerical-comparison`.

end QOU.Nuclear.TetrahedronPlaquetteAndSpectralBinding
