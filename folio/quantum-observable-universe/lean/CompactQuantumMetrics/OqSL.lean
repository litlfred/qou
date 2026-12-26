import CompactQuantumMetrics.OqMatCofactor
import MathlibExt.BialgebraConvolution

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `O_q(SL_n)` is a Hopf algebra, for every `n`

`OqSL R q n` is the quotient of `O_q(M_n)` by the relation `qdet = 1`, over a commutative ring `R`
with a unit `q`. The coproduct and the counit descend because the quantum determinant is group-like.
The antipode sends `x_ij` to the cofactor `(-q)^(i-j) minor(j^c, i^c)`:

* the inverse of an array with the FRT relations has the FRT relations in the opposite algebra
  (`isFRT_op_of_inverse`), so the cofactors define an anti-homomorphism;
* the antipode identities hold on generators by the Laplace expansion, hence everywhere.

On the top power of the quantum exterior algebra the coaction of `O_q(SL_n)` is trivial
(`slCoaction_top`): this is the quantum volume form.
-/

namespace QOU.AlgebraicSubstrate.OqMat

open scoped TensorProduct
open QExterior MulOpposite

variable {R : Type*} [CommRing R] {q : Rˣ} {n : ℕ}

theorem sum_sum_sum_sum_comm {M : Type*} [AddCommMonoid M] (F : Fin n → Fin n → Fin n → Fin n → M) :
    ∑ a, ∑ b, ∑ s, ∑ t, F a b s t = ∑ s, ∑ t, ∑ a, ∑ b, F a b s t := by
  rw [Finset.sum_congr rfl fun a _ => Finset.sum_comm (f := fun b s => ∑ t, F a b s t),
    Finset.sum_comm (f := fun a s => ∑ b, ∑ t, F a b s t)]
  refine Finset.sum_congr rfl fun s _ => ?_
  rw [Finset.sum_congr rfl fun a _ => Finset.sum_comm (f := fun b t => F a b s t)]
  exact Finset.sum_comm

section Inverse

variable {B : Type*} [Ring B] [Algebra R B]

/-- The inverse of an array with the FRT relations has the FRT relations in the opposite
algebra. -/
theorem isFRT_op_of_inverse {y c : Fin n → Fin n → B} (hy : IsFRT (R := R) (q := q) y)
    (h1 : ∀ i k, ∑ j, y i j * c j k = if i = k then 1 else 0)
    (h2 : ∀ i k, ∑ j, c i j * y j k = if i = k then 1 else 0) :
    IsFRT (R := R) (q := q) fun i j => op (c i j) := by
  rw [isFRT_iff] at hy ⊢
  intro j l i k
  -- contraction on the right
  have hr : ∀ a b i k, ∑ s, ∑ t, (y a s * y b t) * (c t k * c s i) =
      if b = k then (if a = i then 1 else 0) else 0 := fun a b i k => by
    have : ∀ s, ∑ t, (y a s * y b t) * (c t k * c s i) =
        y a s * ((∑ t, y b t * c t k) * c s i) := fun s => by
      simp only [Finset.sum_mul, Finset.mul_sum, mul_assoc]
    simp only [this, h1]
    simp only [ite_mul, one_mul, zero_mul, mul_ite, mul_zero, Finset.sum_ite_irrel,
      Finset.sum_const_zero, h1]
  -- contraction on the left
  have hl : ∀ j l s t, ∑ a, ∑ b, (c l b * c j a) * (y a s * y b t) =
      if j = s then (if l = t then 1 else 0) else 0 := fun j l s t => by
    rw [Finset.sum_comm]
    have : ∀ b, ∑ a, (c l b * c j a) * (y a s * y b t) =
        c l b * ((∑ a, c j a * y a s) * y b t) := fun b => by
      simp only [Finset.sum_mul, Finset.mul_sum, mul_assoc]
    simp only [this, h2]
    simp only [ite_mul, one_mul, zero_mul, mul_ite, mul_zero, Finset.sum_ite_irrel,
      Finset.sum_const_zero, h2]
  apply unop_injective
  simp only [unop_add, unop_smul, unop_mul, unop_op]
  -- the relations of `y`, multiplied by inverses on both sides
  have key : ∑ a, ∑ b, (c l b * c j a) * (∑ s, ∑ t, (braidDiag q a b • (y a s * y b t) +
        braidSwap R a b • (y b s * y a t)) * (c t k * c s i)) =
      ∑ s, ∑ t, (∑ a, ∑ b, (c l b * c j a) * (braidDiag q s t • (y a s * y b t) +
        braidSwap R s t • (y a t * y b s))) * (c t k * c s i) := by
    simp only [Finset.mul_sum, Finset.sum_mul]
    rw [sum_sum_sum_sum_comm]
    refine Finset.sum_congr rfl fun s _ => Finset.sum_congr rfl fun t _ =>
      Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
    rw [hy a b s t]; simp only [mul_assoc]
  have hL : ∀ a b, ∑ s, ∑ t, (braidDiag q a b • (y a s * y b t) +
      braidSwap R a b • (y b s * y a t)) * (c t k * c s i) =
      braidDiag q a b • (if b = k then (if a = i then (1 : B) else 0) else 0) +
      braidSwap R a b • (if a = k then (if b = i then (1 : B) else 0) else 0) := fun a b => by
    rw [← hr a b i k, ← hr b a i k]
    simp only [add_mul, smul_mul_assoc, Finset.sum_add_distrib, Finset.smul_sum]
  have hR : ∀ s t, ∑ a, ∑ b, (c l b * c j a) * (braidDiag q s t • (y a s * y b t) +
      braidSwap R s t • (y a t * y b s)) =
      braidDiag q s t • (if j = s then (if l = t then (1 : B) else 0) else 0) +
      braidSwap R s t • (if j = t then (if l = s then (1 : B) else 0) else 0) := fun s t => by
    rw [← hl j l s t, ← hl j l t s]
    simp only [mul_add, mul_smul_comm, Finset.sum_add_distrib, Finset.smul_sum]
  simp only [hL, hR] at key
  simp only [mul_add, add_mul, Finset.sum_add_distrib, mul_smul_comm, smul_mul_assoc, mul_ite,
    ite_mul, mul_one, one_mul, mul_zero, zero_mul, smul_ite, smul_zero, Finset.sum_ite_eq,
    Finset.sum_ite_eq', Finset.mem_univ, if_true, Finset.sum_ite_irrel, Finset.sum_const_zero]
    at key
  rw [braidSwap_comm k i, braidSwap_comm l j] at key
  exact key.symm

end Inverse

/-! ### The algebra -/

variable (R q n) in
/-- The relation `qdet = 1`. -/
inductive DetRel : OqMat R q n → OqMat R q n → Prop
  | det : DetRel (qdet R q n) 1

variable (R q n) in
/-- The coordinate algebra `O_q(SL_n)`. -/
def OqSL : Type _ := RingQuot (DetRel R q n)

noncomputable instance : Ring (OqSL R q n) := inferInstanceAs (Ring (RingQuot (DetRel R q n)))

noncomputable instance : Algebra R (OqSL R q n) :=
  inferInstanceAs (Algebra R (RingQuot (DetRel R q n)))

variable (R q n) in
/-- The quotient map `O_q(M_n) → O_q(SL_n)`. -/
noncomputable def toSL : OqMat R q n →ₐ[R] OqSL R q n := RingQuot.mkAlgHom R _

variable (R q n) in
/-- The generators of `O_q(SL_n)`. -/
noncomputable def slx (i j : Fin n) : OqSL R q n := toSL R q n (x R q n i j)

theorem toSL_surjective : Function.Surjective (toSL R q n) := RingQuot.mkAlgHom_surjective R _

@[simp] theorem toSL_qdet : toSL R q n (qdet R q n) = 1 := by
  exact (RingQuot.mkAlgHom_rel R DetRel.det).trans (map_one _)

theorem isFRT_slx : IsFRT (R := R) (q := q) (slx R q n) := (isFRT_x R q n).map (toSL R q n)

theorem det_slx : minor q (slx R q n) Finset.univ Finset.univ = 1 :=
  (minor_map (toSL R q n) (x R q n) _ _).symm.trans toSL_qdet

section Lift

variable {B : Type*} [Semiring B] [Algebra R B]

/-- An algebra map on `O_q(M_n)` with `qdet ↦ 1` descends. -/
noncomputable def slLift (f : OqMat R q n →ₐ[R] B) (hf : f (qdet R q n) = 1) :
    OqSL R q n →ₐ[R] B :=
  RingQuot.liftAlgHom R ⟨f, fun _ _ h => by cases h; rw [hf, map_one]⟩

@[simp] theorem slLift_toSL (f : OqMat R q n →ₐ[R] B) (hf : f (qdet R q n) = 1)
    (a : OqMat R q n) : slLift f hf (toSL R q n a) = f a :=
  RingQuot.liftAlgHom_mkAlgHom_apply R _ _ a

@[ext] theorem slHom_ext {f g : OqSL R q n →ₐ[R] B}
    (h : ∀ i j, f (slx R q n i j) = g (slx R q n i j)) : f = g :=
  RingQuot.ringQuot_ext' R f g (algHom_ext h)

end Lift

/-! ### The bialgebra -/

variable (R q n) in
/-- The coproduct of `O_q(SL_n)`. -/
noncomputable def slComul : OqSL R q n →ₐ[R] OqSL R q n ⊗[R] OqSL R q n :=
  slLift ((Algebra.TensorProduct.map (toSL R q n) (toSL R q n)).comp (comulHom R q n)) (by
    rw [AlgHom.comp_apply, show comulHom R q n (qdet R q n) = _ from comul_qdet,
      Algebra.TensorProduct.map_tmul, toSL_qdet, Algebra.TensorProduct.one_def])

variable (R q n) in
/-- The counit of `O_q(SL_n)`. -/
noncomputable def slCounit : OqSL R q n →ₐ[R] R := slLift (counitHom R q n) counit_qdet

@[simp] theorem slComul_x (i j : Fin n) :
    slComul R q n (slx R q n i j) = ∑ k, slx R q n i k ⊗ₜ slx R q n k j := by
  rw [slComul, slx, slLift_toSL, AlgHom.comp_apply, comulHom_x, map_sum]
  rfl

@[simp] theorem slCounit_x (i j : Fin n) :
    slCounit R q n (slx R q n i j) = if i = j then 1 else 0 := by
  rw [slCounit, slx, slLift_toSL, counitHom_x]

noncomputable instance instBialgebraSL : Bialgebra R (OqSL R q n) :=
  Bialgebra.ofAlgHom (slComul R q n) (slCounit R q n)
    (by
      refine slHom_ext fun i j => ?_
      simp only [AlgHom.comp_apply, slComul_x, map_sum, Algebra.TensorProduct.map_tmul,
        TensorProduct.sum_tmul, TensorProduct.tmul_sum, AlgHom.coe_id, id_eq, AlgEquiv.coe_algHom,
        Algebra.TensorProduct.assoc_tmul]
      exact Finset.sum_comm)
    (by
      refine slHom_ext fun i j => ?_
      simp [TensorProduct.ite_tmul])
    (by
      refine slHom_ext fun i j => ?_
      simp [TensorProduct.tmul_ite])

/-! ### The antipode -/

/-- The cofactors are the inverse of the generating array. -/
theorem slx_mul_cofactor (i k : Fin n) :
    ∑ j, slx R q n i j * cofactor q (slx R q n) j k = if i = k then 1 else 0 := by
  rw [mul_cofactor isFRT_slx, det_slx]

theorem cofactor_mul_slx (i k : Fin n) :
    ∑ j, cofactor q (slx R q n) i j * slx R q n j k = if i = k then 1 else 0 := by
  rw [cofactor_mul isFRT_slx, det_slx]

variable (R q n) in
/-- The antipode, before the relation `qdet = 1`. -/
noncomputable def preAntipode : OqMat R q n →ₐ[R] (OqSL R q n)ᵐᵒᵖ :=
  lift _ (isFRT_op_of_inverse isFRT_slx slx_mul_cofactor cofactor_mul_slx)

theorem preAntipode_x (i j : Fin n) :
    preAntipode R q n (x R q n i j) = op (cofactor q (slx R q n) i j) := lift_x _ _ i j

variable (R q n) in
theorem adjoin_x :
    Algebra.adjoin R (Set.range fun p : Fin n × Fin n => x R q n p.1 p.2) = ⊤ := by
  rw [eq_top_iff]
  rintro a -
  obtain ⟨a, rfl⟩ := RingQuot.mkAlgHom_surjective R (Rel R q n) a
  induction a using FreeAlgebra.induction with
  | grade0 r => rw [AlgHom.commutes]; exact Subalgebra.algebraMap_mem _ r
  | grade1 p => exact Algebra.subset_adjoin ⟨p, rfl⟩
  | mul a b ha hb => rw [map_mul]; exact mul_mem ha hb
  | add a b ha hb => rw [map_add]; exact add_mem ha hb

variable (R q n) in
theorem adjoin_slx :
    Algebra.adjoin R (Set.range fun p : Fin n × Fin n => slx R q n p.1 p.2) = ⊤ := by
  have h := congrArg (Subalgebra.map (toSL R q n)) (adjoin_x R q n)
  rw [AlgHom.map_adjoin, Algebra.map_top, (AlgHom.range_eq_top _).2 toSL_surjective,
    ← Set.range_comp] at h
  exact h

theorem preAntipode_qdet : preAntipode R q n (qdet R q n) = 1 := by
  have h := Bialgebra.convLeft_eq (toSL R q n) (preAntipode R q n) (adjoin_x R q n) (by
    rintro _ ⟨⟨i, j⟩, rfl⟩
    simp only [comul_x, map_sum, Bialgebra.convLeft_tmul, preAntipode_x, unop_op]
    rw [counit_x]
    refine (cofactor_mul_slx i j).trans ?_
    split_ifs <;> simp) (qdet R q n)
  rw [comul_qdet, Bialgebra.convLeft_tmul, toSL_qdet, mul_one, counit_qdet, map_one] at h
  exact unop_injective h

variable (R q n) in
/-- The antipode of `O_q(SL_n)`, as a map to the opposite algebra. -/
noncomputable def slAntipode : OqSL R q n →ₐ[R] (OqSL R q n)ᵐᵒᵖ :=
  slLift (preAntipode R q n) preAntipode_qdet

theorem slAntipode_x (i j : Fin n) :
    slAntipode R q n (slx R q n i j) = op (cofactor q (slx R q n) i j) := by
  rw [slAntipode, slx, slLift_toSL, preAntipode_x]

theorem sl_comul_x (i j : Fin n) :
    Coalgebra.comul (R := R) (slx R q n i j) = ∑ k, slx R q n i k ⊗ₜ[R] slx R q n k j :=
  slComul_x i j

theorem sl_counit_x (i j : Fin n) :
    Coalgebra.counit (R := R) (slx R q n i j) = if i = j then 1 else 0 := slCounit_x i j

/-- **`O_q(SL_n)` is a Hopf algebra**, for every `n`, over every commutative ring and for every
unit `q`. -/
noncomputable instance instHopfAlgebraSL : HopfAlgebra R (OqSL R q n) :=
  HopfAlgebra.ofAdjoin (adjoin_slx R q n) (slAntipode R q n)
    (by
      rintro _ ⟨⟨i, j⟩, rfl⟩
      simp only [sl_comul_x, map_sum, Bialgebra.convLeft_tmul, slAntipode_x, unop_op,
        AlgHom.coe_id, id_eq]
      rw [sl_counit_x, cofactor_mul_slx]
      split_ifs <;> simp)
    (by
      rintro _ ⟨⟨i, j⟩, rfl⟩
      simp only [sl_comul_x, map_sum, Bialgebra.convRight_tmul, slAntipode_x, unop_op,
        AlgHom.coe_id, id_eq]
      rw [sl_counit_x, slx_mul_cofactor]
      split_ifs <;> simp)

/-- The antipode sends a generator to its cofactor. -/
theorem antipode_slx (i j : Fin n) : HopfAlgebra.antipode R (slx R q n i j) =
    cofactor q (slx R q n) i j := congrArg unop (slAntipode_x i j)

/-! ### The quantum volume form -/

variable (R q n) in
/-- The coaction of `O_q(SL_n)` on the quantum exterior algebra. -/
noncomputable def slCoaction : Ext R q n →ₐ[R] OqSL R q n ⊗[R] Ext R q n := coact isFRT_slx

@[simp] theorem slCoaction_gen (i : Fin n) : slCoaction R q n (gen R (-(q : R)) i) =
    ∑ j, slx R q n i j ⊗ₜ[R] gen R (-(q : R)) j :=
  lift_gen _ (isQExterior_coactArray isFRT_slx) i

/-- **The quantum volume form is invariant**: `O_q(SL_n)` coacts trivially on the top exterior
power of its standard comodule. -/
theorem slCoaction_top : slCoaction R q n (basis (Fin n) R (-(q : R)) Finset.univ) =
    1 ⊗ₜ[R] basis (Fin n) R (-(q : R)) Finset.univ := by
  rw [slCoaction, coact_basis, Finset.sum_eq_single Finset.univ, det_slx]
  · intro J _ hJ
    rw [minor_eq_zero isFRT_slx, TensorProduct.zero_tmul]
    rw [Finset.card_univ]
    exact fun h => hJ (Finset.eq_univ_of_card J h.symm)
  · simp

/-- The coaction is coassociative. -/
theorem slCoaction_coassoc : ((Algebra.TensorProduct.assoc R R R (OqSL R q n) (OqSL R q n) (Ext R q n)).toAlgHom.comp
    (Algebra.TensorProduct.map (Bialgebra.comulAlgHom R (OqSL R q n)) (AlgHom.id R _))).comp
      (slCoaction R q n) =
    (Algebra.TensorProduct.map (AlgHom.id R _) (slCoaction R q n)).comp (slCoaction R q n) := by
  refine QExterior.algHom_ext fun i => ?_
  simp only [AlgHom.comp_apply, slCoaction_gen, map_sum, Algebra.TensorProduct.map_tmul,
    Bialgebra.comulAlgHom_apply, sl_comul_x, TensorProduct.sum_tmul, TensorProduct.tmul_sum,
    AlgHom.coe_id, id_eq, AlgEquiv.coe_algHom, Algebra.TensorProduct.assoc_tmul]
  exact Finset.sum_comm

/-- The coaction is counital. -/
theorem slCoaction_counit : ((Algebra.TensorProduct.lid R (Ext R q n)).toAlgHom.comp
    (Algebra.TensorProduct.map (Bialgebra.counitAlgHom R (OqSL R q n)) (AlgHom.id R _))).comp
      (slCoaction R q n) = AlgHom.id R (Ext R q n) := by
  refine QExterior.algHom_ext fun i => ?_
  simp [sl_counit_x]

end QOU.AlgebraicSubstrate.OqMat
