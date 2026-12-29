import MathlibExt.QuantumExterior.Action
import MathlibExt.QuantumExterior.Flat
import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic
import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.RingTheory.TensorProduct.Maps

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Base change of the quantum exterior algebra, and the case `q = 1`

* `baseChange`: `S ⊗_R QExt q n m ≃ QExt q_S n m` for every `R`-algebra `S`, where `q_S` is the image
  of `q`. With `S = R / (q - 1)` the right-hand side is the algebra at `q = 1`.
* `toExterior`: `QExt 1 n m` is the exterior algebra of `R^n ⊗ R^m`, with `z_{ij} ↦ e_i ⊗ e_j`.
* `toExterior_derivation`: an operator that satisfies the product rule and acts on the generators by
  `f` corresponds to `v_1 ∧ ⋯ ∧ v_K ↦ ∑_k v_1 ∧ ⋯ ∧ f v_k ∧ ⋯ ∧ v_K`.

## Base ring (§7c)

Every commutative ring.

-- Ref: [cautis-kamnitzer-morrison2014] Theorem 4.2.2 (1).
-/

set_option autoImplicit false

namespace MathlibExt.QuantumExterior

open Finset
open scoped TensorProduct

variable {R : Type*} [CommRing R] {n m : ℕ}

/-! ## Base change -/

section BaseChange

variable (S : Type*) [CommRing S] [Algebra R S] (q : Rˣ)

/-- The image of `q`. -/
abbrev unitMap : Sˣ := Units.map (algebraMap R S).toMonoidHom q

theorem coe_unitMap : ((unitMap S q : Sˣ) : S) = algebraMap R S q := rfl

theorem coe_unitMap_inv : (((unitMap S q)⁻¹ : Sˣ) : S) = algebraMap R S ((q⁻¹ : Rˣ) : R) := rfl

theorem isQExt_tensor : IsQExt (unitMap S q)
    fun (i : Fin n) (j : Fin m) => ((1 : S) ⊗ₜ[R] gen q i j : S ⊗[R] QExt q n m) := by
  have h := isQExt_gen (q := q) (n := n) (m := m)
  have hs : ∀ (r : R) (a : QExt q n m),
      algebraMap R S r • ((1 : S) ⊗ₜ[R] a) = (1 : S) ⊗ₜ[R] (r • a) := fun r a => by
    rw [algebraMap_smul, TensorProduct.tmul_smul]
  constructor
  · intro i j; rw [Algebra.TensorProduct.tmul_mul_tmul, h.sq, TensorProduct.tmul_zero]
  · intro i l j hil
    rw [Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, h.col j hil,
      coe_unitMap, ← map_neg, mul_one, hs]
  · intro i j p hjp
    rw [Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, h.row i hjp,
      coe_unitMap, ← map_neg, mul_one, hs]
  · intro i l j p hil hjp
    rw [Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, h.comm hil hjp,
      TensorProduct.tmul_neg]
  · intro i l j p hil hjp
    simp only [Algebra.TensorProduct.tmul_mul_tmul]
    rw [h.cross hil hjp, coe_unitMap, coe_unitMap_inv, ← map_sub, mul_one, hs,
      TensorProduct.tmul_add, TensorProduct.tmul_neg]

/-- An array over `S` with the parameter `q_S` is one over `R` with the parameter `q`. -/
theorem IsQExt.restrict {A : Type*} [Ring A] [Algebra S A] [Algebra R A] [IsScalarTower R S A]
    {z : Fin n → Fin m → A} (h : IsQExt (unitMap S q) z) : IsQExt q z := by
  have hs : ∀ (r : R) (a : A), algebraMap R S r • a = r • a := fun r a => algebraMap_smul S r a
  constructor
  · exact h.sq
  · intro i l j hil; rw [h.col j hil, coe_unitMap, ← map_neg, hs]
  · intro i j p hjp; rw [h.row i hjp, coe_unitMap, ← map_neg, hs]
  · exact h.comm
  · intro i l j p hil hjp
    rw [h.cross hil hjp, coe_unitMap, coe_unitMap_inv, ← map_sub, hs]

variable (n m) in
/-- **The quantum exterior algebra commutes with base change.** -/
noncomputable def baseChange : S ⊗[R] QExt q n m ≃ₐ[S] QExt (unitMap S q) n m :=
  letI : Algebra R (QExt (unitMap S q) n m) := Algebra.compHom _ (algebraMap R S)
  haveI : IsScalarTower R S (QExt (unitMap S q) n m) := .of_algebraMap_eq fun _ => rfl
  AlgEquiv.ofAlgHom
    (Algebra.TensorProduct.lift (Algebra.ofId S _)
      (lift (isQExt_gen (q := unitMap S q) (n := n) (m := m)).restrict)
      fun s a => Algebra.commutes s _)
    (lift (isQExt_tensor S q))
    (algHom_ext fun i j => by first | (change Algebra.ofId S _ 1 * _ = _; simp) | (change lift _ (Algebra.ofId S _ 1 * _) = _; simp) | (change _ = Algebra.TensorProduct.lift _ _ _ (Algebra.ofId S _ 1 * _); simp) | simp [Algebra.TensorProduct.lift_tmul] | (refine (Algebra.TensorProduct.lift_tmul _ _ _ _ _).trans ?_; simp) | (rw [Algebra.TensorProduct.lift_tmul]; simp) | (simp only [Algebra.TensorProduct.lift_tmul, map_one, one_mul]; simp))
    (Algebra.TensorProduct.ext (Subsingleton.elim _ _) (algHom_ext fun i j => by first | (change Algebra.ofId S _ 1 * _ = _; simp) | (change lift _ (Algebra.ofId S _ 1 * _) = _; simp) | (change _ = Algebra.TensorProduct.lift _ _ _ (Algebra.ofId S _ 1 * _); simp) | simp [Algebra.TensorProduct.lift_tmul] | (refine (Algebra.TensorProduct.lift_tmul _ _ _ _ _).trans ?_; simp) | (rw [Algebra.TensorProduct.lift_tmul]; simp) | (simp only [Algebra.TensorProduct.lift_tmul, map_one, one_mul]; simp)))

theorem baseChange_symm_gen (i : Fin n) (j : Fin m) :
    (baseChange n m S q).symm (gen (unitMap S q) i j) = (1 : S) ⊗ₜ[R] gen q i j :=
  lift_gen (isQExt_tensor S q) i j

@[simp] theorem baseChange_gen (i : Fin n) (j : Fin m) :
    baseChange n m S q ((1 : S) ⊗ₜ[R] gen q i j) = gen (unitMap S q) i j := by
  rw [← baseChange_symm_gen, AlgEquiv.apply_symm_apply]

theorem baseChange_one_tmul_smul (r : R) (a : QExt q n m) :
    baseChange n m S q ((1 : S) ⊗ₜ[R] (r • a))
      = algebraMap R S r • baseChange n m S q ((1 : S) ⊗ₜ[R] a) := by
  rw [← map_smul, algebraMap_smul, TensorProduct.tmul_smul]

theorem baseChange_one_tmul_mul (a b : QExt q n m) :
    baseChange n m S q ((1 : S) ⊗ₜ[R] (a * b))
      = baseChange n m S q ((1 : S) ⊗ₜ[R] a) * baseChange n m S q ((1 : S) ⊗ₜ[R] b) := by
  rw [← map_mul, Algebra.TensorProduct.tmul_mul_tmul, one_mul]

/-- Base change carries the Cartan operators to the Cartan operators. -/
theorem baseChange_rowK (w : Fin n → R) (a : QExt q n m) :
    baseChange n m S q ((1 : S) ⊗ₜ[R] rowK w a)
      = rowK (fun x => algebraMap R S (w x)) (baseChange n m S q ((1 : S) ⊗ₜ[R] a)) := by
  induction a using QuantumExterior.induction with
  | hs r =>
    rw [Algebra.algebraMap_eq_smul_one, map_smul, map_one, baseChange_one_tmul_smul,
      ← Algebra.TensorProduct.one_def, map_one, map_smul, map_one]
  | hg i j =>
    rw [rowK_gen, baseChange_one_tmul_smul, baseChange_gen, rowK_gen]
  | hm a b ha hb => rw [map_mul, baseChange_one_tmul_mul, ha, hb, baseChange_one_tmul_mul, map_mul]
  | ha a b ha hb =>
    rw [map_add, TensorProduct.tmul_add, map_add, ha, hb, TensorProduct.tmul_add, map_add, map_add]

theorem Move.wt_map (μ : Move n) :
    (fun x => algebraMap R S (μ.wt q x)) = μ.wt (unitMap S q) := by
  funext x
  simp only [Move.wt, QuantumExterior.wt]
  split_ifs
  · rfl
  · rfl
  · exact map_one _

/-- Base change carries the Chevalley operators to the Chevalley operators. -/
theorem baseChange_rowOp (μ : Move n) (a : QExt q n m) :
    baseChange n m S q ((1 : S) ⊗ₜ[R] rowOp μ a)
      = rowOp μ (baseChange n m S q ((1 : S) ⊗ₜ[R] a)) := by
  induction a using QuantumExterior.induction with
  | hs r =>
    rw [Algebra.algebraMap_eq_smul_one, map_smul, rowOp_one, smul_zero, TensorProduct.tmul_zero,
      map_zero, baseChange_one_tmul_smul, ← Algebra.TensorProduct.one_def, map_one, map_smul,
      rowOp_one, smul_zero]
  | hg i j =>
    rw [rowOp_gen, baseChange_gen, rowOp_gen]
    split_ifs
    · exact baseChange_gen S q _ _
    · rw [TensorProduct.tmul_zero, map_zero]
  | hm a b ha hb =>
    rw [rowOp_mul, TensorProduct.tmul_add, map_add, baseChange_one_tmul_mul, baseChange_one_tmul_mul,
      ha, hb, baseChange_rowK, Move.wt_map, baseChange_one_tmul_mul, rowOp_mul]
  | ha a b ha hb =>
    rw [map_add, TensorProduct.tmul_add, map_add, ha, hb, TensorProduct.tmul_add, map_add, map_add]

end BaseChange

/-! ## The case `q = 1` -/

section One

variable {A : Type*} [Ring A] [Algebra R A]

/-- At `q = 1` any two generators anticommute. -/
theorem IsQExt.anticomm {z : Fin n → Fin m → A} (h : IsQExt (1 : Rˣ) z) (i l : Fin n)
    (j p : Fin m) : z i j * z l p + z l p * z i j = 0 := by
  have key : ∀ (i l : Fin n) (j p : Fin m), i < l → z i j * z l p + z l p * z i j = 0 := by
    intro i l j p hil
    rcases lt_trichotomy j p with hjp | rfl | hjp
    · rw [h.comm hil hjp, neg_add_cancel]
    · rw [h.col j hil, Units.val_one, neg_one_smul, neg_add_cancel]
    · rw [h.cross hil hjp, inv_one, sub_self, zero_smul, add_zero, neg_add_cancel]
  rcases lt_trichotomy i l with hil | rfl | hil
  · exact key i l j p hil
  · rcases lt_trichotomy j p with hjp | rfl | hjp
    · rw [h.row i hjp, Units.val_one, neg_one_smul, neg_add_cancel]
    · rw [h.sq, add_zero]
    · rw [add_comm, h.row i hjp, Units.val_one, neg_one_smul, neg_add_cancel]
  · rw [add_comm]; exact key l i p j hil

/-- A combination of anticommuting elements of square zero has square zero. -/
theorem sq_sum_eq_zero {X : Type*} [DecidableEq X] (s : Finset X) (z : X → A) (c : X → R)
    (h2 : ∀ x, z x * z x = 0) (h : ∀ x y, z x * z y + z y * z x = 0) :
    (∑ x ∈ s, c x • z x) * ∑ x ∈ s, c x • z x = 0 := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    have h1 : z a * (∑ x ∈ s, c x • z x) + (∑ x ∈ s, c x • z x) * z a = 0 := by
      rw [mul_sum, sum_mul, ← sum_add_distrib]
      refine sum_eq_zero fun x _ => ?_
      rw [mul_smul_comm, smul_mul_assoc, ← smul_add, h, smul_zero]
    rw [sum_insert ha, add_mul, mul_add, mul_add, ih, add_zero, smul_mul_smul_comm, h2, smul_zero,
      zero_add, smul_mul_assoc, mul_smul_comm, ← smul_add, h1, smul_zero]

/-- The basis `e_i ⊗ e_j` of `R^n ⊗ R^m`. -/
noncomputable def tensorBasis (R : Type*) [CommRing R] (n m : ℕ) :
    Module.Basis (Fin n × Fin m) R ((Fin n → R) ⊗[R] (Fin m → R)) :=
  (Pi.basisFun R (Fin n)).tensorProduct (Pi.basisFun R (Fin m))

theorem tensorBasis_apply (p : Fin n × Fin m) :
    tensorBasis R n m p = Pi.single p.1 1 ⊗ₜ Pi.single p.2 1 := by
  rw [tensorBasis, Module.Basis.tensorProduct_apply, Pi.basisFun_apply, Pi.basisFun_apply]

theorem isQExt_exterior : IsQExt (1 : Rˣ) fun (i : Fin n) (j : Fin m) =>
    ExteriorAlgebra.ι R (tensorBasis R n m (i, j)) := by
  have h : ∀ x y : (Fin n → R) ⊗[R] (Fin m → R),
      ExteriorAlgebra.ι R x * ExteriorAlgebra.ι R y
        = -(ExteriorAlgebra.ι R y * ExteriorAlgebra.ι R x) := fun x y =>
    eq_neg_of_add_eq_zero_left (ExteriorAlgebra.ι_add_mul_swap x y)
  constructor
  · intro i j; exact ExteriorAlgebra.ι_sq_zero _
  · intro i l j _; rw [Units.val_one, neg_one_smul]; exact h _ _
  · intro i j p _; rw [Units.val_one, neg_one_smul]; exact h _ _
  · intro i l j p _ _; exact h _ _
  · intro i l j p _ _
    rw [inv_one, sub_self, zero_smul, add_zero]; exact h _ _

variable (R n m) in
/-- The span of the generators at `q = 1`. -/
noncomputable def genMap : (Fin n → R) ⊗[R] (Fin m → R) →ₗ[R] QExt (1 : Rˣ) n m :=
  (tensorBasis R n m).constr R fun p => gen 1 p.1 p.2

@[simp] theorem genMap_basis (p : Fin n × Fin m) :
    genMap R n m (tensorBasis R n m p) = gen 1 p.1 p.2 := Module.Basis.constr_basis _ _ _ _

theorem genMap_sq (v : (Fin n → R) ⊗[R] (Fin m → R)) : genMap R n m v * genMap R n m v = 0 := by
  have h := isQExt_gen (R := R) (q := 1) (n := n) (m := m)
  rw [genMap, Module.Basis.constr_apply_fintype]
  exact sq_sum_eq_zero _ (fun p : Fin n × Fin m => gen (1 : Rˣ) p.1 p.2) _ (fun p => h.sq _ _)
    fun p p' => h.anticomm _ _ _ _

variable (R n m) in
/-- **At `q = 1` the quantum exterior algebra is the exterior algebra of `R^n ⊗ R^m`.** -/
noncomputable def toExterior :
    QExt (1 : Rˣ) n m ≃ₐ[R] ExteriorAlgebra R ((Fin n → R) ⊗[R] (Fin m → R)) :=
  AlgEquiv.ofAlgHom (lift isQExt_exterior) (ExteriorAlgebra.lift R ⟨genMap R n m, genMap_sq⟩)
    (ExteriorAlgebra.hom_ext ((tensorBasis R n m).ext fun p => by
      simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, AlgHom.comp_apply,
        ExteriorAlgebra.lift_ι_apply, genMap_basis, lift_gen, AlgHom.id_apply]))
    (algHom_ext fun i j => by
      rw [AlgHom.comp_apply, lift_gen, ExteriorAlgebra.lift_ι_apply, genMap_basis, AlgHom.id_apply])

@[simp] theorem toExterior_gen (i : Fin n) (j : Fin m) :
    toExterior R n m (gen 1 i j) = ExteriorAlgebra.ι R (Pi.single i 1 ⊗ₜ Pi.single j 1) := by
  rw [← tensorBasis_apply (i, j)]
  exact lift_gen isQExt_exterior i j

theorem toExterior_genMap (v : (Fin n → R) ⊗[R] (Fin m → R)) :
    toExterior R n m (genMap R n m v) = ExteriorAlgebra.ι R v := by
  rw [← AlgEquiv.eq_symm_apply]
  exact (ExteriorAlgebra.lift_ι_apply R _ genMap_sq v).symm

/-- **An operator with the product rule acts on a product of vectors by the sum over the factors.** -/
theorem toExterior_derivation (D : Module.End R (QExt (1 : Rˣ) n m))
    (f : Module.End R ((Fin n → R) ⊗[R] (Fin m → R))) (h1 : D 1 = 0)
    (hD : ∀ a b, D (a * b) = a * D b + D a * b)
    (hf : ∀ i j, toExterior R n m (D (gen 1 i j))
      = ExteriorAlgebra.ι R (f (Pi.single i 1 ⊗ₜ Pi.single j 1)))
    {K : ℕ} (v : Fin K → (Fin n → R) ⊗[R] (Fin m → R)) :
    toExterior R n m (D ((toExterior R n m).symm (ExteriorAlgebra.ιMulti R K v)))
      = ∑ k, ExteriorAlgebra.ιMulti R K (Function.update v k (f (v k))) := by
  have hι : ∀ v, toExterior R n m (D (genMap R n m v)) = ExteriorAlgebra.ι R (f v) := by
    intro v
    suffices H : (toExterior R n m).toLinearMap ∘ₗ D ∘ₗ genMap R n m = ExteriorAlgebra.ι R ∘ₗ f from
      LinearMap.congr_fun H v
    refine (tensorBasis R n m).ext fun p => ?_
    rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply, genMap_basis,
      tensorBasis_apply]
    exact hf p.1 p.2
  have hs : ∀ v, (toExterior R n m).symm (ExteriorAlgebra.ι R v) = genMap R n m v := fun v => by
    rw [AlgEquiv.symm_apply_eq, toExterior_genMap]
  induction K with
  | zero => simp [h1]
  | succ K ih =>
    rw [ExteriorAlgebra.ιMulti_succ_apply, map_mul, hs, hD, map_add, map_mul, map_mul, hι, ih,
      toExterior_genMap, AlgEquiv.apply_symm_apply, Fin.sum_univ_succ, add_comm]
    congr 1
    · rw [ExteriorAlgebra.ιMulti_succ_apply, Function.update_self]
      congr 2
    · rw [mul_sum]
      refine sum_congr rfl fun k _ => ?_
      rw [ExteriorAlgebra.ιMulti_succ_apply, Function.update_of_ne (Fin.succ_ne_zero k).symm]
      congr 2
      funext l
      simp only [Matrix.vecTail, Function.comp_apply, Function.update_apply, Fin.succ_inj]

/-- An algebra map that scales the generators is the exterior power of the map on the vectors. -/
theorem toExterior_map (D : QExt (1 : Rˣ) n m →ₐ[R] QExt (1 : Rˣ) n m)
    (f : Module.End R ((Fin n → R) ⊗[R] (Fin m → R)))
    (hf : ∀ i j, toExterior R n m (D (gen 1 i j))
      = ExteriorAlgebra.ι R (f (Pi.single i 1 ⊗ₜ Pi.single j 1))) (a : QExt (1 : Rˣ) n m) :
    toExterior R n m (D a) = ExteriorAlgebra.map f (toExterior R n m a) := by
  suffices H : (toExterior R n m).toAlgHom.comp D
      = (ExteriorAlgebra.map f).comp (toExterior R n m).toAlgHom from AlgHom.congr_fun H a
  refine algHom_ext fun i j => ?_
  change toExterior R n m (D (gen 1 i j)) = ExteriorAlgebra.map f (toExterior R n m (gen 1 i j))
  rw [hf, toExterior_gen, ExteriorAlgebra.map_apply_ι]

end One

end MathlibExt.QuantumExterior
