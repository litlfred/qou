import FothLeitner2003.SchoutenRinehart

/-!
# The Schouten bracket of two translates of a multivector

Let `L` be a Lie–Rinehart algebra over the commutative `K`-algebra `A`, and `𝔤` a Lie algebra over
`K`. A `K`-linear map `φ : 𝔤 → L` extends to `ext φ : ⋀_K 𝔤 → ⋀_A L`. In the application `L` is the
module of vector fields on a Lie group and `φ` sends a vector to its left- or right-invariant field.

* `br_ext`: if `[φ X, φ Y] = c φ [X, Y]`, then `[ext φ P, ext φ Q] = c · ext φ [P, Q]`.
* `br_ext_zero`: if `[φ X, ψ Y] = 0`, then `[ext φ P, ext ψ Q] = 0`.
* `br_kappa`: for `κ = Λ^ℓ - Λ^r`, `[κ, κ] = [Λ, Λ]^ℓ - [Λ, Λ]^r`.
* `br_kappa_four`: `[κ, κ] = 0` when `Λ` is a product of four vectors.

-- Ref: [fothleitner2003] P. Foth, F. C. Leitner, quaternionic flag manifolds, §4, Proposition 4.1.
-/

namespace FothLeitner2003.Multivector

open ExteriorAlgebra SchoutenLie

variable {K A L 𝔤 : Type*} [CommRing K] [CommRing A] [Algebra K A] [LieRing L] [Module A L]
  [Module K L] [IsScalarTower K A L] [LieRing 𝔤] [Module K 𝔤]

/-- The extension of a `K`-linear map `𝔤 → L` to `⋀_K 𝔤 → ⋀_A L`. -/
noncomputable def ext (φ : 𝔤 →ₗ[K] L) : ExteriorAlgebra K 𝔤 →ₐ[K] ExteriorAlgebra A L :=
  ExteriorAlgebra.lift K ⟨
    { toFun := fun x => ι A (φ x)
      map_add' := fun x y => by rw [map_add, map_add]
      map_smul' := fun k x => by
        rw [map_smul, ← algebraMap_smul A k (φ x), map_smul, algebraMap_smul, RingHom.id_apply] },
    fun x => ι_sq_zero (φ x)⟩

@[simp] lemma ext_ι (φ : 𝔤 →ₗ[K] L) (x : 𝔤) : ext (A := A) φ (ι K x) = ι A (φ x) :=
  ExteriorAlgebra.lift_ι_apply K _ _ x

lemma algebraMap_tower (k : K) : algebraMap K (ExteriorAlgebra A L) k =
    algebraMap A (ExteriorAlgebra A L) (algebraMap K A k) :=
  IsScalarTower.algebraMap_apply K A (ExteriorAlgebra A L) k

lemma ext_tw_ι (φ : 𝔤 →ₗ[K] L) (n : ℕ) (x : 𝔤) :
    ext (A := A) φ (tw n (ι K x)) = tw n (ι A (φ x)) := by
  induction n with
  | zero => rw [tw_zero, tw_zero, ext_ι]
  | succ n ih => rw [tw_succ, tw_one_ι, map_neg, map_neg, ih, tw_succ, tw_one_ι, map_neg]

lemma ext_tw (φ : 𝔤 →ₗ[K] L) (n : ℕ) (w : ExteriorAlgebra K 𝔤) :
    ext (A := A) φ (tw n w) = tw n (ext φ w) := by
  induction w using left_induction with
  | alg a => rw [AlgHom.commutes, AlgHom.commutes, algebraMap_tower, AlgHom.commutes]
  | add x y hx hy => rw [map_add, map_add, map_add, map_add, hx, hy]
  | mul u x hx =>
    rw [map_mul, map_mul, map_mul, map_mul, hx, ext_tw_ι, ext_ι]

lemma ext_mem (φ : 𝔤 →ₗ[K] L) {p : ℕ} {P : ExteriorAlgebra K 𝔤} (hP : P ∈ (⋀[K]^p 𝔤)) :
    ext (A := A) φ P ∈ (⋀[A]^p L) := by
  refine hom_ind (C := fun p P => ext (A := A) φ P ∈ (⋀[A]^p L)) (fun a => ?_)
    (fun n x y hx hy => ?_) (fun n u w _ ih => ?_) hP
  · (try dsimp only); rw [AlgHom.commutes, algebraMap_tower]; exact alg_mem _
  · (try dsimp only); rw [map_add]; exact Submodule.add_mem _ hx hy
  · (try dsimp only); rw [map_mul, ext_ι]; exact ι_mul_mem _ ih

variable [LieRinehart K A L]

omit [Module K L] [IsScalarTower K A L] in
lemma dif_algebraMap (k : K) : dif (L := L) K (algebraMap K A k) = 0 :=
  LinearMap.ext fun x => (LieRinehart.anchor (K := K) x).map_algebraMap k

lemma br_const (P : ExteriorAlgebra A L) (k : K) :
    br K P (algebraMap K (ExteriorAlgebra A L) k) = 0 := by
  rw [algebraMap_tower, br_alg, dif_algebraMap]
  exact congrArg (fun T : ExteriorAlgebra A L →ₗ[A] ExteriorAlgebra A L => T P)
    (map_zero (CliffordAlgebra.contractLeft (Q := (0 : QuadraticForm A L))))

lemma lieD_const (x : L) (k : K) :
    lieD K x (algebraMap K (ExteriorAlgebra A L) k) = 0 := by
  rw [algebraMap_tower, lieD_alg, Derivation.map_algebraMap, map_zero]

section Mixed

variable {φ ψ : 𝔤 →ₗ[K] L} (h : ∀ x y, ⁅φ x, ψ y⁆ = 0)
include h

lemma lieD_ext_zero (y : 𝔤) (P : ExteriorAlgebra K 𝔤) :
    lieD K (ψ y) (ext (A := A) φ P) = 0 := by
  induction P using left_induction with
  | alg a => rw [AlgHom.commutes, lieD_const]
  | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
  | mul u x hx =>
    rw [map_mul, lieD_mul, hx, ext_ι, lieD_ι, ← lie_skew, h, neg_zero, map_zero, mul_zero,
      zero_mul, add_zero]

/-- If the values of `φ` and `ψ` commute, so do the multivectors. -/
theorem br_ext_zero (P Q : ExteriorAlgebra K 𝔤) :
    br K (ext (A := A) φ P) (ext ψ Q) = 0 := by
  refine hom_cases (C := fun P => br K (ext (A := A) φ P) (ext ψ Q) = 0) (fun x y hx hy => ?_)
    (fun p P hP => ?_) P
  · (try dsimp only at hx hy ⊢); rw [map_add, map_add, AddMonoidHom.add_apply, hx, hy, add_zero]
  try dsimp only
  have ht := br_tder K (ext_mem (A := A) φ hP)
  induction Q using left_induction with
  | alg a => rw [AlgHom.commutes, br_const]
  | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
  | mul u x hx =>
    rw [map_mul, ht, hx, ext_ι, br_ι, lieD_ext_zero h, map_zero, mul_zero, zero_mul, add_zero]

end Mixed

section Own

variable [LieRinehart K K 𝔤] {φ : 𝔤 →ₗ[K] L} {c : K} (h : ∀ x y, ⁅φ x, φ y⁆ = c • φ ⁅x, y⁆)
include h

lemma lieD_ext (y : 𝔤) (P : ExteriorAlgebra K 𝔤) :
    lieD K (φ y) (ext (A := A) φ P) = c • ext φ (lieD K y P) := by
  induction P using left_induction with
  | alg a =>
    have h0 := lieD_const (K := K) (A := K) y a
    rw [AlgHom.commutes, lieD_const]
    rw [h0, map_zero, smul_zero]
  | add x y hx hy => rw [map_add, map_add, map_add, map_add, hx, hy, smul_add]
  | mul u x hx =>
    rw [map_mul, lieD_mul, hx, ext_ι, lieD_ι, h, lieD_mul, map_add, map_mul, map_mul, lieD_ι,
      ext_ι, ext_ι, ← algebraMap_smul A c (φ ⁅y, u⁆), map_smul, algebraMap_smul, mul_smul_comm,
      smul_mul_assoc, smul_add]

/-- If `φ` multiplies brackets by `c`, so does its extension to multivectors. -/
theorem br_ext (P Q : ExteriorAlgebra K 𝔤) :
    br K (ext (A := A) φ P) (ext φ Q) = c • ext φ (br K P Q) := by
  refine hom_cases (C := fun P => br K (ext (A := A) φ P) (ext φ Q) = c • ext φ (br K P Q))
    (fun x y hx hy => ?_) (fun p P hP => ?_) P
  · try dsimp only at hx hy ⊢
    rw [map_add, map_add, map_add, AddMonoidHom.add_apply, AddMonoidHom.add_apply, hx, hy, map_add,
      smul_add]
  try dsimp only
  have ht := br_tder K (ext_mem (A := A) φ hP)
  have ht' := br_tder K hP
  induction Q using left_induction with
  | alg a =>
    have h0 := br_const (K := K) (A := K) P a
    rw [AlgHom.commutes, br_const]
    rw [h0, map_zero, smul_zero]
  | add x y hx hy => rw [map_add, map_add, map_add, map_add, hx, hy, smul_add]
  | mul u x hx =>
    rw [map_mul, ht, hx, ext_ι, br_ι, lieD_ext h, ht', map_add, map_mul, map_mul, br_ι, ext_tw,
      ext_tw, ext_ι, ← algebraMap_smul A c (ext φ (lieD K u P)), map_smul, algebraMap_smul,
      mul_smul_comm, smul_mul_assoc, smul_add]

end Own

section Kappa

variable [LieRinehart K K 𝔤] {l r : 𝔤 →ₗ[K] L} (hl : ∀ x y, ⁅l x, l y⁆ = l ⁅x, y⁆)
  (hr : ∀ x y, ⁅r x, r y⁆ = -r ⁅x, y⁆) (hlr : ∀ x y, ⁅l x, r y⁆ = 0)
include hl hr hlr

/-- **The bracket of `κ = Λ^ℓ - Λ^r`** is `[Λ, Λ]^ℓ - [Λ, Λ]^r`. -/
theorem br_kappa (Λ : ExteriorAlgebra K 𝔤) :
    br K (ext (A := A) l Λ - ext r Λ) (ext l Λ - ext r Λ) =
      ext l (br K Λ Λ) - ext r (br K Λ Λ) := by
  have h1 := br_ext (A := A) (c := 1) (fun x y => (hl x y).trans (one_smul K _).symm) Λ Λ
  have h2 := br_ext (A := A) (c := -1)
    (fun x y => (hr x y).trans (by rw [neg_smul, one_smul])) Λ Λ
  have h3 := br_ext_zero (A := A) hlr Λ Λ
  have h4 := br_ext_zero (A := A) (φ := r) (ψ := l)
    (fun x y => by rw [← lie_skew, hlr, neg_zero]) Λ Λ
  rw [map_sub, map_sub, AddMonoidHom.sub_apply, AddMonoidHom.sub_apply, h1, h2, h3, h4]
  rw [one_smul, neg_smul, one_smul]; abel

end Kappa

/-- **`[κ, κ] = 0`** when `Λ` is the product of four vectors: every term of `[Λ, Λ]` has six factors
taken from four vectors. -/
theorem br_kappa_four {𝔥 : Type*} [LieRing 𝔥] [LieAlgebra K 𝔥] {β : Type*} [Fintype β] (b : Module.Basis β K 𝔥)
    {l r : 𝔥 →ₗ[K] L} (hl : ∀ x y, ⁅l x, l y⁆ = l ⁅x, y⁆) (hr : ∀ x y, ⁅r x, r y⁆ = -r ⁅x, y⁆)
    (hlr : ∀ x y, ⁅l x, r y⁆ = 0) (x : Fin 4 → 𝔥) :
    br K (ext (A := A) l (ιMulti K 4 x) - ext r (ιMulti K 4 x))
      (ext l (ιMulti K 4 x) - ext r (ιMulti K 4 x)) = 0 := by
  letI := lieAlgebraLieRinehart K 𝔥
  have h : br K (ιMulti K 4 x) (ιMulti K 4 x) = 0 :=
    (congrArg (fun S : ExteriorAlgebra K 𝔥 →ₗ[K] ExteriorAlgebra K 𝔥 →ₗ[K]
      ExteriorAlgebra K 𝔥 => S (ιMulti K 4 x) (ιMulti K 4 x))
      (schoutenLR_eq_schouten b)).trans (schouten_ιMulti_self_four b x)
  rw [br_kappa hl hr hlr, h, map_zero, map_zero, sub_zero]

end FothLeitner2003.Multivector
