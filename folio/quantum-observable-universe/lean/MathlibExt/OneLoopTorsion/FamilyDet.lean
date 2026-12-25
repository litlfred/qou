import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Tactic.LinearCombination

/-!
# Determinants of families of vectors

Over a commutative ring `A`, let `C : J → J → A` be a family of vectors of `A^J`, as many as the rank. Its determinant
`famDet C` is the alternating map of the standard basis.

* `famDet_map`: `famDet (G ∘ C) = det G * famDet C` for an endomorphism `G`;
* `famDet_perm`: a permutation of the family changes the sign;
* `famDet_triangular`: for a family that is triangular with respect to a function `b` to an ordered set, the
  determinant is the product of those of the blocks, `blockDet_single` and `blockDet_equiv`;
* `famDet_test`: the determinant of an endomorphism from its values on a family of test vectors;
* `mul_det_hessenberg`: if an endomorphism `H` of `A^(m + 1)` raises the index of a unit vector down by at most one, and
  `H v` is `r` times the last unit vector, then `v 0 * det H = ± r * ∏ (H e_(i+1))_i`: the determinant of a three-term
  recursion is the defect of its solution at the end.
-/

set_option autoImplicit false

namespace OneLoopTorsion

variable {A J J' α : Type*} [CommRing A] [Fintype J] [DecidableEq J] [Fintype J'] [DecidableEq J']

/-- **The determinant of a family of vectors.** -/
noncomputable def famDet (C : J → J → A) : A := (Pi.basisFun A J).det C

theorem famDet_map (G : (J → A) →ₗ[A] J → A) (C : J → J → A) :
    famDet (fun j => G (C j)) = LinearMap.det G * famDet C := (Pi.basisFun A J).det_comp G C

theorem famDet_one : famDet (fun j : J => (Pi.single j 1 : J → A)) = 1 := by
  have h := (Pi.basisFun A J).det_self
  rwa [show ⇑(Pi.basisFun A J) = fun j => (Pi.single j 1 : J → A) from funext (Pi.basisFun_apply A J)] at h

/-- The determinant of an endomorphism is the one of the images of the unit vectors. -/
theorem famDet_single (G : (J → A) →ₗ[A] J → A) :
    famDet (fun j => G (Pi.single j 1)) = LinearMap.det G := by
  rw [famDet_map, famDet_one, mul_one]

theorem famDet_perm (σ : Equiv.Perm J) (C : J → J → A) :
    famDet (fun j => C (σ j)) = ((Equiv.Perm.sign σ : ℤ) : A) * famDet C := by
  refine ((Pi.basisFun A J).det.map_perm C σ).trans ?_
  rw [Units.smul_def, zsmul_eq_mul]; rfl

/-- The determinant is invariant under a change of the index set. -/
theorem famDet_equiv (e : J' ≃ J) (C : J → J → A) : famDet (fun j i => C (e j) (e i)) = famDet C := by
  change ((Pi.basisFun A J').toMatrix _).det = ((Pi.basisFun A J).toMatrix C).det
  rw [← ((Pi.basisFun A J).toMatrix C).det_submatrix_equiv_self e]
  rfl

/-- The determinant of the vectors `C j` with `b j = k`, in the coordinates `i` with `b i = k`. -/
noncomputable def blockDet [DecidableEq α] (C : J → J → A) (b : J → α) (k : α) : A :=
  famDet fun j i : {j // b j = k} => C j i

section Order

variable [LinearOrder α]

/-- **The determinant of a triangular family.** -/
theorem famDet_triangular (C : J → J → A) (b : J → α) (h : ∀ i j, b j < b i → C j i = 0) :
    famDet C = ∏ k ∈ Finset.univ.image b, blockDet C b k := by
  have ht : ((Pi.basisFun A J).toMatrix C).BlockTriangular b := fun i j hij => h i j hij
  exact ht.det

theorem famDet_triangular_fintype [Fintype α] (C : J → J → A) (b : J → α)
    (h : ∀ i j, b j < b i → C j i = 0) : famDet C = ∏ k, blockDet C b k := by
  have ht : ((Pi.basisFun A J).toMatrix C).BlockTriangular b := fun i j hij => h i j hij
  exact ht.det_fintype

end Order

/-- A block with one element. -/
theorem blockDet_single [DecidableEq α] (C : J → J → A) (b : J → α) (k : α) (j₀ : J)
    (h : ∀ j, b j = k ↔ j = j₀) : blockDet C b k = C j₀ j₀ := by
  letI : Unique {j // b j = k} := ⟨⟨⟨j₀, (h j₀).2 rfl⟩⟩, fun j => Subtype.ext ((h j.1).1 j.2)⟩
  exact ((Pi.basisFun A {j // b j = k}).toMatrix fun j i : {j // b j = k} => C j i).det_unique

/-- A block, with a parametrization of its elements. -/
theorem blockDet_equiv [DecidableEq α] (C : J → J → A) (b : J → α) (k : α) (f : J' → J)
    (hf : Function.Injective f) (h : ∀ j, b j = k ↔ ∃ i, f i = j) :
    blockDet C b k = famDet fun j i => C (f j) (f i) := by
  let e : J' ≃ {j // b j = k} := Equiv.ofBijective (fun i => ⟨f i, (h _).2 ⟨i, rfl⟩⟩)
    ⟨fun i i' hi => hf (congrArg Subtype.val hi), fun j => by
      obtain ⟨i, hi⟩ := (h j.1).1 j.2; exact ⟨i, Subtype.ext hi⟩⟩
  exact (famDet_equiv e _).symm

/-- A family that is triangular for a linear order. -/
theorem famDet_upper {J : Type*} [Fintype J] [LinearOrder J] (C : J → J → A)
    (h : ∀ i j, i < j → C j i = 0) : famDet C = ∏ j, C j j := by
  rw [famDet_triangular_fintype C OrderDual.toDual fun i j hij => h i j hij]
  exact Finset.prod_congr rfl fun k _ => blockDet_single C OrderDual.toDual k k fun j => Iff.rfl

/-- The determinant of three vectors. -/
theorem famDet_three (C : Fin 3 → Fin 3 → A) :
    famDet C = C 0 0 * C 1 1 * C 2 2 - C 0 0 * C 1 2 * C 2 1 - C 0 1 * C 1 0 * C 2 2 +
      C 0 1 * C 1 2 * C 2 0 + C 0 2 * C 1 0 * C 2 1 - C 0 2 * C 1 1 * C 2 0 := by
  refine ((Pi.basisFun A (Fin 3)).toMatrix C).det_fin_three.trans ?_
  simp only [Module.Basis.toMatrix_apply, Pi.basisFun_repr]
  ring

/-- **A determinant from test vectors.** Apply `G` to the vectors `C j`, and replace the coordinate `i₀` of
the results by a functional `Φ`. -/
theorem famDet_test (G : (J → A) →ₗ[A] J → A) (Φ : (J → A) →ₗ[A] A) (C : J → J → A) (i₀ : J) :
    famDet (fun j i => if i = i₀ then Φ (G (C j)) else G (C j) i) =
      Φ (Pi.single i₀ 1) * LinearMap.det G * famDet C := by
  -- The endomorphism that replaces the coordinate.
  let P : (J → A) →ₗ[A] J → A :=
    LinearMap.pi fun i => if i = i₀ then Φ else LinearMap.proj i
  have hP : ∀ v i, P v i = if i = i₀ then Φ v else v i := fun v i => by
    change (if i = i₀ then Φ else LinearMap.proj i) v = _
    split_ifs <;> rfl
  have hdet : LinearMap.det P = Φ (Pi.single i₀ 1) := by
    rw [← famDet_single, famDet_triangular_fintype _ (fun j => if j = i₀ then (0 : Fin 2) else 1)]
    · rw [Fin.prod_univ_two, blockDet_single _ _ 0 i₀ fun j => by split_ifs with h <;> simp [h], hP,
        if_pos rfl]
      have h1 : blockDet (fun j => P (Pi.single j 1)) (fun j => if j = i₀ then (0 : Fin 2) else 1) 1 = 1 := by
        refine Eq.trans (congrArg famDet ?_) famDet_one
        ext ⟨j, hj⟩ ⟨i, hi⟩
        have hi' : i ≠ i₀ := fun e => by simp [e] at hi
        refine ((hP _ _).trans (if_neg hi')).trans ?_
        simp [Pi.single_apply]
      rw [h1, mul_one]
    · intro i j hij
      by_cases hj : j = i₀
      · have hi : i ≠ i₀ := fun e => by simp [e, hj] at hij
        rw [hP, if_neg hi, hj, Pi.single_eq_of_ne hi]
      · rw [if_neg hj] at hij
        exact absurd hij (not_lt.2 (Fin.le_last _))
  have h1 : (fun j i => if i = i₀ then Φ (G (C j)) else G (C j) i) = fun j => P (G (C j)) :=
    funext fun j => funext fun i => (hP _ i).symm
  rw [h1, famDet_map P fun j => G (C j), famDet_map, hdet, mul_assoc]

/-- **The determinant of a Hessenberg endomorphism** from a vector that it sends to a multiple of the last unit
vector. -/
theorem mul_det_hessenberg {m : ℕ} (H : (Fin (m + 1) → A) →ₗ[A] Fin (m + 1) → A)
    (hH : ∀ i j : Fin (m + 1), i.val + 1 < j.val → H (Pi.single j 1) i = 0) (v : Fin (m + 1) → A)
    (r : A) (hv : H v = Pi.single (Fin.last m) r) :
    v 0 * LinearMap.det H =
      (-1) ^ m * (r * ∏ i : Fin m, H (Pi.single i.succ 1) i.castSucc) := by
  let C : Fin (m + 1) → Fin (m + 1) → A := Fin.cons v fun j => Pi.single j.succ 1
  have hC : famDet C = v 0 := by
    rw [famDet_upper, Fin.prod_univ_succ]
    · simp [C]
    · intro i j hij
      cases j using Fin.cases with
      | zero => exact absurd hij (Fin.not_lt_zero _)
      | succ j => exact Pi.single_eq_of_ne hij.ne _
  have h1 : famDet (fun j => H (C j)) = LinearMap.det H * v 0 := by rw [famDet_map, hC]
  have hs : ∀ j : Fin m, H (C (finRotate (m + 1) j.castSucc)) = H (Pi.single j.succ 1) := fun j => by
    rw [finRotate_succ_apply, Fin.coeSucc_eq_succ]; rfl
  have hl : H (C (finRotate (m + 1) (Fin.last m))) = Pi.single (Fin.last m) r := by
    rw [finRotate_last, ← hv]; rfl
  have h2 := famDet_perm (finRotate (m + 1)) fun j => H (C j)
  rw [sign_finRotate, h1, famDet_upper, Fin.prod_univ_castSucc, hl, Pi.single_eq_same,
    Finset.prod_congr rfl fun j _ => by rw [hs]] at h2
  · have hsq : ((-1 : A) ^ m) * (-1) ^ m = 1 := by rw [← mul_pow]; simp
    push_cast at h2
    linear_combination (-(-1) ^ m) * h2 - (LinearMap.det H * v 0) * hsq
  · intro i j hij
    cases j using Fin.lastCases with
    | last => rw [hl]; exact Pi.single_eq_of_ne hij.ne _
    | cast j =>
      rw [hs]
      exact hH _ _ (by have := Fin.lt_def.1 hij; simp at this ⊢; omega)

end OneLoopTorsion
