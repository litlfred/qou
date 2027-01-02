import CompactQuantumMetrics.OqSU2Coassoc
import Mathlib.Tactic.Module
import Mathlib.LinearAlgebra.Matrix.Notation

/-!
# The coquasitriangular (universal R-) form on `O_q(SU(2))`

Over any commutative ring `R`, take a unit `s` and put `q = s²`. This file builds a bilinear
form `r = rForm s : O_q(SU(2)) × O_q(SU(2)) → R` and proves that it is a coquasitriangular
structure. In plain words: `r` is multiplicative in each slot against the coproduct of the
other slot, and it intertwines the product with the opposite product. It is the braiding of the
representation category of `U_q(sl₂)`, read off on its coend `O_q(SU(2))`; with it, the coend
carries the braiding and not only the monoidal structure.

Write `t₀₀ = α, t₀₁ = β, t₁₀ = γ, t₁₁ = δ` and `Δx = x₁ ⊗ x₂` (Sweedler). The results:

* `rForm_generators`: `r(α, α) = r(δ, δ) = s`, `r(α, δ) = r(δ, α) = s⁻¹`,
  `r(γ, β) = s - s⁻³`, and the other eleven generator pairs give `0`.
* `rForm_mul_left` (CQ1): `r(xy, z) = r(x, z₁) r(y, z₂)`.
* `rForm_mul_right` (CQ2): `r(x, yz) = r(x₁, z) r(x₂, y)`.
* `rForm_braiding` (CQ3): `y₁ x₁ r(x₂, y₂) = r(x₁, y₁) x₂ y₂`.
* `rForm_one_left`, `rForm_one_right` (CQ4): `r(1, x) = r(x, 1) = ε(x)`.

## How it is built

* `lamHom : O → M₂(R)` sends `t_{ij}` to the matrix `L_{ij}` with `(L_{ij})_{kl} = r(t_{ij}, t_{kl})`;
  it respects the seven relations (`lQuad`).
* The second slot: `G : O → (End O)ᵐᵒᵖ` sends `t_{kl}` to the left-invariant operator
  `X_{kl} = (id ⊗ f_{kl})Δ`, `f_{kl}(x) = lamHom(x)_{kl}`. Its relations reduce, through
  `X_φ ∘ X_ψ = X_{φ ⋆ ψ}` (coassociativity), to two invariance statements for the
  Kronecker matrix `Λ(x) = (lamHom ⊗ lamHom)Δx` and the `q`-antisymmetric vector
  `w = e₁ ⊗ e₀ - q e₀ ⊗ e₁`: `Λ(x) w = ε(x) w` (`wcol_all`) and `wᵀ Λ(x) = ε(x) wᵀ`
  (`wrow_all`). Each defines a subalgebra, so it is checked on generators.
* `r(x, y) = ε(G(y) x)`. CQ2 holds by construction (`G_unop`). CQ1 is the statement that `O`
  is a module algebra under `G` (`G_unop_mul`), proved by induction from the
  multiplicativity of `(X_{kl}(x))`. CQ3 reduces, by an intertwiner argument on `Δy`
  (`ThL_mul`, `ThR_mul`, `ThL_ThR`), to the RTT relation `T κ(x) = κ'(x) T` (`rtt`), again
  checked on generators.

Everything is over a generic commutative ring with `s` a unit; no field, no measured value.
Convolution invertibility of `r` is not proved here (the corpus has no antipode on
`O_q(SU(2))` yet).

## References

- Klimyk, Schmüdgen, *Quantum Groups and Their Representations* (Springer, 1997), §10.1
  (coquasitriangular Hopf algebras; the universal r-form of `O_q(SL₂)`).
- Majid, *Foundations of Quantum Group Theory* (Cambridge, 1995), §2.2 (dual quasitriangular
  structures).
-/

namespace QOU.AlgebraicSubstrate.OqSU2

open TensorProduct

variable {R : Type*} [CommRing R]

section Induction

variable {q : Rˣ}

/-- Induction over `O_q(SU(2))`: a predicate that holds on the four generators and on scalars
and is closed under sums and products holds everywhere. -/
theorem induction_gen' {P : OqSU2 R q → Prop} (hgen : ∀ i, P (gen q i))
    (hscal : ∀ c : R, P (algebraMap R (OqSU2 R q) c))
    (hadd : ∀ x y, P x → P y → P (x + y)) (hmul : ∀ x y, P x → P y → P (x * y))
    (x : OqSU2 R q) : P x := by
  obtain ⟨y, rfl⟩ := RingQuot.mkAlgHom_surjective R (OqSU2Rel q) x
  induction y using FreeAlgebra.induction with
  | grade0 c => rw [AlgHom.commutes]; exact hscal c
  | grade1 i => exact hgen i
  | mul a b ha hb => rw [map_mul]; exact hmul _ _ ha hb
  | add a b ha hb => rw [map_add]; exact hadd _ _ ha hb

/-- Generator form of `induction_gen'`. -/
theorem induction_abgd {P : OqSU2 R q → Prop} (ha : P (α q)) (hb : P (β q)) (hg : P (γ q))
    (hd : P (δ q)) (hscal : ∀ c : R, P (algebraMap R (OqSU2 R q) c))
    (hadd : ∀ x y, P x → P y → P (x + y)) (hmul : ∀ x y, P x → P y → P (x * y))
    (x : OqSU2 R q) : P x := by
  refine induction_gen' (fun i => ?_) hscal hadd hmul x
  fin_cases i
  · exact ha
  · exact hb
  · exact hg
  · exact hd

end Induction

/-- Normalises an identity between Laurent polynomials in a unit `s` of a commutative ring:
expands, sorts the factors of each monomial, cancels `s · s⁻¹`, and closes by `ring`. -/
macro "laurent" : tactic => `(tactic| (simp only [pow_succ, pow_zero, one_mul, mul_one,
  mul_add, add_mul, mul_sub, sub_mul, mul_neg, neg_mul, mul_assoc, mul_comm, mul_left_comm,
  Units.mul_inv_cancel_left, Units.inv_mul_cancel_left, Units.mul_inv, Units.inv_mul]; try ring1))

section General

variable (q : Rˣ)

local notation "B" => OqSU2 R q

/-- Convolution of two functionals: `(φ ⋆ ψ)(x) = φ(x₁) ψ(x₂)`. -/
noncomputable def cv (φ ψ : B →ₗ[R] R) : B →ₗ[R] R :=
  LinearMap.mul' R R ∘ₗ TensorProduct.map φ ψ ∘ₗ (coprod q).toLinearMap

theorem cv_apply (φ ψ : B →ₗ[R] R) (x : B) :
    cv q φ ψ x = LinearMap.mul' R R (TensorProduct.map φ ψ (coprod q x)) := rfl

theorem conv_add (φ ψ : B →ₗ[R] R) (t : B ⊗[R] B) :
    conv q (φ + ψ) t = conv q φ t + conv q ψ t := by
  induction t using TensorProduct.induction_on with
  | zero => simp
  | add u v hu hv => simp only [map_add, hu, hv]; abel
  | tmul a b => simp [add_smul]

theorem conv_smul (c : R) (φ : B →ₗ[R] R) (t : B ⊗[R] B) :
    conv q (c • φ) t = c • conv q φ t := by
  induction t using TensorProduct.induction_on with
  | zero => simp
  | add u v hu hv => simp only [map_add, hu, hv, smul_add]
  | tmul a b => simp [smul_smul]

theorem leftInvOp_add (φ ψ : B →ₗ[R] R) (x : B) :
    leftInvOp q (φ + ψ) x = leftInvOp q φ x + leftInvOp q ψ x := conv_add q φ ψ _

theorem leftInvOp_smul (c : R) (φ : B →ₗ[R] R) (x : B) :
    leftInvOp q (c • φ) x = c • leftInvOp q φ x := conv_smul q c φ _

theorem leftConv_add (φ ψ : B →ₗ[R] R) (x : B) :
    leftConv q (φ + ψ) x = leftConv q φ x + leftConv q ψ x := by
  rw [leftConv_apply, leftConv_apply, leftConv_apply]
  induction coprod q x using TensorProduct.induction_on with
  | zero => simp
  | add u v hu hv => simp only [map_add, hu, hv]; abel
  | tmul a b => simp [add_smul]

theorem leftConv_smul (c : R) (φ : B →ₗ[R] R) (x : B) :
    leftConv q (c • φ) x = c • leftConv q φ x := by
  rw [leftConv_apply, leftConv_apply]
  induction coprod q x using TensorProduct.induction_on with
  | zero => simp
  | add u v hu hv => simp only [map_add, hu, hv, smul_add]
  | tmul a b => simp [smul_smul]

theorem leftInvOp_counit (x : B) : leftInvOp q (counit q).toLinearMap x = x := by
  rw [leftInvOp_apply', ← rightTrans_apply, rightTrans_counit]; rfl

theorem leftTrans_counit : leftTrans q (counit q) = AlgHom.id R B := by
  apply algHom_ext <;> simp [leftTrans, counit, diagCharAlgHom]

theorem leftConv_counit (x : B) : leftConv q (counit q).toLinearMap x = x := by
  have h := AlgHom.congr_fun (leftTrans_counit q) x
  simp only [leftTrans, AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe,
    AlgHom.id_apply] at h
  conv_rhs => rw [← h]
  rw [leftConv_apply]
  induction coprod q x using TensorProduct.induction_on with
  | zero => simp
  | add u v hu hv => simp only [map_add, hu, hv]
  | tmul a b => simp

theorem counit_leftInvOp (φ : B →ₗ[R] R) (x : B) : counit q (leftInvOp q φ x) = φ x := by
  have h := pair_leftInvOp q (counit q).toLinearMap φ x
  rw [leftConv_counit] at h
  exact h

/-- `X_φ ∘ X_ψ = X_{φ ⋆ ψ}` for the left-invariant operators `X_φ = (id ⊗ φ)Δ`. -/
theorem leftInvOp_cv (φ ψ : B →ₗ[R] R) (x : B) :
    leftInvOp q φ (leftInvOp q ψ x) = leftInvOp q (cv q φ ψ) x := by
  have key : ∀ u : (B ⊗[R] B) ⊗[R] B,
      conv q ψ ((conv q φ).rTensor B u) =
        ((TensorProduct.rid R B).toLinearMap ∘ₗ
          (LinearMap.mul' R R ∘ₗ TensorProduct.map φ ψ).lTensor B)
          (TensorProduct.assoc R B B B u) := by
    intro u
    induction u using TensorProduct.induction_on with
    | zero => simp
    | add u v hu hv => simp only [map_add, hu, hv]
    | tmul t c =>
      induction t using TensorProduct.induction_on with
      | zero => simp
      | add t₁ t₂ h₁ h₂ => simp only [add_tmul, map_add, h₁, h₂]
      | tmul a b => simp [smul_smul, mul_comm]
  have lhs : ∀ t : B ⊗[R] B, leftInvOp q φ (conv q ψ t) =
      conv q ψ ((conv q φ).rTensor B ((coprod q).toLinearMap.rTensor B t)) := by
    intro t
    induction t using TensorProduct.induction_on with
    | zero => simp
    | add u v hu hv => simp only [map_add, hu, hv]
    | tmul a b => simp [leftInvOp_apply']
  have rhs : ∀ t : B ⊗[R] B, conv q (cv q φ ψ) t =
      ((TensorProduct.rid R B).toLinearMap ∘ₗ
          (LinearMap.mul' R R ∘ₗ TensorProduct.map φ ψ).lTensor B)
        ((coprod q).toLinearMap.lTensor B t) := by
    intro t
    induction t using TensorProduct.induction_on with
    | zero => simp
    | add u v hu hv => simp only [map_add, hu, hv]
    | tmul a b => simp [cv]
  rw [leftInvOp_apply' q ψ, lhs, key, coprod_coassoc_apply, ← rhs, leftInvOp_apply']

/-- `(ψ ⊗ id)Δ ∘ (φ ⊗ id)Δ = ((φ ⋆ ψ) ⊗ id)Δ`. -/
theorem leftConv_cv (φ ψ : B →ₗ[R] R) (x : B) :
    leftConv q ψ (leftConv q φ x) = leftConv q (cv q φ ψ) x := by
  have lhs : ∀ t : B ⊗[R] B, leftConv q ψ (convL q φ t) =
      ((TensorProduct.lid R B).toLinearMap ∘ₗ
          (LinearMap.mul' R R ∘ₗ TensorProduct.map φ ψ).rTensor B)
        ((TensorProduct.assoc R B B B).symm ((coprod q).toLinearMap.lTensor B t)) := by
    intro t
    induction t using TensorProduct.induction_on with
    | zero => simp
    | add u v hu hv => simp only [map_add, hu, hv]
    | tmul a b =>
      simp only [convL_tmul, map_smul, leftConv_apply, LinearMap.lTensor_tmul,
        AlgHom.toLinearMap_apply]
      induction coprod q b using TensorProduct.induction_on with
      | zero => simp
      | add u v hu hv => simp only [map_add, tmul_add, hu, hv, smul_add]
      | tmul c d => simp [smul_smul]
  have rhs : ∀ t : B ⊗[R] B, convL q (cv q φ ψ) t =
      ((TensorProduct.lid R B).toLinearMap ∘ₗ
          (LinearMap.mul' R R ∘ₗ TensorProduct.map φ ψ).rTensor B)
        ((coprod q).toLinearMap.rTensor B t) := by
    intro t
    induction t using TensorProduct.induction_on with
    | zero => simp
    | add u v hu hv => simp only [map_add, hu, hv]
    | tmul a b => simp [cv]
  rw [leftConv_apply q φ, lhs, ← coprod_coassoc_apply, LinearEquiv.symm_apply_apply, ← rhs,
    leftConv_apply]

end General

variable (s : Rˣ)

local notation "A" => OqSU2 R (s ^ 2)
local notation "sv" => ((s : Rˣ) : R)
local notation "si" => ((s⁻¹ : Rˣ) : R)

theorem s_mul_si : sv * si = 1 := Units.mul_inv s

/-- The 2×2 matrices `L_{ij}`, `(L_{ij})_{kl} = r(t_{ij}, t_{kl})`. -/
noncomputable def Lα : Matrix (Fin 2) (Fin 2) R := !![(s : R), 0; 0, ((s⁻¹ : Rˣ) : R)]
noncomputable def Lγ : Matrix (Fin 2) (Fin 2) R := !![0, (s : R) - ((s⁻¹ : Rˣ) : R) ^ 3; 0, 0]
noncomputable def Lδ : Matrix (Fin 2) (Fin 2) R := !![((s⁻¹ : Rˣ) : R), 0; 0, (s : R)]

theorem coe_sq_inv : (((s ^ 2)⁻¹ : Rˣ) : R) = si ^ 2 := by
  simp


theorem lQuad : IsOqSU2Quadruple (R := R) (s ^ 2) (Lα s) (0 : Matrix (Fin 2) (Fin 2) R) (Lγ s) (Lδ s) where
  ab := by simp
  ag := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [Lα, Lγ, Matrix.mul_apply, Fin.sum_univ_two, Units.val_pow_eq_pow_val]
    laurent
  bd := by simp
  gd := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [Lδ, Lγ, Matrix.mul_apply, Fin.sum_univ_two, Units.val_pow_eq_pow_val]
    laurent
  bg := by simp
  det_left := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [Lα, Lδ, Units.val_pow_eq_pow_val]
  det_right := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [Lα, Lδ]

/-- The algebra map `λ : O_q(SU(2)) → M₂(R)`, `t_{ij} ↦ L_{ij}`: the matrix coefficients
of the form against the generators in the second slot. -/
noncomputable def lamHom : A →ₐ[R] Matrix (Fin 2) (Fin 2) R :=
  liftQuadruple (s ^ 2) _ _ _ _ (lQuad s)

@[simp] theorem lam_alpha : lamHom s (α (s ^ 2)) = Lα s := liftQuadruple_alpha ..
@[simp] theorem lam_beta : lamHom s (β (s ^ 2)) = 0 := liftQuadruple_beta ..
@[simp] theorem lam_gamma : lamHom s (γ (s ^ 2)) = Lγ s := liftQuadruple_gamma ..
@[simp] theorem lam_delta : lamHom s (δ (s ^ 2)) = Lδ s := liftQuadruple_delta ..

/-- The matrix-coefficient functional `x ↦ λ(x)_{kl}`. -/
noncomputable def fc (k l : Fin 2) : A →ₗ[R] R where
  toFun x := lamHom s x k l
  map_add' x y := by simp
  map_smul' c x := by simp

@[simp] theorem fc_apply (k l : Fin 2) (x : A) : fc s k l x = lamHom s x k l := rfl

/-- `Λ(xy) = Λ(x) Λ(y)` for the Kronecker matrix `Λ(x)_{(k₁,k₂),(l₁,l₂)} = (f_{k₁l₁} ⋆ f_{k₂l₂})(x)`. -/
theorem cv_fc_mul (k₁ l₁ k₂ l₂ : Fin 2) (x y : A) :
    cv (s ^ 2) (fc s k₁ l₁) (fc s k₂ l₂) (x * y) =
      ∑ m₁, ∑ m₂, cv (s ^ 2) (fc s k₁ m₁) (fc s k₂ m₂) x *
        cv (s ^ 2) (fc s m₁ l₁) (fc s m₂ l₂) y := by
  simp only [cv_apply, map_mul]
  induction coprod (s ^ 2) x using TensorProduct.induction_on with
  | zero => simp
  | add u v hu hv => simp only [add_mul, map_add, hu, hv, Finset.sum_add_distrib]
  | tmul a b =>
    induction coprod (s ^ 2) y using TensorProduct.induction_on with
    | zero => simp
    | add u v hu hv => simp only [mul_add, map_add, hu, hv, Finset.sum_add_distrib]
    | tmul c d =>
      simp only [Algebra.TensorProduct.tmul_mul_tmul, map_tmul, LinearMap.mul'_apply, fc_apply,
        map_mul, Matrix.mul_apply, Fin.sum_univ_two]
      ring

/-- The `q`-antisymmetric vector `w = e₁ ⊗ e₀ - q e₀ ⊗ e₁`. -/
noncomputable def wv (k₁ k₂ : Fin 2) : R :=
  if k₁ = 1 ∧ k₂ = 0 then 1 else if k₁ = 0 ∧ k₂ = 1 then -(sv ^ 2) else 0

/-- Column invariance `Λ(x) w = ε(x) w`. -/
def WCol (x : A) : Prop :=
  ∀ k₁ k₂ : Fin 2, cv (s ^ 2) (fc s k₁ 1) (fc s k₂ 0) x - sv ^ 2 * cv (s ^ 2) (fc s k₁ 0) (fc s k₂ 1) x
    = counit (s ^ 2) x * wv s k₁ k₂

/-- Row invariance `wᵀ Λ(x) = ε(x) wᵀ`. -/
def WRow (x : A) : Prop :=
  ∀ l₁ l₂ : Fin 2, cv (s ^ 2) (fc s 1 l₁) (fc s 0 l₂) x - sv ^ 2 * cv (s ^ 2) (fc s 0 l₁) (fc s 1 l₂) x
    = counit (s ^ 2) x * wv s l₁ l₂

theorem cv_algebraMap (φ ψ : A →ₗ[R] R) (c : R) :
    cv (s ^ 2) φ ψ (algebraMap R A c) = c * φ 1 * ψ 1 := by
  rw [cv_apply, AlgHom.commutes, Algebra.TensorProduct.algebraMap_apply, map_tmul,
    LinearMap.mul'_apply, Algebra.algebraMap_eq_smul_one, map_smul, smul_eq_mul, mul_assoc]

theorem lam_algebraMap (c : R) (k l : Fin 2) :
    lamHom s (algebraMap R A c) k l = if k = l then c else 0 := by
  rw [AlgHom.commutes, Matrix.algebraMap_matrix_apply]; simp

theorem counit_algebraMap' (c : R) : counit (s ^ 2) (algebraMap R A c) = c := AlgHom.commutes _ _

macro "gen_eval" : tactic => `(tactic| (simp [cv_apply, Lα, Lγ, Lδ, wv, Fin.ext_iff,
  diagCharAlgHom, Units.val_pow_eq_pow_val]))

theorem wcol_all (x : A) : WCol s x := by
  induction x using induction_abgd with
  | ha => intro k₁ k₂; fin_cases k₁ <;> fin_cases k₂ <;> gen_eval
  | hb => intro k₁ k₂; fin_cases k₁ <;> fin_cases k₂ <;> gen_eval
  | hg =>
    intro k₁ k₂; fin_cases k₁ <;> fin_cases k₂ <;> gen_eval
    laurent
  | hd => intro k₁ k₂; fin_cases k₁ <;> fin_cases k₂ <;> gen_eval
  | hscal c =>
    intro k₁ k₂
    simp only [cv_algebraMap, counit_algebraMap', fc_apply, map_one, Matrix.one_apply]
    fin_cases k₁ <;> fin_cases k₂ <;> simp [wv, mul_comm]
  | hadd x y hx hy =>
    intro k₁ k₂; simp only [map_add]; linear_combination hx k₁ k₂ + hy k₁ k₂
  | hmul x y hx hy =>
    intro k₁ k₂
    have h00 := hy 0 0; have h01 := hy 0 1; have h10 := hy 1 0; have h11 := hy 1 1
    simp only [wv] at h00 h01 h10 h11
    simp only [cv_fc_mul, Fin.sum_univ_two, map_mul] at *
    norm_num at h00 h01 h10 h11
    linear_combination cv (s ^ 2) (fc s k₁ 0) (fc s k₂ 0) x * h00 +
      cv (s ^ 2) (fc s k₁ 0) (fc s k₂ 1) x * h01 + cv (s ^ 2) (fc s k₁ 1) (fc s k₂ 0) x * h10 +
      cv (s ^ 2) (fc s k₁ 1) (fc s k₂ 1) x * h11 + counit (s ^ 2) y * hx k₁ k₂

theorem wrow_all (x : A) : WRow s x := by
  induction x using induction_abgd with
  | ha => intro k₁ k₂; fin_cases k₁ <;> fin_cases k₂ <;> gen_eval
  | hb => intro k₁ k₂; fin_cases k₁ <;> fin_cases k₂ <;> gen_eval
  | hg =>
    intro k₁ k₂; fin_cases k₁ <;> fin_cases k₂ <;> gen_eval
    laurent
  | hd => intro k₁ k₂; fin_cases k₁ <;> fin_cases k₂ <;> gen_eval
  | hscal c =>
    intro k₁ k₂
    simp only [cv_algebraMap, counit_algebraMap', fc_apply, map_one, Matrix.one_apply]
    fin_cases k₁ <;> fin_cases k₂ <;> simp [wv, mul_comm]
  | hadd x y hx hy =>
    intro k₁ k₂; simp only [map_add]; linear_combination hx k₁ k₂ + hy k₁ k₂
  | hmul x y hx hy =>
    intro l₁ l₂
    have h00 := hx 0 0; have h01 := hx 0 1; have h10 := hx 1 0; have h11 := hx 1 1
    simp only [wv] at h00 h01 h10 h11
    simp only [cv_fc_mul, Fin.sum_univ_two, map_mul] at *
    norm_num at h00 h01 h10 h11
    linear_combination cv (s ^ 2) (fc s 0 l₁) (fc s 0 l₂) y * h00 +
      cv (s ^ 2) (fc s 0 l₁) (fc s 1 l₂) y * h01 + cv (s ^ 2) (fc s 1 l₁) (fc s 0 l₂) y * h10 +
      cv (s ^ 2) (fc s 1 l₁) (fc s 1 l₂) y * h11 + counit (s ^ 2) x * hy l₁ l₂

/-- The left-invariant operator `X_{kl} = (id ⊗ f_{kl})Δ`. -/
noncomputable abbrev Xop (k l : Fin 2) : Module.End R A := leftInvOp (s ^ 2) (fc s k l)

/-- If `φ = a ψ + b ε` then `X_φ = a X_ψ + b`. -/
theorem leftInvOp_comb (φ ψ : A →ₗ[R] R) (a b : R)
    (h : ∀ y, φ y = a * ψ y + b * counit (s ^ 2) y) (x : A) :
    leftInvOp (s ^ 2) φ x = a • leftInvOp (s ^ 2) ψ x + b • x := by
  have : φ = a • ψ + b • (counit (s ^ 2)).toLinearMap := by
    refine LinearMap.ext fun y => ?_; simp [h y]
  rw [this, leftInvOp_add, leftInvOp_smul, leftInvOp_smul, leftInvOp_counit]

theorem Xop_mul_Xop (k l k' l' : Fin 2) (x : A) :
    Xop s k l (Xop s k' l' x) = leftInvOp (s ^ 2) (cv (s ^ 2) (fc s k l) (fc s k' l')) x :=
  leftInvOp_cv _ _ _ x

/-- The generator images `op X_{kl}` satisfy the seven relations of `O_q(SU(2))` in
`(End A)ᵐᵒᵖ`: the second slot of the form is well defined. -/
theorem gQuad : IsOqSU2Quadruple (R := R) (s ^ 2)
    (MulOpposite.op (Xop s 0 0)) (MulOpposite.op (Xop s 0 1))
    (MulOpposite.op (Xop s 1 0)) (MulOpposite.op (Xop s 1 1)) where
  ab := by
    apply MulOpposite.unop_injective
    refine LinearMap.ext fun x => ?_
    simp only [MulOpposite.unop_mul, MulOpposite.unop_smul, MulOpposite.unop_op,
      Module.End.mul_apply, LinearMap.smul_apply, Xop_mul_Xop]
    rw [leftInvOp_comb s (cv (s ^ 2) (fc s 0 1) (fc s 0 0)) (cv (s ^ 2) (fc s 0 0) (fc s 0 1)) (sv ^ 2) 0
      (fun y => ?_) x]
    · simp [Units.val_pow_eq_pow_val]
    · have h := wcol_all s y 0 0
      simp only [wv] at h; norm_num at h
      linear_combination h
  ag := by
    apply MulOpposite.unop_injective
    refine LinearMap.ext fun x => ?_
    simp only [MulOpposite.unop_mul, MulOpposite.unop_smul, MulOpposite.unop_op,
      Module.End.mul_apply, LinearMap.smul_apply, Xop_mul_Xop]
    rw [leftInvOp_comb s (cv (s ^ 2) (fc s 1 0) (fc s 0 0)) (cv (s ^ 2) (fc s 0 0) (fc s 1 0)) (sv ^ 2) 0
      (fun y => ?_) x]
    · simp [Units.val_pow_eq_pow_val]
    · have h := wrow_all s y 0 0
      simp only [wv] at h; norm_num at h
      linear_combination h
  bd := by
    apply MulOpposite.unop_injective
    refine LinearMap.ext fun x => ?_
    simp only [MulOpposite.unop_mul, MulOpposite.unop_smul, MulOpposite.unop_op,
      Module.End.mul_apply, LinearMap.smul_apply, Xop_mul_Xop]
    rw [leftInvOp_comb s (cv (s ^ 2) (fc s 1 1) (fc s 0 1)) (cv (s ^ 2) (fc s 0 1) (fc s 1 1)) (sv ^ 2) 0
      (fun y => ?_) x]
    · simp [Units.val_pow_eq_pow_val]
    · have h := wrow_all s y 1 1
      simp only [wv] at h; norm_num at h
      linear_combination h
  gd := by
    apply MulOpposite.unop_injective
    refine LinearMap.ext fun x => ?_
    simp only [MulOpposite.unop_mul, MulOpposite.unop_smul, MulOpposite.unop_op,
      Module.End.mul_apply, LinearMap.smul_apply, Xop_mul_Xop]
    rw [leftInvOp_comb s (cv (s ^ 2) (fc s 1 1) (fc s 1 0)) (cv (s ^ 2) (fc s 1 0) (fc s 1 1)) (sv ^ 2) 0
      (fun y => ?_) x]
    · simp [Units.val_pow_eq_pow_val]
    · have h := wcol_all s y 1 1
      simp only [wv] at h; norm_num at h
      linear_combination h
  bg := by
    apply MulOpposite.unop_injective
    refine LinearMap.ext fun x => ?_
    simp only [MulOpposite.unop_mul, MulOpposite.unop_op,
      Module.End.mul_apply, Xop_mul_Xop]
    rw [leftInvOp_comb s (cv (s ^ 2) (fc s 1 0) (fc s 0 1)) (cv (s ^ 2) (fc s 0 1) (fc s 1 0)) (1) 0
      (fun y => ?_) x]
    · simp
    · have h := wcol_all s y 0 1
      have h' := wrow_all s y 0 1
      simp only [wv] at h h'; norm_num at h h'
      linear_combination h' - h
  det_left := by
    apply MulOpposite.unop_injective
    refine LinearMap.ext fun x => ?_
    simp only [MulOpposite.unop_sub, MulOpposite.unop_mul, MulOpposite.unop_smul,
      MulOpposite.unop_op, MulOpposite.unop_one, LinearMap.sub_apply, Module.End.mul_apply,
      LinearMap.smul_apply, Module.End.one_apply, Xop_mul_Xop]
    rw [leftInvOp_comb s (cv (s ^ 2) (fc s 1 1) (fc s 0 0)) (cv (s ^ 2) (fc s 1 0) (fc s 0 1)) (sv ^ 2) 1
      (fun y => ?_) x]
    · simp [Units.val_pow_eq_pow_val]
    · have h := wcol_all s y 1 0
      simp only [wv] at h; norm_num at h
      linear_combination h
  det_right := by
    apply MulOpposite.unop_injective
    refine LinearMap.ext fun x => ?_
    simp only [MulOpposite.unop_sub, MulOpposite.unop_mul, MulOpposite.unop_smul,
      MulOpposite.unop_op, MulOpposite.unop_one, LinearMap.sub_apply, Module.End.mul_apply,
      LinearMap.smul_apply, Module.End.one_apply, Xop_mul_Xop]
    rw [leftInvOp_comb s (cv (s ^ 2) (fc s 0 0) (fc s 1 1)) (cv (s ^ 2) (fc s 1 0) (fc s 0 1)) (si ^ 2) 1
      (fun y => ?_) x]
    · simp
    · have h := wrow_all s y 0 1
      simp only [wv] at h; norm_num at h
      linear_combination (-(si ^ 2)) * h -
        (cv (s ^ 2) (fc s 0 0) (fc s 1 1) y - counit (s ^ 2) y) * (sv * si + 1) * s_mul_si s

/-- The anti-algebra map `G : O → (End O)ᵐᵒᵖ`, `t_{kl} ↦ X_{kl}`; `G(y)` is the
left-invariant operator `x ↦ x₁ r(x₂, y)`. -/
noncomputable def G : A →ₐ[R] (Module.End R A)ᵐᵒᵖ :=
  liftQuadruple (s ^ 2) _ _ _ _ (gQuad s)

@[simp] theorem G_alpha : (G s (α (s ^ 2))).unop = Xop s 0 0 := by simp [G]
@[simp] theorem G_beta : (G s (β (s ^ 2))).unop = Xop s 0 1 := by simp [G]
@[simp] theorem G_gamma : (G s (γ (s ^ 2))).unop = Xop s 1 0 := by simp [G]
@[simp] theorem G_delta : (G s (δ (s ^ 2))).unop = Xop s 1 1 := by simp [G]

theorem G_mul_unop (y z : A) (x : A) :
    (G s (y * z)).unop x = (G s z).unop ((G s y).unop x) := by
  rw [map_mul, MulOpposite.unop_mul, Module.End.mul_apply]

theorem G_algebraMap_unop (c : R) (x : A) : (G s (algebraMap R A c)).unop x = c • x := by
  rw [AlgHom.commutes, MulOpposite.algebraMap_apply, MulOpposite.unop_op,
    Module.algebraMap_end_apply]

/-- **The coquasitriangular form** `r : O_q(SU(2)) × O_q(SU(2)) → R`,
`r(x, y) = ε(G(y) x)`. -/
noncomputable def rForm : A →ₗ[R] A →ₗ[R] R :=
  LinearMap.mk₂ R (fun x y => counit (s ^ 2) ((G s y).unop x))
    (fun x x' y => by simp)
    (fun c x y => by simp)
    (fun x y y' => by simp)
    (fun c x y => by simp)

theorem rForm_apply (x y : A) : rForm s x y = counit (s ^ 2) ((G s y).unop x) := rfl

/-- `G(y)` is the left-invariant operator of the functional `r(·, y)`. -/
theorem G_unop (y : A) : (G s y).unop = leftInvOp (s ^ 2) ((rForm s).flip y) := by
  induction y using induction_abgd with
  | ha | hb | hg | hd =>
    simp only [G_alpha, G_beta, G_gamma, G_delta, Xop]
    congr 1
    refine LinearMap.ext fun z => ?_
    simp [rForm_apply, counit_leftInvOp]
  | hscal c =>
    refine LinearMap.ext fun x => ?_
    rw [G_algebraMap_unop]
    have : (rForm s).flip (algebraMap R A c) = c • (counit (s ^ 2)).toLinearMap := by
      refine LinearMap.ext fun z => ?_; simp [rForm_apply]
    rw [this, leftInvOp_smul, leftInvOp_counit]
  | hadd y z hy hz =>
    refine LinearMap.ext fun x => ?_
    simp only [map_add, MulOpposite.unop_add, LinearMap.add_apply, hy, hz, leftInvOp_add]
  | hmul y z hy hz =>
    have hyz : (rForm s).flip (y * z) = cv (s ^ 2) ((rForm s).flip z) ((rForm s).flip y) := by
      refine LinearMap.ext fun x => ?_
      simp only [LinearMap.flip_apply, rForm_apply, G_mul_unop, hy, hz, leftInvOp_cv,
        counit_leftInvOp]
    refine LinearMap.ext fun x => ?_
    rw [G_mul_unop, hy, hz, leftInvOp_cv, hyz]

theorem G_unop_apply (y x : A) :
    (G s y).unop x = leftInvOp (s ^ 2) ((rForm s).flip y) x := by rw [G_unop]

/-- `r(x, t_{kl}) = λ(x)_{kl}`. -/
theorem rForm_alpha (x : A) : rForm s x (α (s ^ 2)) = lamHom s x 0 0 := by
  simp [rForm_apply, counit_leftInvOp]
theorem rForm_beta (x : A) : rForm s x (β (s ^ 2)) = lamHom s x 0 1 := by
  simp [rForm_apply, counit_leftInvOp]
theorem rForm_gamma (x : A) : rForm s x (γ (s ^ 2)) = lamHom s x 1 0 := by
  simp [rForm_apply, counit_leftInvOp]
theorem rForm_delta (x : A) : rForm s x (δ (s ^ 2)) = lamHom s x 1 1 := by
  simp [rForm_apply, counit_leftInvOp]

/-- **Generator values.** With `t₀₀ = α, t₀₁ = β, t₁₀ = γ, t₁₁ = δ`:
`r(α, α) = r(δ, δ) = s`, `r(α, δ) = r(δ, α) = s⁻¹`, `r(γ, β) = s - s⁻³`, and the
other eleven generator pairs give `0`. -/
theorem rForm_generators :
    rForm s (α (s ^ 2)) (α (s ^ 2)) = sv ∧ rForm s (δ (s ^ 2)) (δ (s ^ 2)) = sv ∧
    rForm s (α (s ^ 2)) (δ (s ^ 2)) = si ∧ rForm s (δ (s ^ 2)) (α (s ^ 2)) = si ∧
    rForm s (γ (s ^ 2)) (β (s ^ 2)) = sv - si ^ 3 ∧
    rForm s (α (s ^ 2)) (β (s ^ 2)) = 0 ∧ rForm s (α (s ^ 2)) (γ (s ^ 2)) = 0 ∧
    rForm s (β (s ^ 2)) (α (s ^ 2)) = 0 ∧ rForm s (β (s ^ 2)) (β (s ^ 2)) = 0 ∧
    rForm s (β (s ^ 2)) (γ (s ^ 2)) = 0 ∧ rForm s (β (s ^ 2)) (δ (s ^ 2)) = 0 ∧
    rForm s (γ (s ^ 2)) (α (s ^ 2)) = 0 ∧ rForm s (γ (s ^ 2)) (γ (s ^ 2)) = 0 ∧
    rForm s (γ (s ^ 2)) (δ (s ^ 2)) = 0 ∧ rForm s (δ (s ^ 2)) (β (s ^ 2)) = 0 ∧
    rForm s (δ (s ^ 2)) (γ (s ^ 2)) = 0 := by
  simp [rForm_alpha, rForm_beta, rForm_gamma, rForm_delta, Lα, Lγ, Lδ]

/-- **CQ2.** `r(x, yz) = r(x₁, z) r(x₂, y)`. -/
theorem rForm_mul_right (x y z : A) :
    rForm s x (y * z) =
      LinearMap.mul' R R (TensorProduct.map ((rForm s).flip z) ((rForm s).flip y)
        (coprod (s ^ 2) x)) := by
  rw [rForm_apply, G_mul_unop, G_unop_apply, G_unop_apply, leftInvOp_cv, counit_leftInvOp,
    cv_apply]

/-- `X_{kl}(xy) = Σₘ X_{km}(x) X_{ml}(y)`: the matrix `(X_{kl}(x))` is multiplicative. -/
theorem Xop_mul (k l : Fin 2) (x y : A) :
    Xop s k l (x * y) = ∑ m, Xop s k m x * Xop s m l y := by
  simp only [Xop, leftInvOp_apply', map_mul]
  induction coprod (s ^ 2) x using TensorProduct.induction_on with
  | zero => simp
  | add u v hu hv => simp only [add_mul, map_add, hu, hv, Finset.sum_add_distrib]
  | tmul a b =>
    induction coprod (s ^ 2) y using TensorProduct.induction_on with
    | zero => simp
    | add u v hu hv => simp only [mul_add, map_add, hu, hv, Finset.sum_add_distrib]
    | tmul c d =>
      simp only [Algebra.TensorProduct.tmul_mul_tmul, conv_tmul, fc_apply, map_mul,
        Matrix.mul_apply, Fin.sum_univ_two, add_smul, smul_mul_smul_comm]

/-- Evaluation `a ↦ G(a) x`. -/
noncomputable def evG (x : A) : A →ₗ[R] A where
  toFun a := (G s a).unop x
  map_add' a b := by simp
  map_smul' c a := by simp

@[simp] theorem evG_apply (x a : A) : evG s x a = (G s a).unop x := rfl

/-- `O` is a module algebra for the action `G`: `G(z)(xy) = G(z₁)(x) G(z₂)(y)`. -/
theorem G_unop_mul (z x y : A) :
    (G s z).unop (x * y) =
      LinearMap.mul' R A (TensorProduct.map (evG s x) (evG s y) (coprod (s ^ 2) z)) := by
  induction z using induction_abgd generalizing x y with
  | ha => simp [Xop_mul, Fin.sum_univ_two]
  | hb => simp [Xop_mul, Fin.sum_univ_two]
  | hg => simp [Xop_mul, Fin.sum_univ_two]
  | hd => simp [Xop_mul, Fin.sum_univ_two]
  | hscal c =>
    simp [Algebra.TensorProduct.algebraMap_apply]
  | hadd z w hz hw =>
    simp only [map_add, MulOpposite.unop_add, LinearMap.add_apply, hz, hw]
  | hmul z w hz hw =>
    rw [G_mul_unop, hz, map_mul]
    induction coprod (s ^ 2) z using TensorProduct.induction_on with
    | zero => simp
    | add u v hu hv => simp only [add_mul, map_add, hu, hv]
    | tmul a b =>
      simp only [map_tmul, LinearMap.mul'_apply, evG_apply]
      rw [hw]
      clear hw hz
      induction coprod (s ^ 2) w using TensorProduct.induction_on with
      | zero => simp
      | add u v hu hv => simp only [mul_add, map_add, hu, hv]
      | tmul c d =>
        simp only [Algebra.TensorProduct.tmul_mul_tmul, map_tmul, LinearMap.mul'_apply,
          evG_apply, G_mul_unop]

/-- **CQ1.** `r(xy, z) = r(x, z₁) r(y, z₂)`. -/
theorem rForm_mul_left (x y z : A) :
    rForm s (x * y) z =
      LinearMap.mul' R R (TensorProduct.map (rForm s x) (rForm s y) (coprod (s ^ 2) z)) := by
  rw [rForm_apply, G_unop_mul]
  induction coprod (s ^ 2) z using TensorProduct.induction_on with
  | zero => simp
  | add u v hu hv => simp only [map_add, hu, hv]
  | tmul a b => simp [rForm_apply]

/-- **CQ4**, right unit: `r(x, 1) = ε(x)`. -/
theorem rForm_one_right (x : A) : rForm s x 1 = counit (s ^ 2) x := by
  simp [rForm_apply]

/-- **CQ4**, left unit: `r(1, x) = ε(x)`. -/
theorem rForm_one_left (x : A) : rForm s 1 x = counit (s ^ 2) x := by
  induction x using induction_abgd with
  | ha => simp [rForm_alpha, diagCharAlgHom]
  | hb => simp [rForm_beta, diagCharAlgHom]
  | hg => simp [rForm_gamma, diagCharAlgHom]
  | hd => simp [rForm_delta, diagCharAlgHom]
  | hscal c => simp [rForm_apply]
  | hadd y z hy hz => simp only [map_add, hy, hz]
  | hmul y z hy hz =>
    rw [rForm_mul_right, map_one, Algebra.TensorProduct.one_def, map_tmul,
      LinearMap.mul'_apply, LinearMap.flip_apply, LinearMap.flip_apply, hy, hz, map_mul,
      mul_comm]

/-! ## The braiding (CQ3) -/

/-- `K(a) = (r(·, a) ⊗ id)Δ`, the right-hand partner of `G(a)`. -/
noncomputable def Kop (a : A) : Module.End R A := leftConv (s ^ 2) ((rForm s).flip a)

theorem rForm_flip_mul (y z : A) :
    (rForm s).flip (y * z) = cv (s ^ 2) ((rForm s).flip z) ((rForm s).flip y) :=
  LinearMap.ext fun x => by rw [LinearMap.flip_apply, rForm_mul_right, cv_apply]

theorem Kop_mul (a c x : A) : Kop s (a * c) x = Kop s a (Kop s c x) := by
  simp only [Kop, rForm_flip_mul, leftConv_cv]

theorem G_Kop_comm (b c x : A) : (G s b).unop (Kop s c x) = Kop s c ((G s b).unop x) := by
  simp only [G_unop_apply, Kop, leftConv_leftInvOp]

/-- The left-leg operators `Y_{km} = (f_{km} ⊗ id)Δ`. -/
noncomputable abbrev Yop (k m : Fin 2) : Module.End R A := leftConv (s ^ 2) (fc s k m)

theorem Yop_mul (k l : Fin 2) (x y : A) :
    Yop s k l (x * y) = ∑ m, Yop s k m x * Yop s m l y := by
  simp only [Yop, leftConv_apply, map_mul]
  induction coprod (s ^ 2) x using TensorProduct.induction_on with
  | zero => simp
  | add u v hu hv => simp only [add_mul, map_add, hu, hv, Finset.sum_add_distrib]
  | tmul a b =>
    induction coprod (s ^ 2) y using TensorProduct.induction_on with
    | zero => simp
    | add u v hu hv => simp only [mul_add, map_add, hu, hv, Finset.sum_add_distrib]
    | tmul c d =>
      simp only [Algebra.TensorProduct.tmul_mul_tmul, convL_tmul, fc_apply, map_mul,
        Matrix.mul_apply, Fin.sum_univ_two, add_smul, smul_mul_smul_comm]

/-- The generator matrix `T = ((α, β), (γ, δ))`. -/
noncomputable def Tm : Matrix (Fin 2) (Fin 2) A := !![α (s ^ 2), β (s ^ 2); γ (s ^ 2), δ (s ^ 2)]

/-- `κ(x)_{ml} = X_{ml}(x)`. -/
noncomputable def kap (x : A) : Matrix (Fin 2) (Fin 2) A := Matrix.of fun m l => Xop s m l x
/-- `κ'(x)_{km} = Y_{km}(x)`. -/
noncomputable def kap' (x : A) : Matrix (Fin 2) (Fin 2) A := Matrix.of fun k m => Yop s k m x

theorem kap_mul (x y : A) : kap s (x * y) = kap s x * kap s y := by
  ext k l; simp [kap, Xop_mul, Matrix.mul_apply]
theorem kap'_mul (x y : A) : kap' s (x * y) = kap' s x * kap' s y := by
  ext k l; simp [kap', Yop_mul, Matrix.mul_apply]

theorem kap_add (x y : A) : kap s (x + y) = kap s x + kap s y := by
  ext k l; simp [kap]
theorem kap'_add (x y : A) : kap' s (x + y) = kap' s x + kap' s y := by
  ext k l; simp [kap']

macro "a_norm" : tactic => `(tactic| (
  simp only [add_mul, mul_add, sub_eq_add_neg, neg_add, neg_mul, mul_neg, smul_add, smul_neg,
    smul_mul_assoc, mul_smul_comm, smul_smul, rel_ab, rel_ag, rel_bd, rel_gd, det_left',
    det_right', ← rel_bg, Units.val_pow_eq_pow_val, coe_sq_inv, one_smul, zero_smul, smul_zero,
    mul_zero, zero_mul, add_zero, zero_add, mul_one, one_mul]))

/-- **RTT.** `T κ(x) = κ'(x) T` for every `x`. -/
theorem rtt (x : A) : Tm s * kap s x = kap' s x * Tm s := by
  induction x using induction_abgd with
  | ha =>
    ext k l; fin_cases k <;> fin_cases l <;>
      simp [Tm, kap, kap', Matrix.mul_apply, Fin.sum_univ_two, Lα, Lγ, leftInvOp_apply',
        leftConv_apply] <;> a_norm <;> match_scalars <;> laurent
  | hb =>
    ext k l; fin_cases k <;> fin_cases l <;>
      simp [Tm, kap, kap', Matrix.mul_apply, Fin.sum_univ_two, Lα, Lδ, leftInvOp_apply',
        leftConv_apply] <;> a_norm <;> match_scalars <;> laurent
  | hg =>
    ext k l; fin_cases k <;> fin_cases l <;>
      simp [Tm, kap, kap', Matrix.mul_apply, Fin.sum_univ_two, Lα, Lγ, Lδ, leftInvOp_apply',
        leftConv_apply] <;> a_norm <;> match_scalars <;> laurent
  | hd =>
    ext k l; fin_cases k <;> fin_cases l <;>
      simp [Tm, kap, kap', Matrix.mul_apply, Fin.sum_univ_two, Lγ, Lδ, leftInvOp_apply',
        leftConv_apply] <;> a_norm <;> match_scalars <;> laurent
  | hscal c =>
    have h1 : kap s (algebraMap R A c) = Matrix.diagonal fun _ => algebraMap R A c := by
      ext m l
      simp [kap, leftInvOp_apply', Algebra.TensorProduct.algebraMap_apply, Matrix.one_apply,
        Matrix.diagonal_apply, ite_smul]
    have h2 : kap' s (algebraMap R A c) = Matrix.diagonal fun _ => algebraMap R A c := by
      ext m l
      simp [kap', leftConv_apply, Algebra.TensorProduct.one_def, Matrix.one_apply,
        Matrix.diagonal_apply, Algebra.algebraMap_eq_smul_one, ite_smul]
    rw [h1, h2]
    ext k l
    rw [Matrix.mul_diagonal, Matrix.diagonal_mul]
    exact (Algebra.commutes c _).symm
  | hadd x y hx hy =>
    rw [kap_add, kap'_add, Matrix.mul_add, Matrix.add_mul, hx, hy]
  | hmul x y hx hy =>
    rw [kap_mul, kap'_mul, ← Matrix.mul_assoc, hx, Matrix.mul_assoc, hy, Matrix.mul_assoc]

theorem rForm_flip_alpha : (rForm s).flip (α (s ^ 2)) = fc s 0 0 :=
  LinearMap.ext fun x => rForm_alpha s x
theorem rForm_flip_beta : (rForm s).flip (β (s ^ 2)) = fc s 0 1 :=
  LinearMap.ext fun x => rForm_beta s x
theorem rForm_flip_gamma : (rForm s).flip (γ (s ^ 2)) = fc s 1 0 :=
  LinearMap.ext fun x => rForm_gamma s x
theorem rForm_flip_delta : (rForm s).flip (δ (s ^ 2)) = fc s 1 1 :=
  LinearMap.ext fun x => rForm_delta s x

/-- `T ↦ Σ L(T₁) ∘ U ∘ G(T₂)`, with `L` left multiplication. -/
noncomputable def ThL (U : Module.End R A) : A ⊗[R] A →ₗ[R] Module.End R A :=
  TensorProduct.lift (LinearMap.mk₂ R
    (fun a b => LinearMap.mulLeft R a ∘ₗ U ∘ₗ (G s b).unop)
    (fun a a' b => LinearMap.ext fun x => by simp [add_mul])
    (fun c a b => LinearMap.ext fun x => by simp)
    (fun a b b' => LinearMap.ext fun x => by simp [mul_add])
    (fun c a b => LinearMap.ext fun x => by simp))

/-- `T ↦ Σ R(T₂) ∘ U ∘ K(T₁)`, with `R` right multiplication. -/
noncomputable def ThR (U : Module.End R A) : A ⊗[R] A →ₗ[R] Module.End R A :=
  TensorProduct.lift (LinearMap.mk₂ R
    (fun a b => LinearMap.mulRight R b ∘ₗ U ∘ₗ Kop s a)
    (fun a a' b => LinearMap.ext fun x => by simp [Kop, leftConv_add, add_mul])
    (fun c a b => LinearMap.ext fun x => by simp [Kop, leftConv_smul])
    (fun a b b' => LinearMap.ext fun x => by simp [mul_add])
    (fun c a b => LinearMap.ext fun x => by simp))

@[simp] theorem ThL_tmul (U : Module.End R A) (a b x : A) :
    ThL s U (a ⊗ₜ b) x = a * U ((G s b).unop x) := rfl

@[simp] theorem ThR_tmul (U : Module.End R A) (a b x : A) :
    ThR s U (a ⊗ₜ b) x = U (Kop s a x) * b := rfl

theorem ThL_add_left (U V : Module.End R A) (T : A ⊗[R] A) :
    ThL s (U + V) T = ThL s U T + ThL s V T := by
  induction T using TensorProduct.induction_on with
  | zero => simp
  | add u v hu hv => simp only [map_add, hu, hv]; abel
  | tmul a b => exact LinearMap.ext fun x => by simp [mul_add]

theorem ThR_add_left (U V : Module.End R A) (T : A ⊗[R] A) :
    ThR s (U + V) T = ThR s U T + ThR s V T := by
  induction T using TensorProduct.induction_on with
  | zero => simp
  | add u v hu hv => simp only [map_add, hu, hv]; abel
  | tmul a b => exact LinearMap.ext fun x => by simp [add_mul]

theorem ThL_zero_left (T : A ⊗[R] A) : ThL s 0 T = 0 := by
  induction T using TensorProduct.induction_on with
  | zero => simp
  | add u v hu hv => simp only [map_add, hu, hv, add_zero]
  | tmul a b => exact LinearMap.ext fun x => by simp

theorem ThR_zero_left (T : A ⊗[R] A) : ThR s 0 T = 0 := by
  induction T using TensorProduct.induction_on with
  | zero => simp
  | add u v hu hv => simp only [map_add, hu, hv, add_zero]
  | tmul a b => exact LinearMap.ext fun x => by simp

theorem ThL_mul (U : Module.End R A) (T₁ T₂ : A ⊗[R] A) :
    ThL s U (T₁ * T₂) = ThL s (ThL s U T₂) T₁ := by
  induction T₁ using TensorProduct.induction_on with
  | zero => simp
  | add u v hu hv => simp only [add_mul, map_add, hu, hv]
  | tmul a b =>
    induction T₂ using TensorProduct.induction_on with
    | zero => simp only [mul_zero, map_zero, ThL_zero_left]
    | add u v hu hv => simp only [mul_add, map_add, hu, hv, ThL_add_left]
    | tmul c d =>
      refine LinearMap.ext fun x => ?_
      simp only [Algebra.TensorProduct.tmul_mul_tmul, ThL_tmul, G_mul_unop, mul_assoc]

theorem ThR_mul (U : Module.End R A) (T₁ T₂ : A ⊗[R] A) :
    ThR s U (T₁ * T₂) = ThR s (ThR s U T₁) T₂ := by
  induction T₁ using TensorProduct.induction_on with
  | zero => simp [ThR_zero_left]
  | add u v hu hv => simp only [add_mul, map_add, hu, hv, ThR_add_left]
  | tmul a b =>
    induction T₂ using TensorProduct.induction_on with
    | zero => simp
    | add u v hu hv => simp only [mul_add, map_add, hu, hv]
    | tmul c d =>
      refine LinearMap.ext fun x => ?_
      simp only [Algebra.TensorProduct.tmul_mul_tmul, ThR_tmul, Kop_mul, mul_assoc]

theorem ThL_ThR (U : Module.End R A) (T₁ T₂ : A ⊗[R] A) :
    ThL s (ThR s U T₂) T₁ = ThR s (ThL s U T₁) T₂ := by
  induction T₁ using TensorProduct.induction_on with
  | zero => simp [ThR_zero_left]
  | add u v hu hv => simp only [map_add, hu, hv, ThR_add_left]
  | tmul a b =>
    induction T₂ using TensorProduct.induction_on with
    | zero => simp [ThL_zero_left]
    | add u v hu hv => simp only [map_add, hu, hv, ThL_add_left]
    | tmul c d =>
      refine LinearMap.ext fun x => ?_
      simp only [ThL_tmul, ThR_tmul, G_Kop_comm, mul_assoc]

/-- The operator form of the braiding: `Σ L(y₁) G(y₂) = Σ R(y₂) K(y₁)`. -/
theorem braiding_op (y : A) :
    ThL s 1 (coprod (s ^ 2) y) = ThR s 1 (coprod (s ^ 2) y) := by
  induction y using induction_abgd with
  | ha =>
    refine LinearMap.ext fun x => ?_
    have h := congrFun (congrFun (rtt s x) 0) 0
    simp [Tm, kap, kap', Matrix.mul_apply, Fin.sum_univ_two] at h
    simp [Kop, rForm_flip_alpha, rForm_flip_beta, h]
  | hb =>
    refine LinearMap.ext fun x => ?_
    have h := congrFun (congrFun (rtt s x) 0) 1
    simp [Tm, kap, kap', Matrix.mul_apply, Fin.sum_univ_two] at h
    simp [Kop, rForm_flip_alpha, rForm_flip_beta, h]
  | hg =>
    refine LinearMap.ext fun x => ?_
    have h := congrFun (congrFun (rtt s x) 1) 0
    simp [Tm, kap, kap', Matrix.mul_apply, Fin.sum_univ_two] at h
    simp [Kop, rForm_flip_gamma, rForm_flip_delta, h]
  | hd =>
    refine LinearMap.ext fun x => ?_
    have h := congrFun (congrFun (rtt s x) 1) 1
    simp [Tm, kap, kap', Matrix.mul_apply, Fin.sum_univ_two] at h
    simp [Kop, rForm_flip_gamma, rForm_flip_delta, h]
  | hscal c =>
    refine LinearMap.ext fun x => ?_
    have hK : (rForm s).flip (algebraMap R A c) = c • (counit (s ^ 2)).toLinearMap :=
      LinearMap.ext fun z => by simp [rForm_apply]
    rw [AlgHom.commutes, Algebra.TensorProduct.algebraMap_apply, ThL_tmul, ThR_tmul, Kop, hK,
      leftConv_smul, leftConv_counit]
    simp [Algebra.smul_def]
  | hadd y z hy hz => simp only [map_add, hy, hz]
  | hmul y z hy hz =>
    rw [map_mul, ThL_mul, hz, ThL_ThR, hy, ← ThR_mul]

/-- **CQ3, the braiding.** `Σ y₁ x₁ r(x₂, y₂) = Σ r(x₁, y₁) x₂ y₂`, written on
`Δx ⊗ Δy ∈ (O ⊗ O) ⊗ (O ⊗ O)` after regrouping to `(x₁ ⊗ y₁) ⊗ (x₂ ⊗ y₂)`. -/
theorem rForm_braiding (x y : A) :
    TensorProduct.rid R A
        (TensorProduct.map (LinearMap.mul' R A ∘ₗ (TensorProduct.comm R A A).toLinearMap)
          (TensorProduct.lift (rForm s))
          (TensorProduct.tensorTensorTensorComm R A A A A
            (coprod (s ^ 2) x ⊗ₜ[R] coprod (s ^ 2) y))) =
      TensorProduct.lid R A
        (TensorProduct.map (TensorProduct.lift (rForm s)) (LinearMap.mul' R A)
          (TensorProduct.tensorTensorTensorComm R A A A A
            (coprod (s ^ 2) x ⊗ₜ[R] coprod (s ^ 2) y))) := by
  have hL : ∀ T : A ⊗[R] A, ThL s 1 T x = TensorProduct.rid R A
      (TensorProduct.map (LinearMap.mul' R A ∘ₗ (TensorProduct.comm R A A).toLinearMap)
        (TensorProduct.lift (rForm s))
        (TensorProduct.tensorTensorTensorComm R A A A A (coprod (s ^ 2) x ⊗ₜ[R] T))) := by
    intro T
    induction T using TensorProduct.induction_on with
    | zero => simp
    | add u v hu hv => simp only [map_add, LinearMap.add_apply, tmul_add, hu, hv]
    | tmul a b =>
      rw [ThL_tmul, Module.End.one_apply, G_unop_apply, leftInvOp_apply']
      induction coprod (s ^ 2) x using TensorProduct.induction_on with
      | zero => simp
      | add u v hu hv => simp only [map_add, mul_add, add_tmul, hu, hv]
      | tmul c d => simp
  have hR : ∀ T : A ⊗[R] A, ThR s 1 T x = TensorProduct.lid R A
      (TensorProduct.map (TensorProduct.lift (rForm s)) (LinearMap.mul' R A)
        (TensorProduct.tensorTensorTensorComm R A A A A (coprod (s ^ 2) x ⊗ₜ[R] T))) := by
    intro T
    induction T using TensorProduct.induction_on with
    | zero => simp
    | add u v hu hv => simp only [map_add, LinearMap.add_apply, tmul_add, hu, hv]
    | tmul a b =>
      rw [ThR_tmul, Module.End.one_apply, Kop, leftConv_apply]
      induction coprod (s ^ 2) x using TensorProduct.induction_on with
      | zero => simp
      | add u v hu hv => simp only [map_add, add_mul, add_tmul, hu, hv]
      | tmul c d => simp
  rw [← hL, ← hR, braiding_op]

end QOU.AlgebraicSubstrate.OqSU2
