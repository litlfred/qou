import Mathlib.RingTheory.TensorProduct.Basic
import MathlibExt.QMat.GlGraded

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The functions on a quantum matrix as a tensor product of functions on columns, or on rows

`GrMod R q q⁻¹ I` are the graded modules over `U_q(𝔤𝔩)`, with their tensor product by the coproduct,
and `M.pow n = M ⊗ (M ⊗ (⋯ ⊗ 1))`.

* `rowMod_split`: the functions on `k × n` quantum matrices are, as a graded module over the
  `U_q(𝔤𝔩_k)` of the rows, the `n`-th tensor power of the functions on one column. The isomorphism
  is `p₁ ⊗ ⋯ ⊗ p_n ↦ c₁(p₁) ⋯ c_n(p_n)`.
* `colMod_split`: the same for the `U_q(𝔤𝔩_n)` of the columns, and the functions on one row.

*Proof.* The first column splits off as a module, because the action on a product is given by the
coproduct, and the action on a column does not depend on its place. The monomial basis shows that
the degrees agree. The second statement is the transpose of the first. ∎

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), Lemma 5.2, Theorem 5.4.
-/

set_option autoImplicit false

universe u

namespace QMat

open scoped TensorProduct

/-! ### Graded modules -/

/-- A graded module over `U_q(𝔤𝔩)`. -/
structure GrMod (R : Type u) [CommRing R] (q qi : R) (I : Type) [LinearOrder I] where
  /-- the elements -/
  carrier : Type u
  [acg : AddCommGroup carrier]
  [mod : Module R carrier]
  /-- the action -/
  act : UqGl R q qi I →ₐ[R] Module.End R carrier
  /-- the component of degree `d` -/
  gr : ℕ → Submodule R carrier

attribute [instance] GrMod.acg GrMod.mod

variable {R : Type u} [CommRing R] {q qi : R} {I J : Type} [LinearOrder I] [LinearOrder J]

/-- The scalars by which the generators act on constants. -/
def counitVal : GlGen I → R
  | .k _ => 1
  | .k' _ => 1
  | _ => 0

theorem isUqGl_counit : IsUqGl q qi (counitVal : GlGen I → R) where
  kk' _ := one_mul 1
  k'k _ := one_mul 1
  kk _ _ := rfl
  kd _ _ := mul_comm _ _
  dd _ _ := rfl
  ke _ _ := by simp [counitVal]
  kf _ _ := by simp [counitVal]
  de _ _ := by simp [counitVal]
  df _ _ := by simp [counitVal]
  ef _ := by simp [counitVal]
  ef_ne _ _ _ := by simp [counitVal]
  ee _ _ _ _ := by simp [counitVal]
  ff _ _ _ _ := by simp [counitVal]
  serre_e _ _ _ := by simp [counitVal, serre]
  serre_f _ _ _ := by simp [counitVal, serre]

/-- The counit. -/
noncomputable def counit : UqGl R q qi I →ₐ[R] R := UqGl.lift isUqGl_counit

namespace GrMod

/-- The constants. -/
noncomputable def unit : GrMod R q qi I where
  carrier := R
  act := (Algebra.lmul R R).comp counit
  gr d := if d = 0 then ⊤ else ⊥

/-- The tensor product, by the coproduct. -/
noncomputable def tensor (hq : q * qi = 1) (M N : GrMod R q qi I) : GrMod R q qi I where
  carrier := M.carrier ⊗[R] N.carrier
  act := (Module.endTensorEndAlgHom.comp (Algebra.TensorProduct.map M.act N.act)).comp
    (UqGl.comul hq)
  gr d := ⨆ p ∈ Finset.antidiagonal d, Submodule.map₂ (TensorProduct.mk R _ _) (M.gr p.1) (N.gr p.2)

/-- The tensor power. -/
noncomputable def pow (hq : q * qi = 1) (M : GrMod R q qi I) : ℕ → GrMod R q qi I
  | 0 => unit
  | n + 1 => tensor hq M (pow hq M n)

/-- The pure tensors `p₀ ⊗ (p₁ ⊗ ⋯)`. -/
noncomputable def pure (hq : q * qi = 1) (M : GrMod R q qi I) :
    ∀ {n : ℕ}, (Fin n → M.carrier) → (M.pow hq n).carrier
  | 0, _ => (1 : R)
  | n + 1, p => (p 0 ⊗ₜ[R] pure hq M (Fin.tail p) : M.carrier ⊗[R] (M.pow hq n).carrier)

/-- An isomorphism of graded modules. -/
structure Iso (M N : GrMod R q qi I) where
  /-- the linear isomorphism -/
  equiv : M.carrier ≃ₗ[R] N.carrier
  act_comm : ∀ u x, equiv (M.act u x) = N.act u (equiv x)
  map_gr : ∀ d, (M.gr d).map equiv.toLinearMap = N.gr d

namespace Iso

variable {M N P M' N' : GrMod R q qi I}

/-- The identity. -/
def refl (M : GrMod R q qi I) : Iso M M :=
  ⟨LinearEquiv.refl R _, fun _ _ => rfl, fun _ => Submodule.map_id _⟩

/-- The composition. -/
def trans (e : Iso M N) (f : Iso N P) : Iso M P where
  equiv := e.equiv.trans f.equiv
  act_comm u x := by
    rw [LinearEquiv.trans_apply, e.act_comm, f.act_comm]; rfl
  map_gr d := by
    rw [LinearEquiv.coe_trans, Submodule.map_comp, e.map_gr, f.map_gr]

/-- The inverse. -/
def symm (e : Iso M N) : Iso N M where
  equiv := e.equiv.symm
  act_comm u x := by
    rw [LinearEquiv.symm_apply_eq, e.act_comm, LinearEquiv.apply_symm_apply]
  map_gr d := by
    rw [← e.map_gr, ← Submodule.map_comp]
    exact (congrArg (fun f => Submodule.map f _) (LinearMap.ext e.equiv.symm_apply_apply)).trans
      (Submodule.map_id _)

variable (hq : q * qi = 1)

/-- Isomorphisms of the factors give an isomorphism of the tensor product. -/
noncomputable def tensor (e : Iso M N) (f : Iso M' N') : Iso (M.tensor hq M') (N.tensor hq N') where
  equiv := TensorProduct.congr e.equiv f.equiv
  act_comm u x := by
    change TensorProduct.congr e.equiv f.equiv
      (Module.endTensorEndAlgHom (Algebra.TensorProduct.map M.act M'.act (UqGl.comul hq u)) x) =
      Module.endTensorEndAlgHom (Algebra.TensorProduct.map N.act N'.act (UqGl.comul hq u))
        (TensorProduct.congr e.equiv f.equiv x)
    generalize UqGl.comul hq u = w
    induction w using TensorProduct.induction_on with
    | zero => simp only [map_zero, LinearMap.zero_apply]
    | add w w' h h' => simp only [map_add, LinearMap.add_apply, h, h']
    | tmul v v' =>
      induction x using TensorProduct.induction_on with
      | zero => simp only [map_zero]
      | add x y h h' => simp only [map_add, h, h']
      | tmul x y =>
        change e.equiv (M.act v x) ⊗ₜ[R] f.equiv (M'.act v' y) =
          N.act v (e.equiv x) ⊗ₜ[R] N'.act v' (f.equiv y)
        rw [e.act_comm, f.act_comm]
  map_gr d := by
    change (⨆ p ∈ Finset.antidiagonal d, Submodule.map₂ (TensorProduct.mk R _ _) (M.gr p.1)
      (M'.gr p.2)).map _ = ⨆ p ∈ Finset.antidiagonal d,
        Submodule.map₂ (TensorProduct.mk R _ _) (N.gr p.1) (N'.gr p.2)
    simp only [Submodule.map_iSup, Submodule.map_map₂, ← e.map_gr, ← f.map_gr,
      Submodule.map₂_map_map]
    rfl

/-- An isomorphism gives an isomorphism of the tensor powers. -/
noncomputable def pow (e : Iso M N) : ∀ n : ℕ, Iso (M.pow hq n) (N.pow hq n)
  | 0 => refl _
  | n + 1 => tensor hq e (pow e n)

theorem pow_pure (e : Iso M N) : ∀ {n : ℕ} (p : Fin n → M.carrier),
    (e.pow hq n).equiv (M.pure hq p) = N.pure hq fun j => e.equiv (p j)
  | 0, _ => rfl
  | _ + 1, p => congrArg (e.equiv (p 0) ⊗ₜ[R] ·) (pow_pure e (Fin.tail p))

end Iso

end GrMod

/-! ### The two actions -/

variable (hq : q * qi = 1)

variable (I J) in
/-- The functions on a quantum matrix, with the action of the rows. -/
noncomputable def rowMod : GrMod R q qi I where
  carrier := Alg R q qi I J
  act := rowAct I J hq
  gr := homog R q qi I J

variable (I J) in
/-- The functions on a quantum matrix, with the action of the columns. -/
noncomputable def colMod : GrMod R q qi J where
  carrier := Alg R q qi I J
  act := colAct I J hq
  gr := homog R q qi I J

variable (I J) in
/-- The transposition exchanges the two actions. -/
noncomputable def transposeIso : (colMod I J hq).Iso (rowMod J I hq) where
  equiv := (transpose R q qi I J hq).toLinearEquiv
  act_comm _ _ := (transpose R q qi I J hq).apply_symm_apply _
  map_gr d := transpose_homog hq d

/-- The action on the constants is given by the counit. -/
theorem rowAct_counit (u : UqGl R q qi I) (r : R) :
    rowAct I J hq u (algebraMap R _ r) = algebraMap R _ (counit u * r) := by
  let S : Subalgebra R (UqGl R q qi I) :=
    { carrier := {u | ∀ r, rowAct I J hq u (algebraMap R _ r) = algebraMap R _ (counit u * r)}
      mul_mem' := fun {a b} ha hb r => by
        rw [map_mul, Module.End.mul_apply, hb, ha, map_mul counit, mul_assoc]
      add_mem' := fun {a b} ha hb r => by
        rw [map_add, LinearMap.add_apply, hb, ha, map_add, add_mul, map_add]
      algebraMap_mem' := fun c r => by
        rw [AlgHom.commutes, Module.algebraMap_end_apply, AlgHom.commutes, Algebra.smul_def,
          ← map_mul]; rfl }
  refine UqGl.mem_of_gen S (fun x r => ?_) u r
  rw [Algebra.algebraMap_eq_smul_one, map_smul, rowAct_gen, rowOp_one, counit, UqGl.lift_gen,
    Algebra.algebraMap_eq_smul_one, mul_comm, mul_smul]
  cases x <;> simp only [counitVal, one_smul, zero_smul]

/-- A map of the columns is equivariant for the rows. -/
theorem rowAct_equivariant {K : Type} [LinearOrder K] (φ : Alg R q qi I J →ₐ[R] Alg R q qi I K)
    (f : J → K) (h : ∀ i j, φ (X R q qi i j) = X R q qi i (f j)) (u : UqGl R q qi I)
    (y : Alg R q qi I J) : rowAct I K hq u (φ y) = φ (rowAct I J hq u y) := by
  let S : Subalgebra R (UqGl R q qi I) :=
    { carrier := {u | ∀ y ∈ entries R q qi I J, rowAct I K hq u (φ y) = φ (rowAct I J hq u y)}
      mul_mem' := fun {a b} ha hb y hy => by
        rw [map_mul, map_mul, Module.End.mul_apply, hb y hy, ha _ (rowAct_entries hq b y hy)]; rfl
      add_mem' := fun {a b} ha hb y hy => by
        rw [map_add, map_add, LinearMap.add_apply, LinearMap.add_apply, ha y hy, hb y hy, map_add]
      algebraMap_mem' := fun c y _ => by
        rw [AlgHom.commutes, AlgHom.commutes, Module.algebraMap_end_apply,
          Module.algebraMap_end_apply, map_smul] }
  have h1 : ∀ u, u ∈ S := UqGl.mem_of_gen S fun x y hy => by
    induction hy using Submodule.span_induction with
    | mem y hy =>
      obtain ⟨⟨i, j⟩, rfl⟩ := hy
      rw [rowAct_gen, rowAct_gen]
      cases x <;> simp only [h, rowOp_k_X, rowOp_k'_X, rowOp_d_X, rowOp_e_X, rowOp_f_X, map_smul,
        apply_ite φ, map_zero]
    | zero => simp only [map_zero]
    | add a b _ _ ha hb => simp only [map_add, ha, hb]
    | smul r a _ ha => simp only [map_smul, ha]
  revert u
  refine induction (R := R) (q := q) (qi := qi) (p := fun y => ∀ u,
    rowAct I K hq u (φ y) = φ (rowAct I J hq u y)) ?_ ?_ ?_ ?_ y
  · intro u
    have h2 := rowAct_counit (J := K) hq u 1
    have h3 := rowAct_counit (J := J) hq u 1
    rw [map_one] at h2 h3
    rw [map_one, h2, h3, AlgHom.commutes]
  · intro c a h u; simp only [map_smul, h]
  · intro a b ha hb u; simp only [map_add, ha, hb]
  · intro i j a ha u
    rw [map_mul, ← LinearMap.mul'_apply (R := R) (A := Alg R q qi I K), rowAct_mul,
      ← LinearMap.mul'_apply (R := R) (A := Alg R q qi I J), rowAct_mul]
    generalize UqGl.comul hq u = w
    induction w using TensorProduct.induction_on with
    | zero => simp only [map_zero, LinearMap.zero_apply]
    | add w w' h h' => simp only [map_add, LinearMap.add_apply, h, h']
    | tmul v v' =>
      rw [rowAct₂_tmul, rowAct₂_tmul, LinearMap.mul'_apply, LinearMap.mul'_apply, map_mul, ha,
        h1 v _ (X_mem i j)]

/-- An algebra map which preserves the entries preserves the degree. -/
theorem map_homog {K : Type} [LinearOrder K] (φ : Alg R q qi I J →ₐ[R] Alg R q qi I K)
    (f : J → K) (h : ∀ i j, φ (X R q qi i j) = X R q qi i (f j)) (d : ℕ) {y : Alg R q qi I J}
    (hy : y ∈ homog R q qi I J d) : φ y ∈ homog R q qi I K d := by
  have h1 : (entries R q qi I J).map φ.toLinearMap ≤ entries R q qi I K := by
    rw [entries, Submodule.map_span_le]
    rintro _ ⟨⟨i, j⟩, rfl⟩
    exact (h i j).symm ▸ X_mem i (f j)
  have h2 := Submodule.map_pow (entries R q qi I J) φ d
  exact pow_le_pow_left' h1 d (h2 ▸ ⟨y, hy, rfl⟩)

theorem colMon_mem {k : ℕ} (a : Fin k → ℕ) :
    (colMon a : Col R q qi (Fin k)) ∈ homog R q qi (Fin k) Unit (∑ i, a i) :=
  prod_mem_homog _ _ fun i => Submodule.pow_mem_pow _ (X_mem i ()) _

/-- The first column splits off. -/
noncomputable def succIso (k n : ℕ) : ((rowMod (Fin k) Unit hq).tensor hq
    (rowMod (Fin k) (Fin n) hq)).Iso (rowMod (R := R) (q := q) (qi :=
        qi) (Fin k) (Fin (n + 1)) hq) where
  equiv := succEquiv hq n
  act_comm u x := by
    change succEquiv hq n (Module.endTensorEndAlgHom (Algebra.TensorProduct.map
      (rowAct (Fin k) Unit hq) (rowAct (Fin k) (Fin n) hq) (UqGl.comul hq u)) x) =
      rowAct (Fin k) (Fin (n + 1)) hq u (succEquiv hq n x)
    induction x using TensorProduct.induction_on with
    | zero => simp only [map_zero]
    | add x y h h' => simp only [map_add, h, h']
    | tmul p y =>
      rw [succEquiv_tmul, ← LinearMap.mul'_apply (R := R) (A := Alg R q qi (Fin k) (Fin (n + 1))),
        rowAct_mul]
      generalize UqGl.comul hq u = w
      induction w using TensorProduct.induction_on with
      | zero => simp only [map_zero, LinearMap.zero_apply]
      | add w w' h h' => simp only [map_add, LinearMap.add_apply, h, h']
      | tmul v v' =>
        rw [rowAct₂_tmul, LinearMap.mul'_apply,
          rowAct_equivariant hq _ (fun _ => 0) (fun i _ => colAt_cx i 0),
          rowAct_equivariant hq _ _ fun i j => relabel_X _ i j]
        exact succEquiv_tmul hq n _ _
  map_gr d := by
    change (⨆ p ∈ Finset.antidiagonal d, Submodule.map₂ (TensorProduct.mk R _ _)
      (homog R q qi (Fin k) Unit p.1) (homog R q qi (Fin k) (Fin n) p.2)).map _ =
        homog R q qi (Fin k) (Fin (n + 1)) d
    refine le_antisymm ?_ ?_
    · simp only [Submodule.map_iSup]
      refine iSup₂_le fun p hp => ?_
      rw [Submodule.map_le_iff_le_comap, Submodule.map₂_le]
      intro x hx y hy
      change succEquiv hq n (x ⊗ₜ y) ∈ homog R q qi (Fin k) (Fin (n + 1)) d
      rw [succEquiv_tmul, homog, ← Finset.mem_antidiagonal.1 hp, pow_add]
      exact Submodule.mul_mem_mul (map_homog _ (fun _ => 0) (fun i _ => colAt_cx i 0) _ hx)
        (map_homog _ _ (fun i j => relabel_X _ i j) _ hy)
    · rw [homog_eq_span hq, Submodule.span_le]
      rintro _ ⟨m, rfl, rfl⟩
      refine ⟨colMon (m 0) ⊗ₜ mon fun j => m j.succ, ?_, ?_⟩
      · refine Submodule.mem_iSup_of_mem (∑ i, m 0 i, ∑ j : Fin n, ∑ i, m j.succ i)
          (Submodule.mem_iSup_of_mem ?_ ?_)
        · rw [Finset.mem_antidiagonal, Fin.sum_univ_succ]
        · exact Submodule.apply_mem_map₂ _ (colMon_mem _) (mon_mem _)
      · change succEquiv hq n (_ ⊗ₜ _) = _
        rw [succEquiv_tmul, ← colProd_colMon, ← colProd_colMon, colProd_succ]

/-- Without columns only the constants remain. -/
noncomputable def zeroIso (k : ℕ) :
    GrMod.unit.Iso (rowMod (R := R) (q := q) (qi := qi) (Fin k) (Fin 0) hq) where
  equiv := emptyEquiv.toLinearEquiv
  act_comm u x := (rowAct_counit hq u x).symm
  map_gr d := by
    have h : entries R q qi (Fin k) (Fin 0) = ⊥ := by
      rw [entries, Submodule.span_eq_bot]
      rintro _ ⟨⟨_, j⟩, _⟩
      exact j.elim0
    change (if d = 0 then ⊤ else ⊥ : Submodule R R).map _ = homog R q qi (Fin k) (Fin 0) d
    rw [homog, h]
    split_ifs with hd
    · rw [hd, pow_zero, Submodule.map_top]
      refine (LinearMap.range_eq_top.2 (emptyEquiv (R := R) (q := q) (qi := qi) (I := Fin k)
        (J := Fin 0)).surjective).trans (eq_top_iff.2 fun x _ => ?_).symm
      obtain ⟨r, rfl⟩ := (emptyEquiv (R := R) (q := q) (qi := qi) (I := Fin k)
        (J := Fin 0)).surjective x
      exact Submodule.mem_one.2 ⟨r, rfl⟩
    · rw [Submodule.map_bot, ← Submodule.zero_eq_bot, zero_pow hd]

/-- The splitting into columns. -/
noncomputable def rowIso (k : ℕ) : ∀ n : ℕ, ((rowMod (Fin k) Unit hq).pow hq n).Iso
    (rowMod (R := R) (q := q) (qi := qi) (Fin k) (Fin n) hq)
  | 0 => zeroIso hq k
  | n + 1 => ((GrMod.Iso.refl _).tensor hq (rowIso k n)).trans (succIso hq k n)

/-- **The splitting into columns** is `p₁ ⊗ ⋯ ⊗ p_n ↦ c₁(p₁) ⋯ c_n(p_n)`. -/
theorem rowIso_pure (k : ℕ) : ∀ {n : ℕ} (p : Fin n → Col R q qi (Fin k)),
    (rowIso hq k n).equiv ((rowMod (Fin k) Unit hq).pure hq p) = colProd p
  | 0, _ => map_one (emptyEquiv (R := R) (q := q) (qi := qi) (I := Fin k) (J := Fin 0))
  | n + 1, p => by
    change succEquiv hq n (p 0 ⊗ₜ (rowIso hq k n).equiv
      ((rowMod (Fin k) Unit hq).pure hq (Fin.tail p))) = _
    rw [rowIso_pure k, succEquiv_tmul, colProd_succ]
    rfl

/-- The functions on one row, at the place `i`. -/
noncomputable def rowAt (i : I) : Alg R q qi Unit J →ₐ[R] Alg R q qi I J :=
  ((transpose R q qi I J hq).symm.toAlgHom.comp (colAt R q qi J i)).comp
    (transpose R q qi Unit J hq).toAlgHom

theorem rowAt_X (i : I) (j : J) : rowAt hq i (X R q qi () j) = X R q qi i j := by
  change (transpose R q qi I J hq).symm (colAt R q qi J i (transpose R q qi Unit J hq _)) = _
  rw [transpose_X]
  exact (congrArg _ (colAt_cx j i)).trans (transpose_symm_X hq i j)

/-- The splitting into rows. -/
noncomputable def colIso (n k : ℕ) : ((colMod Unit (Fin n) hq).pow hq k).Iso
    (colMod (R := R) (q := q) (qi := qi) (Fin k) (Fin n) hq) :=
  (((transposeIso Unit (Fin n) hq).pow hq k).trans (rowIso hq n k)).trans
    (transposeIso (Fin k) (Fin n) hq).symm

/-- **The splitting into rows** is `q₁ ⊗ ⋯ ⊗ q_k ↦ r₁(q₁) ⋯ r_k(q_k)`. -/
theorem colIso_pure (n k : ℕ) (p : Fin k → Alg R q qi Unit (Fin n)) :
    (colIso hq n k).equiv ((colMod Unit (Fin n) hq).pure hq p) =
      (List.ofFn fun i => rowAt hq i (p i)).prod := by
  change (transpose R q qi (Fin k) (Fin n) hq).symm ((rowIso hq n k).equiv
    (((transposeIso Unit (Fin n) hq).pow hq k).equiv ((colMod Unit (Fin n) hq).pure hq p))) = _
  rw [GrMod.Iso.pow_pure]
  refine (congrArg _ (rowIso_pure hq n _)).trans ?_
  rw [colProd, map_list_prod, List.map_ofFn]
  rfl

end QMat
