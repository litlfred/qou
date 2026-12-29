import Mathlib.Tactic.LinearCombination
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Adjugate
import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.Ring

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Determinant and trace bookkeeping for local graph moves

Five pure-algebra assertions, each used when a weighted graph is changed locally (one edge
reweighted, a vertex eliminated, a star traded for a triangle, two edges put in series).

1. **Rank-one edge change** (`det_add_smul_vecMulVec`). Over any commutative ring, for a square
   matrix `A`, a vector `b` and a scalar `δ`,
   `det (A + δ • vecMulVec b b) = det A + δ * (b ⬝ᵥ (A.adjugate *ᵥ b))`. No inverse is assumed.
   (Mathlib's `Matrix.det_add_replicateCol_mul_replicateRow` needs `IsUnit A.det`; here the proof
   expands the alternating map `detRowAlternating` multilinearly, the terms with two or more rows
   replaced by multiples of `b` vanishing.)
2. **Trace of the same change** (`trace_add_smul_vecMulVec`): `trace (A + δ • vecMulVec b b) =
   trace A + δ * (b ⬝ᵥ b)`, and for `b = Pi.single u 1 - Pi.single v 1` with `u ≠ v` one has
   `b ⬝ᵥ b = 2` (`edgeVec_dotProduct_self`).
3. **Schur determinant** (`det_fromBlocks_schur`): `det (fromBlocks A B C D) =
   det D * det (A - B * D⁻¹ * C)` when `IsUnit D.det`; with `C = Bᵀ` this is
   `det_fromBlocks_schur_symm`, and the complement is symmetric when `A` and `D` are
   (`schurComplement_symm`).
4. **Y–Δ weights** (`yDelta_sum`, `yDelta_tree`): with `S = a + b + c ≠ 0`, `x = ab/S`,
   `y = bc/S`, `z = ca/S`, one has `xy + yz + zx = abc/S` and `abc = S (xy + yz + zx)`.
5. **Series edges** (`series_tree`): with `s = c₁c₂/(c₁+c₂)`, `c₁ + c₂ ≠ 0`,
   `h c₁ + h c₂ + c₁ c₂ = (c₁ + c₂)(h + s)`.

Pure algebra over a commutative ring or field; no physical claim.
-/

namespace MathlibExt.Electrical.BraidMoveSpectrum

open Matrix

section RankOne

variable {n : Type*} [Fintype n] [DecidableEq n] {R : Type*} [CommRing R]

/-- **Rank-one edge change, no inverse.** -/
theorem det_add_smul_vecMulVec (A : Matrix n n R) (b : n → R) (δ : R) :
    det (A + δ • vecMulVec b b) = det A + δ * (b ⬝ᵥ (A.adjugate *ᵥ b)) := by
  classical
  set c : n → R := fun j => δ * b j with hc
  set f : (n → R) [⋀^n]→ₗ[R] R := Matrix.detRowAlternating with hf
  have hT : (A + δ • vecMulVec b b)ᵀ
      = ((fun j => c j • b) + (fun j => Aᵀ j) : n → n → R) := by
    ext j i
    simp [hc, vecMulVec_apply, mul_comm, mul_left_comm, add_comm]
  have hdet : det (A + δ • vecMulVec b b) = f ((fun j => c j • b) + (fun j => Aᵀ j)) := by
    rw [← det_transpose, hT, hf]
    rfl
  -- the term for a subset `s`
  have hterm : ∀ s : Finset n,
      f (s.piecewise (fun j => c j • b) (fun j => Aᵀ j))
        = (∏ i ∈ s, c i) • f (s.piecewise (fun _ => b) (fun j => Aᵀ j)) := by
    intro s
    have := f.map_piecewise_smul c (s.piecewise (fun _ => b) (fun j => Aᵀ j)) s
    have e : s.piecewise (fun j => c j • b) (fun j => Aᵀ j) =
        s.piecewise (fun i => c i • s.piecewise (fun _ => b) (fun j => Aᵀ j) i)
          (s.piecewise (fun _ => b) fun j => Aᵀ j) := by
      ext i
      by_cases hi : i ∈ s <;> simp [hi]
    rw [e]
    exact this
  have hbig : ∀ s : Finset n, 2 ≤ s.card →
      f (s.piecewise (fun j => c j • b) (fun j => Aᵀ j)) = 0 := by
    intro s hs
    rw [hterm]
    obtain ⟨i, hi, j, hj, hij⟩ := Finset.one_lt_card.mp hs
    have : f (s.piecewise (fun _ => b) (fun j => Aᵀ j)) = 0 := by
      apply f.map_eq_zero_of_not_injective
      intro hinj
      have := hinj (a₁ := i) (a₂ := j) (by simp [hi, hj])
      exact hij this
    simp [this]
  have hone : ∀ j : n, f (({j} : Finset n).piecewise (fun k => c k • b) (fun k => Aᵀ k))
      = c j * (A.adjugate *ᵥ b) j := by
    intro j
    rw [hterm]
    have h1 : ({j} : Finset n).piecewise (fun _ => b) (fun k => Aᵀ k) = Function.update Aᵀ j b := by
      ext k i
      by_cases hk : k = j <;> simp [hk, Finset.piecewise]
    rw [h1]
    have h2 : f (Function.update Aᵀ j b) = (Matrix.updateRow Aᵀ j b).det := rfl
    rw [h2, updateRow_transpose, det_transpose, ← cramer_apply, cramer_eq_adjugate_mulVec]
    simp
  have hzero : f ((∅ : Finset n).piecewise (fun j => c j • b) (fun j => Aᵀ j)) = det A := by
    rw [Finset.piecewise_empty]
    exact det_transpose A
  have hadd : f ((fun j => c j • b) + (fun j => Aᵀ j)) = ∑ s : Finset n,
      f (s.piecewise (fun j => c j • b) (fun j => Aᵀ j)) :=
    f.toMultilinearMap.map_add_univ _ _
  rw [hdet, hadd]
  have hsub : (Finset.univ : Finset (Finset n)) ⊇ insert ∅ (Finset.univ.image fun j : n => {j}) :=
    Finset.subset_univ _
  rw [← Finset.sum_subset hsub]
  · have hnot : (∅ : Finset n) ∉ Finset.univ.image fun j : n => ({j} : Finset n) := by
      simp [Finset.eq_empty_iff_forall_notMem]
    rw [Finset.sum_insert hnot, Finset.sum_image (by intro x _ y _ h; simpa using h), hzero]
    simp only [hone]
    rw [dotProduct, Finset.mul_sum]
    congr 1
    apply Finset.sum_congr rfl
    intro j _
    simp [hc]; ring
  · intro s _ hs
    apply hbig
    by_contra hlt
    have hle : s.card ≤ 1 := by omega
    rcases Nat.le_one_iff_eq_zero_or_eq_one.mp hle with h | h
    · exact hs (by simp [Finset.card_eq_zero.mp h])
    · obtain ⟨j, rfl⟩ := Finset.card_eq_one.mp h
      exact hs (by simp)

omit [DecidableEq n] in
/-- **Trace of the rank-one change.** -/
theorem trace_add_smul_vecMulVec (A : Matrix n n R) (b : n → R) (δ : R) :
    trace (A + δ • vecMulVec b b) = trace A + δ * (b ⬝ᵥ b) := by
  simp [trace, dotProduct, vecMulVec_apply, Finset.mul_sum, Finset.sum_add_distrib]

/-- The edge vector `e_u - e_v` has squared norm `2` when `u ≠ v`. -/
theorem edgeVec_dotProduct_self (u v : n) (huv : u ≠ v) :
    (Pi.single u (1 : R) - (Pi.single v (1 : R) : n → R)) ⬝ᵥ
      (Pi.single u (1 : R) - (Pi.single v (1 : R) : n → R)) = 2 := by
  have hvu : v ≠ u := huv.symm
  simp [dotProduct, Pi.single_apply, mul_sub, huv, hvu]
  ring

end RankOne

section Schur

variable {m n : Type*} [Fintype m] [DecidableEq m] [Fintype n] [DecidableEq n]
  {R : Type*} [CommRing R]

/-- **Schur determinant**, expanding about the bottom-right block. -/
theorem det_fromBlocks_schur (A : Matrix m m R) (B : Matrix m n R) (C : Matrix n m R)
    (D : Matrix n n R) (hD : IsUnit D.det) :
    det (fromBlocks A B C D) = det D * det (A - B * D⁻¹ * C) := by
  haveI : Invertible D := Matrix.invertibleOfIsUnitDet D hD
  rw [det_fromBlocks₂₂, Matrix.invOf_eq_nonsing_inv]

/-- **Laplacian-flavoured corollary**: symmetric off-diagonal blocks `C = Bᵀ`. -/
theorem det_fromBlocks_schur_symm (A : Matrix m m R) (B : Matrix m n R) (D : Matrix n n R)
    (hD : IsUnit D.det) :
    det (fromBlocks A B Bᵀ D) = det D * det (A - B * D⁻¹ * Bᵀ) :=
  det_fromBlocks_schur A B Bᵀ D hD

omit [Fintype m] [DecidableEq m] in
/-- The Schur complement `A - B D⁻¹ Bᵀ` of symmetric diagonal blocks is symmetric. -/
theorem schurComplement_symm (A : Matrix m m R) (B : Matrix m n R) (D : Matrix n n R)
    (hA : Aᵀ = A) (hD : Dᵀ = D) : (A - B * D⁻¹ * Bᵀ)ᵀ = A - B * D⁻¹ * Bᵀ := by
  rw [transpose_sub, hA, transpose_mul, transpose_mul, transpose_transpose,
    transpose_nonsing_inv, hD, Matrix.mul_assoc]

end Schur

section YDelta

variable {K : Type*} [CommRing K]

/-- Kennelly triangle weights from star weights: pairwise sum.  The inverse of the total
`a + b + c` is carried as `s` with `(a + b + c) * s = 1`, so no field is needed. -/
theorem yDelta_sum (a b c s : K) (hs : (a + b + c) * s = 1) :
    (a * b * s) * (b * c * s) + (b * c * s) * (c * a * s) + (c * a * s) * (a * b * s)
      = a * b * c * s := by
  linear_combination (a * b * c * s) * hs

/-- Tree weight of the star equals `S` times that of the Kennelly triangle. -/
theorem yDelta_tree (a b c s : K) (hs : (a + b + c) * s = 1) :
    a * b * c = (a + b + c) *
      ((a * b * s) * (b * c * s) + (b * c * s) * (c * a * s) + (c * a * s) * (a * b * s)) := by
  rw [yDelta_sum a b c s hs]
  linear_combination (-(a * b * c)) * hs

end YDelta

section Series

variable {K : Type*} [CommRing K]

/-- Two edges in series next to a host edge `h`; `s` is the inverse of `c₁ + c₂`. -/
theorem series_tree (h c₁ c₂ s : K) (hc : (c₁ + c₂) * s = 1) :
    h * c₁ + h * c₂ + c₁ * c₂ = (c₁ + c₂) * (h + c₁ * c₂ * s) := by
  linear_combination (-(c₁ * c₂)) * hc

end Series

end MathlibExt.Electrical.BraidMoveSpectrum
