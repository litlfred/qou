/-
Copyright (c) 2026. Released under Apache 2.0 license as described in the file LICENSE.
-/
import CompactQuantumMetrics.OqCofactorFRT
import Mathlib.RingTheory.HopfAlgebra.Basic

/-!
# `O_q(SL₃)` is a Hopf algebra

Over any commutative ring `R` and any unit `q`.

* `cof_isFRT_op`: the signed minors `cof` satisfy the FRT relations in the opposite algebra, so
  `x_ij ↦ cof_ij` extends to an anti-homomorphism `antiHom` out of `O_q(M₃)`.
* `conv_right`, `conv_left`: the two antipode identities for a pair (homomorphism,
  anti-homomorphism) hold everywhere as soon as they hold on algebra generators.
* `antiHom_qdet3`: the anti-homomorphism sends `qdet3` to `1`. No expansion in degree six is
  needed: `qdet3` is group-like and equals `1` in `O_q(SL₃)`, so the antipode identity at `qdet3`
  reads `1 · S(qdet3) = ε(qdet3) = 1`.
* the `Bialgebra` and `HopfAlgebra` instances on `OqSL3 R q`, with `antipode_u : S(u_ij) = v_ij`.
* `antipode_antipode_u`: `S²(u_ij) = q^(2(i-j)) u_ij`. The matrix `W_aj = q^(2(a-j)) u_aj` and the
  matrix `S²(u_aj)` are both inverse to the same matrix, so they agree.
-/

set_option autoImplicit false

open TensorProduct

namespace QOU.AlgebraicSubstrate

/-! ### The antipode identities from generators -/

section Conv

variable {R M A : Type*} [CommSemiring R] [Semiring M] [Algebra R M] [Semiring A] [Algebra R A]

/-- `a ⊗ b ↦ f a · g b`, for an algebra map `f` and an anti-homomorphism `g`. -/
noncomputable def convR (f : M →ₐ[R] A) (g : M →ₐ[R] Aᵐᵒᵖ) : M ⊗[R] M →ₗ[R] A :=
  LinearMap.mul' R A ∘ₗ TensorProduct.map f.toLinearMap
    ((MulOpposite.opLinearEquiv R).symm.toLinearMap ∘ₗ g.toLinearMap)

/-- `a ⊗ b ↦ g a · f b`, for an algebra map `f` and an anti-homomorphism `g`. -/
noncomputable def convL (f : M →ₐ[R] A) (g : M →ₐ[R] Aᵐᵒᵖ) : M ⊗[R] M →ₗ[R] A :=
  LinearMap.mul' R A ∘ₗ TensorProduct.map
    ((MulOpposite.opLinearEquiv R).symm.toLinearMap ∘ₗ g.toLinearMap) f.toLinearMap

theorem convR_tmul (f : M →ₐ[R] A) (g : M →ₐ[R] Aᵐᵒᵖ) (a b : M) :
    convR f g (a ⊗ₜ b) = f a * (g b).unop := rfl

theorem convL_tmul (f : M →ₐ[R] A) (g : M →ₐ[R] Aᵐᵒᵖ) (a b : M) :
    convL f g (a ⊗ₜ b) = (g a).unop * f b := rfl

theorem convR_mul (f : M →ₐ[R] A) (g : M →ₐ[R] Aᵐᵒᵖ) (s t : M ⊗[R] M) (c : R)
    (ht : convR f g t = algebraMap R A c) : convR f g (s * t) = c • convR f g s := by
  induction s with
  | zero => simp
  | add s₁ s₂ h₁ h₂ => rw [add_mul, map_add, h₁, h₂, map_add, smul_add]
  | tmul a b =>
    have key : ∀ t : M ⊗[R] M, convR f g (a ⊗ₜ b * t) = f a * convR f g t * (g b).unop := by
      intro t
      induction t with
      | zero => simp
      | add t₁ t₂ h₁ h₂ => rw [mul_add, map_add, h₁, h₂, map_add, mul_add, add_mul]
      | tmul a' b' =>
        rw [Algebra.TensorProduct.tmul_mul_tmul, convR_tmul, convR_tmul, map_mul, map_mul,
          MulOpposite.unop_mul]
        simp only [mul_assoc]
    rw [key, ht, convR_tmul, ← Algebra.commutes, mul_assoc, Algebra.smul_def]

theorem convL_mul (f : M →ₐ[R] A) (g : M →ₐ[R] Aᵐᵒᵖ) (s t : M ⊗[R] M) (c : R)
    (hs : convL f g s = algebraMap R A c) : convL f g (s * t) = c • convL f g t := by
  induction t with
  | zero => simp
  | add t₁ t₂ h₁ h₂ => rw [mul_add, map_add, h₁, h₂, map_add, smul_add]
  | tmul a b =>
    have key : ∀ s : M ⊗[R] M, convL f g (s * a ⊗ₜ b) = (g a).unop * convL f g s * f b := by
      intro s
      induction s with
      | zero => simp
      | add t₁ t₂ h₁ h₂ => rw [add_mul, map_add, h₁, h₂, map_add, mul_add, add_mul]
      | tmul a' b' =>
        rw [Algebra.TensorProduct.tmul_mul_tmul, convL_tmul, convL_tmul, map_mul, map_mul,
          MulOpposite.unop_mul]
        simp only [mul_assoc]
    rw [key, hs, convL_tmul, ← Algebra.commutes, mul_assoc, Algebra.smul_def]

/-- `Σ f(a₁) g(a₂) = ε(a)` holds for all `a` once it holds on generators. -/
theorem conv_right (f : M →ₐ[R] A) (g : M →ₐ[R] Aᵐᵒᵖ) (Δ : M →ₐ[R] M ⊗[R] M) (ε : M →ₐ[R] R)
    {G : Set M} (hG : Algebra.adjoin R G = ⊤)
    (h : ∀ a ∈ G, convR f g (Δ a) = algebraMap R A (ε a)) (a : M) :
    convR f g (Δ a) = algebraMap R A (ε a) := by
  have ha : a ∈ Algebra.adjoin R G := hG ▸ Algebra.mem_top
  induction ha using Algebra.adjoin_induction with
  | mem a ha => exact h a ha
  | algebraMap r =>
    rw [AlgHom.commutes, AlgHom.commutes, Algebra.algebraMap_eq_smul_one, map_smul,
      Algebra.TensorProduct.one_def, convR_tmul, map_one, map_one, MulOpposite.unop_one, mul_one,
      ← Algebra.algebraMap_eq_smul_one]
    rfl
  | add a b _ _ ha hb => rw [map_add, map_add, ha, hb, map_add, map_add]
  | mul a b _ _ ha hb =>
    rw [map_mul, convR_mul f g _ _ _ hb, ha, map_mul, map_mul, Algebra.smul_def, ← map_mul,
      mul_comm, map_mul]

/-- `Σ g(a₁) f(a₂) = ε(a)` holds for all `a` once it holds on generators. -/
theorem conv_left (f : M →ₐ[R] A) (g : M →ₐ[R] Aᵐᵒᵖ) (Δ : M →ₐ[R] M ⊗[R] M) (ε : M →ₐ[R] R)
    {G : Set M} (hG : Algebra.adjoin R G = ⊤)
    (h : ∀ a ∈ G, convL f g (Δ a) = algebraMap R A (ε a)) (a : M) :
    convL f g (Δ a) = algebraMap R A (ε a) := by
  have ha : a ∈ Algebra.adjoin R G := hG ▸ Algebra.mem_top
  induction ha using Algebra.adjoin_induction with
  | mem a ha => exact h a ha
  | algebraMap r =>
    rw [AlgHom.commutes, AlgHom.commutes, Algebra.algebraMap_eq_smul_one, map_smul,
      Algebra.TensorProduct.one_def, convL_tmul, map_one, map_one, MulOpposite.unop_one, mul_one,
      ← Algebra.algebraMap_eq_smul_one]
    rfl
  | add a b _ _ ha hb => rw [map_add, map_add, ha, hb, map_add, map_add]
  | mul a b _ _ ha hb =>
    rw [map_mul, convL_mul f g _ _ _ ha, hb, map_mul, map_mul, Algebra.smul_def]

theorem ite_eq_algebraMap (p : Prop) [Decidable p] :
    (if p then 1 else 0 : A) = algebraMap R A (if p then 1 else 0) := by
  split_ifs <;> simp

end Conv

namespace OqMat

variable {R : Type*} [CommRing R] {q : Rˣ}

theorem adjoin_x (n : ℕ) :
    Algebra.adjoin R (Set.range fun p : Fin n × Fin n => x R q n p.1 p.2) = ⊤ := by
  have hr : (Set.range fun p : Fin n × Fin n => x R q n p.1 p.2) =
      RingQuot.mkAlgHom R (Rel R q n) '' Set.range (FreeAlgebra.ι R) := by
    rw [← Set.range_comp]; rfl
  rw [hr, ← AlgHom.map_adjoin, FreeAlgebra.adjoin_range_ι, Algebra.map_top, AlgHom.range_eq_top]
  exact RingQuot.mkAlgHom_surjective R _

end OqMat

namespace OqSL3

open OqMat MulOpposite

variable {R : Type*} [CommRing R] {q : Rˣ}

theorem adjoin_u :
    Algebra.adjoin R (Set.range fun p : Fin 3 × Fin 3 => u (R := R) (q := q) p.1 p.2) = ⊤ := by
  have hr : (Set.range fun p : Fin 3 × Fin 3 => u (R := R) (q := q) p.1 p.2) =
      proj '' Set.range fun p : Fin 3 × Fin 3 => x R q 3 p.1 p.2 := by
    rw [← Set.range_comp]; rfl
  rw [hr, ← AlgHom.map_adjoin, adjoin_x, Algebra.map_top, AlgHom.range_eq_top]
  exact RingQuot.mkAlgHom_surjective R _

/-- The signed minors satisfy the FRT relations in the opposite algebra. -/
theorem cof_isFRT_op :
    IsFRT (R := R) (q := q) fun i j => op (v (R := R) (q := q) i j) where
  row h := by
    simp only [v, ← op_mul, ← map_mul, ← op_smul, ← map_smul, cof_row h]
  col h := by
    simp only [v, ← op_mul, ← map_mul, ← op_smul, ← map_smul, cof_col h]
  anti h h' := by simp only [v, ← op_mul, ← map_mul, cof_anti h h']
  diag h h' := by
    simp only [v, ← op_mul, ← map_mul, ← op_smul, ← map_smul, ← op_add, ← map_add, cof_diag h h']

/-- The anti-homomorphism `x_ij ↦ v_ij` out of `O_q(M₃)`. -/
noncomputable def antiHom : OqMat R q 3 →ₐ[R] (OqSL3 R q)ᵐᵒᵖ :=
  OqMat.lift (fun i j => op (v i j)) cof_isFRT_op

theorem antiHom_x (i j : Fin 3) : antiHom (x R q 3 i j) = op (v i j) := lift_x _ _ i j

theorem antiHom_conv (a : OqMat R q 3) :
    convR (proj (R := R) (q := q)) antiHom (Delta3 a) = algebraMap R _ (counit3 a) := by
  refine conv_right _ _ _ _ (adjoin_x 3) ?_ a
  rintro _ ⟨⟨i, j⟩, rfl⟩
  simp only [Delta3_x, map_sum, convR_tmul, antiHom_x, unop_op, counit3_x]
  exact (u_mul_v i j).trans (ite_eq_algebraMap _)

theorem antiHom_qdet3 : antiHom (R := R) (q := q) (qdet3 q) = 1 := by
  have h := antiHom_conv (R := R) (q := q) (qdet3 q)
  rw [Delta3_qdet3, convR_tmul, proj_qdet3, one_mul, counit3_qdet3, map_one] at h
  exact unop_injective h

/-- The antipode, as an algebra map into the opposite algebra. -/
noncomputable def antipodeOp : OqSL3 R q →ₐ[R] (OqSL3 R q)ᵐᵒᵖ := desc antiHom antiHom_qdet3

theorem antipodeOp_u (i j : Fin 3) :
    antipodeOp (u (R := R) (q := q) i j) = op (v i j) := by
  rw [antipodeOp, u, desc_proj, antiHom_x]

theorem algHom_ext {B : Type*} [Semiring B] [Algebra R B] {f g : OqSL3 R q →ₐ[R] B}
    (h : ∀ i j, f (u i j) = g (u i j)) : f = g :=
  AlgHom.ext_of_adjoin_eq_top adjoin_u (by rintro _ ⟨⟨i, j⟩, rfl⟩; exact h i j)

noncomputable instance : Bialgebra R (OqSL3 R q) :=
  Bialgebra.ofAlgHom comul counit
    (algHom_ext fun i j => by
      simp only [AlgHom.comp_apply, comul_u, map_sum, Algebra.TensorProduct.map_tmul, tmul_sum,
        sum_tmul, AlgHom.id_apply, AlgEquiv.coe_algHom, Algebra.TensorProduct.assoc_tmul]
      exact Finset.sum_comm)
    (algHom_ext fun i j => by
      simp [AlgHom.comp_apply, comul_u, counit_u, ite_tmul, Algebra.TensorProduct.lid_symm_apply])
    (algHom_ext fun i j => by
      simp [AlgHom.comp_apply, comul_u, counit_u, tmul_ite, Algebra.TensorProduct.rid_symm_apply])

noncomputable instance : HopfAlgebra R (OqSL3 R q) where
  antipode := (opLinearEquiv R).symm.toLinearMap ∘ₗ antipodeOp.toLinearMap
  mul_antipode_rTensor_comul := by
    ext a
    refine conv_left (AlgHom.id R _) antipodeOp comul counit adjoin_u ?_ a
    rintro _ ⟨⟨i, j⟩, rfl⟩
    simp only [comul_u, map_sum, convL_tmul, antipodeOp_u, unop_op, counit_u, AlgHom.id_apply]
    exact (v_mul_u i j).trans (ite_eq_algebraMap _)
  mul_antipode_lTensor_comul := by
    ext a
    refine conv_right (AlgHom.id R _) antipodeOp comul counit adjoin_u ?_ a
    rintro _ ⟨⟨i, j⟩, rfl⟩
    simp only [comul_u, map_sum, convR_tmul, antipodeOp_u, unop_op, counit_u, AlgHom.id_apply]
    exact (u_mul_v i j).trans (ite_eq_algebraMap _)

theorem antipode_u (i j : Fin 3) :
    HopfAlgebra.antipode R (u (R := R) (q := q) i j) = v i j :=
  congrArg unop (antipodeOp_u i j)

end OqSL3

namespace OqMat

variable {R : Type*} [CommRing R] {q : Rˣ}

/-- The transposed expansion, with weights: `Σ_a q^(2a) x_aj · cof_ia = δ_ij q^(2j) qdet3`. -/
theorem weighted_mul_cof (i j : Fin 3) :
    ∑ a : Fin 3, (q : R) ^ (2 * (a : ℕ)) • (x R q 3 a j * cof R q i a) =
      if i = j then (q : R) ^ (2 * (j : ℕ)) • qdet3 q else 0 := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  rw [Fin.sum_univ_three]
  fin_cases i <;> fin_cases j <;>
    simp only [cof, compl3, minor2, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
      Matrix.tail_cons, Fin.val_zero, Fin.val_one, Fin.val_two, Fin.reduceEq,
      if_true, if_false, qdet3, mul_sub, mul_smul_comm, mul_assoc] <;>
    simp (disch := decide) only [x_col_rev, x_anti_rev, x_diag_rev, x_col_revT,
      x_anti_revT, x_diag_revT, mul_sub, mul_smul_comm, mul_assoc, smul_sub, smul_smul] <;>
    match_scalars <;> first | ring1 | grind
end OqMat

namespace OqSL3

open OqMat MulOpposite

variable {R : Type*} [CommRing R] {q : Rˣ}

/-- `Σ_a q^(2(a-j)) u_aj · v_ia = δ_ij`. -/
theorem weighted_u_mul_v (i j : Fin 3) :
    ∑ a : Fin 3, ((q ^ (2 * ((a : ℤ) - (j : ℤ))) : Rˣ) : R) • (u (R := R) (q := q) a j * v i a) =
      if i = j then 1 else 0 := by
  have h := congrArg (fun y => ((q ^ (-(2 * (j : ℤ))) : Rˣ) : R) • proj y)
    (weighted_mul_cof (R := R) (q := q) i j)
  have e : ∀ n m : ℕ, ((q ^ (-(2 * (m : ℤ))) : Rˣ) : R) * (q : R) ^ (2 * n) =
      ((q ^ (2 * ((n : ℤ) - (m : ℤ))) : Rˣ) : R) := by
    intro n m
    rw [← Units.val_pow_eq_pow_val, ← Units.val_mul, ← zpow_natCast, ← zpow_add]
    congr 2
    push_cast
    ring
  simp only [map_sum, map_smul, map_mul, Finset.smul_sum, smul_smul, e] at h
  refine h.trans ?_
  split_ifs
  · rw [map_smul, proj_qdet3, smul_smul, e, sub_self, mul_zero, zpow_zero, Units.val_one, one_smul]
  · rw [map_zero, smul_zero]

theorem sum_v_mul_antipode_v (a b : Fin 3) :
    ∑ l, v (R := R) (q := q) l b * (antipodeOp (v a l)).unop = if a = b then 1 else 0 := by
  have h := congrArg (fun y => (antipodeOp (R := R) (q := q) y).unop) (v_mul_u a b)
  simp only [map_sum, map_mul, antipodeOp_u, Finset.unop_sum, unop_mul, unop_op] at h
  refine h.trans ?_
  split_ifs <;> simp

/-- The square of the antipode: `S²(u_ij) = q^(2(i-j)) u_ij`. -/
theorem antipode_antipode_u (i j : Fin 3) :
    HopfAlgebra.antipode R (HopfAlgebra.antipode R (u (R := R) (q := q) i j)) =
      ((q ^ (2 * ((i : ℤ) - (j : ℤ))) : Rˣ) : R) • u i j := by
  rw [antipode_u]
  change (antipodeOp (v i j)).unop = _
  calc (antipodeOp (v (R := R) (q := q) i j)).unop
      = ∑ l, (if l = j then 1 else 0) * (antipodeOp (v (R := R) (q := q) i l)).unop := by
        simp [ite_mul]
    _ = ∑ l, (∑ a : Fin 3, ((q ^ (2 * ((a : ℤ) - (j : ℤ))) : Rˣ) : R) •
          (u (R := R) (q := q) a j * v l a)) * (antipodeOp (v i l)).unop := by
        simp only [weighted_u_mul_v]
    _ = ∑ a : Fin 3, ((q ^ (2 * ((a : ℤ) - (j : ℤ))) : Rˣ) : R) •
          (u (R := R) (q := q) a j * ∑ l, v l a * (antipodeOp (v i l)).unop) := by
        simp only [Finset.sum_mul, Finset.mul_sum, Finset.smul_sum, smul_mul_assoc, mul_assoc]
        exact Finset.sum_comm
    _ = ((q ^ (2 * ((i : ℤ) - (j : ℤ))) : Rˣ) : R) • u i j := by
        simp [sum_v_mul_antipode_v, mul_ite, smul_ite]

end OqSL3

end QOU.AlgebraicSubstrate
