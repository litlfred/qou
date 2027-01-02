import CompactQuantumMetrics.OqSU2HopfObject
import MathlibExt.VacuumAlgebraNoetherianIff

set_option backward.isDefEq.respectTransparency false

/-!
# The fundamental comodule of `O_q(SU(2))`

The module `R²` with the coaction `e_j ↦ ∑ e_i ⊗ u_ij`. It has an invariant form `cap`, with `e₀ ⊗ e₁ ↦ 1` and
`e₁ ⊗ e₀ ↦ −q`, and the inverse invariant tensor `cup`; they satisfy the two zigzag identities. The twist is the
scalar `s³` and the braiding is `−s⁻³` on the form, where `q = s²`.
-/

set_option autoImplicit false

open TensorProduct DualQuasiBialgebra CategoryTheory MonoidalCategory

namespace QOU.AlgebraicSubstrate.OqSU2.Transmutation

universe u
variable {R : Type u} [CommRing R] (s : Rˣ)

local notation "Corep" => IsCorep (K := R) (s ^ 2 : Rˣ)
local notation "A" => SU2 s

section Sums

variable {ι κ M N H : Type*} [Fintype ι] [Fintype κ] [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]
  [Ring H] [Algebra R H]

theorem mul_sum_sum (x : ι → M) (a : ι → H) (y : κ → N) (b : κ → H) :
    TensorProduct.map (.id : M ⊗[R] N →ₗ[R] M ⊗[R] N) (LinearMap.mul' R H)
      (TensorProduct.tensorTensorTensorComm R M H N H ((∑ k, x k ⊗ₜ[R] a k) ⊗ₜ[R] ∑ l, y l ⊗ₜ[R] b l)) =
      ∑ k, ∑ l, (x k ⊗ₜ[R] y l) ⊗ₜ[R] (a k * b l) := by
  simp only [TensorProduct.sum_tmul, TensorProduct.tmul_sum, map_sum]
  exact Finset.sum_comm

theorem braid_sum_sum (f : H →ₗ[R] H →ₗ[R] R) (x : ι → M) (a : ι → H) (y : κ → N) (b : κ → H) :
    TensorProduct.comm R M N (TensorProduct.rid R _ (TensorProduct.map .id (TensorProduct.lift f)
      (TensorProduct.tensorTensorTensorComm R M H N H ((∑ k, x k ⊗ₜ[R] a k) ⊗ₜ[R] ∑ l, y l ⊗ₜ[R] b l)))) =
      ∑ k, ∑ l, f (a k) (b l) • (y l ⊗ₜ[R] x k) := by
  simp only [TensorProduct.sum_tmul, TensorProduct.tmul_sum, map_sum]
  refine Finset.sum_comm.trans (Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun l _ => ?_)
  simp

theorem sum_swap₂₂' {ι κ M : Type*} [Fintype ι] [Fintype κ] [AddCommMonoid M] (f : ι → ι → κ → κ → M) :
    ∑ i, ∑ j, ∑ k, ∑ l, f i j k l = ∑ k, ∑ l, ∑ i, ∑ j, f i j k l := by
  calc _ = ∑ i, ∑ k, ∑ l, ∑ j, f i j k l := Finset.sum_congr rfl fun i _ =>
        Finset.sum_comm.trans (Finset.sum_congr rfl fun k _ => Finset.sum_comm)
    _ = _ := Finset.sum_comm.trans (Finset.sum_congr rfl fun k _ => Finset.sum_comm)

end Sums

section OfCorep

variable {s} {ι κ : Type} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
  (C : ι → ι → SU2 s)

/-- The standard basis vector. -/
abbrev bv (R : Type u) [CommRing R] {ι : Type} [DecidableEq ι] (i : ι) : ι → R := Pi.single i 1

/-- `e_j ↦ ∑ e_i ⊗ C_ij`. -/
noncomputable def coactL : (ι → R) →ₗ[R] (ι → R) ⊗[R] A :=
  (Pi.basisFun R ι).constr R fun j => ∑ i, bv R i ⊗ₜ[R] C i j

theorem coactL_bv (j : ι) : coactL C (bv R j) = ∑ i, bv R i ⊗ₜ[R] C i j := by
  have h := (Pi.basisFun R ι).constr_basis R (fun j => ∑ i, bv R i ⊗ₜ[R] C i j) j
  rwa [Pi.basisFun_apply] at h

theorem ext_bv {N : Type*} [AddCommMonoid N] [Module R N] {f g : (ι → R) →ₗ[R] N}
    (h : ∀ i, f (bv R i) = g (bv R i)) : f = g :=
  (Pi.basisFun R ι).ext fun i => by rw [Pi.basisFun_apply]; exact h i

theorem ext_bv₂ {N : Type*} [AddCommMonoid N] [Module R N] {f g : (ι → R) ⊗[R] (κ → R) →ₗ[R] N}
    (h : ∀ i j, f (bv R i ⊗ₜ bv R j) = g (bv R i ⊗ₜ bv R j)) : f = g :=
  TensorProduct.ext (ext_bv fun i => ext_bv fun j => h i j)

/-- The comodule of a corepresentation. -/
noncomputable def corepCoaction (hC : Corep C) : Coaction R A (ι → R) where
  ρ := coactL C
  coassoc := LinearMap.congr_fun (f := (TensorProduct.assoc R (ι → R) A A).toLinearMap ∘ₗ
    TensorProduct.map (coactL C) .id ∘ₗ coactL C) (g := TensorProduct.map .id Coalgebra.comul ∘ₗ coactL C)
    (ext_bv fun j => by
      simp only [LinearMap.comp_apply, coactL_bv, map_sum, TensorProduct.map_tmul, comul_corep hC,
        TensorProduct.sum_tmul, TensorProduct.tmul_sum]
      exact Finset.sum_comm)
  rid_counit := LinearMap.congr_fun (f := (TensorProduct.rid R (ι → R)).toLinearMap ∘ₗ
    TensorProduct.map .id Coalgebra.counit ∘ₗ coactL C) (g := .id) (ext_bv fun j => by
      simp only [LinearMap.comp_apply, coactL_bv, map_sum, TensorProduct.map_tmul, counit_corep hC]
      change ∑ i, (if i = j then (1 : R) else 0) • bv R i = bv R j
      simp)

/-- The comodule of a corepresentation, as an object. -/
noncomputable def ofCorep (hC : Corep C) : Cat s := ⟨ι → R, corepCoaction C hC⟩

/-- The coaction of a tensor product, on basis vectors. -/
theorem tensor_corep {κ : Type} [Fintype κ] [DecidableEq κ] {D : κ → κ → SU2 s} (hC : Corep C) (hD : Corep D)
    (i : ι) (j : κ) : (ofCorep C hC ⊗ ofCorep D hD).coaction.ρ (bv R i ⊗ₜ[R] bv R j) =
      ∑ k, ∑ l, (bv R k ⊗ₜ[R] bv R l) ⊗ₜ[R] (C k i * D l j : SU2 s) := by
  change TensorProduct.map .id (LinearMap.mul' R A) (TensorProduct.tensorTensorTensorComm R _ _ _ _
    (coactL C (bv R i) ⊗ₜ[R] coactL D (bv R j))) = _
  rw [coactL_bv, coactL_bv]
  exact mul_sum_sum _ _ _ _

theorem braid_corep {κ : Type} [Fintype κ] [DecidableEq κ] {D : κ → κ → SU2 s} (hC : Corep C) (hD : Corep D)
    (i : ι) (j : κ) : (β_ (ofCorep C hC) (ofCorep D hD)).hom.lin (bv R i ⊗ₜ[R] bv R j) =
      ∑ k, ∑ l, rF s (C k i) (D l j) • (bv R l ⊗ₜ[R] bv R k) := by
  change TensorProduct.comm R _ _ (TensorProduct.rid R _ (TensorProduct.map .id (TensorProduct.lift (rF s))
    (TensorProduct.tensorTensorTensorComm R _ _ _ _ (coactL C (bv R i) ⊗ₜ[R] coactL D (bv R j))))) = _
  rw [coactL_bv, coactL_bv]
  exact braid_sum_sum (rF s) _ _ _ _

theorem twist_corep (hC : Corep C) (j : ι) (c : R) (hc : ∀ i, (balancing s).θ.1 (C i j) = if i = j then c else 0) :
    (MathlibExt.BalancedCategory.twist (ofCorep C hC)).lin (bv R j) = c • bv R j := by
  change TensorProduct.rid R _ (TensorProduct.map .id (balancing s).θ.1.lin (coactL C (bv R j))) = _
  rw [coactL_bv]
  simp only [map_sum]
  change ∑ i, (balancing s).θ.1 (C i j) • bv R i = _
  simp [hc]

end OfCorep

/-- The fundamental comodule. -/
noncomputable def vObj : Cat s := ofCorep (fund (s ^ 2)) isCorep_fund

/-- The coefficients of the invariant form. -/
def capM (s : Rˣ) : Fin 2 → Fin 2 → R := ![![0, 1], ![-((s : R) ^ 2), 0]]
/-- The coefficients of the invariant tensor. -/
def cupM (s : Rˣ) : Fin 2 → Fin 2 → R := ![![0, -(((s⁻¹ : Rˣ) : R) ^ 2)], ![1, 0]]

theorem cupM_capM (i j : Fin 2) : ∑ k, cupM s i k * capM s k j = if i = j then 1 else 0 := by
  fin_cases i <;> fin_cases j <;> simp [cupM, capM, ← mul_pow]
theorem capM_cupM (i j : Fin 2) : ∑ k, capM s i k * cupM s k j = if i = j then 1 else 0 := by
  fin_cases i <;> fin_cases j <;> simp [cupM, capM, ← mul_pow]

theorem neg_smul' (c : R) (x : OqSU2 R (s ^ 2)) : (-c) • x = -(c • x) := neg_smul c x

theorem cap_inv (i j : Fin 2) : ∑ k, ∑ l, capM s k l • (fund (s ^ 2) k i * fund (s ^ 2) l j : OqSU2 R (s ^ 2)) =
    capM s i j • 1 := by
  obtain ⟨-, ag, bd, -, bg, dl, dr⟩ := quadruple (R := R) (s ^ 2)
  have hq : (((s ^ 2 : Rˣ)) : R) = (s : R) ^ 2 := by push_cast; rfl
  have h1 : (s : R) ^ 2 * (((s ^ 2)⁻¹ : Rˣ) : R) = 1 := by rw [← hq]; exact Units.mul_inv _
  rw [hq] at ag bd dl
  fin_cases i <;> fin_cases j <;> simp only [Fin.sum_univ_two, fund, capM, Fin.zero_eta, Fin.mk_one, Fin.isValue,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val', Matrix.cons_val_fin_one, zero_smul, one_smul,
    zero_add, add_zero, neg_smul']
  · rw [ag, add_neg_cancel]
  · rw [← bg, ← sub_eq_add_neg, dl]
  · rw [← dr, smul_sub, smul_smul, h1, one_smul]; abel
  · rw [bd, add_neg_cancel]

theorem cup_inv (i j : Fin 2) : ∑ k, ∑ l, cupM s k l • (fund (s ^ 2) i k * fund (s ^ 2) j l : OqSU2 R (s ^ 2)) =
    cupM s i j • 1 := by
  obtain ⟨ab, -, -, gd, bg, dl, dr⟩ := quadruple (R := R) (s ^ 2)
  have hq : (((s ^ 2 : Rˣ)) : R) = (s : R) ^ 2 := by push_cast; rfl
  have hq' : (((s ^ 2)⁻¹ : Rˣ) : R) = ((s⁻¹ : Rˣ) : R) ^ 2 := by rw [← inv_pow]; push_cast; rfl
  have h1 : ((s⁻¹ : Rˣ) : R) ^ 2 * (s : R) ^ 2 = 1 := by rw [← mul_pow, Units.inv_mul, one_pow]
  rw [hq] at ab gd dl
  rw [hq'] at dr
  fin_cases i <;> fin_cases j <;> simp only [Fin.sum_univ_two, fund, cupM, Fin.zero_eta, Fin.mk_one, Fin.isValue,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val', Matrix.cons_val_fin_one, zero_smul, one_smul,
    zero_add, add_zero, neg_smul']
  · rw [ab, smul_smul, h1, one_smul, neg_add_cancel]
  · rw [← dl, smul_sub, smul_smul, h1, one_smul]; abel
  · rw [← bg, ← dr]; abel
  · rw [gd, smul_smul, h1, one_smul, neg_add_cancel]

/-- The form, as a linear map. -/
noncomputable def capL : (Fin 2 → R) ⊗[R] (Fin 2 → R) →ₗ[R] R :=
  ∑ i, ∑ j, capM s i j • (LinearMap.mul' R R ∘ₗ TensorProduct.map (LinearMap.proj i) (LinearMap.proj j))

theorem capL_bv (i j : Fin 2) : capL s (bv R i ⊗ₜ bv R j) = capM s i j := by
  fin_cases i <;> fin_cases j <;> simp [capL, Pi.single_apply]

theorem cup_sum {ι' : Type*} [Fintype ι'] {M : Type*} [AddCommGroup M] [Module R M] {H : Type*} [Ring H] [Algebra R H] (c : ι' → ι' → R)
    (e : ι' → ι' → M) (a : ι' → ι' → ι' → ι' → H) (h : ∀ k l, ∑ i, ∑ j, c i j • a k l i j = c k l • (1 : H)) :
    ∑ i, ∑ j, c i j • ∑ k, ∑ l, e k l ⊗ₜ[R] a k l i j = (∑ i, ∑ j, c i j • e i j) ⊗ₜ[R] (1 : H) := by
  simp only [Finset.smul_sum, TensorProduct.sum_tmul]
  refine (sum_swap₂₂' _).trans (Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun l _ => ?_)
  rw [← TensorProduct.smul_tmul', ← TensorProduct.tmul_smul, ← h k l]
  simp only [TensorProduct.tmul_sum, TensorProduct.tmul_smul]

theorem cap_sum {ι' : Type*} [Fintype ι'] {M : Type*} [AddCommGroup M] [Module R M] {H : Type*} [Ring H] [Algebra R H] (f : M →ₗ[R] R)
    (c : ι' → ι' → R) (e : ι' → ι' → M) (he : ∀ i j, f (e i j) = c i j) (a : ι' → ι' → H) (x : R)
    (h : ∑ k, ∑ l, c k l • a k l = x • (1 : H)) :
    TensorProduct.map f .id (∑ k, ∑ l, e k l ⊗ₜ[R] a k l) = x ⊗ₜ[R] (1 : H) := by
  have h' := congrArg (fun a : H => (1 : R) ⊗ₜ[R] a) h
  simp only [TensorProduct.tmul_sum, TensorProduct.tmul_smul, TensorProduct.smul_tmul', smul_eq_mul,
    _root_.mul_one] at h'
  simp only [map_sum, TensorProduct.map_tmul, he, LinearMap.id_apply, h']

theorem cap_colinear (i j : Fin 2) : TensorProduct.map (capL s) .id
    (∑ k, ∑ l, (bv R k ⊗ₜ[R] bv R l) ⊗ₜ[R] (fund (s ^ 2) k i * fund (s ^ 2) l j : SU2 s)) =
      capM s i j ⊗ₜ[R] (1 : SU2 s) :=
  cap_sum (capL s) (capM s) _ (capL_bv s) _ _ (cap_inv s i j)

theorem cup_colinear : ∑ i, ∑ j, cupM s i j •
    ∑ k, ∑ l, (bv R k ⊗ₜ[R] bv R l) ⊗ₜ[R] (fund (s ^ 2) k i * fund (s ^ 2) l j : SU2 s) =
      (∑ i, ∑ j, cupM s i j • (bv R i ⊗ₜ[R] bv R j)) ⊗ₜ[R] (1 : SU2 s) :=
  cup_sum (cupM s) _ _ (cup_inv s)

/-- The invariant form `V ⊗ V ⟶ 𝟙`. -/
noncomputable def capC : vObj s ⊗ vObj s ⟶ 𝟙_ (Cat s) :=
  Comod.homMk (capL s) (ext_bv₂ fun i j => by
    refine (congrArg (fun x : R => x ⊗ₜ[R] (1 : SU2 s)) (capL_bv s i j)).trans (.trans ?_
      (congrArg (TensorProduct.map (capL s) .id) (tensor_corep _ isCorep_fund isCorep_fund i j)).symm)
    refine .trans ?_ (cap_colinear s i j).symm
    rfl)

/-- The invariant tensor `𝟙 ⟶ V ⊗ V`. -/
noncomputable def cupC : 𝟙_ (Cat s) ⟶ vObj s ⊗ vObj s :=
  Comod.homMk (LinearMap.toSpanSingleton R _ (∑ i, ∑ j, cupM s i j • (bv R i ⊗ₜ[R] bv R j))) (LinearMap.ext_ring (by
    refine (congrArg (vObj s ⊗ vObj s).coaction.ρ (one_smul R (∑ i, ∑ j, cupM s i j • (bv R i ⊗ₜ[R] bv R j)))).trans
      (.trans ?_
      (congrArg (· ⊗ₜ[R] (1 : SU2 s)) (one_smul R (∑ i, ∑ j, cupM s i j • (bv R i ⊗ₜ[R] bv R j)))).symm)
    refine .trans ?_ (cup_colinear s)
    simp only [map_sum, map_smul]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ =>
      congrArg _ (tensor_corep _ isCorep_fund isCorep_fund i j)))

/-! ### Zigzags, twist and braiding -/

theorem snake_left_gen {V : Type*} [AddCommGroup V] [Module R V] (e : Fin 2 → V) (f : V ⊗[R] V →ₗ[R] R)
    (hf : ∀ i j, f (e i ⊗ₜ e j) = capM s i j) (j : Fin 2) :
    TensorProduct.rid R _ (TensorProduct.map .id f (TensorProduct.assoc R V V V
      ((∑ i, ∑ k, cupM s i k • (e i ⊗ₜ[R] e k)) ⊗ₜ[R] e j))) = e j := by
  simp only [TensorProduct.sum_tmul, map_sum, ← TensorProduct.smul_tmul', map_smul,
    TensorProduct.assoc_tmul, TensorProduct.map_tmul, hf, TensorProduct.rid_tmul, LinearMap.id_apply,
    smul_smul, ← Finset.sum_smul, cupM_capM]
  simp

theorem snake_right_gen {V : Type*} [AddCommGroup V] [Module R V] (e : Fin 2 → V) (f : V ⊗[R] V →ₗ[R] R)
    (hf : ∀ i j, f (e i ⊗ₜ e j) = capM s i j) (j : Fin 2) :
    TensorProduct.lid R _ (TensorProduct.map f .id ((TensorProduct.assoc R V V V).symm
      (e j ⊗ₜ[R] (∑ i, ∑ k, cupM s i k • (e i ⊗ₜ[R] e k))))) = e j := by
  simp only [TensorProduct.tmul_sum, map_sum, TensorProduct.tmul_smul, map_smul,
    TensorProduct.assoc_symm_tmul, TensorProduct.map_tmul, hf, TensorProduct.lid_tmul, LinearMap.id_apply,
    smul_smul]
  rw [Finset.sum_comm]
  simp only [mul_comm (cupM s _ _), ← Finset.sum_smul, capM_cupM]
  simp

theorem snake_left : (λ_ (vObj s)).inv ≫ cupC s ▷ vObj s ≫ (α_ _ _ _).hom ≫ vObj s ◁ capC s ≫
    (ρ_ (vObj s)).hom = 𝟙 (vObj s) := by
  refine Comod.Hom.ext (ext_bv fun j => ?_)
  change TensorProduct.rid R _ (TensorProduct.map .id (capL s) ((α_ (vObj s) (vObj s) (vObj s)).hom.lin
    (((1 : R) • ∑ i, ∑ k, cupM s i k • (bv R i ⊗ₜ[R] bv R k)) ⊗ₜ[R] bv R j))) = bv R j
  rw [assoc_lin, one_smul]
  exact snake_left_gen s (bv R) _ (capL_bv s) j

theorem snake_right : (ρ_ (vObj s)).inv ≫ vObj s ◁ cupC s ≫ (α_ _ _ _).inv ≫ capC s ▷ vObj s ≫
    (λ_ (vObj s)).hom = 𝟙 (vObj s) := by
  refine Comod.Hom.ext (ext_bv fun j => ?_)
  change TensorProduct.lid R _ (TensorProduct.map (capL s) .id ((α_ (vObj s) (vObj s) (vObj s)).inv.lin
    (bv R j ⊗ₜ[R] ((1 : R) • ∑ i, ∑ k, cupM s i k • (bv R i ⊗ₜ[R] bv R k))))) = bv R j
  rw [assoc_inv_lin, one_smul]
  exact snake_right_gen s (bv R) _ (capL_bv s) j

theorem r_fund (i j k l : Fin 2) : rF s (fund (s ^ 2) i j : OqSU2 R (s ^ 2)) (fund (s ^ 2) k l : OqSU2 R (s ^ 2)) =
    if i = j ∧ k = l then (if i = k then (s : R) else ((s⁻¹ : Rˣ) : R)) else
      if i = 1 ∧ j = 0 ∧ k = 0 ∧ l = 1 then (s : R) - ((s⁻¹ : Rˣ) : R) ^ 3 else 0 := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16⟩ := rForm_generators s
  change rForm s _ _ = _
  fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;> simp [fund, *]

theorem braid_capC : (β_ (vObj s) (vObj s)).hom ≫ capC s = (-(((s⁻¹ : Rˣ) : R) ^ 3)) • capC s := by
  have h1 : (s : R) * ((s⁻¹ : Rˣ) : R) = 1 := Units.mul_inv s
  refine Comod.Hom.ext (ext_bv₂ fun i j => ?_)
  change capL s ((β_ (vObj s) (vObj s)).hom.lin (bv R i ⊗ₜ[R] bv R j)) =
    -(((s⁻¹ : Rˣ) : R) ^ 3) • capL s (bv R i ⊗ₜ[R] bv R j)
  refine (congrArg (capL s) (braid_corep _ isCorep_fund isCorep_fund i j)).trans ?_
  simp only [map_sum, map_smul, capL_bv, r_fund]
  fin_cases i <;> fin_cases j <;> simp [capM, Fin.sum_univ_two]
  · linear_combination (-(s : R)) * h1
  · linear_combination (-((s⁻¹ : Rˣ) : R) * ((s : R) * ((s⁻¹ : Rˣ) : R) + 1)) * h1

theorem antipode_sq_fund (i j : Fin 2) : aS s (aS s (fund (s ^ 2) i j)) =
    (![![1, ((s⁻¹ : Rˣ) : R) ^ 4], ![(s : R) ^ 4, 1]] i j) • (fund (s ^ 2) i j : OqSU2 R (s ^ 2)) := by
  change antipode (s ^ 2) (antipode (s ^ 2) _) = _
  have hq : (((s ^ 2 : Rˣ)) : R) = (s : R) ^ 2 := by push_cast; rfl
  have hq' : (((s ^ 2)⁻¹ : Rˣ) : R) = ((s⁻¹ : Rˣ) : R) ^ 2 := by rw [← inv_pow]; push_cast; rfl
  fin_cases i <;> fin_cases j
  · simp [fund]
  · change antipode (s ^ 2) (antipode (s ^ 2) (β (s ^ 2))) = ((s⁻¹ : Rˣ) : R) ^ 4 • β (s ^ 2)
    rw [antipode_beta, map_smul, antipode_beta, smul_smul, hq']; congr 1; ring
  · change antipode (s ^ 2) (antipode (s ^ 2) (γ (s ^ 2))) = (s : R) ^ 4 • γ (s ^ 2)
    rw [antipode_gamma, map_smul, antipode_gamma, smul_smul, hq]; congr 1; ring
  · simp [fund]

theorem twist_fund (i j : Fin 2) :
    (balancing s).θ.1 (fund (s ^ 2) i j : OqSU2 R (s ^ 2)) = if i = j then (s : R) ^ 3 else 0 := by
  have h1 : (s : R) * ((s⁻¹ : Rˣ) : R) = 1 := Units.mul_inv s
  have hq : (((s ^ 2 : Rˣ)) : R) = (s : R) ^ 2 := by push_cast; rfl
  have hq' : (((s ^ 2)⁻¹ : Rˣ) : R) = ((s⁻¹ : Rˣ) : R) ^ 2 := by rw [← inv_pow]; push_cast; rfl
  change (charF s (chiInv s) * upsF s) (fund (s ^ 2) i j : OqSU2 R (s ^ 2)) = _
  refine (conv_corep₁ isCorep_fund _ _ i j).trans ?_
  have hu : ∀ k, upsF s (fund (s ^ 2) k j : OqSU2 R (s ^ 2)) =
      ∑ a, (![![1, ((s⁻¹ : Rˣ) : R) ^ 4], ![(s : R) ^ 4, 1]] k a) *
        rF s (fund (s ^ 2) k a : OqSU2 R (s ^ 2)) (fund (s ^ 2) a j : OqSU2 R (s ^ 2)) := fun k => by
    refine (upsF_corep isCorep_fund k j).trans (Finset.sum_congr rfl fun a _ => ?_)
    refine (congrArg (fun x => rF s x (fund (s ^ 2) a j : OqSU2 R (s ^ 2))) (antipode_sq_fund s k a)).trans ?_
    rw [map_smul]; rfl
  simp only [hu, r_fund]
  change ∑ p, diagCharAlgHom (s ^ 2) (s ^ 2) (fund (s ^ 2) i p) * _ = _
  simp only [diagChar_fund, hq, hq', Fin.sum_univ_two]
  fin_cases i <;> fin_cases j <;> simp
  · ring
  · linear_combination ((s : R) ^ 3 * ((s : R) * ((s⁻¹ : Rˣ) : R) + 1) - ((s⁻¹ : Rˣ) : R) *
      ((s : R) * ((s⁻¹ : Rˣ) : R) + 1) * ((s : R) ^ 2 * ((s⁻¹ : Rˣ) : R) ^ 2 + 1) + ((s⁻¹ : Rˣ) : R)) * h1

theorem twist_vObj : MathlibExt.BalancedCategory.twist (vObj s) = ((s : R) ^ 3) • 𝟙 (vObj s) := by
  refine Comod.Hom.ext (ext_bv fun j => ?_)
  exact (twist_corep _ isCorep_fund j ((s : R) ^ 3) fun i => twist_fund s i j).trans rfl

theorem capC_epi : Epi (capC s) := ⟨fun {W} f g h => Comod.Hom.ext (LinearMap.ext_ring (by
  have e : capL s (bv R 0 ⊗ₜ[R] bv R 1) = 1 := capL_bv s 0 1
  have h' := LinearMap.congr_fun (congrArg Comod.Hom.lin h) (bv R 0 ⊗ₜ[R] bv R 1)
  exact ((congrArg f.lin e).symm.trans h').trans (congrArg g.lin e)))⟩

theorem braid_highest : (β_ (vObj s) (vObj s)).hom.lin (bv R (0 : Fin 2) ⊗ₜ[R] bv R (0 : Fin 2)) = (s : R) • (bv R (0 : Fin 2) ⊗ₜ[R] bv R (0 : Fin 2)) := by
  refine (braid_corep _ isCorep_fund isCorep_fund 0 0).trans ?_
  simp [r_fund, Fin.sum_univ_two]

/-- The braiding of `V` with itself differs from its inverse when `s² ≠ 1`: on `e₀ ⊗ e₀` it is `s`. -/
theorem braid_ne_inv (h : (s : R) ^ 2 ≠ 1) :
    (β_ (vObj s) (vObj s)).hom.lin ≠ (β_ (vObj s) (vObj s)).inv.lin := fun e => h <| by
  have h1 := LinearMap.congr_fun (congrArg Comod.Hom.lin (β_ (vObj s) (vObj s)).hom_inv_id) (bv R (0 : Fin 2) ⊗ₜ[R] bv R (0 : Fin 2))
  have h2 : (β_ (vObj s) (vObj s)).hom.lin ((β_ (vObj s) (vObj s)).hom.lin (bv R (0 : Fin 2) ⊗ₜ[R] bv R (0 : Fin 2))) =
      bv R (0 : Fin 2) ⊗ₜ[R] bv R (0 : Fin 2) := (LinearMap.congr_fun e _).trans h1
  have h3 := (congrArg (β_ (vObj s) (vObj s)).hom.lin (braid_highest s)).symm.trans h2
  have h4 : (s : R) • ((s : R) • (bv R (0 : Fin 2) ⊗ₜ[R] bv R (0 : Fin 2))) = (bv R (0 : Fin 2) ⊗ₜ[R] bv R (0 : Fin 2) : (Fin 2 → R) ⊗[R] (Fin 2 → R)) :=
    ((congrArg ((s : R) • ·) (braid_highest s)).symm.trans (map_smul _ _ _).symm).trans h3
  have h5 := congrArg (LinearMap.mul' R R ∘ₗ TensorProduct.map (LinearMap.proj 0) (LinearMap.proj 0)) h4
  simpa [pow_two] using h5

end QOU.AlgebraicSubstrate.OqSU2.Transmutation
