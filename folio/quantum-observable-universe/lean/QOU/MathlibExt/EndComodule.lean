import Mathlib.LinearAlgebra.Matrix.ToLin
import QOU.MathlibExt.Comodule
import QOU.MathlibExt.Antipode

/-!
# The comodule of endomorphisms of a finite free comodule

Let `A` be a Hopf algebra over a commutative ring `K` and `L` a left
`A`-comodule that is free of finite rank with basis `b`. Write
`δ (b k) = Σ i, c k i ⊗ b i`; the matrix coefficients satisfy
`Δ (c k i) = Σ j, c k j ⊗ c j i` and `ε (c k i) = δ_{k i}`
(`comul_coef`, `counit_coef`).

On the matrix units `E i j` of `End(L)` (`E i j` sends `b j` to `b i`) put

`δ_E (E k l) = Σ i j, S (c j l) * c k i ⊗ E i j`.

This is a comodule (`endComodule`), and evaluation `L ⊗ End(L) → L`,
`l ⊗ f ↦ f l`, is a comodule map for the tensor coaction
(`endComodule_eval_isHom`). Coassociativity uses that the antipode reverses
coproducts (`HopfAlgebra.comul_antipode`); the evaluation property uses the
antipode axiom `Σ x₁ S x₂ = ε x`. No commutativity of `A` is needed.
With `End(L)` on the left of the evaluation one would need the inverse of the
antipode instead, which a general Hopf algebra does not have.

Classical references: Sweedler, *Hopf algebras*, §2.1 (the comodule of a
finite-dimensional dual); Kassel, *Quantum groups*, §III.6.

Every proof is complete and uses no axiom beyond Mathlib's.
-/

namespace HopfAlgebra

open TensorProduct Coalgebra HopfAlgebra

namespace EndComodule

section Coord

variable {K L ι : Type*} [CommRing K] [AddCommGroup L] [Module K L] [Fintype ι] [DecidableEq ι]
  (b : Module.Basis ι K L) (M : Type*) [AddCommGroup M] [Module K M]

/-- The `i`-th coordinate `M ⊗ L → M` along the basis `b`. -/
noncomputable def coordOut (i : ι) : M ⊗[K] L →ₗ[K] M :=
  (TensorProduct.rid K M).toLinearMap ∘ₗ LinearMap.lTensor M (b.coord i)

variable {M}

omit [Fintype ι] [DecidableEq ι] in
theorem coordOut_tmul (i : ι) (m : M) (l : L) : coordOut b M i (m ⊗ₜ l) = b.repr l i • m := by
  simp [coordOut]

omit [Fintype ι] in
theorem coordOut_tmul_basis (i j : ι) (m : M) :
    coordOut b M i (m ⊗ₜ b j) = if j = i then m else 0 := by
  rw [coordOut_tmul, Module.Basis.repr_self, Finsupp.single_apply]
  split_ifs <;> simp

omit [DecidableEq ι] in
theorem sum_coordOut (t : M ⊗[K] L) : ∑ i, coordOut b M i t ⊗ₜ b i = t := by
  induction t using TensorProduct.induction_on with
  | zero => simp
  | add s t h₁ h₂ => simp only [map_add, TensorProduct.add_tmul, Finset.sum_add_distrib, h₁, h₂]
  | tmul m l =>
    simp only [coordOut_tmul, TensorProduct.smul_tmul]
    rw [← TensorProduct.tmul_sum, b.sum_repr]

omit [Fintype ι] [DecidableEq ι] in
theorem coordOut_rTensor {N : Type*} [AddCommGroup N] [Module K N] (f : M →ₗ[K] N) (i : ι)
    (t : M ⊗[K] L) : coordOut b N i (LinearMap.rTensor L f t) = f (coordOut b M i t) := by
  induction t using TensorProduct.induction_on with
  | zero => simp
  | add s t h₁ h₂ => simp only [map_add, h₁, h₂]
  | tmul m l => simp [coordOut_tmul]

omit [Fintype ι] [DecidableEq ι] in
theorem coordOut_scalar (i : ι) (t : K ⊗[K] L) :
    coordOut b K i t = b.repr (TensorProduct.lid K L t) i := by
  induction t using TensorProduct.induction_on with
  | zero => simp
  | add s t h₁ h₂ => simp only [map_add, h₁, h₂, Finsupp.add_apply]
  | tmul r l => simp [coordOut_tmul, mul_comm]

end Coord

variable {K A L ι : Type*} [CommRing K] [Ring A] [HopfAlgebra K A]
  [AddCommGroup L] [Module K L] [Comodule K A L] [Fintype ι] [DecidableEq ι]
  (b : Module.Basis ι K L)

/-- The matrix coefficients of the coaction: `δ (b k) = Σ i, coef b k i ⊗ b i`. -/
noncomputable def coef (k i : ι) : A := coordOut b A i (Comodule.coact (K := K) (b k))

omit [DecidableEq ι] in
theorem coact_basis (k : ι) :
    Comodule.coact (K := K) (A := A) (b k) = ∑ i, coef b k i ⊗ₜ b i :=
  (sum_coordOut b _).symm

theorem rTensor_comul_coact (l : L) :
    LinearMap.rTensor L comul (Comodule.coact (K := K) (A := A) l) =
      (TensorProduct.assoc K A A L).symm
        (LinearMap.lTensor A (Comodule.coact (K := K) (A := A)) (Comodule.coact l)) := by
  rw [← LinearMap.comp_apply (LinearMap.lTensor A _), ← Comodule.coassoc]
  simp

/-- **Matrix coefficients multiply:** `Δ (c k i) = Σ j, c k j ⊗ c j i`. -/
theorem comul_coef (k i : ι) :
    comul (R := K) (coef (A := A) b k i) = ∑ j, coef b k j ⊗ₜ coef b j i := by
  rw [coef, ← coordOut_rTensor, rTensor_comul_coact, coact_basis]
  simp only [map_sum, LinearMap.lTensor_tmul, coact_basis, TensorProduct.tmul_sum,
    TensorProduct.assoc_symm_tmul, coordOut_tmul_basis]
  simp

omit [Fintype ι] in
/-- **Matrix coefficients are counital:** `ε (c k i) = δ_{k i}`. -/
theorem counit_coef (k i : ι) :
    counit (R := K) (coef (A := A) b k i) = if k = i then 1 else 0 := by
  rw [coef, ← coordOut_rTensor, coordOut_scalar]
  have h := LinearMap.congr_fun (Comodule.counit_coact (K := K) (A := A) (M := L)) (b k)
  simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearMap.id_apply] at h
  rw [h, Module.Basis.repr_self, Finsupp.single_apply]

/-- `Σ j, c m j * S (c j l) = δ_{m l}`, from the antipode axiom. -/
theorem sum_coef_mul_antipode (m l : ι) :
    ∑ j, coef (A := A) b m j * antipode K (coef b j l) = if m = l then 1 else 0 := by
  have h := mul_antipode_lTensor_comul_apply (R := K) (coef (A := A) b m l)
  rw [comul_coef, counit_coef] at h
  simpa using h

omit [DecidableEq ι] in
/-- Moving the last two of four sums to the front. -/
theorem sum_swap4 {M : Type*} [AddCommMonoid M] (F : ι → ι → ι → ι → M) :
    ∑ i, ∑ j, ∑ p, ∑ q, F i j p q = ∑ p, ∑ q, ∑ i, ∑ j, F i j p q := by
  calc ∑ i, ∑ j, ∑ p, ∑ q, F i j p q = ∑ i, ∑ p, ∑ q, ∑ j, F i j p q := by
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl fun p _ => ?_
        rw [Finset.sum_comm]
    _ = ∑ p, ∑ q, ∑ i, ∑ j, F i j p q := by
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl fun p _ => ?_
        rw [Finset.sum_comm]

/-- The coefficient of `E i j` in `δ_E (E k l)`: `S (c j l) * c k i`. -/
noncomputable def endCoef (k l i j : ι) : A := antipode K (coef b j l) * coef b k i

/-- The coaction on `End(L)`, defined on the matrix units `E k l = b.end (k, l)`. -/
noncomputable def endCoact : (L →ₗ[K] L) →ₗ[K] A ⊗[K] (L →ₗ[K] L) :=
  b.end.constr K (fun kl => ∑ i, ∑ j, endCoef b kl.1 kl.2 i j ⊗ₜ b.end (i, j))

theorem endCoact_basis (k l : ι) :
    endCoact (A := A) b (b.end (k, l)) = ∑ i, ∑ j, endCoef b k l i j ⊗ₜ b.end (i, j) := by
  simp [endCoact]

/-- The coproduct of a coefficient of `δ_E`. -/
theorem comul_endCoef (k l i j : ι) :
    comul (R := K) (endCoef (A := A) b k l i j) =
      ∑ p, ∑ q, endCoef b k l p q ⊗ₜ endCoef b p q i j := by
  have hS : comul (R := K) (antipode K (coef (A := A) b j l)) =
      ∑ q, antipode K (coef b q l) ⊗ₜ antipode K (coef b j q) := by
    have := LinearMap.congr_fun (comul_antipode (K := K) (A := A)) (coef b j l)
    simp only [LinearMap.comp_apply] at this
    rw [this, comul_coef]
    simp
  rw [endCoef, Bialgebra.comul_mul, hS, comul_coef]
  simp only [Finset.sum_mul, Finset.mul_sum, Algebra.TensorProduct.tmul_mul_tmul, endCoef]

omit [Fintype ι] in
theorem counit_endCoef (k l i j : ι) :
    counit (R := K) (endCoef (A := A) b k l i j) = if j = l ∧ k = i then 1 else 0 := by
  rw [endCoef, Bialgebra.counit_mul, counit_antipode, counit_coef, counit_coef]
  split_ifs <;> simp_all

/-- **`End(L)` is a comodule.** -/
noncomputable def endComodule : Comodule K A (L →ₗ[K] L) where
  coact := endCoact b
  coassoc := by
    apply b.end.ext; rintro ⟨k, l⟩
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, endCoact_basis, map_sum,
      LinearMap.rTensor_tmul, LinearMap.lTensor_tmul, comul_endCoef, TensorProduct.sum_tmul,
      TensorProduct.assoc_tmul, TensorProduct.tmul_sum]
    exact sum_swap4 (fun i j p q => endCoef b k l p q ⊗ₜ (endCoef b p q i j ⊗ₜ b.end (i, j)))
  counit_coact := by
    apply b.end.ext; rintro ⟨k, l⟩
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, endCoact_basis, map_sum,
      LinearMap.rTensor_tmul, TensorProduct.lid_tmul, counit_endCoef, LinearMap.id_apply]
    simp [ite_and]

/-- Evaluation `L ⊗ End(L) → L`, `l ⊗ f ↦ f l`. -/
noncomputable def eval : L ⊗[K] (L →ₗ[K] L) →ₗ[K] L :=
  TensorProduct.lift (LinearMap.id (R := K) (M := L →ₗ[K] L)).flip

theorem eval_tmul (l : L) (f : L →ₗ[K] L) : eval (K := K) (l ⊗ₜ f) = f l := by
  simp [eval]

/-- **Evaluation is a comodule map** for the tensor coaction on `L ⊗ End(L)`. -/
theorem eval_comm :
    Comodule.coact (K := K) (A := A) ∘ₗ eval =
      LinearMap.lTensor A eval ∘ₗ
        Comodule.tensorCoact (Comodule.coact (K := K) (A := A)) (endCoact (A := A) b) := by
  apply TensorProduct.ext
  apply b.ext; intro m
  apply b.end.ext; rintro ⟨k, l⟩
  simp only [LinearMap.compr₂_apply, LinearMap.compr₂ₛₗ_apply, TensorProduct.mk_apply, LinearMap.comp_apply, eval_tmul,
    Module.Basis.end_apply_apply, Comodule.tensorCoact, TensorProduct.map_tmul, coact_basis,
    endCoact_basis, TensorProduct.sum_tmul, TensorProduct.tmul_sum, map_sum,
    Comodule.mulPair_tmul, LinearMap.lTensor_tmul]
  have h1 : ∀ i j, ∑ n, (coef (A := A) b m n * endCoef b k l i j) ⊗ₜ[K]
      (if j = n then b i else 0) = (coef b m j * endCoef b k l i j) ⊗ₜ b i := by
    intro i j
    rw [Finset.sum_eq_single j]
    · simp
    · intro n _ hn; simp [Ne.symm hn]
    · simp
  simp_rw [h1, endCoef, ← mul_assoc, ← TensorProduct.sum_tmul, ← Finset.sum_mul,
    sum_coef_mul_antipode]
  by_cases h : l = m
  · subst h; simp [coact_basis]
  · simp [h, Ne.symm h]

end EndComodule

end HopfAlgebra
