/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.DirectSum.LinearMap
import Mathlib.LinearAlgebra.Charpoly.ToMatrix
import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.RingTheory.Idempotents

/-!
# Every similarity invariant factors over the blocks

Pure linear algebra (Mathlib only, any commutative ring `K`, no `ℝ`, no empirical input).
Bean `qou-brng`, follow-up to `QOU.Nuclear.ConfinementBlockDecomposition` (PR #11474), which
proved that confinement makes a nucleon word commute with a complete orthogonal family of block
idempotents.

Here `e : I → End_K M` is a complete orthogonal family of idempotents and `f` commutes with every
`e i`. Write `Mᵢ = range (e i)` and `fᵢ = f|Mᵢ`.

* `isInternal_range`: `M = ⊕ᵢ Mᵢ` (internal direct sum).
* `toMatrix_eq_blockDiagonal'`: in a basis adapted to the blocks, `f` is block diagonal.
* `charpoly_blockDiagonal'_const`: a block repeated `d` times contributes `χ ^ d` (the
  multiplicity of a block in a duality enters as an exponent).
* `charpoly_eq_prod`: `χ_f = ∏ᵢ χ_{fᵢ}`. So **every coefficient** of the characteristic
  polynomial of `f` is a polynomial in the coefficients of the block characteristic polynomials.
* `det_eq_prod`, `trace_pow_eq_sum`: `det f = ∏ᵢ det fᵢ` and `tr (fᵏ) = Σᵢ tr (fᵢᵏ)` for every `k`.
* `aeval_eq_zero_iff`: a polynomial kills `f` iff it kills every block. So the annihilating
  ideal of `f` (over a field: its minimal polynomial, the lcm of the block ones) is read off the
  blocks.
* `conj_eq_pi`: `f` is **similar** to the direct product `Πᵢ fᵢ`. This is the statement that
  every similarity invariant whatsoever (Jordan/rational canonical form, elementary divisors,
  Fitting ideals, ...) is an invariant of the tuple of blocks.
* `aeval_sum_smul`, `interpolation_idempotent`: if a central element acts on block `i` by the
  scalar `zᵢ` and the differences `zᵢ − zⱼ` are units, each block idempotent is a polynomial in
  that element (Lagrange interpolation). This is how a single spectral element "brings out the
  blocks" for fast compute.

The literature is standard (Wedderburn decomposition; block-diagonal determinant); see the audit
`docs/audits/2026-12-04-block-invariants-and-spin-duality.md`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.Nuclear.BlockSimilarityInvariants

open Polynomial Module

section Matrix

variable {R : Type*} [CommRing R] {I : Type*} [Fintype I] [DecidableEq I]
  {κ : I → Type*} [∀ i, Fintype (κ i)] [∀ i, DecidableEq (κ i)]

/-- The fibre of `Sigma.fst` over `a` is `κ a`. -/
def fibreEquiv (a : I) : {x : (Σ i, κ i) // x.1 = a} ≃ κ a where
  toFun x := x.2 ▸ x.1.2
  invFun k := ⟨⟨a, k⟩, rfl⟩
  left_inv := by
    rintro ⟨⟨i, k⟩, rfl⟩
    rfl
  right_inv _ := rfl

/-- An auxiliary linear order on a finite index type whose decidable equality is the given one
(block triangularity needs an order; the result does not depend on it). -/
noncomputable def auxOrder (I : Type*) [Fintype I] [DecidableEq I] : LinearOrder I :=
  let L0 : LinearOrder I := LinearOrder.lift' (Fintype.equivFin I) (Fintype.equivFin I).injective
  { L0 with
    toDecidableEq := ‹DecidableEq I›
    compare := fun a b => @compareOfLessAndEq I a b L0.toLT (L0.toDecidableLT a b) ‹DecidableEq I›
    compare_eq_compareOfLessAndEq := fun _ _ => rfl }

/-- The diagonal square block of a block-diagonal matrix is the block itself. -/
theorem toSquareBlock_blockDiagonal' (A : ∀ i, Matrix (κ i) (κ i) R) (a : I) :
    (Matrix.blockDiagonal' A).toSquareBlock Sigma.fst a
      = Matrix.reindex (fibreEquiv a).symm (fibreEquiv a).symm (A a) := by
  ext x y
  obtain ⟨⟨i, k⟩, hi⟩ := x
  obtain ⟨⟨j, l⟩, hj⟩ := y
  dsimp only at hi hj
  cases hi; cases hj
  simp [Matrix.toSquareBlock_def, Matrix.blockDiagonal'_apply, fibreEquiv]

/-- **Characteristic polynomial of a block-diagonal matrix** with blocks of varying size. -/
theorem charpoly_blockDiagonal' (A : ∀ i, Matrix (κ i) (κ i) R) :
    (Matrix.blockDiagonal' A).charpoly = ∏ i, (A i).charpoly := by
  letI : LinearOrder I := auxOrder I
  rw [(Matrix.blockTriangular_blockDiagonal' A).charpoly]
  refine Finset.prod_subset (Finset.subset_univ _) (fun a _ ha => ?_) |>.trans ?_
  · -- an index outside the image has an empty block
    have he : IsEmpty {x : (Σ i, κ i) // x.1 = a} :=
      ⟨fun x => ha (Finset.mem_image.mpr ⟨x.1, Finset.mem_univ _, x.2⟩)⟩
    exact Matrix.charpoly_isEmpty
  · refine Finset.prod_congr rfl (fun a _ => ?_)
    rw [toSquareBlock_blockDiagonal', Matrix.charpoly_reindex]

/-- **Determinant of a block-diagonal matrix** with blocks of varying size. -/
theorem det_blockDiagonal' (A : ∀ i, Matrix (κ i) (κ i) R) :
    (Matrix.blockDiagonal' A).det = ∏ i, (A i).det := by
  letI : LinearOrder I := auxOrder I
  rw [(Matrix.blockTriangular_blockDiagonal' A).det]
  refine Finset.prod_subset (Finset.subset_univ _) (fun a _ ha => ?_) |>.trans ?_
  · have he : IsEmpty {x : (Σ i, κ i) // x.1 = a} :=
      ⟨fun x => ha (Finset.mem_image.mpr ⟨x.1, Finset.mem_univ _, x.2⟩)⟩
    exact Matrix.det_isEmpty
  · refine Finset.prod_congr rfl (fun a _ => ?_)
    rw [toSquareBlock_blockDiagonal', Matrix.det_reindex_self]

/-- **Multiplicity.** A block repeated `d` times (an operator `1_d ⊗ X`, as an element of a
commutant acts on `L ⊗ S` in a duality) has characteristic polynomial `χ_X ^ d`. -/
theorem charpoly_blockDiagonal'_const {m : Type*} [Fintype m] [DecidableEq m] (d : ℕ)
    (X : Matrix m m R) :
    (Matrix.blockDiagonal' (fun _ : Fin d => X)).charpoly = X.charpoly ^ d := by
  rw [charpoly_blockDiagonal', Finset.prod_const, Finset.card_univ, Fintype.card_fin]

/-- `det (1_d ⊗ X) = (det X) ^ d`. -/
theorem det_blockDiagonal'_const {m : Type*} [Fintype m] [DecidableEq m] (d : ℕ)
    (X : Matrix m m R) :
    (Matrix.blockDiagonal' (fun _ : Fin d => X)).det = X.det ^ d := by
  rw [det_blockDiagonal', Finset.prod_const, Finset.card_univ, Fintype.card_fin]

end Matrix

section Blocks

variable {K M : Type*} [CommRing K] [AddCommGroup M] [Module K M]
  {I : Type*} [Fintype I] [DecidableEq I] {e : I → Module.End K M}

/-- The image of block `i`. -/
abbrev block (e : I → Module.End K M) (i : I) : Submodule K M := LinearMap.range (e i)

theorem apply_of_mem_block (he : CompleteOrthogonalIdempotents e) {i : I} {x : M}
    (hx : x ∈ block e i) : e i x = x := by
  obtain ⟨y, rfl⟩ := hx
  show (e i * e i) y = e i y
  rw [(he.idem i).eq]

theorem apply_eq_zero_of_mem_block (he : CompleteOrthogonalIdempotents e) {i j : I} (hij : i ≠ j)
    {x : M} (hx : x ∈ block e j) : e i x = 0 := by
  obtain ⟨y, rfl⟩ := hx
  show (e i * e j) y = 0
  rw [he.ortho hij]
  rfl

/-- Every vector is the sum of its block components. -/
theorem sum_apply (he : CompleteOrthogonalIdempotents e) (x : M) : ∑ i, e i x = x := by
  have h := congrArg (fun g : Module.End K M => g x) he.complete
  simpa [LinearMap.sum_apply] using h

/-- **The blocks form an internal direct sum** `M = ⊕ᵢ range (e i)`. -/
theorem isInternal_range (he : CompleteOrthogonalIdempotents e) :
    DirectSum.IsInternal (block e) := by
  rw [DirectSum.isInternal_submodule_iff_iSupIndep_and_iSup_eq_top]
  refine ⟨?_, ?_⟩
  · rw [iSupIndep_def]
    intro i
    rw [Submodule.disjoint_def]
    intro x hxi hx
    have hzero : ∀ y ∈ ⨆ j, ⨆ (_ : j ≠ i), block e j, e i y = 0 := by
      intro y hy
      induction hy using Submodule.iSup_induction' with
      | mem j y hy =>
        induction hy using Submodule.iSup_induction' with
        | mem hj y hy => exact apply_eq_zero_of_mem_block he (Ne.symm hj) hy
        | zero => exact map_zero _
        | add a b _ _ ha hb => rw [map_add, ha, hb, add_zero]
      | zero => exact map_zero _
      | add a b _ _ ha hb => rw [map_add, ha, hb, add_zero]
    rw [← apply_of_mem_block he hxi]
    exact hzero x hx
  · rw [eq_top_iff]
    intro x _
    rw [← sum_apply he x]
    exact Submodule.sum_mem _ (fun i _ => Submodule.mem_iSup_of_mem i (LinearMap.mem_range_self _ _))

variable {f : Module.End K M}

/-- A map commuting with `e i` preserves block `i`. -/
theorem mapsTo_block (hf : ∀ i, Commute f (e i)) (i : I) :
    Set.MapsTo f (block e i) (block e i) := by
  rintro _ ⟨y, rfl⟩
  exact ⟨f y, by
    show (e i * f) y = (f * e i) y
    rw [(hf i).eq]⟩

/-- The block `fᵢ = f|Mᵢ`. -/
abbrev blockMap (hf : ∀ i, Commute f (e i)) (i : I) : Module.End K (block e i) :=
  f.restrict (mapsTo_block hf i)

theorem blockMap_pow (hf : ∀ i, Commute f (e i)) (i : I) (k : ℕ) :
    (blockMap hf i) ^ k = (f ^ k).restrict (mapsTo_block (fun j => (hf j).pow_left k) i) :=
  Module.End.pow_restrict k _ _

variable [∀ i, Module.Free K (block e i)] [∀ i, Module.Finite K (block e i)]

/-- **Block-diagonal matrix.** In a basis adapted to the blocks, `f` is the block-diagonal matrix
of its blocks. -/
theorem toMatrix_eq_blockDiagonal' (he : CompleteOrthogonalIdempotents e)
    (hf : ∀ i, Commute f (e i)) :
    LinearMap.toMatrix ((isInternal_range he).collectedBasis fun i => Free.chooseBasis K (block e i))
        ((isInternal_range he).collectedBasis fun i => Free.chooseBasis K (block e i)) f
      = Matrix.blockDiagonal' fun i =>
          LinearMap.toMatrix (Free.chooseBasis K (block e i)) (Free.chooseBasis K (block e i))
            (blockMap hf i) :=
  LinearMap.toMatrix_directSum_collectedBasis_eq_blockDiagonal' _ _ _ _ (mapsTo_block hf)

variable [Module.Free K M] [Module.Finite K M]

/-- **The characteristic polynomial factors over the blocks:** `χ_f = ∏ᵢ χ_{fᵢ}`. Every
coefficient of `χ_f` is therefore determined by the block characteristic polynomials. -/
theorem charpoly_eq_prod (he : CompleteOrthogonalIdempotents e) (hf : ∀ i, Commute f (e i)) :
    f.charpoly = ∏ i, (blockMap hf i).charpoly := by
  rw [← LinearMap.charpoly_toMatrix f
      ((isInternal_range he).collectedBasis fun i => Free.chooseBasis K (block e i)),
    toMatrix_eq_blockDiagonal' he hf, charpoly_blockDiagonal']
  simp_rw [LinearMap.charpoly_toMatrix]

/-- Every coefficient of `χ_f` is the corresponding coefficient of `∏ᵢ χ_{fᵢ}`. -/
theorem charpoly_coeff_eq (he : CompleteOrthogonalIdempotents e) (hf : ∀ i, Commute f (e i))
    (n : ℕ) : f.charpoly.coeff n = (∏ i, (blockMap hf i).charpoly).coeff n := by
  rw [charpoly_eq_prod he hf]

/-- **Determinant over the blocks:** `det f = ∏ᵢ det fᵢ`. -/
theorem det_eq_prod (he : CompleteOrthogonalIdempotents e) (hf : ∀ i, Commute f (e i)) :
    LinearMap.det f = ∏ i, LinearMap.det (blockMap hf i) := by
  rw [← LinearMap.det_toMatrix
      ((isInternal_range he).collectedBasis fun i => Free.chooseBasis K (block e i)),
    toMatrix_eq_blockDiagonal' he hf, det_blockDiagonal']
  simp_rw [LinearMap.det_toMatrix]

/-- **Traces of all powers over the blocks:** `tr (fᵏ) = Σᵢ tr (fᵢᵏ)` for every `k`. -/
theorem trace_pow_eq_sum (he : CompleteOrthogonalIdempotents e) (hf : ∀ i, Commute f (e i))
    (k : ℕ) : LinearMap.trace K M (f ^ k) = ∑ i, LinearMap.trace K (block e i) ((blockMap hf i) ^ k) := by
  rw [LinearMap.trace_eq_sum_trace_restrict (isInternal_range he)
    (mapsTo_block (fun j => (hf j).pow_left k))]
  simp_rw [blockMap_pow hf]

end Blocks

section Annihilator

variable {K M : Type*} [CommRing K] [AddCommGroup M] [Module K M]
  {I : Type*} [Fintype I] [DecidableEq I] {e : I → Module.End K M} {f : Module.End K M}

theorem aeval_blockMap (hf : ∀ i, Commute f (e i)) (i : I) (p : K[X]) (x : block e i) :
    ((aeval (blockMap hf i) p) x : M) = aeval f p (x : M) := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq => simp [hp, hq]
  | monomial n a =>
    simp only [aeval_monomial, Module.End.mul_apply, Module.algebraMap_end_apply, SetLike.val_smul]
    rw [blockMap_pow hf i n]
    simp [LinearMap.restrict_apply]

/-- **The annihilating ideal is read off the blocks:** `p(f) = 0 ↔ ∀ i, p(fᵢ) = 0`. -/
theorem aeval_eq_zero_iff (he : CompleteOrthogonalIdempotents e) (hf : ∀ i, Commute f (e i))
    (p : K[X]) : aeval f p = 0 ↔ ∀ i, aeval (blockMap hf i) p = 0 := by
  constructor
  · intro h i
    ext x
    rw [aeval_blockMap hf i p x, h]
    rfl
  · intro h
    ext x
    rw [← sum_apply he x, map_sum, LinearMap.zero_apply]
    refine Finset.sum_eq_zero (fun i _ => ?_)
    have := aeval_blockMap hf i p ⟨e i x, LinearMap.mem_range_self _ _⟩
    rw [h i] at this
    simpa using this.symm

end Annihilator

section Similarity

variable {K M : Type*} [CommRing K] [AddCommGroup M] [Module K M]
  {I : Type*} [Fintype I] [DecidableEq I] {e : I → Module.End K M} {f : Module.End K M}

/-- The splitting `M ≃ Πᵢ Mᵢ`, `x ↦ (e i x)ᵢ`. -/
noncomputable def splitEquiv (he : CompleteOrthogonalIdempotents e) :
    M ≃ₗ[K] (Π i, block e i) where
  toFun x i := ⟨e i x, LinearMap.mem_range_self _ _⟩
  map_add' x y := by ext; simp
  map_smul' c x := by ext; simp
  invFun v := ∑ i, (v i : M)
  left_inv x := sum_apply he x
  right_inv v := by
    funext i
    ext
    simp only [map_sum]
    rw [Finset.sum_eq_single i]
    · exact apply_of_mem_block he (v i).2
    · intro j _ hj
      exact apply_eq_zero_of_mem_block he (Ne.symm hj) (v j).2
    · simp

/-- **`f` is similar to the product of its blocks.** Conjugating `f` by the splitting
`M ≃ Πᵢ Mᵢ` gives `Πᵢ fᵢ`. Hence every similarity invariant of `f` is an invariant of the tuple
`(fᵢ)ᵢ`. -/
theorem conj_eq_pi (he : CompleteOrthogonalIdempotents e) (hf : ∀ i, Commute f (e i)) :
    (splitEquiv he).conj f = LinearMap.pi (fun i => (blockMap hf i).comp (LinearMap.proj i)) := by
  refine LinearMap.ext fun v => funext fun i => Subtype.ext ?_
  simp only [LinearEquiv.conj_apply, LinearMap.comp_apply, LinearEquiv.coe_coe,
    LinearMap.pi_apply, LinearMap.proj_apply, LinearMap.restrict_apply]
  show e i (f (∑ j, (v j : M))) = f (v i)
  rw [map_sum, map_sum, Finset.sum_eq_single i]
  · rw [← Module.End.mul_apply, ← (hf i).eq, Module.End.mul_apply, apply_of_mem_block he (v i).2]
  · intro j _ hj
    rw [← Module.End.mul_apply, ← (hf i).eq, Module.End.mul_apply,
      apply_eq_zero_of_mem_block he (Ne.symm hj) (v j).2, map_zero]
  · simp

end Similarity

section Interpolation

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]
  {I : Type*} [Fintype I] [DecidableEq I] {e : I → A}

/-- The central element acting on block `i` by the scalar `z i`. -/
def spectralElement (e : I → A) (z : I → K) : A := ∑ i, z i • e i

theorem spectralElement_mul_idem (he : CompleteOrthogonalIdempotents e) (z : I → K) (i : I) :
    spectralElement e z * e i = z i • e i := by
  rw [spectralElement, Finset.sum_mul, Finset.sum_eq_single i]
  · rw [smul_mul_assoc, (he.idem i).eq]
  · intro j _ hj
    rw [smul_mul_assoc, he.ortho hj, smul_zero]
  · simp

/-- **Functional calculus on the blocks:** `p(Σ zᵢ eᵢ) = Σ p(zᵢ) eᵢ`. -/
theorem aeval_sum_smul (he : CompleteOrthogonalIdempotents e) (z : I → K) (p : K[X]) :
    aeval (spectralElement e z) p = ∑ i, p.eval (z i) • e i := by
  have hmul : ∀ (p : K[X]) (i : I),
      aeval (spectralElement e z) p * e i = p.eval (z i) • e i := by
    intro p i
    induction p using Polynomial.induction_on' with
    | add p q hp hq => simp [add_mul, hp, hq, add_smul]
    | monomial n a =>
      rw [aeval_monomial, eval_monomial, mul_assoc]
      have hpow : ∀ m : ℕ, spectralElement e z ^ m * e i = z i ^ m • e i := by
        intro m
        induction m with
        | zero => simp
        | succ m ih =>
          rw [pow_succ', mul_assoc, ih, mul_smul_comm, spectralElement_mul_idem he, smul_smul,
            pow_succ', mul_comm (z i)]
      rw [hpow, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul, smul_smul]
  calc aeval (spectralElement e z) p
      = aeval (spectralElement e z) p * ∑ i, e i := by rw [he.complete, mul_one]
    _ = ∑ i, p.eval (z i) • e i := by rw [Finset.mul_sum]; simp_rw [hmul]

/-- **Lagrange interpolation brings out the blocks.** If the block scalars are separated
(`zᵢ − zⱼ` a unit for `j ≠ i`), then
`eᵢ = (∏_{j≠i} (zᵢ − zⱼ))⁻¹ · ∏_{j≠i} (Z − zⱼ)` with `Z = Σ zₖ eₖ`: each block idempotent is a
polynomial in the one spectral element `Z`. -/
theorem interpolation_idempotent (he : CompleteOrthogonalIdempotents e) (z : I → K) (i : I)
    (hz : IsUnit (∏ j ∈ Finset.univ.erase i, (z i - z j))) :
    e i = (hz.unit⁻¹ : Kˣ) • aeval (spectralElement e z)
      (∏ j ∈ Finset.univ.erase i, (X - C (z j))) := by
  rw [aeval_sum_smul he, Finset.sum_eq_single i]
  · rw [eval_prod]
    simp only [eval_sub, eval_X, eval_C]
    rw [Units.smul_def, smul_smul]
    have : ((hz.unit⁻¹ : Kˣ) : K) * ∏ j ∈ Finset.univ.erase i, (z i - z j) = 1 := by
      exact hz.val_inv_mul
    rw [this, one_smul]
  · intro k _ hk
    rw [eval_prod, Finset.prod_eq_zero (Finset.mem_erase.mpr ⟨hk, Finset.mem_univ k⟩)]
    · simp
    · simp
  · simp

end Interpolation

end QOU.Nuclear.BlockSimilarityInvariants
