import CompactQuantumMetrics.OqSU2FundamentalObject
import MathlibExt.DualQuasiBialgebra.Split

/-!
# The adjoint object of `O_q(SU(2))`

The map `e_i ⊗ e_j ↦ ∑ cap_im u_mj` from `V ⊗ V` to `O_q(SU(2))` with its adjoint coaction is injective and
colinear, and the counit restricts to the form `cap`. The adjoint object is the kernel of `cap`. It has no nonzero
invariant vector when `s⁸ - 1` is a unit: on the kernel of `cap` the braiding is `s`, so the twist is `s⁸`, while the
twist of an invariant vector is `1`.
-/

set_option autoImplicit false

open TensorProduct DualQuasiBialgebra CategoryTheory MonoidalCategory

namespace QOU.AlgebraicSubstrate.OqSU2.Transmutation

universe u
variable {R : Type u} [CommRing R] (s : Rˣ)

local notation "Corep" => IsCorep (K := R) (s ^ 2 : Rˣ)
local notation "A" => SU2 s

section Coefficients

variable {s} {ι : Type} [Fintype ι] [DecidableEq ι] {C : ι → ι → SU2 s}

/-- For an invariant form `c`: `∑ c_pm S(u_ip) = ∑ …`, that is `S(u_mk)` moves across the form. -/
theorem form_antipode (hC : Corep C) (c : ι → ι → R)
    (hc : ∀ i j, ∑ k, ∑ l, c k l • (C k i * C l j : SU2 s) = c i j • 1) (i m : ι) :
    ∑ j, c i j • (aS s (C j m) : SU2 s) = ∑ k, c k m • C k i := by
  have h : ∀ j, c i j • (aS s (C j m) : SU2 s) = ∑ k, ∑ l, c k l • (C k i * (C l j * aS s (C j m)) : SU2 s) :=
    fun j => by
      rw [← _root_.one_mul (aS s (C j m)), ← smul_mul_assoc, ← hc i j]
      simp only [Finset.sum_mul, smul_mul_assoc, mul_assoc, _root_.one_mul]
  have h2 : ∀ l, ∑ j, (C l j * aS s (C j m) : SU2 s) = if l = m then 1 else 0 := fun l => mul_antipode_corep hC l m
  calc _ = ∑ k, ∑ l, c k l • (C k i * ∑ j, (C l j * aS s (C j m)) : SU2 s) := by
        simp only [h, Finset.mul_sum, Finset.smul_sum]
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun k _ => Finset.sum_comm
    _ = _ := by simp [h2]

end Coefficients

theorem sum_rot₃' {ι M : Type*} [Fintype ι] [AddCommMonoid M] (f : ι → ι → ι → M) :
    ∑ a, ∑ b, ∑ c, f a b c = ∑ c, ∑ b, ∑ a, f a b c :=
  (Finset.sum_congr rfl fun _ _ => Finset.sum_comm).trans
    (Finset.sum_comm.trans (Finset.sum_congr rfl fun _ _ => Finset.sum_comm))

/-- The fundamental matrix, with entries in `SU2 s`. -/
noncomputable abbrev uS (s : Rˣ) (i j : Fin 2) : SU2 s := fund (s ^ 2) i j

/-- `e_i ⊗ e_j ↦ ∑ cap_im u_mj`. -/
noncomputable def coefL : (Fin 2 → R) ⊗[R] (Fin 2 → R) →ₗ[R] A :=
  TensorProduct.lift ((Pi.basisFun R (Fin 2)).constr R fun i => (Pi.basisFun R (Fin 2)).constr R fun j =>
    ∑ m, capM s i m • uS s m j)

theorem coefL_bv (i j : Fin 2) :
    coefL s (bv R i ⊗ₜ[R] bv R j) = ∑ m, capM s i m • uS s m j := by
  have h1 := (Pi.basisFun R (Fin 2)).constr_basis R (fun i => (Pi.basisFun R (Fin 2)).constr R fun j =>
    ∑ m, capM s i m • uS s m j) i
  have h2 := (Pi.basisFun R (Fin 2)).constr_basis R (fun j => ∑ m, capM s i m • uS s m j) j
  rw [Pi.basisFun_apply] at h1 h2
  exact (LinearMap.congr_fun h1 _).trans h2

/-- A left inverse of `coefL`, on the monomial basis. -/
noncomputable def coefInv : A →ₗ[R] (Fin 2 → R) ⊗[R] (Fin 2 → R) :=
  (pbwBasis (R := R) (s ^ 2)).constr R fun i =>
    if i = (1, 0, 0) then (-((s⁻¹ : Rˣ) : R) ^ 2) • (bv R 1 ⊗ₜ[R] bv R 0) else
    if i = (-1, 0, 0) then bv R 0 ⊗ₜ[R] bv R 1 else
    if i = (0, 1, 0) then (-((s⁻¹ : Rˣ) : R) ^ 2) • (bv R 1 ⊗ₜ[R] bv R 1) else
    if i = (0, 0, 1) then bv R 0 ⊗ₜ[R] bv R 0 else 0

theorem coefInv_fund (i j : Fin 2) : coefInv s (uS s i j) =
    if i = 0 then (-((s⁻¹ : Rˣ) : R) ^ 2) • (bv R 1 ⊗ₜ[R] bv R j) else bv R 0 ⊗ₜ[R] bv R j := by
  have h := fun k => (pbwBasis (R := R) (s ^ 2)).constr_basis R (fun i : MonoIdx =>
    if i = (1, 0, 0) then (-((s⁻¹ : Rˣ) : R) ^ 2) • (bv R (1 : Fin 2) ⊗ₜ[R] bv R (0 : Fin 2)) else
    if i = (-1, 0, 0) then bv R 0 ⊗ₜ[R] bv R 1 else
    if i = (0, 1, 0) then (-((s⁻¹ : Rˣ) : R) ^ 2) • (bv R 1 ⊗ₜ[R] bv R 1) else
    if i = (0, 0, 1) then bv R 0 ⊗ₜ[R] bv R 0 else 0) k
  simp only [pbwBasis_apply] at h
  fin_cases i <;> fin_cases j
  · refine .trans (congrArg (coefInv s) ?_) ((h (1, 0, 0)).trans ?_)
    · simp [pbwMono, monoA, monoY, uS, fund]; rfl
    · simp
  · refine .trans (congrArg (coefInv s) ?_) ((h (0, 1, 0)).trans ?_)
    · simp [pbwMono, monoA, monoY, uS, fund]; rfl
    · simp
  · refine .trans (congrArg (coefInv s) ?_) ((h (0, 0, 1)).trans ?_)
    · simp [pbwMono, monoA, monoY, uS, fund]; rfl
    · simp
  · refine .trans (congrArg (coefInv s) ?_) ((h (-1, 0, 0)).trans ?_)
    · simp [pbwMono, monoD, monoY, uS, fund]; rfl
    · simp

theorem coefInv_coefL : coefInv s ∘ₗ coefL s = .id := ext_bv₂ fun i j => by
  have h1 : ((s⁻¹ : Rˣ) : R) ^ 2 * (s : R) ^ 2 = 1 := by rw [← mul_pow, Units.inv_mul, one_pow]
  have h1' : (s : R) ^ 2 * ((s⁻¹ : Rˣ) : R) ^ 2 = 1 := (mul_comm _ _).trans h1
  rw [LinearMap.comp_apply, coefL_bv]
  have h : ∀ m, coefInv s (uS s m j) = _ := fun m => coefInv_fund s m j
  rw [map_sum]
  simp only [map_smul, h, Fin.sum_univ_two]
  fin_cases i <;> simp [capM, smul_smul, h1']

theorem coefL_injective : Function.Injective (coefL s) :=
  Function.LeftInverse.injective (g := coefInv s) (LinearMap.congr_fun (coefInv_coefL s))

theorem coefL_colinear (i j : Fin 2) : adL s (∑ m, capM s i m • uS s m j) =
    ∑ p, ∑ l, coefL s (bv R p ⊗ₜ[R] bv R l) ⊗ₜ[R] (uS s p i * uS s l j : SU2 s) := by
  have hC : Corep (uS s) := isCorep_fund
  have hf := form_antipode hC (capM s) (cap_inv s) i
  calc _ = ∑ k, ∑ l, uS s k l ⊗ₜ[R]
        ((∑ m, capM s i m • (aS s (uS s m k))) * uS s l j : SU2 s) := by
        have h : ∀ m, adL s (uS s m j) = _ := fun m => adL_corep hC m j
        simp only [map_sum, map_smul, h, Finset.sum_mul, TensorProduct.tmul_sum, smul_mul_assoc,
          TensorProduct.tmul_smul, Finset.smul_sum]
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun k _ => Finset.sum_comm
    _ = _ := by
        simp only [hf, coefL_bv, Finset.sum_mul, TensorProduct.tmul_sum, TensorProduct.sum_tmul, smul_mul_assoc,
          TensorProduct.tmul_smul, TensorProduct.smul_tmul']
        exact sum_rot₃' _

/-- The colinear map `V ⊗ V ⟶ A`. -/
noncomputable def coefC : vObj s ⊗ vObj s ⟶ aObj s :=
  Comod.homMk (coefL s) (ext_bv₂ fun i j => by
    refine (congrArg (adL s) (coefL_bv s i j)).trans ((coefL_colinear s i j).trans ?_)
    refine .trans ?_ (congrArg (TensorProduct.map (coefL s) .id) (tensor_corep _ isCorep_fund isCorep_fund i j)).symm
    simp only [map_sum]; rfl)

theorem coefC_counit : coefC s ≫ epsC s = capC s := by
  refine Comod.Hom.ext (ext_bv₂ fun i j => ?_)
  refine (congrArg (Coalgebra.counit (R := R)) (coefL_bv s i j)).trans (.trans ?_ (capL_bv s i j).symm)
  have h : ∀ m, Coalgebra.counit (R := R) (uS s m j) = if m = j then 1 else 0 := fun m =>
    counit_corep isCorep_fund m j
  rw [map_sum]
  simp only [map_smul, h]
  simp

theorem hecke_aux {V : Type*} [AddCommGroup V] [Module R V] (e : Fin 2 → V) (i j : Fin 2) :
    ∑ k, ∑ l, rF s (fund (s ^ 2) k i : OqSU2 R (s ^ 2)) (fund (s ^ 2) l j : OqSU2 R (s ^ 2)) • (e l ⊗ₜ[R] e k) =
      (s : R) • (e i ⊗ₜ[R] e j) + ((s⁻¹ : Rˣ) : R) • capM s i j • ∑ i, ∑ j, cupM s i j • (e i ⊗ₜ[R] e j) := by
  have h1 : (s : R) * ((s⁻¹ : Rˣ) : R) = 1 := Units.mul_inv s
  simp only [r_fund, Fin.sum_univ_two]
  fin_cases i <;> fin_cases j <;> simp [capM, cupM, smul_smul]
  · module
  · have h2 : ((s⁻¹ : Rˣ) : R) * ((s : R) ^ 2 * ((s⁻¹ : Rˣ) : R) ^ 2) = ((s⁻¹ : Rˣ) : R) := by
      linear_combination ((s⁻¹ : Rˣ) : R) * ((s : R) * ((s⁻¹ : Rˣ) : R) + 1) * h1
    have h3 : ((s⁻¹ : Rˣ) : R) * (s : R) ^ 2 = (s : R) := by linear_combination (s : R) * h1
    rw [h2, h3]; module

/-- The braiding of `V` with itself is `s` plus a map through the unit object. -/
theorem braid_hecke : (β_ (vObj s) (vObj s)).hom =
    (s : R) • 𝟙 _ + ((s⁻¹ : Rˣ) : R) • (capC s ≫ cupC s) := by
  refine Comod.Hom.ext (ext_bv₂ fun i j => ?_)
  refine (braid_corep _ isCorep_fund isCorep_fund i j).trans ?_
  have h : (capC s ≫ cupC s).lin (bv R i ⊗ₜ[R] bv R j) =
      capM s i j • ∑ i, ∑ j, cupM s i j • (bv R i ⊗ₜ[R] bv R j) :=
    congrArg (cupC s).lin (capL_bv s i j)
  refine .trans ?_ (congrArg (fun x : (Fin 2 → R) ⊗[R] (Fin 2 → R) =>
    (s : R) • (bv R i ⊗ₜ[R] bv R j) + ((s⁻¹ : Rˣ) : R) • x) h).symm
  exact hecke_aux s (bv R) i j

/-- The scalar `cup ≫ cap`. -/
theorem cup_cap : cupC s ≫ capC s = (-((s : R) ^ 2 + ((s⁻¹ : Rˣ) : R) ^ 2)) • 𝟙 (𝟙_ (Cat s)) := by
  refine Comod.Hom.ext (LinearMap.ext_ring ?_)
  refine (congrArg (capL s) (one_smul R (∑ i, ∑ j, cupM s i j • (bv R i ⊗ₜ[R] bv R j)))).trans ?_
  simp only [map_sum, map_smul, capL_bv]
  refine .trans ?_ (_root_.mul_one _).symm
  simp [capM, cupM, Fin.sum_univ_two]

variable {s}

theorem isUnit_loop (h8 : IsUnit ((s : R) ^ 8 - 1)) : IsUnit (-((s : R) ^ 2 + ((s⁻¹ : Rˣ) : R) ^ 2)) := by
  have h1 : (s : R) * ((s⁻¹ : Rˣ) : R) = 1 := Units.mul_inv s
  refine IsUnit.neg (isUnit_of_mul_isUnit_left (y := (s : R) ^ 2 * ((s : R) ^ 4 - 1)) ?_)
  convert h8 using 1
  linear_combination ((s : R) ^ 4 - 1) * ((s : R) * ((s⁻¹ : Rˣ) : R) + 1) * h1

/-- A section of `cap`. -/
noncomputable def capSection (h8 : IsUnit ((s : R) ^ 8 - 1)) : 𝟙_ (Cat s) ⟶ vObj s ⊗ vObj s :=
  ((isUnit_loop h8).unit⁻¹ : Rˣ).1 • cupC s

theorem capSection_cap (h8 : IsUnit ((s : R) ^ 8 - 1)) : capSection h8 ≫ capC s = 𝟙 _ := by
  rw [capSection, Linear.smul_comp, cup_cap, smul_smul, IsUnit.val_inv_mul, one_smul]

/-- **The adjoint object**: the kernel of the form `cap` on `V ⊗ V`. -/
noncomputable def adObj (h8 : IsUnit ((s : R) ^ 8 - 1)) : Cat s := Comod.ker _ _ (capSection_cap h8)

/-- The inclusion of the adjoint object in `V ⊗ V`. -/
noncomputable def adIncl' (h8 : IsUnit ((s : R) ^ 8 - 1)) : adObj h8 ⟶ vObj s ⊗ vObj s :=
  Comod.kerIncl _ _ (capSection_cap h8)

/-- The inclusion of the adjoint object in `O_q(SU(2))`. -/
noncomputable def adIncl (h8 : IsUnit ((s : R) ^ 8 - 1)) : adObj h8 ⟶ aObj s := adIncl' h8 ≫ coefC s

theorem adIncl_injective (h8 : IsUnit ((s : R) ^ 8 - 1)) : Function.Injective (adIncl h8).lin :=
  (coefL_injective s).comp Subtype.val_injective

theorem mono_of_injective {X Y : Cat s} (f : X ⟶ Y) (h : Function.Injective f.lin) : Mono f :=
  ⟨fun a b e => Comod.Hom.ext (LinearMap.ext fun x => h (LinearMap.congr_fun (congrArg Comod.Hom.lin e) x))⟩

theorem adIncl_mono (h8 : IsUnit ((s : R) ^ 8 - 1)) : Mono (adIncl h8) :=
  mono_of_injective _ (adIncl_injective h8)

theorem adIncl_counit (h8 : IsUnit ((s : R) ^ 8 - 1)) : adIncl h8 ≫ epsC s = 0 := by
  rw [adIncl, Category.assoc, coefC_counit]
  exact Comod.kerIncl_comp _ _ (capSection_cap h8)

theorem adIncl_ne_zero [Nontrivial R] (h8 : IsUnit ((s : R) ^ 8 - 1)) : adIncl h8 ≠ 0 := fun h => by
  have hm : capL s (bv R 0 ⊗ₜ[R] bv R 0) = 0 := capL_bv s 0 0
  have h1 := LinearMap.congr_fun (congrArg Comod.Hom.lin h) ⟨bv R 0 ⊗ₜ[R] bv R 0, hm⟩
  have h2 : bv R 0 ⊗ₜ[R] bv R 0 = (0 : (Fin 2 → R) ⊗[R] (Fin 2 → R)) :=
    coefL_injective s (h1.trans (map_zero _).symm)
  have h3 := congrArg (LinearMap.mul' R R ∘ₗ TensorProduct.map (LinearMap.proj 0) (LinearMap.proj 0)) h2
  simp at h3

/-- An invariant vector of `V ⊗ V` in the kernel of `cap` is zero: the twist is `s⁸` on it, and `1`. -/
theorem invariant_eq_zero (h8 : IsUnit ((s : R) ^ 8 - 1)) (x : 𝟙_ (Cat s) ⟶ vObj s ⊗ vObj s)
    (hx : x ≫ capC s = 0) : x = 0 := by
  have hb : x ≫ (β_ (vObj s) (vObj s)).hom = (s : R) • x := by
    rw [braid_hecke, Preadditive.comp_add, Linear.comp_smul, Linear.comp_smul, Category.comp_id,
      reassoc_of% hx, Limits.zero_comp, smul_zero, add_zero]
  have ht : x ≫ MathlibExt.BalancedCategory.twist (vObj s ⊗ vObj s) = ((s : R) ^ 8) • x := by
    have h2 : (MathlibExt.BalancedCategory.twist (vObj s) ⊗ₘ MathlibExt.BalancedCategory.twist (vObj s)) =
        ((s : R) ^ 6) • 𝟙 (vObj s ⊗ vObj s) := by
      rw [twist_vObj]
      refine Comod.Hom.ext (ext_bv₂ fun i j => ?_)
      change ((s : R) ^ 3 • bv R i) ⊗ₜ[R] ((s : R) ^ 3 • bv R j) = (s : R) ^ 6 • (bv R i ⊗ₜ[R] bv R j)
      rw [TensorProduct.smul_tmul_smul, ← pow_add]
    rw [MathlibExt.BalancedCategory.twist_tensor, reassoc_of% hb, Linear.smul_comp, reassoc_of% hb, Linear.smul_comp,
      h2, Linear.comp_smul, Category.comp_id, smul_smul, smul_smul]
    congr 1; ring
  have h1 : ((s : R) ^ 8 - 1) • x = 0 := by
    rw [sub_smul, one_smul, ← ht, ← MathlibExt.BalancedCategory.twist_naturality,
      MathlibExt.BalancedCategory.twist_unit, Category.id_comp, sub_self]
  obtain ⟨v, hv⟩ := h8
  rw [← one_smul R x, ← v.inv_mul, ← smul_smul, hv, h1, smul_zero]

/-- **The adjoint object has no nonzero invariant vector.** -/
theorem adObj_vanishing (h8 : IsUnit ((s : R) ^ 8 - 1)) : Subsingleton (𝟙_ (Cat s) ⟶ adObj h8) :=
  have : Mono (adIncl' h8) := mono_of_injective _ Subtype.val_injective
  have h0 : ∀ x : 𝟙_ (Cat s) ⟶ adObj h8, x = 0 := fun x => (cancel_mono (adIncl' h8)).1 <| by
    rw [Limits.zero_comp]
    refine invariant_eq_zero h8 _ ?_
    rw [Category.assoc, show adIncl' h8 ≫ capC s = 0 from Comod.kerIncl_comp _ _ (capSection_cap h8),
      Limits.comp_zero]
  ⟨fun a b => (h0 a).trans (h0 b).symm⟩

end QOU.AlgebraicSubstrate.OqSU2.Transmutation
