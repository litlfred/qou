import CompactQuantumMetrics.OqMatBialgebra
import MathlibExt.QuantumExterior
import Mathlib.RingTheory.TensorProduct.Free

/-!
# Quantum minors as matrix coefficients of the quantum exterior algebra

Let `y` be a square array with the FRT relations in an algebra `B`. Then the elements
`Σ_j y_ij ⊗ ξ_j` of `B ⊗ Λ`, with `Λ` the quantum exterior algebra at the parameter `-q`, satisfy
the relations of `Λ` (`isQExterior_coactArray`), so `ξ_i ↦ Σ_j y_ij ⊗ ξ_j` extends to an algebra map
`coact : Λ → B ⊗ Λ`. The *quantum minors* `minor y I J` are its matrix coefficients on the basis of
increasing monomials:

  `ξ_I ↦ Σ_J minor y I J ⊗ ξ_J`.

Everything about minors follows from this without computation:

* `comul_minor`: `Δ(minor I J) = Σ_K minor I K ⊗ minor K J`, and `counit_minor`;
* `minor_eq_zero`: `minor I J = 0` unless `I` and `J` have the same number of elements;
* `laplace`: the Laplace expansion.

No statement needs `n ≤ 3`, a field, or that `q` is not a root of unity.
-/

namespace QOU.AlgebraicSubstrate.OqMat

open scoped TensorProduct
open QExterior

variable {R : Type*} [CommRing R] {q : Rˣ} {n : ℕ}

/-- A double sum vanishes when the terms cancel in transposed pairs and on the diagonal. -/
theorem sum_sum_eq_zero {M : Type*} [AddCommMonoid M] (F : Fin n → Fin n → M)
    (h0 : ∀ a, F a a = 0) (h : ∀ a b, a < b → F a b + F b a = 0) : ∑ a, ∑ b, F a b = 0 := by
  rw [← Finset.sum_product']
  refine Finset.sum_involution (fun x _ => x.swap) ?_ ?_ ?_ ?_
  · rintro ⟨a, b⟩ -
    rcases lt_trichotomy a b with hab | rfl | hab
    · exact h a b hab
    · simp [h0]
    · rw [add_comm]; exact h b a hab
  · intro x _ hne hs
    have e : x.2 = x.1 := congrArg Prod.fst hs
    exact hne (by rw [e]; exact h0 _)
  · simp
  · simp

section Array

variable {B C : Type*} [Ring B] [Algebra R B] [Ring C] [Algebra R C]

variable (R) in
/-- The quantum exterior algebra of the standard comodule. -/
abbrev Ext (q : Rˣ) (n : ℕ) : Type _ := QExterior (Fin n) R (-(q : R))

variable (q) in
/-- The images `Σ_j y_ij ⊗ ξ_j` of the generators. -/
noncomputable def coactArray (y : Fin n → Fin n → B) (i : Fin n) : B ⊗[R] Ext R q n :=
  ∑ j, y i j ⊗ₜ gen R (-(q : R)) j

theorem coactArray_mul (y : Fin n → Fin n → B) (i k : Fin n) :
    coactArray q y i * coactArray q y k =
      ∑ a, ∑ b, (y i a * y k b) ⊗ₜ[R] (gen R (-(q : R)) a * gen R (-(q : R)) b) := by
  simp only [coactArray, Finset.sum_mul_sum, Algebra.TensorProduct.tmul_mul_tmul]

theorem isQExterior_coactArray {y : Fin n → Fin n → B} (hy : IsFRT (R := R) (q := q) y) :
    IsQExterior (-(q : R)) (coactArray q y) where
  sq i := by
    rw [coactArray_mul]
    refine sum_sum_eq_zero _ (fun a => by rw [gen_mul_self, TensorProduct.tmul_zero])
      fun a b hab => ?_
    rw [gen_mul_gen hab, hy.row hab, TensorProduct.tmul_smul, ← TensorProduct.smul_tmul',
      ← add_smul, add_neg_cancel, zero_smul]
  swap {i k} hik := by
    rw [← sub_eq_zero, coactArray_mul, coactArray_mul, Finset.smul_sum, ← Finset.sum_sub_distrib]
    simp only [Finset.smul_sum, ← Finset.sum_sub_distrib]
    refine sum_sum_eq_zero _ (fun a => by
      rw [gen_mul_self, TensorProduct.tmul_zero, TensorProduct.tmul_zero, smul_zero, sub_zero])
      fun a b hab => ?_
    have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
    rw [gen_mul_gen hab, hy.diag hik hab, hy.anti hik hab, TensorProduct.add_tmul]
    simp only [TensorProduct.tmul_smul, ← TensorProduct.smul_tmul']
    match_scalars <;> first | ring1 | linear_combination -hq

/-- The algebra map `Λ → B ⊗ Λ` with `ξ_i ↦ Σ_j y_ij ⊗ ξ_j`. -/
noncomputable def coact {y : Fin n → Fin n → B} (hy : IsFRT (R := R) (q := q) y) :
    Ext R q n →ₐ[R] B ⊗[R] Ext R q n := QExterior.lift _ (isQExterior_coactArray hy)

variable (q) in
/-- The quantum minor of `y` with rows `I` and columns `J`. -/
noncomputable def minor (y : Fin n → Fin n → B) (I J : Finset (Fin n)) : B :=
  (Algebra.TensorProduct.basis B (basis (Fin n) R (-(q : R)))).repr (mon (coactArray q y) I) J

theorem mon_coactArray (y : Fin n → Fin n → B) (I : Finset (Fin n)) :
    mon (coactArray q y) I = ∑ J, minor q y I J ⊗ₜ[R] basis (Fin n) R (-(q : R)) J := by
  conv_lhs => rw [← (Algebra.TensorProduct.basis B (basis (Fin n) R (-(q : R)))).sum_repr
    (mon (coactArray q y) I)]
  refine Finset.sum_congr rfl fun J _ => ?_
  rw [Algebra.TensorProduct.basis_apply, TensorProduct.smul_tmul', smul_eq_mul, mul_one]
  rfl

/-- The minors are the matrix coefficients of the coaction. -/
theorem coact_basis {y : Fin n → Fin n → B} (hy : IsFRT (R := R) (q := q) y)
    (I : Finset (Fin n)) : coact hy (basis (Fin n) R (-(q : R)) I) =
      ∑ J, minor q y I J ⊗ₜ[R] basis (Fin n) R (-(q : R)) J := by
  rw [coact, lift_basis, mon_coactArray]

/-- Coefficients in `B ⊗ Λ` are unique. -/
theorem coeff_unique {c d : Finset (Fin n) → B}
    (h : ∑ J, c J ⊗ₜ[R] basis (Fin n) R (-(q : R)) J =
      ∑ J, d J ⊗ₜ[R] basis (Fin n) R (-(q : R)) J) : c = d := by
  have e : ∀ c : Finset (Fin n) → B, ∑ J, c J ⊗ₜ[R] basis (Fin n) R (-(q : R)) J =
      ∑ J, c J • Algebra.TensorProduct.basis B (basis (Fin n) R (-(q : R))) J := fun c =>
    Finset.sum_congr rfl fun J _ => by
      rw [Algebra.TensorProduct.basis_apply, TensorProduct.smul_tmul', smul_eq_mul, mul_one]
  rw [e, e] at h
  have h' := congrArg (fun v => (Algebra.TensorProduct.basis B
    (basis (Fin n) R (-(q : R)))).equivFun v) h
  simpa only [← Module.Basis.equivFun_symm_apply, LinearEquiv.apply_symm_apply] using h'

theorem minor_map (f : B →ₐ[R] C) (y : Fin n → Fin n → B) (I J : Finset (Fin n)) :
    f (minor q y I J) = minor q (fun i j => f (y i j)) I J := by
  refine congrFun (coeff_unique (q := q) (c := fun J => f (minor q y I J)) ?_) J
  rw [← mon_coactArray]
  have h := congrArg (Algebra.TensorProduct.map f (AlgHom.id R (Ext R q n))) (mon_coactArray y I)
  rw [map_mon, map_sum] at h
  simp only [Algebra.TensorProduct.map_tmul, AlgHom.coe_id, id_eq] at h
  rw [← h]
  congr 1
  funext i
  simp only [coactArray, Function.comp_apply, map_sum, Algebra.TensorProduct.map_tmul,
    AlgHom.coe_id, id_eq]

/-- Minors of the identity array. -/
theorem minor_one (I J : Finset (Fin n)) :
    minor q (fun i j : Fin n => if i = j then (1 : B) else 0) I J = if I = J then 1 else 0 := by
  refine congrFun (coeff_unique (q := q) (d := fun J => if I = J then (1 : B) else 0) ?_) J
  rw [← mon_coactArray]
  have h : coactArray q (fun i j : Fin n => if i = j then (1 : B) else 0) =
      (Algebra.TensorProduct.includeRight : Ext R q n →ₐ[R] B ⊗[R] Ext R q n) ∘
        gen R (-(q : R)) := by
    funext i
    simp [coactArray, TensorProduct.ite_tmul]
  rw [h, ← map_mon, mon_gen]
  simp [TensorProduct.ite_tmul]

/-- Minors of the product of two arrays in the two factors of a tensor product. -/
theorem minor_tmul {y : Fin n → Fin n → B} {z : Fin n → Fin n → C}
    (hz : IsFRT (R := R) (q := q) z) (I J : Finset (Fin n)) :
    minor q (fun i j => ∑ k, y i k ⊗ₜ[R] z k j) I J =
      ∑ K, minor q y I K ⊗ₜ[R] minor q z K J := by
  refine congrFun (coeff_unique (q := q) (d := fun J => ∑ K, minor q y I K ⊗ₜ[R] minor q z K J)
    ?_) J
  rw [← mon_coactArray]
  let Φ : B ⊗[R] Ext R q n →ₐ[R] (B ⊗[R] C) ⊗[R] Ext R q n :=
    ((Algebra.TensorProduct.assoc R R R B C (Ext R q n)).symm : _ →ₐ[R] _).comp
      (Algebra.TensorProduct.map (AlgHom.id R B) (coact hz))
  have hΦ : ∀ b (I : Finset (Fin n)), Φ (b ⊗ₜ basis (Fin n) R (-(q : R)) I) =
      ∑ J, (b ⊗ₜ[R] minor q z I J) ⊗ₜ[R] basis (Fin n) R (-(q : R)) J := fun b I => by
    simp only [Φ, AlgHom.comp_apply, Algebra.TensorProduct.map_tmul, coact_basis,
      TensorProduct.tmul_sum, map_sum, AlgHom.coe_id, id_eq]
    rfl
  have h1 : coactArray q (fun i j => ∑ k, y i k ⊗ₜ[R] z k j) = Φ ∘ coactArray q y := by
    funext i
    have hg : ∀ (b : B) k, Φ (b ⊗ₜ gen R (-(q : R)) k) =
        ∑ j, (b ⊗ₜ[R] z k j) ⊗ₜ[R] gen R (-(q : R)) j := fun b k => by
      simp only [Φ, AlgHom.comp_apply, Algebra.TensorProduct.map_tmul, coact, lift_gen, coactArray,
        TensorProduct.tmul_sum, map_sum, AlgHom.coe_id, id_eq]
      rfl
    simp only [coactArray, Function.comp_apply, map_sum, hg, TensorProduct.sum_tmul]
    exact Finset.sum_comm
  rw [h1, ← map_mon, mon_coactArray, map_sum]
  simp only [hΦ, TensorProduct.sum_tmul]
  exact Finset.sum_comm

/-- **Laplace expansion** of quantum minors along the rows `I`. -/
theorem laplace {y : Fin n → Fin n → B} (hy : IsFRT (R := R) (q := q) y)
    (I I' J : Finset (Fin n)) : coeff (-(q : R)) I I' • minor q y (I ∪ I') J =
      ∑ K, ∑ K', if K ∪ K' = J then
        coeff (-(q : R)) K K' • (minor q y I K * minor q y I' K') else 0 := by
  refine congrFun (coeff_unique (q := q)
    (c := fun J => coeff (-(q : R)) I I' • minor q y (I ∪ I') J)
    (d := fun J => ∑ K, ∑ K', if K ∪ K' = J then
        coeff (-(q : R)) K K' • (minor q y I K * minor q y I' K') else 0) ?_) J
  have h := (isQExterior_coactArray hy).mon_mul_mon I I'
  rw [mon_coactArray, mon_coactArray, mon_coactArray, Finset.sum_mul_sum, Finset.smul_sum] at h
  simp only [TensorProduct.smul_tmul'] at h
  rw [← h]
  simp only [Algebra.TensorProduct.tmul_mul_tmul, basis_mul, TensorProduct.sum_tmul,
    TensorProduct.ite_tmul]
  symm
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun K _ => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun K' _ => ?_
  rw [Finset.sum_ite_eq Finset.univ (K ∪ K') _, if_pos (Finset.mem_univ _),
    TensorProduct.tmul_smul, TensorProduct.smul_tmul']

theorem minor_empty (y : Fin n → Fin n → B) (J : Finset (Fin n)) :
    minor q y ∅ J = if ∅ = J then 1 else 0 := by
  refine congrFun (coeff_unique (q := q) (d := fun J => if ∅ = J then (1 : B) else 0) ?_) J
  rw [← mon_coactArray, mon_empty]
  simp [TensorProduct.ite_tmul, ← one_def, Algebra.TensorProduct.one_def]

theorem minor_singleton (y : Fin n → Fin n → B) (i : Fin n) (J : Finset (Fin n)) :
    minor q y {i} J = ∑ j, if {j} = J then y i j else 0 := by
  refine congrFun (coeff_unique (q := q) (d := fun J => ∑ j, if {j} = J then y i j else 0) ?_) J
  rw [← mon_coactArray, mon_singleton]
  simp only [TensorProduct.sum_tmul, TensorProduct.ite_tmul]
  rw [Finset.sum_comm]
  simp [coactArray, gen]

@[simp] theorem minor_singleton_singleton (y : Fin n → Fin n → B) (i j : Fin n) :
    minor q y {i} {j} = y i j := by
  simp [minor_singleton]

/-- A minor vanishes unless it has as many rows as columns. -/
theorem minor_eq_zero {y : Fin n → Fin n → B} (hy : IsFRT (R := R) (q := q) y)
    {I J : Finset (Fin n)} (h : I.card ≠ J.card) : minor q y I J = 0 := by
  induction I using Finset.induction_on_min generalizing J with
  | empty =>
    rw [minor_empty, if_neg]
    rintro rfl
    exact h rfl
  | insert m I hm ih =>
    have hmI : m ∉ I := fun hi => lt_irrefl _ (hm m hi)
    have h1 : coeff (-(q : R)) {m} I = 1 := by
      rw [coeff_of_disjoint _ (by simpa using hmI), inv_eq_zero (by simpa using hm), pow_zero]
    have hl := laplace hy {m} I J
    rw [h1, one_smul, ← Finset.insert_eq] at hl
    rw [hl]
    refine Finset.sum_eq_zero fun K _ => Finset.sum_eq_zero fun K' _ => ?_
    split_ifs with hK
    · by_cases hd : Disjoint K K'
      · by_cases h1 : K.card = 1
        · rw [ih, mul_zero, smul_zero]
          intro h2
          rw [← hK, Finset.card_union_of_disjoint hd, h1, Finset.card_insert_of_notMem hmI] at h
          omega
        · rw [minor_singleton, Finset.sum_eq_zero, zero_mul, smul_zero]
          intro j _
          rw [if_neg]
          rintro rfl
          exact h1 (Finset.card_singleton j)
      · rw [coeff_of_not_disjoint _ hd, zero_smul]
    · rfl

end Array

/-! ### The generic minors -/

variable (R q n) in
/-- The quantum minor of `O_q(M_n)` with rows `I` and columns `J`. -/
noncomputable def qminor (I J : Finset (Fin n)) : OqMat R q n := minor q (x R q n) I J

theorem comul_qminor (I J : Finset (Fin n)) : Coalgebra.comul (R := R) (qminor R q n I J) =
    ∑ K, qminor R q n I K ⊗ₜ[R] qminor R q n K J := by
  refine (minor_map (C := OqMat R q n ⊗[R] OqMat R q n) (comulHom R q n) (x R q n) I J).trans ?_
  simp only [comulHom_x]
  exact minor_tmul (isFRT_x R q n) I J

theorem counit_qminor (I J : Finset (Fin n)) :
    Coalgebra.counit (R := R) (qminor R q n I J) = if I = J then 1 else 0 := by
  refine (minor_map (C := R) (counitHom R q n) (x R q n) I J).trans ?_
  simp only [counitHom_x]
  exact minor_one I J

variable (R q n) in
/-- The quantum determinant. -/
noncomputable def qdet : OqMat R q n := qminor R q n Finset.univ Finset.univ

theorem qminor_univ (J : Finset (Fin n)) :
    qminor R q n Finset.univ J = if Finset.univ = J then qdet R q n else 0 := by
  split_ifs with h
  · rw [← h, qdet]
  · refine minor_eq_zero (isFRT_x R q n) fun hc => h ?_
    exact (Finset.eq_univ_of_card J (by rw [← hc, Finset.card_univ])).symm

/-- The quantum determinant is group-like, for every `n`. -/
theorem comul_qdet : Coalgebra.comul (R := R) (qdet R q n) = qdet R q n ⊗ₜ[R] qdet R q n := by
  conv_lhs => rw [qdet, comul_qminor]
  rw [Finset.sum_eq_single Finset.univ, ← qdet]
  · intro K _ hK
    rw [qminor_univ, if_neg hK.symm, TensorProduct.zero_tmul]
  · simp

theorem counit_qdet : Coalgebra.counit (R := R) (qdet R q n) = 1 := by
  rw [qdet, counit_qminor, if_pos rfl]

/-- The coaction of `O_q(M_n)` on the quantum exterior algebra. -/
noncomputable def coaction : Ext R q n →ₐ[R] OqMat R q n ⊗[R] Ext R q n := coact (isFRT_x R q n)

/-- **The top exterior power is spanned by one vector, on which `O_q(M_n)` coacts by the quantum
determinant.** -/
theorem coaction_top : coaction (R := R) (q := q) (n := n) (basis (Fin n) R (-(q : R)) Finset.univ)
    = qdet R q n ⊗ₜ[R] basis (Fin n) R (-(q : R)) Finset.univ := by
  rw [coaction, coact_basis]
  change ∑ J, qminor R q n Finset.univ J ⊗ₜ[R] _ = _
  simp [qminor_univ, TensorProduct.ite_tmul]

end QOU.AlgebraicSubstrate.OqMat
