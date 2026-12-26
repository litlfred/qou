import MathlibExt.QuantumExterior.Grading
import Mathlib.LinearAlgebra.PiTensorProduct

/-!
# The quantum exterior algebra as a tensor product of its columns

The ordered product of the columns is an isomorphism `(QExt q n 1)^{⊗m} ≅ QExt q n m` (`colEquiv`),
where `QExt q n 1` is the quantum exterior algebra of `R^n`. It carries the iterated coproduct of the
quantum group of the row index to its action on `QExt q n m` (`rowOp_colEquiv`, `rowK_colEquiv`).
The weight space `k` of the column index is the image of the tensor product of the parts of degrees
`k₁, …, k_m` of the columns (`weight_part_eq`). This is part (4) of Theorem 4.2.2 of
Cautis–Kamnitzer–Morrison.

## Base ring (§7c)

Every commutative ring with a unit `q`.

-- Ref: [cautis-kamnitzer-morrison2014] §4.2.
-/

set_option autoImplicit false

namespace MathlibExt.QuantumExterior

open scoped TensorProduct
open PiTensorProduct

variable {R : Type*} [CommRing R] {q : Rˣ} {n m : ℕ}

/-- The inclusion of the column `j`. -/
noncomputable def colHom (j : Fin m) : QExt q n 1 →ₐ[R] QExt q n m :=
  lift (isQExt_gen.comp (f := fun _ => j) fun a b h =>
    absurd h (by rw [Subsingleton.elim a b]; exact lt_irrefl _))

@[simp] theorem colHom_gen (j : Fin m) (i : Fin n) (c : Fin 1) :
    colHom j (gen q i c) = gen q i j := by simp [colHom]

theorem incl_colHom (j : Fin m) (y : QExt q n 1) : incl (colHom j y) = colHom j.castSucc y := by
  suffices H : (incl (q := q) (n := n) (m := m)).comp (colHom j) = colHom j.castSucc from
    DFunLike.congr_fun H y
  exact algHom_ext fun i c => by simp

theorem last_eq (y : QExt q n 1) : last (m := m) y = colHom (Fin.last m) y := by
  suffices H : last (q := q) (n := n) (m := m) = colHom (Fin.last m) from DFunLike.congr_fun H y
  exact algHom_ext fun i c => by simp

/-- The ordered product of the columns. -/
noncomputable def colProd (y : Fin m → QExt q n 1) : QExt q n m :=
  (List.ofFn fun j => colHom j (y j)).prod

theorem colProd_succ (y : Fin (m + 1) → QExt q n 1) :
    colProd y = incl (colProd fun j => y j.castSucc) * last (y (Fin.last m)) := by
  rw [colProd, List.ofFn_succ', List.concat_eq_append, List.prod_append, List.prod_singleton,
    colProd, map_list_prod, List.map_ofFn, last_eq]
  congr 3
  funext j
  exact (incl_colHom j _).symm

/-- The split of the last tensor factor. -/
noncomputable def snocEquiv (M : Type*) [AddCommGroup M] [Module R M] (m : ℕ) :
    (⨂[R] _ : Fin (m + 1), M) ≃ₗ[R] (⨂[R] _ : Fin m, M) ⊗[R] M :=
  ((reindex R (fun _ => M) (finSumFinEquiv (m := m) (n := 1)).symm).trans
    (tmulEquiv R M).symm).trans
    (TensorProduct.congr (LinearEquiv.refl R _) (subsingletonEquiv 0))

theorem snocEquiv_tprod {M : Type*} [AddCommGroup M] [Module R M] (y : Fin (m + 1) → M) :
    snocEquiv (R := R) M m (tprod R y) = (tprod R fun j => y j.castSucc) ⊗ₜ y (Fin.last m) := by
  simp only [snocEquiv, LinearEquiv.trans_apply]
  erw [reindex_tprod]
  rw [tmulEquiv_symm_apply, TensorProduct.congr_tmul, subsingletonEquiv_apply_tprod]
  rfl

variable (q n) in
/-- **`(Λ_q R^n)^{⊗m} ≅ Λ_q(R^n ⊗ R^m)`**, the ordered product of the columns. -/
noncomputable def colEquiv : ∀ m : ℕ, (⨂[R] _ : Fin m, QExt q n 1) ≃ₗ[R] QExt q n m
  | 0 => (isEmptyEquiv (Fin 0)).trans (zeroEquiv q n).symm.toLinearEquiv
  | m + 1 => (snocEquiv (QExt q n 1) m).trans
      ((TensorProduct.congr (colEquiv m) (LinearEquiv.refl R _)).trans mulEquiv)

theorem colEquiv_tprod : ∀ {m : ℕ} (y : Fin m → QExt q n 1), colEquiv q n m (tprod R y) = colProd y
  | 0, y => by
    simp [colEquiv, colProd]
  | m + 1, y => by
    rw [colEquiv, LinearEquiv.trans_apply, LinearEquiv.trans_apply, snocEquiv_tprod,
      TensorProduct.congr_tmul, colEquiv_tprod, mulEquiv_tmul, colProd_succ]
    rfl

/-! ## The quantum group of the row index -/

theorem rowK_colHom (c : Fin n → R) (j : Fin m) (y : QExt q n 1) :
    rowK c (colHom j y) = colHom j (rowK c y) := by
  suffices H : (rowK (q := q) c).comp (colHom j) = (colHom j).comp (rowK c) from
    DFunLike.congr_fun H y
  exact algHom_ext fun i c => by simp

theorem rowOp_colHom (μ : Move n) (j : Fin m) (y : QExt q n 1) :
    rowOp μ (colHom j y) = colHom j (rowOp μ y) := by
  induction y using QuantumExterior.induction with
  | hs r => simp [Algebra.algebraMap_eq_smul_one]
  | hg i c => simp [apply_ite (colHom (q := q) (n := n) j)]
  | hm a b ha hb => simp only [map_mul, rowOp_mul, ha, hb, rowK_colHom, map_add]
  | ha a b ha hb => simp only [map_add, ha, hb]

/-- **The iterated coproduct** `Σ_j 1 ⊗ ⋯ ⊗ X ⊗ K ⊗ ⋯ ⊗ K` of a Chevalley operator. -/
noncomputable def coprodOp (μ : Move n) (m : ℕ) : Module.End R (⨂[R] _ : Fin m, QExt q n 1) :=
  ∑ j, PiTensorProduct.map fun l => if l < j then LinearMap.id else if l = j then rowOp μ else
    (rowK (μ.wt q)).toLinearMap

theorem rowOp_colProd (μ : Move n) : ∀ {m : ℕ} (y : Fin m → QExt q n 1), rowOp μ (colProd y)
    = ∑ j, colProd fun l => (if l < j then LinearMap.id else if l = j then rowOp μ else
      (rowK (μ.wt q)).toLinearMap : Module.End R (QExt q n 1)) (y l)
  | 0, y => by simp [colProd]
  | m + 1, y => by
    have hi : ∀ a : QExt q n m, rowOp μ (incl a) = incl (rowOp μ a) := by
      intro a
      have hK : ∀ b : QExt q n m, rowK (μ.wt q) (incl b) = incl (rowK (μ.wt q) b) := fun b => by
        suffices H : (rowK (q := q) (μ.wt q)).comp incl = incl.comp (rowK (μ.wt q)) from
          DFunLike.congr_fun H b
        exact algHom_ext fun i c => by simp
      induction a using QuantumExterior.induction with
      | hs r => simp [Algebra.algebraMap_eq_smul_one]
      | hg i c => simp [apply_ite (incl (q := q) (n := n) (m := m))]
      | hm a b ha hb => simp only [map_mul, rowOp_mul, ha, hb, hK, map_add]
      | ha a b ha hb => simp only [map_add, ha, hb]
    rw [colProd_succ, rowOp_mul, hi, rowOp_colProd μ, Fin.sum_univ_castSucc]
    refine (add_comm _ _).trans (congrArg₂ (· + ·) ?_ ?_)
    · rw [map_sum, Finset.sum_mul]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [colProd_succ, if_neg (Fin.castSucc_lt_last j).not_gt, if_neg (Fin.castSucc_lt_last j).ne',
        last_eq, last_eq, rowK_colHom]
      simp only [Fin.castSucc_lt_castSucc_iff, Fin.castSucc_inj]
      rfl
    · rw [colProd_succ, if_neg (lt_irrefl _), if_pos rfl, last_eq, last_eq, rowOp_colHom]
      simp only [Fin.castSucc_lt_last, if_true, LinearMap.id_apply]

/-- **The isomorphism is one of modules for the quantum group of the row index**: Chevalley
operators. -/
theorem rowOp_colEquiv (μ : Move n) (w : ⨂[R] _ : Fin m, QExt q n 1) :
    rowOp μ (colEquiv q n m w) = colEquiv q n m (coprodOp μ m w) := by
  suffices H : rowOp μ ∘ₗ (colEquiv q n m).toLinearMap
      = (colEquiv q n m).toLinearMap ∘ₗ coprodOp μ m from LinearMap.congr_fun H w
  refine PiTensorProduct.ext (MultilinearMap.ext fun y => ?_)
  change rowOp μ (colEquiv q n m (tprod R y)) = colEquiv q n m (coprodOp μ m (tprod R y))
  rw [colEquiv_tprod, rowOp_colProd, coprodOp, LinearMap.sum_apply, map_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [map_tprod, colEquiv_tprod]

/-- The Cartan operators. -/
theorem rowK_colEquiv (c : Fin n → R) (w : ⨂[R] _ : Fin m, QExt q n 1) :
    rowK c (colEquiv q n m w)
      = colEquiv q n m (PiTensorProduct.map (fun _ => (rowK c).toLinearMap) w) := by
  suffices H : (rowK c).toLinearMap ∘ₗ (colEquiv q n m).toLinearMap = (colEquiv q n m).toLinearMap ∘ₗ
      PiTensorProduct.map (fun _ => (rowK c).toLinearMap) from LinearMap.congr_fun H w
  refine PiTensorProduct.ext (MultilinearMap.ext fun y => ?_)
  change rowK c (colEquiv q n m (tprod R y))
    = colEquiv q n m (PiTensorProduct.map (fun _ => (rowK c).toLinearMap) (tprod R y))
  rw [map_tprod, colEquiv_tprod, colEquiv_tprod, colProd, colProd, map_list_prod, List.map_ofFn]
  congr 2
  funext j
  exact rowK_colHom c j (y j)

/-! ## Weight spaces of the column index -/

/-- Every element is the sum of its homogeneous components. -/
theorem sum_comp {G : Type*} [AddCommMonoid G] (d : Fin m → G) (a : QExt q n m) :
    ∃ A : Finset G, a = ∑ g ∈ A, comp d g a := by
  refine ⟨(degHom d a).coeff.support, ?_⟩
  let S : AddMonoidAlgebra (QExt q n m) G →ₗ[R] QExt q n m :=
    (Finsupp.lsum R fun _ => LinearMap.id) ∘ₗ (AddMonoidAlgebra.coeffLinearEquiv (R := R)).toLinearMap
  have h : S ∘ₗ (degHom d).toLinearMap = LinearMap.id := by
    refine LinearMap.ext fun a => ?_
    have ha : a ∈ Submodule.span R {a : QExt q n m | ∃ (K : ℕ) (g : Fin K → _), a = letters q g} := by
      rw [span_letters]; trivial
    refine LinearMap.eqOn_span (f := S ∘ₗ (degHom d).toLinearMap) (g := LinearMap.id) ?_ ha
    rintro _ ⟨K, g, rfl⟩
    change S (degHom d (letters q g)) = letters q g
    rw [mem_part.1 (letters_mem d g)]
    exact Finsupp.sum_single_index (h := fun _ => (LinearMap.id : Module.End R (QExt q n m)))
      (map_zero _)
  exact (LinearMap.congr_fun h a).symm

/-- The degree of the column `j`: the `j`-th unit vector. -/
def unitDeg (j : Fin m) : Fin m → ℕ := Pi.single j 1

/-- The column algebra is graded by word length. -/
def oneDeg (_ : Fin 1) : ℕ := 1

theorem colHom_mem (j : Fin m) {k : ℕ} {y : QExt q n 1} (hy : y ∈ part q n oneDeg k) :
    colHom j y ∈ part q n unitDeg (Pi.single j k) := by
  refine Submodule.span_le (p := (part q n unitDeg (Pi.single j k)).comap
    (colHom (q := q) (n := n) j).toLinearMap).2 ?_ (part_le_span oneDeg k hy)
  rintro _ ⟨K, g, hg, rfl⟩
  have e : colHom j (letters q g) = letters q fun k => ((g k).1, j) := by
    rw [letters, map_list_prod, List.map_ofFn, letters]
    congr 2
    funext k
    exact colHom_gen j _ _
  rw [SetLike.mem_coe, Submodule.mem_comap, AlgHom.toLinearMap_apply, e]
  have h := letters_mem (q := q) (unitDeg (m := m)) fun k => ((g k).1, j)
  have hk : K = k := by simpa [oneDeg] using hg
  have e2 : ∑ _k : Fin K, unitDeg j = (Pi.single j k : Fin m → ℕ) := by
    funext l
    by_cases hl : l = j
    · subst hl; simp [unitDeg, hk]
    · simp [unitDeg, hl]
  rwa [e2] at h

theorem colProd_mem {k : Fin m → ℕ} {y : Fin m → QExt q n 1}
    (hy : ∀ j, y j ∈ part q n oneDeg (k j)) : colProd y ∈ part q n unitDeg k := by
  have key : ∀ (l : List (Fin m)), (l.map fun j => colHom j (y j)).prod
      ∈ part q n unitDeg (l.map fun j => Pi.single j (k j)).sum := by
    intro l
    induction l with
    | nil => simpa using one_mem_part (q := q) (n := n) unitDeg
    | cons a l ih =>
      rw [List.map_cons, List.map_cons, List.prod_cons, List.sum_cons]
      exact mul_mem_part (colHom_mem a (hy a)) ih
  have h := key (List.finRange m)
  rw [← List.ofFn_eq_map, ← List.ofFn_eq_map, List.sum_ofFn, Finset.univ_sum_single] at h
  exact h

variable (q n) in
/-- The tensor product of the parts of degrees `k₁, …, k_m` of the columns, as a submodule. -/
noncomputable def colPart (k : Fin m → ℕ) : Submodule R (⨂[R] _ : Fin m, QExt q n 1) :=
  LinearMap.range (PiTensorProduct.map fun j => (part q n oneDeg (k j)).subtype)

theorem tprod_mem_colPart {k : Fin m → ℕ} {y : Fin m → QExt q n 1}
    (hy : ∀ j, y j ∈ part q n oneDeg (k j)) : tprod R y ∈ colPart q n k :=
  ⟨tprod R fun j => ⟨y j, hy j⟩, by rw [map_tprod]; rfl⟩

/-- The tensor product of the parts embeds, because each part is a direct summand. -/
theorem colPart_injective (k : Fin m → ℕ) : Function.Injective
    (PiTensorProduct.map fun j => (part q n oneDeg (k j)).subtype) := by
  refine Function.LeftInverse.injective
    (g := PiTensorProduct.map fun j => (comp oneDeg (k j)).codRestrict _ (comp_mem oneDeg (k j))) fun x => ?_
  rw [← LinearMap.comp_apply, ← PiTensorProduct.map_comp]
  have : (fun j => (comp oneDeg (k j)).codRestrict _ (comp_mem oneDeg (k j)) ∘ₗ
      (part q n oneDeg (k j)).subtype) = fun j => LinearMap.id := by
    funext j
    refine LinearMap.ext fun a => Subtype.ext ?_
    change comp oneDeg (k j) (a : QExt q n 1) = a
    rw [comp_of_mem a.2, if_pos rfl]
  rw [this, PiTensorProduct.map_id, LinearMap.id_apply]

theorem map_colPart_le (k : Fin m → ℕ) :
    (colPart q n k).map (colEquiv q n m).toLinearMap ≤ part q n unitDeg k := by
  rw [Submodule.map_le_iff_le_comap, colPart]
  rintro _ ⟨x, rfl⟩
  induction x using PiTensorProduct.induction_on with
  | smul_tprod r y =>
    rw [map_smul, map_tprod]
    refine Submodule.smul_mem _ r ?_
    rw [Submodule.mem_comap, LinearEquiv.coe_coe, colEquiv_tprod]
    exact colProd_mem fun j => (y j).2
  | add x y hx hy => rw [map_add]; exact Submodule.add_mem _ hx hy

/-- **The weight space `k` of the column index is `Λ^{k₁} ⊗ ⋯ ⊗ Λ^{k_m}`.** -/
theorem weight_part_eq (k : Fin m → ℕ) :
    (colPart q n k).map (colEquiv q n m).toLinearMap = part q n unitDeg k := by
  refine le_antisymm (map_colPart_le k) fun a ha => ?_
  have key : ∀ x : ⨂[R] _ : Fin m, QExt q n 1, comp unitDeg k (colEquiv q n m x) ∈
      (colPart q n k).map (colEquiv q n m).toLinearMap := by
    intro x
    induction x using PiTensorProduct.induction_on with
    | smul_tprod r y =>
      rw [map_smul, map_smul]
      refine Submodule.smul_mem _ r ?_
      choose A hA using fun j => sum_comp oneDeg (y j)
      have e : tprod R y = ∑ r ∈ Fintype.piFinset A,
          tprod R fun j => comp oneDeg (r j) (y j) := by
        conv_lhs => rw [show y = fun j => ∑ g ∈ A j, comp oneDeg g (y j) from funext hA]
        exact MultilinearMap.map_sum_finset _ _ _
      rw [e, map_sum, map_sum]
      refine Submodule.sum_mem _ fun r _ => ?_
      have hr := tprod_mem_colPart (q := q) (n := n) (k := r) fun j => comp_mem oneDeg (r j) (y j)
      have hr' : colEquiv q n m (tprod R fun j => comp oneDeg (r j) (y j)) ∈ part q n unitDeg r :=
        map_colPart_le r (Submodule.mem_map_of_mem hr)
      rw [comp_of_mem hr']
      split_ifs with h
      · rw [← h]; exact Submodule.mem_map_of_mem hr
      · exact Submodule.zero_mem _
    | add x y hx hy => rw [map_add, map_add]; exact Submodule.add_mem _ hx hy
  have := key ((colEquiv q n m).symm a)
  rwa [LinearEquiv.apply_symm_apply, comp_of_mem ha, if_pos rfl] at this

end MathlibExt.QuantumExterior
