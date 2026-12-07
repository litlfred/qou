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

Pure algebraic, combinatorial, and ordered-field formalisation (`0 sorry`, `0` `ℝ`/`ℂ` imports,
`0` square roots, generic `[CommRing R]`, `[Field K]`, and
`[Field K] [LinearOrder K] [IsStrictOrderedRing K]` throughout) connecting Child Bean G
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
   * Over **any strict ordered field `K`** (`0` square roots), proves orthogonal invariance of the
     squared Frobenius norm `frobSq (Qᵀ * X) = frobSq X`, the matrix parallelogram bound
     `frobSq (A + B) ≤ 2 * (frobSq A + frobSq B)`, and the exact `Guard 1` hinge frustration bound
     `(1 / 4) * frobSq (1 - K_Lᵀ * K_R^(v₁)) ≤ (1 / 2) * (frobSq (1 - K_L) + frobSq (1 - K_R^(v₁)))`.
3. **Certified Rational Enclosures (`SpectralLoopCurrentBridge` + `K₃ / K₄` Diagnostics):**
   * Encloses `q * ℳ₁(q⁻¹) * b₁(²H)` (`1.007 < ratio < 1.009`) and `ℳ₁(q⁻¹) * b₁(²H)`
     (`0.907 < ratio < 0.909`) on the rational substrate bracket `110997/100000 ≤ q ≤ 110998/100000`.
   * Encloses `(F(Δ³) / β₁(K₄)) * R_wire(K₄)` in `(11.084, 11.086)` (`0.871 < Pred/Ref < 0.872`)
     together with the `K₃` `K = 2` colour-tower and `Δ³ -> Δ²` hinge-fold cheek enclosures, and
     certifies `r_k4_le2 < r_k4_1` across all evaluated 12-strand `K₄` routes (`7.484..7.691 < 8.213`).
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

/-- **Simplicial Facet-to-Cycle Dichotomy (`k3_vs_k4_facet_cycle_dichotomy`).**
On `K₃ = Δ²`, `F / β₁ = 1`; on `K₄ = ∂Δ³`, `F / β₁ = 4 / 3` (capturing the 4th closed-surface
`π₂(∂Δ³)` facet missed by a 3-loop 1-skeleton spanning-tree basis). -/
theorem k3_vs_k4_facet_cycle_dichotomy {K : Type*} [Field K] [CharZero K] :
    (simplexTriangles 3 : K) / (cycleRank1 3 : K) = 1 ∧
    (simplexTriangles 4 : K) / (cycleRank1 4 : K) = 4 / 3 := by
  have h3t : simplexTriangles 3 = 1 := by decide
  have h3c : cycleRank1 3 = 1 := by decide
  have h4t : simplexTriangles 4 = 4 := by decide
  have h4c : cycleRank1 4 = 3 := by decide
  rw [h3t, h3c, h4t, h4c]
  norm_num

/-- Effective 2-terminal conductance across an edge of uniform conductance-`c` `K₄`:
one direct edge `c` in parallel with two 2-edge paths of conductance `c / 2` each (`= 2c`). -/
def k4EdgeConductance {K : Type*} [Field K] (c : K) : K :=
  c + c / 2 + c / 2

/-- Effective wing conductance across `(v₁, v_{03})` of the hinge-folded `[1, 2, 2]` triangle:
merged wing `2c` in parallel with series path `(c, 2c)` of conductance `(c * (2c)) / (c + 2c)`. -/
def hingeFold122WingConductance {K : Type*} [Field K] (c : K) : K :=
  2 * c + (c * (2 * c)) / (c + 2 * c)

/-- Parallel harmonic frustration weight `(g₁ * g₂) / (g₁ + g₂)` of two parallel channels. -/
def parallelFrustrationWeight {K : Type*} [Field K] (g1 g2 : K) : K :=
  (g1 * g2) / (g1 + g2)

/-- **Kron Apex-Elimination & `[1, 2, 2]` Hinge-Fold Identities (`kron_and_hinge_fold_identities`).**
Over any field `K` of characteristic `0` and any nonzero edge conductance `c ≠ 0`:
1. Eliminating apex `v₀` (`d₀ = 3c`) gives Schur-complement base conductance `c_apex = c² / (3c) = c / 3`,
   per-edge harmonic frustration weight `κ_{K_4}(c) = (1 / 4) * c`, and boundary sum `3 * κ_{K_4}(1) = 3 / 4`.
2. Hinge-folding `Δ³ --e₁₂--> Δ²` merges each wing pair with frustration weight `(1 / 2) * c` and
   stiffens the wing conductance by `G_{[1,2,2]}(c) / G_{K_4}(c) = 4 / 3 = F(Δ³) / β₁(K₄)`. -/
theorem kron_and_hinge_fold_identities {K : Type*} [Field K] [CharZero K] {c : K} (hc : c ≠ 0) :
    (c * c) / (3 * c) = c / 3 ∧
    parallelFrustrationWeight c (c / 3) = (1 / 4 : K) * c ∧
    3 * parallelFrustrationWeight (1 : K) ((1 : K) / 3) = 3 / 4 ∧
    parallelFrustrationWeight c c = (1 / 2 : K) * c ∧
    k4EdgeConductance c = 2 * c ∧
    hingeFold122WingConductance c = (8 / 3 : K) * c ∧
    hingeFold122WingConductance c / k4EdgeConductance c =
      (simplexTriangles 4 : K) / (cycleRank1 4 : K) := by
  have h4t : simplexTriangles 4 = 4 := by decide
  have h4c : cycleRank1 4 = 3 := by decide
  have h4 : (4 : K) ≠ 0 := by norm_num
  have h2 : (2 : K) ≠ 0 := by norm_num
  have hsum43 : c + c / 3 ≠ 0 := by
    intro h0
    apply hc
    have : 4 * c = 3 * (c + c / 3) := by ring
    rw [h0, mul_zero] at this
    exact (mul_eq_zero.mp this).resolve_left h4
  have hsum2 : c + c ≠ 0 := by
    intro h0
    apply hc
    have : 2 * c = c + c := by ring
    rw [h0] at this
    exact (mul_eq_zero.mp this).resolve_left h2
  unfold parallelFrustrationWeight k4EdgeConductance hingeFold122WingConductance
  rw [h4t, h4c]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · field_simp [hc]
  · field_simp [hc, hsum43]; ring
  · norm_num
  · field_simp [hc, hsum2]; ring
  · ring
  · field_simp [hc]; ring
  · field_simp [hc]; ring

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
right cheek `K_R_v1`, the dihedral mismatch `H₁ H₂⁻¹ = K_Lᵀ K_R_v1` obeys:
`(1 / 4) * ‖I - K_Lᵀ K_R_v1‖_F² ≤ (1 / 2) * (‖I - K_L‖_F² + ‖I - K_R_v1‖_F²)`. -/
theorem hinge_frob_frustration_lower_bound
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {n : ℕ}
    {KL KR_v1 : Matrix (Fin n) (Fin n) K} (hKL : KL * KLᵀ = 1) :
    (1 / 4 : K) * frobSq (1 - KLᵀ * KR_v1) ≤
      (1 / 2 : K) * (frobSq (1 - KL) + frobSq (1 - KR_v1)) := by
  have hKLt : KLᵀ * KL = 1 := mul_eq_one_comm.mpr hKL
  have hrewrite : (1 : Matrix (Fin n) (Fin n) K) - KLᵀ * KR_v1 =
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
  linarith

end NonAbelianHingeStokes

/-! ## §3. Certified Rational Enclosures (`SpectralLoopCurrentBridge` & `K₃ / K₄` Diagnostics) -/

section CertifiedEnclosures

/-- The four cleared bracket inequalities behind `spectral_deuteron_scale_enclosures`, on the
rational window `110997 ≤ 100000 q ≤ 110998` that theorem assumes. -/
private theorem deuteron_bracket_polys {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {q : K} (hlo : 110997 ≤ 100000 * q) (hhi : 100000 * q ≤ 110998) :
    1954 * (q - 1) ^ 3 < (q + 1) * q ^ 2 ∧ (q + 1) * q ^ 2 < 1955 * (q - 1) ^ 3 ∧
      2169 * (q - 1) ^ 3 < (q + 1) * q ^ 3 ∧ (q + 1) * q ^ 3 < 2170 * (q - 1) ^ 3 := by
  have h1 : 12320334009 ≤ 10000000000 * q ^ 2 := by nlinarith
  have h2 : 10000000000 * q ^ 2 ≤ 12320556004 := by nlinarith
  have a := mul_nonneg (sub_nonneg.2 hlo) (sub_nonneg.2 hhi)
  have b := mul_nonneg (sub_nonneg.2 hlo) (sub_nonneg.2 hlo)
  exact ⟨by nlinarith [sq_nonneg (q - 1)], by nlinarith [sq_nonneg (q - 1)],
    by nlinarith [sq_nonneg (q - 1)], by nlinarith [sq_nonneg (q - 1)]⟩

/-- **Spectral Loop-Current Deuteron Scale Enclosures (`spectral_deuteron_scale_enclosures`).**
Over any strict ordered field `K`, on the substrate bracket `110997/100000 ≤ q ≤ 110998/100000`
(where `SpectralLoopCurrentBridge` proves `1954 < ℳ₁(q⁻¹) < 1955` and `2169 < q ℳ₁(q⁻¹) < 2170`),
combining with the 85-dps slot-1 deuteron energy `10334/10000000 ≤ b1_d ≤ 10336/10000000`
(`0.00103350 MeV`) against any comparison benchmark `22245/10000 ≤ b_ref ≤ 22246/10000` yields:
1. Forward Reeb multiplier `q * ℳ₁(q⁻¹)`:
   `2.2414 < (q * ℳ₁(q⁻¹)) * b1_d < 2.2430` and `1.007 < Pred / b_ref < 1.009` (`+0.78%`).
2. Backward Reeb multiplier `ℳ₁(q⁻¹)`:
   `2.0192 < ℳ₁(q⁻¹) * b1_d < 2.0207` and `0.907 < Pred / b_ref < 0.909` (`-9.21%`). -/
theorem spectral_deuteron_scale_enclosures
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q b1_d b_ref : K}
    (hq_lo : (110997 / 100000 : K) ≤ q) (hq_hi : q ≤ (110998 / 100000 : K))
    (hb1_lo : (10334 / 10000000 : K) ≤ b1_d) (hb1_hi : b1_d ≤ (10336 / 10000000 : K))
    (href_lo : (22245 / 10000 : K) ≤ b_ref) (href_hi : b_ref ≤ (22246 / 10000 : K)) :
    (22414 / 10000 : K) < (q * spectralMultiplierM1 q⁻¹) * b1_d ∧
    (q * spectralMultiplierM1 q⁻¹) * b1_d < (22430 / 10000 : K) ∧
    (1007 / 1000 : K) < ((q * spectralMultiplierM1 q⁻¹) * b1_d) / b_ref ∧
    ((q * spectralMultiplierM1 q⁻¹) * b1_d) / b_ref < (1009 / 1000 : K) ∧
    (20192 / 10000 : K) < spectralMultiplierM1 q⁻¹ * b1_d ∧
    spectralMultiplierM1 q⁻¹ * b1_d < (20207 / 10000 : K) ∧
    (907 / 1000 : K) < (spectralMultiplierM1 q⁻¹ * b1_d) / b_ref ∧
    (spectralMultiplierM1 q⁻¹ * b1_d) / b_ref < (909 / 1000 : K) := by
  have hq_lo' : (110997 : K) ≤ 100000 * q := by
    have := mul_le_mul_of_nonneg_left hq_lo (by norm_num : (0 : K) ≤ 100000)
    linarith [show (100000 : K) * (110997 / 100000) = 110997 by norm_num]
  have hq_hi' : 100000 * q ≤ (110998 : K) := by
    have := mul_le_mul_of_nonneg_left hq_hi (by norm_num : (0 : K) ≤ 100000)
    linarith [show (100000 : K) * (110998 / 100000) = 110998 by norm_num]
  have hq1 : (1 : K) < q := lt_of_lt_of_le (by norm_num) hq_lo
  obtain ⟨pA, pB, pC, pD⟩ := deuteron_bracket_polys hq_lo' hq_hi'
  have hc := spectral_pole_enhances_k1_by_inv_hbar_cubed.2.2 hq1
    (isUnit_iff_ne_zero.mpr (by linarith)) (isUnit_iff_ne_zero.mpr (by linarith))
    (isUnit_iff_ne_zero.mpr (by linarith))
  have hM_lo := ((hc 1954).1).2 (by exact_mod_cast pA)
  have hM_hi := ((hc 1955).2.1).2 (by exact_mod_cast pB)
  have hqM_lo := ((hc 2169).2.2.1).2 (by exact_mod_cast pC)
  have hqM_hi := ((hc 2170).2.2.2.1).2 (by exact_mod_cast pD)
  simp only [Ring.inverse_eq_inv'] at hM_lo hM_hi hqM_lo hqM_hi
  have hb_pos : 0 < b_ref := by linarith
  have hb1_pos : (0 : K) < b1_d := by linarith
  have h1 : (22414 / 10000 : K) < (q * spectralMultiplierM1 q⁻¹) * b1_d :=
    calc (22414 / 10000 : K)
        < (2169 : K) * (10334 / 10000000 : K) := by norm_num
      _ ≤ (2169 : K) * b1_d := mul_le_mul_of_nonneg_left hb1_lo (by norm_num)
      _ < (q * spectralMultiplierM1 q⁻¹) * b1_d := mul_lt_mul_of_pos_right hqM_lo hb1_pos
  have h2 : (q * spectralMultiplierM1 q⁻¹) * b1_d < (22430 / 10000 : K) :=
    calc (q * spectralMultiplierM1 q⁻¹) * b1_d
        < (2170 : K) * b1_d := mul_lt_mul_of_pos_right hqM_hi hb1_pos
      _ ≤ (2170 : K) * (10336 / 10000000 : K) := mul_le_mul_of_nonneg_left hb1_hi (by norm_num)
      _ < (22430 / 10000 : K) := by norm_num
  have h3 : (20192 / 10000 : K) < spectralMultiplierM1 q⁻¹ * b1_d :=
    calc (20192 / 10000 : K)
        < (1954 : K) * (10334 / 10000000 : K) := by norm_num
      _ ≤ (1954 : K) * b1_d := mul_le_mul_of_nonneg_left hb1_lo (by norm_num)
      _ < spectralMultiplierM1 q⁻¹ * b1_d := mul_lt_mul_of_pos_right hM_lo hb1_pos
  have h4 : spectralMultiplierM1 q⁻¹ * b1_d < (20207 / 10000 : K) :=
    calc spectralMultiplierM1 q⁻¹ * b1_d
        < (1955 : K) * b1_d := mul_lt_mul_of_pos_right hM_hi hb1_pos
      _ ≤ (1955 : K) * (10336 / 10000000 : K) := mul_le_mul_of_nonneg_left hb1_hi (by norm_num)
      _ < (20207 / 10000 : K) := by norm_num
  refine ⟨h1, h2, ?_, ?_, h3, h4, ?_, ?_⟩
  · rw [lt_div_iff₀ hb_pos]; linarith
  · rw [div_lt_iff₀ hb_pos]; linarith
  · rw [lt_div_iff₀ hb_pos]; linarith
  · rw [div_lt_iff₀ hb_pos]; linarith

/-- **2-Complex `K₄` Plaquette & Hinge-Fold Cheek Enclosures (`k4_plaquette_and_hinge_enclosures`).**
Over any strict ordered field `K`, given the 85-dps 1-skeleton ratios
`3685 / 1000 ≤ r_k3 ≤ 3686 / 1000` (`K₃` `3.6855x`) and `8313 / 1000 ≤ r_k4 ≤ 8314 / 1000`
(`K₄` `8.3134x`), against `12719 / 1000 ≤ r_ref4 ≤ 12720 / 1000`:
1. Pure `(F / β₁) = 4 / 3` 2-complex / wing-stiffening scaling satisfies
   `11084 / 1000 ≤ (4 / 3) * r_k4 < 11086 / 1000` (`0.871 < Pred / r_ref4 < 0.872`, `-12.85%`).
2. Adding the two collapsed cheek facet holonomy excesses `2 * (r_k3 - 3)` satisfies
   `12454 / 1000 ≤ (4 / 3) * r_k4 + 2 * (r_k3 - 3) < 12458 / 1000` (`0.978 < Pred / r_ref4 < 0.980`,
   within `-2.1%`), and with `K₄` per-cycle excess `2 * ((r_k4 - 6) / 3)` satisfies
   `12626 / 1000 ≤ (4 / 3) * r_k4 + 2 * ((r_k4 - 6) / 3) ≤ 12628 / 1000` (`0.992 < Pred / r_ref4 < 0.993`,
   within `-0.73%`). -/
theorem k4_plaquette_and_hinge_enclosures
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {r_k3 r_k4 r_ref4 : K}
    (hk3_lo : (3685 / 1000 : K) ≤ r_k3) (hk3_hi : r_k3 ≤ (3686 / 1000 : K))
    (hk4_lo : (8313 / 1000 : K) ≤ r_k4) (hk4_hi : r_k4 ≤ (8314 / 1000 : K))
    (href_lo : (12719 / 1000 : K) ≤ r_ref4) (href_hi : r_ref4 ≤ (12720 / 1000 : K)) :
    (11084 / 1000 : K) ≤ ((simplexTriangles 4 : K) / (cycleRank1 4 : K)) * r_k4 ∧
    ((simplexTriangles 4 : K) / (cycleRank1 4 : K)) * r_k4 < (11086 / 1000 : K) ∧
    (871 / 1000 : K) < (((simplexTriangles 4 : K) / (cycleRank1 4 : K)) * r_k4) / r_ref4 ∧
    (((simplexTriangles 4 : K) / (cycleRank1 4 : K)) * r_k4) / r_ref4 < (872 / 1000 : K) ∧
    (12454 / 1000 : K) ≤ (4 / 3 : K) * r_k4 + 2 * (r_k3 - 3) ∧
    (4 / 3 : K) * r_k4 + 2 * (r_k3 - 3) < (12458 / 1000 : K) ∧
    (978 / 1000 : K) < ((4 / 3 : K) * r_k4 + 2 * (r_k3 - 3)) / r_ref4 ∧
    ((4 / 3 : K) * r_k4 + 2 * (r_k3 - 3)) / r_ref4 < (980 / 1000 : K) ∧
    (12626 / 1000 : K) ≤ (4 / 3 : K) * r_k4 + 2 * ((r_k4 - 6) / 3) ∧
    (4 / 3 : K) * r_k4 + 2 * ((r_k4 - 6) / 3) ≤ (12628 / 1000 : K) ∧
    (992 / 1000 : K) < ((4 / 3 : K) * r_k4 + 2 * ((r_k4 - 6) / 3)) / r_ref4 ∧
    ((4 / 3 : K) * r_k4 + 2 * ((r_k4 - 6) / 3)) / r_ref4 < (993 / 1000 : K) := by
  have h4t : simplexTriangles 4 = 4 := by decide
  have h4c : cycleRank1 4 = 3 := by decide
  rw [h4t, h4c]
  have href_pos : 0 < r_ref4 := by linarith
  refine ⟨by linarith, by linarith, ?_, ?_, by linarith, by linarith, ?_, ?_, by linarith, by linarith, ?_, ?_⟩
  · rw [lt_div_iff₀ href_pos]; linarith
  · rw [div_lt_iff₀ href_pos]; linarith
  · rw [lt_div_iff₀ href_pos]; linarith
  · rw [div_lt_iff₀ href_pos]; linarith
  · rw [lt_div_iff₀ href_pos]; linarith
  · rw [div_lt_iff₀ href_pos]; linarith

/-- **1-Skeleton Higher-Slot (`K = 2`) Colour-Tower Shape Dichotomy (`k2_colour_tower_shape_dichotomy`).**
Over any strict ordered field `K`, given the 85-dps `K = 2` cumulative `T_z`-weight ratios
`3819 / 1000 ≤ r_k3_le2 ≤ 3820 / 1000` (`K₃` `3.8195x`) and `7484 / 1000 ≤ r_k4_le2 ≤ 7691 / 1000`
(spanning all evaluated 12-strand `K₄` routes/variants: `7.4848x` `D+D a under`, `7.6079x` `3H+p`,
`7.6902x` `D+D a over`) alongside slot-1 `8213 / 1000 ≤ r_k4_1`:
1. On `K₃ = Δ²`, `1.001 < r_k3_le2 / r_ref3 < 1.003` against `3812 / 1000 ≤ r_ref3 ≤ 3813 / 1000`.
2. On 1-skeleton `K₄`, adding slot `k = 2` strictly decreases the multi-nucleon ratio (`r_k4_le2 < r_k4_1`)
   and satisfies `0.588 < r_k4_le2 / r_ref4 < 0.605` against `12719 / 1000 ≤ r_ref4 ≤ 12720 / 1000`,
   certifying that 1-skeleton colour-tower summation does not close the `K₄` 2-complex facet gap. -/
theorem k2_colour_tower_shape_dichotomy
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {r_k3_le2 r_ref3 r_k4_1 r_k4_le2 r_ref4 : K}
    (hk3_lo : (3819 / 1000 : K) ≤ r_k3_le2) (hk3_hi : r_k3_le2 ≤ (3820 / 1000 : K))
    (hr3_lo : (3812 / 1000 : K) ≤ r_ref3) (hr3_hi : r_ref3 ≤ (3813 / 1000 : K))
    (hk4_1_lo : (8213 / 1000 : K) ≤ r_k4_1)
    (hk4_2_lo : (7484 / 1000 : K) ≤ r_k4_le2) (hk4_2_hi : r_k4_le2 ≤ (7691 / 1000 : K))
    (hr4_lo : (12719 / 1000 : K) ≤ r_ref4) (hr4_hi : r_ref4 ≤ (12720 / 1000 : K)) :
    (1001 / 1000 : K) < r_k3_le2 / r_ref3 ∧
    r_k3_le2 / r_ref3 < (1003 / 1000 : K) ∧
    r_k4_le2 < r_k4_1 ∧
    (588 / 1000 : K) < r_k4_le2 / r_ref4 ∧
    r_k4_le2 / r_ref4 < (605 / 1000 : K) := by
  have hr3_pos : 0 < r_ref3 := by linarith
  have hr4_pos : 0 < r_ref4 := by linarith
  refine ⟨?_, ?_, by linarith, ?_, ?_⟩
  · rw [lt_div_iff₀ hr3_pos]; linarith
  · rw [div_lt_iff₀ hr3_pos]; linarith
  · rw [lt_div_iff₀ hr4_pos]; linarith
  · rw [div_lt_iff₀ hr4_pos]; linarith

end CertifiedEnclosures

end QOU.Nuclear.TetrahedronPlaquetteAndSpectralBinding
