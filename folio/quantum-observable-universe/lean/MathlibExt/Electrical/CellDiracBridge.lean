import MathlibExt.Electrical.CellDiracDuality
import Mathlib.CategoryTheory.Preadditive.Mat
import MathlibExt.CategoryTheory.OddDirac

/-!
# The ring-level odd Dirac operator on a cell complex is the cellular Dirac operator

Bridge from the odd Dirac operator of a pair (`MathlibExt.OddDirac`, any
preadditive category, no dagger) to the cellular Dirac operator of a 2-dimensional cell complex
(`MathlibExt.Electrical.CellDiracDuality`). The ambient category is Mathlib's category `Mat R` of
matrices over a commutative ring `R`: objects are finite types, a morphism `X ⟶ Y` is a matrix
`Matrix X Y R`, and composition `f ≫ g` is the product `f * g` (row-vector convention).

* `blockBicone X Y`: the biproduct `X ⊕ Y` of `Mat R` with the block inclusions and projections.
  It is a bilimit (`blockBicone_total`).
* `blockBicone_diag`: `fst ≫ A ≫ inl + snd ≫ B ≫ inr` is the block-diagonal matrix
  `fromBlocks A 0 0 B`.
* For coboundaries `d₀ : Matrix E V R` and `d₁ : Matrix F E R` (column convention, as in
  `CellDiracDuality`), the morphisms of `Mat R` are `d₀ᵀ : V ⟶ E`, `d₁ᵀ : E ⟶ F`, with codifferentials
  the untransposed matrices `d₀ : E ⟶ V`, `d₁ : F ⟶ E`. The transpose here is a combinatorial
  operation on incidence matrices, not a dagger.
* `hodgePlus_block`, `hodgeMinus_block`: the Hodge pair is `(B, Bᵀ)` with `B = diracB d₀ d₁`.
* `oddDirac_block`: the odd Dirac operator is the block matrix `[[0, B], [Bᵀ, 0]]`.
* `cellDirac_hodge_sq`: the general Hodge theorem (`oddDirac_hodge_sq`) specialises to
  `D² = diag(d₀ᵀ d₀, d₁ d₁ᵀ) ⊕ (d₀ d₀ᵀ + d₁ᵀ d₁)` (vertex ⊕ face Laplacian on the even part, edge
  Laplacian on the odd part), and its two blocks are `dirac_even_sq` and `dirac_odd_sq` of
  `CellDiracDuality`. For a graph take `F` empty.

## References

- [eckmann1944] Eckmann, discrete Hodge theory on a complex.
- [lim2020] Lim, *Hodge Laplacians on graphs*.
- [kenyon2002] Kenyon, *The Laplacian and Dirac operators on critical planar graphs*.
-/

set_option autoImplicit false

attribute [local instance] FintypeCat.fintype

namespace MathlibExt.Electrical.CellDiracBridge

open CategoryTheory CategoryTheory.Limits Matrix
open MathlibExt.Electrical.CellDirac
open MathlibExt.OddDirac

variable {R : Type} [CommRing R]

/-- A finite type as an object of `Mat R`. -/
abbrev obj (R : Type) (T : Type) [Fintype T] : Mat R := FintypeCat.of T

/-- A matrix as a morphism of `Mat R`. -/
def ofMatrix {X Y : Mat R} (M : Matrix X Y R) : X ⟶ Y := M

/-- A morphism of `Mat R` as a matrix. -/
def toMatrix {X Y : Mat R} (f : X ⟶ Y) : Matrix X Y R := f

@[simp] theorem toMatrix_ofMatrix {X Y : Mat R} (M : Matrix X Y R) : toMatrix (ofMatrix M) = M :=
  rfl

@[simp] theorem ofMatrix_apply {X Y : Mat R} (M : Matrix X Y R) (i : X) (j : Y) :
    (ofMatrix M : X ⟶ Y) i j = M i j :=
  rfl

/-- `Mat.comp_apply`, restated so that `simp` sees the instances used in this file. -/
theorem compApply {X Y Z : Mat R} (f : X ⟶ Y) (g : Y ⟶ Z) (i : X) (k : Z) :
    (f ≫ g) i k = ∑ j : Y, f i j * g j k :=
  rfl

theorem toMatrix_comp {X Y Z : Mat R} (f : X ⟶ Y) (g : Y ⟶ Z) :
    toMatrix (f ≫ g) = toMatrix f * toMatrix g :=
  rfl

theorem toMatrix_add {X Y : Mat R} (f g : X ⟶ Y) : toMatrix (f + g) = toMatrix f + toMatrix g :=
  rfl

open Classical in
theorem toMatrix_id (X : Mat R) : toMatrix (𝟙 X) = 1 := by
  ext i j
  simp only [toMatrix, Mat.id_apply, Matrix.one_apply]

/-- `Mat.add_apply`, restated so that `simp` sees the instances used in this file. -/
theorem addApply {X Y : Mat R} (f g : X ⟶ Y) (i : X) (j : Y) : (f + g) i j = f i j + g i j :=
  rfl

/-- Entry form of `𝟙 ≫ M = M` in `Mat R`. -/
theorem id_mul_apply {X Y : Mat R} (M : Matrix X Y R) (i : X) (j : Y) :
    ∑ x, (𝟙 X : X ⟶ X) i x * M x j = M i j := by
  have h := congrFun (congrFun (Category.id_comp (ofMatrix (X := X) (Y := Y) M)) i) j
  rwa [compApply] at h

/-- Entry form of `M ≫ 𝟙 = M` in `Mat R`. -/
theorem mul_id_apply {X Y : Mat R} (M : Matrix X Y R) (i : X) (j : Y) :
    ∑ y, M i y * (𝟙 Y : Y ⟶ Y) y j = M i j := by
  have h := congrFun (congrFun (Category.comp_id (ofMatrix (X := X) (Y := Y) M)) i) j
  rwa [compApply] at h

section Block

variable (X Y : Mat R)

/-- A sum over the block object `X ⊕ Y` splits into the two blocks. -/
theorem sum_obj_sum (f : (X ⊕ Y) → R) :
    (@Finset.univ (obj R (X ⊕ Y)) FintypeCat.fintype).sum f =
      ∑ x : X, f (.inl x) + ∑ y : Y, f (.inr y) := by
  convert Fintype.sum_sum_type f

/-- Block projection onto `X`. -/
noncomputable def blkFst : obj R (X ⊕ Y) ⟶ X := ofMatrix (Matrix.fromRows (toMatrix (𝟙 X)) 0)
/-- Block projection onto `Y`. -/
noncomputable def blkSnd : obj R (X ⊕ Y) ⟶ Y := ofMatrix (Matrix.fromRows 0 (toMatrix (𝟙 Y)))
/-- Block inclusion of `X`. -/
noncomputable def blkInl : X ⟶ obj R (X ⊕ Y) := ofMatrix (Matrix.fromCols (toMatrix (𝟙 X)) 0)
/-- Block inclusion of `Y`. -/
noncomputable def blkInr : Y ⟶ obj R (X ⊕ Y) := ofMatrix (Matrix.fromCols 0 (toMatrix (𝟙 Y)))

theorem blkInl_blkFst : blkInl X Y ≫ blkFst X Y = 𝟙 X := by
  ext i j
  rw [compApply]; refine (sum_obj_sum X Y _).trans ?_
  simp only [blkInl, blkFst, ofMatrix_apply, Matrix.fromCols_apply_inl, Matrix.fromCols_apply_inr,
    Matrix.fromRows_apply_inl, Matrix.fromRows_apply_inr, Matrix.zero_apply, mul_zero,
    Finset.sum_const_zero, add_zero, toMatrix]
  rw [← compApply, Category.id_comp]

theorem blkInl_blkSnd : blkInl X Y ≫ blkSnd X Y = 0 := by
  ext i j
  rw [compApply]; refine (sum_obj_sum X Y _).trans ?_
  simp only [blkInl, blkSnd, ofMatrix_apply, Matrix.fromCols_apply_inl, Matrix.fromCols_apply_inr,
    Matrix.fromRows_apply_inl, Matrix.fromRows_apply_inr, Matrix.zero_apply, mul_zero,
    zero_mul, Finset.sum_const_zero, add_zero]
  rfl

theorem blkInr_blkFst : blkInr X Y ≫ blkFst X Y = 0 := by
  ext i j
  rw [compApply]; refine (sum_obj_sum X Y _).trans ?_
  simp only [blkInr, blkFst, ofMatrix_apply, Matrix.fromCols_apply_inl, Matrix.fromCols_apply_inr,
    Matrix.fromRows_apply_inl, Matrix.fromRows_apply_inr, Matrix.zero_apply, mul_zero,
    zero_mul, Finset.sum_const_zero, add_zero]
  rfl

theorem blkInr_blkSnd : blkInr X Y ≫ blkSnd X Y = 𝟙 Y := by
  ext i j
  rw [compApply]; refine (sum_obj_sum X Y _).trans ?_
  simp only [blkInr, blkSnd, ofMatrix_apply, Matrix.fromCols_apply_inl, Matrix.fromCols_apply_inr,
    Matrix.fromRows_apply_inl, Matrix.fromRows_apply_inr, Matrix.zero_apply, zero_mul,
    Finset.sum_const_zero, zero_add, toMatrix]
  rw [← compApply, Category.id_comp]

/-- The block biproduct `X ⊕ Y` in the matrix category `Mat R`. It is noncomputable only
because Mathlib's category instance on `Mat R` is. -/
noncomputable def blockBicone : BinaryBicone X Y where
  pt := obj R (X ⊕ Y)
  fst := blkFst X Y
  snd := blkSnd X Y
  inl := blkInl X Y
  inr := blkInr X Y
  inl_fst := blkInl_blkFst X Y
  inl_snd := blkInl_blkSnd X Y
  inr_fst := blkInr_blkFst X Y
  inr_snd := blkInr_blkSnd X Y

end Block

/-- Block-diagonal assembly, stated for plain matrices so that `simp` sees standard instances. -/
theorem blockDiag_aux {α β : Type} [Fintype α] [Fintype β] [DecidableEq α] [DecidableEq β]
    (A : Matrix α α R) (B : Matrix β β R) :
    Matrix.fromRows (1 : Matrix α α R) 0 * (A * Matrix.fromCols 1 0) +
        Matrix.fromRows 0 (1 : Matrix β β R) * (B * Matrix.fromCols 0 1) =
      Matrix.fromBlocks A 0 0 B := by
  rw [Matrix.fromRows_mul, Matrix.fromRows_mul, Matrix.mul_fromCols, Matrix.mul_fromCols]
  ext (i | i) (j | j) <;> simp

/-- Off-diagonal assembly, stated for plain matrices so that `simp` sees standard instances. -/
theorem blockOffdiag_aux {α β : Type} [Fintype α] [Fintype β] [DecidableEq α] [DecidableEq β]
    (A : Matrix α β R) (B : Matrix β α R) :
    Matrix.fromRows (1 : Matrix α α R) 0 * (A * Matrix.fromCols 0 1) +
        Matrix.fromRows 0 (1 : Matrix β β R) * (B * Matrix.fromCols 1 0) =
      Matrix.fromBlocks 0 A B 0 := by
  rw [Matrix.fromRows_mul, Matrix.fromRows_mul, Matrix.mul_fromCols, Matrix.mul_fromCols]
  ext (i | i) (j | j) <;> simp

/-- Row assembly, stated for plain matrices. -/
theorem rows_aux {α β γ : Type} [Fintype α] [Fintype β] [DecidableEq α] [DecidableEq β]
    (A : Matrix α γ R) (B : Matrix β γ R) :
    Matrix.fromRows (1 : Matrix α α R) 0 * A + Matrix.fromRows 0 (1 : Matrix β β R) * B =
      Matrix.fromRows A B := by
  rw [Matrix.fromRows_mul, Matrix.fromRows_mul]
  ext (i | i) j <;> simp

/-- Column assembly, stated for plain matrices. -/
theorem cols_aux {α β γ : Type} [Fintype α] [Fintype β] [DecidableEq α] [DecidableEq β]
    (A : Matrix γ α R) (B : Matrix γ β R) :
    A * Matrix.fromCols (1 : Matrix α α R) 0 + B * Matrix.fromCols 0 (1 : Matrix β β R) =
      Matrix.fromCols A B := by
  rw [Matrix.mul_fromCols, Matrix.mul_fromCols]
  ext j (i | i) <;> simp

/-- Matrix form of a block-diagonal morphism read through the block bicone. -/
theorem blockBicone_diag (X Y : Mat R) (A : X ⟶ X) (B : Y ⟶ Y) :
    toMatrix ((blockBicone X Y).fst ≫ A ≫ (blockBicone X Y).inl +
        (blockBicone X Y).snd ≫ B ≫ (blockBicone X Y).inr) =
      Matrix.fromBlocks (toMatrix A) 0 0 (toMatrix B) := by
  rw [toMatrix_add, toMatrix_comp, toMatrix_comp, toMatrix_comp, toMatrix_comp]
  simp only [blockBicone, blkFst, blkSnd, blkInl, blkInr, toMatrix_ofMatrix, toMatrix_id]
  classical
  convert blockDiag_aux (toMatrix A) (toMatrix B) <;> first | rfl | (congr; exact Subsingleton.elim _ _)

/-- Matrix form of an off-diagonal morphism read through the block bicone. -/
theorem blockBicone_offdiag (X Y : Mat R) (A : X ⟶ Y) (B : Y ⟶ X) :
    toMatrix ((blockBicone X Y).fst ≫ A ≫ (blockBicone X Y).inr +
        (blockBicone X Y).snd ≫ B ≫ (blockBicone X Y).inl) =
      Matrix.fromBlocks 0 (toMatrix A) (toMatrix B) 0 := by
  rw [toMatrix_add, toMatrix_comp, toMatrix_comp, toMatrix_comp, toMatrix_comp]
  simp only [blockBicone, blkFst, blkSnd, blkInl, blkInr, toMatrix_ofMatrix, toMatrix_id]
  classical
  convert blockOffdiag_aux (toMatrix A) (toMatrix B) <;> first | rfl | (congr; exact Subsingleton.elim _ _)

/-- **The block bicone is a biproduct**: `fst ≫ inl + snd ≫ inr = 𝟙`. -/
theorem blockBicone_total (X Y : Mat R) :
    (blockBicone X Y).fst ≫ (blockBicone X Y).inl + (blockBicone X Y).snd ≫ (blockBicone X Y).inr =
      𝟙 (blockBicone X Y).pt := by
  have h := blockBicone_diag X Y (𝟙 X) (𝟙 Y)
  rw [Category.id_comp, Category.id_comp] at h
  apply Mat.hom_ext
  intro i j
  have h' := congrFun (congrFun h i) j
  simp only [toMatrix] at h'
  rw [h']
  rcases i with i | i <;> rcases j with j | j <;>
    simp only [Matrix.fromBlocks_apply₁₁, Matrix.fromBlocks_apply₁₂,
      Matrix.fromBlocks_apply₂₁, Matrix.fromBlocks_apply₂₂, Matrix.zero_apply, blockBicone,
      Mat.id_apply] <;>
    split_ifs <;> simp_all

variable {V E F : Type} [Fintype V] [Fintype E] [Fintype F]

/-- **The Hodge pair of the cell complex is `B`.** With `d₀ := d₀ᵀ : V ⟶ E` and
`δ₁ := d₁ : F ⟶ E`, `hodgePlus` on the block bicone is `diracB d₀ d₁ = [d₀ᵀ ; d₁]`. -/
theorem hodgePlus_block (d0 : Matrix E V R) (d1 : Matrix F E R) :
    toMatrix (hodgePlus (blockBicone (obj R V) (obj R F))
        (ofMatrix (X := obj R V) (Y := obj R E) d0ᵀ)
        (ofMatrix (X := obj R F) (Y := obj R E) d1)) = diracB d0 d1 := by
  rw [hodgePlus, toMatrix_add, toMatrix_comp, toMatrix_comp]
  simp only [blockBicone, blkFst, blkSnd, toMatrix_ofMatrix, toMatrix_id]
  classical
  convert rows_aux (R := R) d0ᵀ d1 <;> first | rfl | (congr; exact Subsingleton.elim _ _)

/-- **The codifferential side of the Hodge pair is `Bᵀ`.** With `δ₀ := d₀ : E ⟶ V` and
`d₁ := d₁ᵀ : E ⟶ F`, `hodgeMinus` on the block bicone is `(diracB d₀ d₁)ᵀ`. -/
theorem hodgeMinus_block (d0 : Matrix E V R) (d1 : Matrix F E R) :
    toMatrix (hodgeMinus (blockBicone (obj R V) (obj R F))
        (ofMatrix (X := obj R E) (Y := obj R V) d0)
        (ofMatrix (X := obj R E) (Y := obj R F) d1ᵀ)) = (diracB d0 d1)ᵀ := by
  rw [hodgeMinus, toMatrix_add, toMatrix_comp, toMatrix_comp]
  simp only [blockBicone, blkInl, blkInr, toMatrix_ofMatrix, toMatrix_id, diracB,
    Matrix.transpose_fromRows, Matrix.transpose_transpose]
  classical
  convert cols_aux (R := R) d0 d1ᵀ <;> first | rfl | (congr; exact Subsingleton.elim _ _)

/-- **The odd Dirac operator of the cell complex is the block matrix `[[0, B], [Bᵀ, 0]]`** of
`CellDiracDuality`. -/
theorem oddDirac_block (d0 : Matrix E V R) (d1 : Matrix F E R) :
    toMatrix (oddDirac (blockBicone (obj R (V ⊕ F)) (obj R E))
        (ofMatrix (X := obj R (V ⊕ F)) (Y := obj R E) (diracB d0 d1))
        (ofMatrix (X := obj R E) (Y := obj R (V ⊕ F)) (diracB d0 d1)ᵀ)) =
      Matrix.fromBlocks 0 (diracB d0 d1) (diracB d0 d1)ᵀ 0 :=
  blockBicone_offdiag _ _ _ _

/-- Composition of matrices given on finite types is the matrix product (the `Fintype`
instance `Mat R` sees on `obj R B` is a different term from the given one). -/
theorem toMatrix_ofMatrix_comp {A B C : Type} [Fintype A] [Fintype B] [Fintype C]
    (M : Matrix A B R) (N : Matrix B C R) :
    toMatrix (ofMatrix (X := obj R A) (Y := obj R B) M ≫ ofMatrix (Y := obj R C) N) =
      M * N := by
  rw [toMatrix_comp, toMatrix_ofMatrix, toMatrix_ofMatrix]
  congr
  exact Subsingleton.elim _ _

theorem ofMatrix_comp_eq_zero {A B C : Type} [Fintype A] [Fintype B] [Fintype C]
    (M : Matrix A B R) (N : Matrix B C R) (h : M * N = 0) :
    ofMatrix (X := obj R A) (Y := obj R B) M ≫ ofMatrix (Y := obj R C) N = 0 := by
  have := toMatrix_ofMatrix_comp M N
  rw [h] at this
  exact this

/-- **The square of the ring-level Dirac operator on a cell complex is the Hodge Laplacian, and
agrees with `CellDiracDuality`.** For coboundaries with `d₁ d₀ = 0`, the stage-`T2` Hodge
theorem in `Mat R` gives
`D² = fromBlocks (fromBlocks (d₀ᵀ d₀) 0 0 (d₁ d₁ᵀ)) 0 0 (d₀ d₀ᵀ + d₁ᵀ d₁)`,
and the two diagonal blocks are `B Bᵀ` (`dirac_even_sq`) and `Bᵀ B` (`dirac_odd_sq`). -/
theorem cellDirac_hodge_sq (d0 : Matrix E V R) (d1 : Matrix F E R) (h : d1 * d0 = 0) :
    toMatrix
        (oddDirac (blockBicone (blockBicone (obj R V) (obj R F)).pt (obj R E))
            (hodgePlus (blockBicone (obj R V) (obj R F))
              (ofMatrix (X := obj R V) (Y := obj R E) d0ᵀ)
              (ofMatrix (X := obj R F) (Y := obj R E) d1))
            (hodgeMinus (blockBicone (obj R V) (obj R F))
              (ofMatrix (X := obj R E) (Y := obj R V) d0)
              (ofMatrix (X := obj R E) (Y := obj R F) d1ᵀ)) ≫
          oddDirac (blockBicone (blockBicone (obj R V) (obj R F)).pt (obj R E))
            (hodgePlus (blockBicone (obj R V) (obj R F))
              (ofMatrix (X := obj R V) (Y := obj R E) d0ᵀ)
              (ofMatrix (X := obj R F) (Y := obj R E) d1))
            (hodgeMinus (blockBicone (obj R V) (obj R F))
              (ofMatrix (X := obj R E) (Y := obj R V) d0)
              (ofMatrix (X := obj R E) (Y := obj R F) d1ᵀ))) =
        Matrix.fromBlocks (Matrix.fromBlocks (d0ᵀ * d0) 0 0 (d1 * d1ᵀ)) 0 0
          (d0 * d0ᵀ + d1ᵀ * d1) ∧
      Matrix.fromBlocks (d0ᵀ * d0) 0 0 (d1 * d1ᵀ) = diracB d0 d1 * (diracB d0 d1)ᵀ ∧
      d0 * d0ᵀ + d1ᵀ * d1 = (diracB d0 d1)ᵀ * diracB d0 d1 := by
  have hd : ofMatrix (X := obj R V) (Y := obj R E) d0ᵀ ≫
      ofMatrix (X := obj R E) (Y := obj R F) d1ᵀ = 0 := by
    refine ofMatrix_comp_eq_zero _ _ ?_
    rw [← Matrix.transpose_mul, h, Matrix.transpose_zero]
  have hδ : ofMatrix (X := obj R F) (Y := obj R E) d1 ≫
      ofMatrix (X := obj R E) (Y := obj R V) d0 = 0 := ofMatrix_comp_eq_zero _ _ h
  refine ⟨?_, (dirac_even_sq d0 d1 h).symm, (dirac_odd_sq d0 d1).symm⟩
  rw [oddDirac_hodge_sq _ _ _ _ _ _ hd hδ, blockBicone_diag, blockBicone_diag, toMatrix_add,
    toMatrix_ofMatrix_comp, toMatrix_ofMatrix_comp, toMatrix_ofMatrix_comp,
    toMatrix_ofMatrix_comp]
  congr <;> exact Subsingleton.elim _ _

/-- **Proposition (the ring-level Dirac operator on a cell complex).** Bundles
`blockBicone_total`, `hodgePlus_block`, `hodgeMinus_block`, `oddDirac_block` and
`cellDirac_hodge_sq`. -/
theorem cell_dirac_bridge (d0 : Matrix E V R) (d1 : Matrix F E R) (h : d1 * d0 = 0) :
    ((blockBicone (obj R V) (obj R F)).fst ≫ (blockBicone (obj R V) (obj R F)).inl +
        (blockBicone (obj R V) (obj R F)).snd ≫ (blockBicone (obj R V) (obj R F)).inr =
      𝟙 (blockBicone (obj R V) (obj R F)).pt) ∧
    toMatrix (hodgePlus (blockBicone (obj R V) (obj R F))
        (ofMatrix (X := obj R V) (Y := obj R E) d0ᵀ)
        (ofMatrix (X := obj R F) (Y := obj R E) d1)) = diracB d0 d1 ∧
    toMatrix (hodgeMinus (blockBicone (obj R V) (obj R F))
        (ofMatrix (X := obj R E) (Y := obj R V) d0)
        (ofMatrix (X := obj R E) (Y := obj R F) d1ᵀ)) = (diracB d0 d1)ᵀ ∧
    toMatrix (oddDirac (blockBicone (obj R (V ⊕ F)) (obj R E))
        (ofMatrix (X := obj R (V ⊕ F)) (Y := obj R E) (diracB d0 d1))
        (ofMatrix (X := obj R E) (Y := obj R (V ⊕ F)) (diracB d0 d1)ᵀ)) =
      Matrix.fromBlocks 0 (diracB d0 d1) (diracB d0 d1)ᵀ 0 ∧
    toMatrix
        (oddDirac (blockBicone (blockBicone (obj R V) (obj R F)).pt (obj R E))
            (hodgePlus (blockBicone (obj R V) (obj R F))
              (ofMatrix (X := obj R V) (Y := obj R E) d0ᵀ)
              (ofMatrix (X := obj R F) (Y := obj R E) d1))
            (hodgeMinus (blockBicone (obj R V) (obj R F))
              (ofMatrix (X := obj R E) (Y := obj R V) d0)
              (ofMatrix (X := obj R E) (Y := obj R F) d1ᵀ)) ≫
          oddDirac (blockBicone (blockBicone (obj R V) (obj R F)).pt (obj R E))
            (hodgePlus (blockBicone (obj R V) (obj R F))
              (ofMatrix (X := obj R V) (Y := obj R E) d0ᵀ)
              (ofMatrix (X := obj R F) (Y := obj R E) d1))
            (hodgeMinus (blockBicone (obj R V) (obj R F))
              (ofMatrix (X := obj R E) (Y := obj R V) d0)
              (ofMatrix (X := obj R E) (Y := obj R F) d1ᵀ))) =
        Matrix.fromBlocks (Matrix.fromBlocks (d0ᵀ * d0) 0 0 (d1 * d1ᵀ)) 0 0
          (d0 * d0ᵀ + d1ᵀ * d1) ∧
      Matrix.fromBlocks (d0ᵀ * d0) 0 0 (d1 * d1ᵀ) = diracB d0 d1 * (diracB d0 d1)ᵀ ∧
      d0 * d0ᵀ + d1ᵀ * d1 = (diracB d0 d1)ᵀ * diracB d0 d1 :=
  ⟨blockBicone_total _ _, hodgePlus_block d0 d1, hodgeMinus_block d0 d1, oddDirac_block d0 d1,
    cellDirac_hodge_sq d0 d1 h⟩

end MathlibExt.Electrical.CellDiracBridge
