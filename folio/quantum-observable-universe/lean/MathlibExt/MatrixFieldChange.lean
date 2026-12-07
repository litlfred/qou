/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.RingTheory.Adjoin.Basic
import Mathlib.Algebra.Module.Projective
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-!
# Dimensions of spans, matrix algebras and kernels survive a change of field

Let `f : K →+* L` be a homomorphism of fields. Applying `f` to coordinates sends a `K`-vector
space of the form `α → K` to `α → L`. This file proves that the dimensions of the objects that
Schur–Weyl duality compares do not change under this map:

* `linearIndependent_map_row`: rows of a matrix that are linearly independent over `K` stay
  linearly independent over `L` after `f`. A right inverse `M N = 1` over `K` maps to a right
  inverse over `L`.
* `finrank_span_image_coord`: for a subspace `W`, the `L`-span of `f(W)` has the dimension of `W`.
  This is stated for any pair of spaces with coordinates `α → K`, `α → L` and a map `φ` that is
  `f` in coordinates, so it applies to matrices and to tuples of matrices alike.
* `span_image_span`: the `L`-span of `φ(span_K T)` is the `L`-span of `φ(T)`.
* `span_mapMatrix_adjoin`, `finrank_adjoin_mapMatrix`: the `L`-span of `f(adjoin_K S)` is
  `adjoin_L (f(S))`, so the two algebras of matrices have the same dimension.
* `finrank_ker_coord`: if `Φ_L ∘ φ = ψ ∘ Φ_K`, the kernels of `Φ_K` and `Φ_L` have the same
  dimension.

Nothing here needs more than `Field K` and `Field L`: no characteristic, no order.

The arguments are elementary linear algebra and are written out here; the pinned Mathlib has no
`Matrix.rank_map` for a field homomorphism.
-/

namespace QOU.MathlibExt.FieldChange

open Matrix Module

variable {K L : Type*} [Field K] [Field L] (f : K →+* L)

section Rows

variable {ι α : Type*} [Fintype ι] [Fintype α] [DecidableEq ι] [DecidableEq α]

/-- Rows linearly independent over `K` stay linearly independent over `L` after `f`. -/
theorem linearIndependent_map_row {M : Matrix ι α K} (hM : LinearIndependent K M.row) :
    LinearIndependent L (M.map f).row := by
  have hrank : M.rank = Fintype.card ι := hM.rank_matrix
  have hrange : LinearMap.range M.mulVecLin = ⊤ := by
    apply Submodule.eq_top_of_finrank_eq
    rw [Module.finrank_fintype_fun_eq_card]
    exact hrank
  obtain ⟨g, hg⟩ := M.mulVecLin.exists_rightInverse_of_surjective hrange
  set N := LinearMap.toMatrix' g
  have hMN : M * N = 1 := by
    have h := congrArg LinearMap.toMatrix' hg
    rwa [LinearMap.toMatrix'_comp, ← Matrix.toLin'_apply', LinearMap.toMatrix'_toLin',
      LinearMap.toMatrix'_id] at h
  have hMN' : M.map f * N.map f = 1 := by
    rw [← Matrix.map_mul, hMN, Matrix.map_one f (map_zero f) (map_one f)]
  rw [Fintype.linearIndependent_iff]
  intro c hc
  have hv : c ᵥ* (M.map f) = 0 := by
    ext a
    have := congrFun hc a
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Matrix.row_apply,
      Pi.zero_apply] at this
    simpa [Matrix.vecMul, dotProduct] using this
  have hc' : c = c ᵥ* (M.map f * N.map f) := by rw [hMN', vecMul_one]
  rw [← vecMul_vecMul, hv, zero_vecMul] at hc'
  intro i
  rw [hc']
  rfl

end Rows

section Coord

variable {α : Type*}
variable {VK VL : Type*} [AddCommGroup VK] [Module K VK] [AddCommGroup VL] [Module L VL]

/-- `φ : VK → VL` is `f` in the coordinates `eK`, `eL`. -/
def IsCoordMap (eK : VK ≃ₗ[K] (α → K)) (eL : VL ≃ₗ[L] (α → L)) (φ : VK → VL) : Prop :=
  ∀ v, eL (φ v) = f ∘ eK v

variable {f}

theorem IsCoordMap.map_add {eK : VK ≃ₗ[K] (α → K)} {eL : VL ≃ₗ[L] (α → L)} {φ : VK → VL}
    (hφ : IsCoordMap f eK eL φ) (v w : VK) : φ (v + w) = φ v + φ w := by
  apply eL.injective
  rw [eL.map_add, hφ, hφ, hφ, eK.map_add]
  funext a
  simp

theorem IsCoordMap.map_smul {eK : VK ≃ₗ[K] (α → K)} {eL : VL ≃ₗ[L] (α → L)} {φ : VK → VL}
    (hφ : IsCoordMap f eK eL φ) (c : K) (v : VK) : φ (c • v) = f c • φ v := by
  apply eL.injective
  rw [eL.map_smul, hφ, hφ, eK.map_smul]
  funext a
  simp

theorem IsCoordMap.map_zero {eK : VK ≃ₗ[K] (α → K)} {eL : VL ≃ₗ[L] (α → L)} {φ : VK → VL}
    (hφ : IsCoordMap f eK eL φ) : φ 0 = 0 := by
  simpa using hφ.map_smul 0 0

theorem IsCoordMap.map_sum {eK : VK ≃ₗ[K] (α → K)} {eL : VL ≃ₗ[L] (α → L)} {φ : VK → VL}
    (hφ : IsCoordMap f eK eL φ) {β : Type*} (s : Finset β) (g : β → VK) :
    φ (∑ b ∈ s, g b) = ∑ b ∈ s, φ (g b) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using hφ.map_zero
  | insert b s hb ih => rw [Finset.sum_insert hb, Finset.sum_insert hb, hφ.map_add, ih]

/-- **The `L`-span of `φ(span_K T)` is the `L`-span of `φ(T)`.** -/
theorem span_image_span {eK : VK ≃ₗ[K] (α → K)} {eL : VL ≃ₗ[L] (α → L)} {φ : VK → VL}
    (hφ : IsCoordMap f eK eL φ) (T : Set VK) :
    Submodule.span L (φ '' (Submodule.span K T : Set VK)) = Submodule.span L (φ '' T) := by
  apply le_antisymm
  · rw [Submodule.span_le]
    rintro _ ⟨v, hv, rfl⟩
    induction hv using Submodule.span_induction with
    | mem x hx => exact Submodule.subset_span ⟨x, hx, rfl⟩
    | zero => rw [hφ.map_zero]; exact Submodule.zero_mem _
    | add x y _ _ hx hy => rw [hφ.map_add]; exact Submodule.add_mem _ hx hy
    | smul c x _ hx => rw [hφ.map_smul]; exact Submodule.smul_mem _ _ hx
  · exact Submodule.span_mono (Set.image_mono Submodule.subset_span)

/-- **Dimension of the `L`-span of `φ(W)`.** For a subspace `W` of `VK`, the `L`-span of its image
under the coordinate map `φ` has the dimension of `W`. -/
theorem finrank_span_image_coord [Fintype α] [DecidableEq α] {eK : VK ≃ₗ[K] (α → K)} {eL : VL ≃ₗ[L] (α → L)} {φ : VK → VL}
    (hφ : IsCoordMap f eK eL φ) (W : Submodule K VK) :
    finrank L (Submodule.span L (φ '' (W : Set VK))) = finrank K W := by
  haveI : FiniteDimensional K VK := LinearEquiv.finiteDimensional eK.symm
  set n := finrank K W
  let b := Module.finBasis K W
  -- the rows `eK (b i)` are linearly independent
  let M : Matrix (Fin n) α K := Matrix.of fun i => eK (b i : VK)
  have hM : LinearIndependent K M.row := by
    have h1 : LinearIndependent K (fun i => (b i : VK)) :=
      b.linearIndependent.map' W.subtype (Submodule.ker_subtype W)
    exact h1.map' eK.toLinearMap eK.ker
  have hML := linearIndependent_map_row f hM
  -- so the `φ (b i)` are linearly independent over `L`
  have hli : LinearIndependent L (fun i => φ (b i : VK)) := by
    have h : (fun i => φ (b i : VK)) = eL.symm.toLinearMap ∘ (M.map f).row := by
      funext i
      apply eL.injective
      rw [hφ]
      simp [M, Matrix.row]
      rfl
    rw [h]
    exact hML.map' eL.symm.toLinearMap eL.symm.ker
  -- and they span
  have hspan : Submodule.span L (φ '' (W : Set VK))
      = Submodule.span L (Set.range fun i => φ (b i : VK)) := by
    have hW : (W : Set VK) ⊆ Submodule.span K (Set.range fun i => (b i : VK)) := by
      intro w hw
      have h' : w = ∑ i, b.repr ⟨w, hw⟩ i • (b i : VK) := by
        have := b.sum_repr ⟨w, hw⟩
        rw [Subtype.ext_iff, Submodule.coe_sum] at this
        simp only [Submodule.coe_smul] at this
        exact this.symm
      rw [h']
      exact Submodule.sum_mem _ fun i _ =>
        Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, rfl⟩)
    apply le_antisymm
    · calc Submodule.span L (φ '' (W : Set VK))
          ≤ Submodule.span L (φ '' (Submodule.span K (Set.range fun i => (b i : VK)) : Set VK)) :=
            Submodule.span_mono (Set.image_mono hW)
        _ = Submodule.span L (φ '' Set.range fun i => (b i : VK)) := span_image_span hφ _
        _ = Submodule.span L (Set.range fun i => φ (b i : VK)) := by rw [← Set.range_comp]; rfl
    · apply Submodule.span_mono
      rintro _ ⟨i, rfl⟩
      exact ⟨b i, (b i).2, rfl⟩
  rw [hspan, finrank_span_eq_card hli, Fintype.card_fin]

/-- The image of the whole space spans. -/
theorem span_image_top [Fintype α] [DecidableEq α] {eK : VK ≃ₗ[K] (α → K)} {eL : VL ≃ₗ[L] (α → L)} {φ : VK → VL}
    (hφ : IsCoordMap f eK eL φ) :
    Submodule.span L (φ '' (Set.univ : Set VK)) = ⊤ := by
  haveI : FiniteDimensional L VL := LinearEquiv.finiteDimensional eL.symm
  apply Submodule.eq_top_of_finrank_eq
  have h := finrank_span_image_coord hφ (⊤ : Submodule K VK)
  rw [Submodule.top_coe] at h
  rw [h, finrank_top, eK.finrank_eq, eL.finrank_eq, Module.finrank_fintype_fun_eq_card,
    Module.finrank_fintype_fun_eq_card]

variable {β : Type*}
variable {UK UL : Type*} [AddCommGroup UK] [Module K UK] [AddCommGroup UL] [Module L UL]

/-- **Kernels.** If `Φ_L ∘ φ = ψ ∘ Φ_K` for coordinate maps `φ`, `ψ`, then `ker Φ_K` and `ker Φ_L`
have the same dimension. -/
theorem finrank_ker_coord [Fintype α] [DecidableEq α] [Fintype β] [DecidableEq β] {eK : VK ≃ₗ[K] (α → K)} {eL : VL ≃ₗ[L] (α → L)} {φ : VK → VL}
    (hφ : IsCoordMap f eK eL φ) {dK : UK ≃ₗ[K] (β → K)} {dL : UL ≃ₗ[L] (β → L)} {ψ : UK → UL}
    (hψ : IsCoordMap f dK dL ψ) (ΦK : VK →ₗ[K] UK) (ΦL : VL →ₗ[L] UL)
    (hΦ : ∀ v, ΦL (φ v) = ψ (ΦK v)) :
    finrank L (LinearMap.ker ΦL) = finrank K (LinearMap.ker ΦK) := by
  haveI : FiniteDimensional K VK := LinearEquiv.finiteDimensional eK.symm
  haveI : FiniteDimensional L VL := LinearEquiv.finiteDimensional eL.symm
  have hrange : LinearMap.range ΦL = Submodule.span L (ψ '' (LinearMap.range ΦK : Set UK)) := by
    rw [LinearMap.range_eq_map, ← span_image_top hφ, Submodule.map_span, ← Set.image_comp]
    congr 1
    ext u
    simp only [Set.mem_image, Set.mem_univ, true_and, Function.comp_apply, SetLike.mem_coe,
      LinearMap.mem_range]
    constructor
    · rintro ⟨v, rfl⟩; exact ⟨ΦK v, ⟨v, rfl⟩, (hΦ v).symm⟩
    · rintro ⟨_, ⟨v, rfl⟩, rfl⟩; exact ⟨v, hΦ v⟩
  have hK := LinearMap.finrank_range_add_finrank_ker ΦK
  have hL := LinearMap.finrank_range_add_finrank_ker ΦL
  rw [hrange, finrank_span_image_coord hψ] at hL
  have hdim : finrank K VK = finrank L VL := by
    rw [eK.finrank_eq, eL.finrank_eq, Module.finrank_fintype_fun_eq_card,
      Module.finrank_fintype_fun_eq_card]
  omega

end Coord

section Matrices

variable {ι : Type*}

/-- Coordinates of a matrix. -/
def matCoord (R : Type*) [CommRing R] : Matrix ι ι R ≃ₗ[R] (ι × ι → R) :=
  (LinearEquiv.curry R R ι ι).symm

theorem isCoordMap_mapMatrix :
    IsCoordMap f (matCoord (ι := ι) K) (matCoord L) (fun Y : Matrix ι ι K => Y.map f) := by
  intro Y
  rfl

/-- Coordinates of a tuple of matrices. -/
def tupleCoord (κ : Type*) (R : Type*) [CommRing R] :
    (κ → Matrix ι ι R) ≃ₗ[R] (κ × (ι × ι) → R) :=
  (LinearEquiv.piCongrRight fun _ => matCoord R).trans (LinearEquiv.curry R R κ (ι × ι)).symm

theorem isCoordMap_tupleMap (κ : Type*) :
    IsCoordMap f (tupleCoord (ι := ι) κ K) (tupleCoord κ L)
      (fun Y : κ → Matrix ι ι K => fun k => (Y k).map f) := by
  intro Y
  rfl

/-- **Algebras.** The `L`-span of `f(adjoin_K S)` is `adjoin_L (f(S))`. -/
theorem span_mapMatrix_adjoin [Fintype ι] [DecidableEq ι] (S : Set (Matrix ι ι K)) :
    Submodule.span L ((fun Y : Matrix ι ι K => Y.map f) '' (Algebra.adjoin K S : Set _))
      = Subalgebra.toSubmodule (Algebra.adjoin L ((fun Y : Matrix ι ι K => Y.map f) '' S)) := by
  have hK : ((Algebra.adjoin K S : Subalgebra K (Matrix ι ι K)) : Set (Matrix ι ι K))
      = (Submodule.span K (Submonoid.closure S : Set (Matrix ι ι K)) : Set _) := by
    rw [← Algebra.adjoin_eq_span]; rfl
  rw [hK, Algebra.adjoin_eq_span, span_image_span (isCoordMap_mapMatrix f)]
  congr 1
  have h := MonoidHom.map_mclosure (f.mapMatrix (m := ι)).toMonoidHom S
  have h' := congrArg (SetLike.coe) h
  rw [Submonoid.coe_map] at h'
  exact h'

/-- **Algebras.** `adjoin_L (f(S))` has the dimension of `adjoin_K S`. -/
theorem finrank_adjoin_mapMatrix [Fintype ι] [DecidableEq ι] (S : Set (Matrix ι ι K)) :
    finrank L (Algebra.adjoin L ((fun Y : Matrix ι ι K => Y.map f) '' S))
      = finrank K (Algebra.adjoin K S) := by
  have h := finrank_span_image_coord (isCoordMap_mapMatrix f)
    (Subalgebra.toSubmodule (Algebra.adjoin K S))
  rw [Subalgebra.coe_toSubmodule, span_mapMatrix_adjoin] at h
  exact h

/-- The commutator map `Y ↦ (Y G_k − G_k Y)_k`. -/
def commMap [Fintype ι] (R : Type*) [CommRing R] {κ : Type*} (G : κ → Matrix ι ι R) :
    Matrix ι ι R →ₗ[R] (κ → Matrix ι ι R) where
  toFun Y k := Y * G k - G k * Y
  map_add' Y Y' := by funext k; simp [add_mul, mul_add]; abel
  map_smul' c Y := by funext k; simp [smul_sub]

/-- **Commutants.** The matrices commuting with the family `f(G)` form a space of the same
dimension as those commuting with `G`. -/
theorem finrank_ker_commMap [Fintype ι] [DecidableEq ι] {κ : Type*} [Fintype κ] [DecidableEq κ] (G : κ → Matrix ι ι K) :
    finrank L (LinearMap.ker (commMap L fun k => (G k).map f))
      = finrank K (LinearMap.ker (commMap K G)) := by
  refine finrank_ker_coord (isCoordMap_mapMatrix f) (isCoordMap_tupleMap f κ) _ _ ?_
  intro Y
  funext k
  simp [commMap, Matrix.map_mul, Matrix.map_sub]

end Matrices

end QOU.MathlibExt.FieldChange
