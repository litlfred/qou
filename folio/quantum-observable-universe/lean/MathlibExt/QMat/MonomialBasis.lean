import Mathlib.Algebra.Polynomial.Basis
import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.Algebra.Polynomial.AlgebraMap
import MathlibExt.QMat.SplitColumn

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The basis of ordered monomials of a quantum matrix algebra

* `colAt`: the functions on one column, at the place `j`.
* `basisOfCol`: a basis of the functions on one column gives the basis
  `c_0(b_{m 0}) c_1(b_{m 1}) ⋯` of `Alg R q q⁻¹ I (Fin n)`.
* `colBasis`: the monomials `X_0^{a 0} X_1^{a 1} ⋯` are a basis of the functions on one column.
* `monBasis`: **the monomials `Π_j Π_i X_ij^{m j i}`, ordered by columns, are a basis**
  (Parshall–Wang) of `Alg R q q⁻¹ (Fin k) (Fin n)`.

*Proof.* The first column splits off (`colEquiv`). This is the induction step for `basisOfCol`. A
column is the transpose of a row, and a row is a matrix with columns of length one. The functions on
one entry are the polynomials in one variable. ∎

No torsion or genericity assumption is needed: `R` is any commutative ring.

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 5.1.
-/

set_option autoImplicit false

namespace QMat

open scoped TensorProduct

variable {R : Type*} [CommRing R] {q qi : R} {I J K : Type*} [LinearOrder I] [LinearOrder J]
  [LinearOrder K]

/-! ### Relabelling the columns -/

variable (R q qi I) in
/-- An order embedding of the columns gives an algebra map. -/
noncomputable def relabel (f : J ↪o K) : Alg R q qi I J →ₐ[R] Alg R q qi I K :=
  lift (Y := fun i j => X R q qi i (f j)) fun i k j l => by
    simpa only [f.injective.eq_iff, f.lt_iff_lt] using
      isQMat_X (R := R) (q := q) (qi := qi) i k (f j) (f l)

theorem relabel_X (f : J ↪o K) (i : I) (j : J) :
    relabel R q qi I f (X R q qi i j) = X R q qi i (f j) := lift_X _ _ _

variable (R q qi I) in
/-- An order isomorphism of the columns gives an isomorphism. -/
noncomputable def relabelEquiv (f : J ≃o K) : Alg R q qi I J ≃ₐ[R] Alg R q qi I K :=
  AlgEquiv.ofAlgHom (relabel R q qi I f.toOrderEmbedding) (relabel R q qi I f.symm.toOrderEmbedding)
    (algHom_ext fun i j => by simp [relabel_X])
    (algHom_ext fun i j => by simp [relabel_X])

variable (R q qi I) in
/-- The functions on one column, at the place `j`. -/
noncomputable def colAt (j : J) : Col R q qi I →ₐ[R] Alg R q qi I J :=
  lift (Y := fun i _ => X R q qi i j) fun i k _ _ => by
    simpa only [lt_irrefl, if_true, if_false] using
      isQMat_X (R := R) (q := q) (qi := qi) i k j j

theorem colAt_cx (i : I) (j : J) : colAt R q qi I j (cx R q qi i) = X R q qi i j := lift_X _ _ _

theorem relabel_colAt (f : J ↪o K) (j : J) (p : Col R q qi I) :
    relabel R q qi I f (colAt R q qi I j p) = colAt R q qi I (f j) p := by
  have h : (relabel R q qi I f).comp (colAt R q qi I j) = colAt R q qi I (f j) :=
    algHom_ext fun i _ => by
      change relabel R q qi I f (colAt R q qi I j (cx R q qi i)) =
          colAt R q qi I (f j) (cx R q qi i)
      rw [colAt_cx, relabel_X, colAt_cx]
  exact DFunLike.congr_fun h p

/-- `{⊥} ∪ {0, …, n−1}` is `{0, …, n}`. -/
def botIso (n : ℕ) : WithBot (Fin n) ≃o Fin (n + 1) where
  toFun j := j.recBotCoe 0 Fin.succ
  invFun j := Fin.cases ⊥ (fun i => (i : WithBot (Fin n))) j
  left_inv j := by induction j using WithBot.recBotCoe <;> rfl
  right_inv j := by induction j using Fin.cases <;> rfl
  map_rel_iff' {a b} := by
    induction a using WithBot.recBotCoe with
    | bot => exact ⟨fun _ => bot_le, fun _ => Fin.zero_le _⟩
    | coe a =>
      induction b using WithBot.recBotCoe with
      | bot => exact ⟨fun h => absurd h (by exact not_le.2 (Fin.succ_pos a)),
          fun h => absurd h (by simp)⟩
      | coe b => exact Fin.succ_le_succ_iff.trans WithBot.coe_le_coe.symm

/-! ### The induction over the columns -/

/-- Without columns only the constants remain. -/
noncomputable def emptyEquiv [IsEmpty J] : R ≃ₐ[R] Alg R q qi I J :=
  AlgEquiv.ofAlgHom (Algebra.ofId R _) (lift (Y := fun _ j => isEmptyElim j) fun _ _ j =>
      isEmptyElim j)
    (algHom_ext fun _ j => isEmptyElim j) (Subsingleton.elim _ _)

/-- The first column of a matrix with `n+1` columns splits off. -/
noncomputable def succEquiv [Fintype I] (hq : q * qi = 1) (n : ℕ) :
    Col R q qi I ⊗[R] Alg R q qi I (Fin n) ≃ₗ[R] Alg R q qi I (Fin (n + 1)) :=
  (colEquiv R q qi I (Fin n) hq).trans (relabelEquiv R q qi I (botIso n)).toLinearEquiv

theorem succEquiv_tmul [Fintype I] (hq : q * qi = 1) (n : ℕ) (p : Col R q qi I)
    (y : Alg R q qi I (Fin n)) : succEquiv hq n (p ⊗ₜ y) =
      colAt R q qi I 0 p * relabel R q qi I (Fin.succOrderEmb n) y := by
  change relabel R q qi I (botIso n).toOrderEmbedding (colIncl R q qi I (Fin n) p *
    restIncl R q qi I (Fin n) y) = _
  rw [map_mul]
  congr 1
  · exact relabel_colAt _ _ _
  · have h : (relabel R q qi I (botIso n).toOrderEmbedding).comp (restIncl R q qi I (Fin n)) =
        relabel R q qi I (Fin.succOrderEmb n) := algHom_ext fun i j => by
      rw [AlgHom.comp_apply, restIncl_X, relabel_X, relabel_X]; rfl
    exact DFunLike.congr_fun h y

/-- The products of functions `p j` of the columns, in the order of the columns. -/
noncomputable def colProd {n : ℕ} (p : Fin n → Col R q qi I) : Alg R q qi I (Fin n) :=
  (List.ofFn fun j => colAt R q qi I j (p j)).prod

theorem colProd_succ {n : ℕ} (p : Fin (n + 1) → Col R q qi I) :
    colProd p = colAt R q qi I 0 (p 0) *
      relabel R q qi I (Fin.succOrderEmb n) (colProd fun j => p j.succ) := by
  rw [colProd, List.ofFn_succ, List.prod_cons, colProd, map_list_prod, List.map_ofFn]
  refine congrArg (fun l => _ * List.prod l) (congrArg List.ofFn (funext fun j => ?_))
  exact (relabel_colAt (Fin.succOrderEmb n) j (p j.succ)).symm

/-- **A basis of the functions on a column gives a basis for all columns.** -/
theorem exists_basisOfCol [Fintype I] (hq : q * qi = 1) {ι : Type*} (b :
    Module.Basis ι R (Col R q qi I)) :
    ∀ n : ℕ, ∃ B : Module.Basis (Fin n → ι) R (Alg R q qi I (Fin n)),
      ∀ m, B m = colProd fun j => b (m j)
  | 0 => ⟨((Module.Basis.singleton (Fin 0 → ι) R).map emptyEquiv.toLinearEquiv), fun m => by
      rw [Module.Basis.map_apply, Module.Basis.singleton_apply]
      exact map_one (emptyEquiv (R := R) (q := q) (qi := qi) (I := I) (J := Fin 0))⟩
  | n + 1 => by
    obtain ⟨B, hB⟩ := exists_basisOfCol hq b n
    refine ⟨((b.tensorProduct B).map (succEquiv hq n)).reindex (Fin.consEquiv fun _ => ι),
        fun m => ?_⟩
    rw [Module.Basis.reindex_apply, Module.Basis.map_apply, Module.Basis.tensorProduct_apply,
      succEquiv_tmul, hB, colProd_succ]
    rfl

/-! ### One column, and the monomials -/

/-- The functions on one entry are the polynomials in one variable. -/
noncomputable def entryEquiv : Polynomial R ≃ₐ[R] Col R q qi Unit :=
  AlgEquiv.ofAlgHom (Polynomial.aeval (cx R q qi ()))
    (lift (Y := fun _ _ => Polynomial.X) fun _ _ _ _ => by simp)
    (algHom_ext fun _ _ => by
      change Polynomial.aeval _ (lift _ (X R q qi () ())) = _
      rw [lift_X, Polynomial.aeval_X]; rfl)
    (Polynomial.algHom_ext (by
      rw [AlgHom.comp_apply, Polynomial.aeval_X]; exact lift_X _ _ _))

/-- The monomial `X_0^{a 0} X_1^{a 1} ⋯` in the entries of a column. -/
noncomputable def colMon {k : ℕ} (a : Fin k → ℕ) : Col R q qi (Fin k) :=
  (List.ofFn fun i => cx R q qi i ^ a i).prod

theorem exists_colBasis (hq : q * qi = 1) (k : ℕ) :
    ∃ B : Module.Basis (Fin k → ℕ) R (Col R q qi (Fin k)), ∀ a, B a = colMon a := by
  obtain ⟨B, hB⟩ := exists_basisOfCol hq
    ((Polynomial.basisMonomials R).map (entryEquiv (q := q) (qi :=
        qi)).toLinearEquiv) k
  refine ⟨B.map (transpose R q qi Unit (Fin k) hq).toLinearEquiv, fun a => ?_⟩
  have h : ∀ i, (Polynomial.basisMonomials R) i =
      Polynomial.monomial i 1 :=
    fun i => congrFun (Polynomial.coe_basisMonomials R) i
  rw [Module.Basis.map_apply, hB]
  simp only [Module.Basis.map_apply, h]
  change transpose R q qi Unit (Fin k) hq _ = _
  rw [colProd, map_list_prod, List.map_ofFn, colMon]
  refine congrArg List.prod (congrArg List.ofFn (funext fun i => ?_))
  change transpose R q qi Unit (Fin k) hq (colAt R q qi Unit i
    (Polynomial.aeval (cx R q qi ()) (Polynomial.monomial (a i) 1))) = _
  rw [Polynomial.aeval_monomial, map_one, one_mul, map_pow, map_pow,
    colAt_cx, transpose_X]
  rfl

/-- The monomial `Π_j Π_i X_ij^{m j i}`, ordered by columns. -/
noncomputable def mon {k n : ℕ} (m : Fin n → Fin k → ℕ) : Alg R q qi (Fin k) (Fin n) :=
  (List.ofFn fun j => (List.ofFn fun i => X R q qi i j ^ m j i).prod).prod

theorem colProd_colMon {k n : ℕ} (m : Fin n → Fin k → ℕ) :
    colProd (fun j => colMon (R := R) (q := q) (qi := qi) (m j)) = mon m := by
  refine congrArg List.prod (congrArg List.ofFn (funext fun j => ?_))
  change colAt R q qi _ j (List.ofFn fun i => cx R q qi i ^ m j i).prod = _
  rw [map_list_prod, List.map_ofFn]
  refine congrArg List.prod (congrArg List.ofFn (funext fun i => ?_))
  rw [Function.comp_apply, map_pow, colAt_cx]

/-- **Parshall–Wang**: the ordered monomials are a basis. -/
theorem exists_monBasis (hq : q * qi = 1) (k n : ℕ) :
    ∃ B : Module.Basis (Fin n → Fin k → ℕ) R (Alg R q qi (Fin k) (Fin n)), ∀ m, B m = mon m := by
  obtain ⟨b, hb⟩ := exists_colBasis (R := R) hq k
  obtain ⟨B, hB⟩ := exists_basisOfCol hq b n
  refine ⟨B, fun m => ?_⟩
  rw [hB, ← colProd_colMon]
  exact congrArg colProd (funext fun j => hb _)

end QMat
