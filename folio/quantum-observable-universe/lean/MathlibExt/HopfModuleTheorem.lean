import QOU.MathlibExt.Antipode

/-!
# The fundamental theorem of Hopf modules

`A` is a Hopf algebra over a commutative ring `R`. A right Hopf module is an `R`-module `M` with a right action and a
right coaction of `A` such
that `ρ(m a) = ρ(m) Δ(a)`. Its coinvariants are the `m` with `ρ(m) = m ⊗ 1`.

`hopfModuleEquiv`: `M` is the free module on its coinvariants, `Mᶜᵒ ⊗ A ≅ M`, `n ⊗ a ↦ n a`. The inverse is `m ↦ m₀ S(m₁) ⊗ m₂`.
This is Theorem 4.1.1 of Sweedler's book, due to Larson and Sweedler, here over every commutative ring.
-/

set_option autoImplicit false

open TensorProduct Coalgebra

namespace MathlibExt.HopfModule

variable {R A M : Type*} [CommRing R] [Ring A] [HopfAlgebra R A] [AddCommGroup M] [Module R M]

/-- `(m ⊗ a) ⊗ (b ⊗ c) ↦ m b ⊗ a c`. -/
noncomputable def both (act : M ⊗[R] A →ₗ[R] M) : (M ⊗[R] A) ⊗[R] (A ⊗[R] A) →ₗ[R] M ⊗[R] A :=
  TensorProduct.map act (LinearMap.mul' R A) ∘ₗ (TensorProduct.tensorTensorTensorComm R M A A A).toLinearMap

theorem both_tmul (act : M ⊗[R] A →ₗ[R] M) (m : M) (a b c : A) : both act ((m ⊗ₜ a) ⊗ₜ (b ⊗ₜ c)) = act (m ⊗ₜ b) ⊗ₜ (a * c) := by
  simp [both]

/-- **A right Hopf module.** -/
structure IsHopfModule (act : M ⊗[R] A →ₗ[R] M) (ρ : M →ₗ[R] M ⊗[R] A) : Prop where
  act_one : ∀ m, act (m ⊗ₜ 1) = m
  act_mul : ∀ m a b, act (act (m ⊗ₜ a) ⊗ₜ b) = act (m ⊗ₜ (a * b))
  coassoc : ∀ m, TensorProduct.assoc R M A A (ρ.rTensor A (ρ m)) = comul.lTensor M (ρ m)
  counit : ∀ m, TensorProduct.rid R M (counit.lTensor M (ρ m)) = m
  compat : ∀ m a, ρ (act (m ⊗ₜ a)) = both act (ρ m ⊗ₜ comul a)

/-- The coinvariants. -/
def coinv (ρ : M →ₗ[R] M ⊗[R] A) : Submodule R M := LinearMap.eqLocus ρ ((TensorProduct.mk R M A).flip 1)

theorem mem_coinv {ρ : M →ₗ[R] M ⊗[R] A} {m : M} : m ∈ coinv ρ ↔ ρ m = m ⊗ₜ 1 := Iff.rfl

variable (act : M ⊗[R] A →ₗ[R] M) (ρ : M →ₗ[R] M ⊗[R] A)

/-- `m ↦ m₀ S(m₁)`. -/
noncomputable def pr : M →ₗ[R] M := act ∘ₗ (HopfAlgebra.antipode R).lTensor M ∘ₗ ρ

variable {act ρ} (h : IsHopfModule act ρ)
include h

/-- `n a ↦ n ε(a)` for a coinvariant `n`; more precisely `(n a₁) S(a₂) ⊗ a₃ = n ⊗ a`. -/
theorem pr_act {n : M} (hn : n ∈ coinv ρ) (a : A) : pr act ρ (act (n ⊗ₜ a)) = counit (R := R) a • n := by
  have h1 : ∀ t : A ⊗[R] A, act ((HopfAlgebra.antipode R).lTensor M (both act ((n ⊗ₜ 1) ⊗ₜ t))) =
      act (n ⊗ₜ LinearMap.mul' R A ((HopfAlgebra.antipode R).lTensor A t)) := fun t => by
    induction t with
    | zero => simp
    | add x y hx hy => simp only [map_add, tmul_add, hx, hy]
    | tmul x y => rw [both_tmul, one_mul, LinearMap.lTensor_tmul, h.act_mul, LinearMap.lTensor_tmul, LinearMap.mul'_apply]
  change act ((HopfAlgebra.antipode R).lTensor M (ρ (act (n ⊗ₜ a)))) = _
  rw [h.compat, mem_coinv.1 hn, h1, HopfAlgebra.mul_antipode_lTensor_comul_apply, Algebra.algebraMap_eq_smul_one, tmul_smul, map_smul,
      h.act_one]

/-- `m₀ S(m₁)` is coinvariant. -/
theorem pr_mem (m : M) : pr act ρ m ∈ coinv ρ := by
  let B : (M ⊗[R] A) ⊗[R] (A ⊗[R] A) →ₗ[R] M ⊗[R] A :=
    both act ∘ₗ (TensorProduct.map (HopfAlgebra.antipode R)
        (HopfAlgebra.antipode R) ∘ₗ (TensorProduct.comm R A A).toLinearMap).lTensor (M ⊗[R] A)
  have hB : ∀ (m : M) (a b c : A), B ((m ⊗ₜ a) ⊗ₜ (b ⊗ₜ c)) = act (m ⊗ₜ HopfAlgebra.antipode R c) ⊗ₜ (a * HopfAlgebra.antipode R b) :=
    fun m a b c => by simp [B, both_tmul]
  have h1 : ∀ s : M ⊗[R] A, ρ (act ((HopfAlgebra.antipode R).lTensor M s)) = B (comul.lTensor (M ⊗[R] A) (ρ.rTensor A s)) := fun s => by
    induction s with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy]
    | tmul m a =>
      rw [LinearMap.lTensor_tmul, h.compat, LinearMap.rTensor_tmul, LinearMap.lTensor_tmul]
      have := LinearMap.congr_fun (HopfAlgebra.comul_antipode (K := R) (A := A)) a
      rw [LinearMap.comp_apply] at this
      rw [this]; simp [B]
  have h2 : ∀ (m : M) (t : A ⊗[R] A), B (comul.lTensor (M ⊗[R] A) ((TensorProduct.assoc R M A A).symm (m ⊗ₜ t))) =
      TensorProduct.map (act ∘ₗ TensorProduct.mk R M A m ∘ₗ HopfAlgebra.antipode R)
          (LinearMap.mul' R A ∘ₗ (HopfAlgebra.antipode R).lTensor A)
        (TensorProduct.comm R _ _ ((TensorProduct.assoc R A A A).symm (comul.lTensor A t))) := fun m t => by
    induction t with
    | zero => simp
    | add x y hx hy => simp only [map_add, tmul_add, hx, hy]
    | tmul x y =>
      rw [TensorProduct.assoc_symm_tmul, LinearMap.lTensor_tmul, LinearMap.lTensor_tmul]
      generalize comul (R := R) y = r
      induction r with
      | zero => simp
      | add u v hu hv => simp only [map_add, tmul_add, hu, hv]
      | tmul u v => rw [hB]; simp
  have h3 : ∀ (m : M) (t : A ⊗[R] A), TensorProduct.map (act ∘ₗ TensorProduct.mk R M A m ∘ₗ HopfAlgebra.antipode R)
      (LinearMap.mul' R A ∘ₗ (HopfAlgebra.antipode R).lTensor A) (TensorProduct.comm R _ _ (comul.rTensor A t)) =
      act (m ⊗ₜ HopfAlgebra.antipode R (TensorProduct.lid R A (counit.rTensor A t))) ⊗ₜ 1 := fun m t => by
    induction t with
    | zero => simp
    | add x y hx hy => simp only [map_add, tmul_add, add_tmul, hx, hy]
    | tmul x y =>
      rw [LinearMap.rTensor_tmul, TensorProduct.comm_tmul, TensorProduct.map_tmul, LinearMap.comp_apply (LinearMap.mul' R A),
        HopfAlgebra.mul_antipode_lTensor_comul_apply, Algebra.algebraMap_eq_smul_one]
      simp only [LinearMap.rTensor_tmul, TensorProduct.lid_tmul, map_smul, tmul_smul, LinearMap.comp_apply, TensorProduct.mk_apply]
      exact smul_tmul' _ _ _
  have h4 : ∀ s : M ⊗[R] A, B (comul.lTensor (M ⊗[R] A) ((TensorProduct.assoc R M A A).symm (comul.lTensor M s))) =
      act ((HopfAlgebra.antipode R).lTensor M s) ⊗ₜ 1 := fun s => by
    induction s with
    | zero => simp
    | add x y hx hy => simp only [map_add, add_tmul, hx, hy]
    | tmul m a =>
      rw [LinearMap.lTensor_tmul, h2, Coalgebra.coassoc_symm_apply, h3, Coalgebra.rTensor_counit_comul, LinearMap.lTensor_tmul]
      simp
  rw [mem_coinv]
  change ρ (act ((HopfAlgebra.antipode R).lTensor M (ρ m))) = act ((HopfAlgebra.antipode R).lTensor M (ρ m)) ⊗ₜ 1
  rw [h1, ← h4, ← h.coassoc, LinearEquiv.symm_apply_apply]

/-- `m₀ S(m₁) m₂ = m`. -/
theorem act_pr (m : M) : act ((pr act ρ).rTensor A (ρ m)) = m := by
  let D : M ⊗[R] (A ⊗[R] A) →ₗ[R] M := act ∘ₗ (LinearMap.mul' R A ∘ₗ (HopfAlgebra.antipode R).rTensor A).lTensor M
  have h1 : ∀ s : M ⊗[R] A, act ((pr act ρ).rTensor A s) = D (TensorProduct.assoc R M A A (ρ.rTensor A s)) := fun s => by
    induction s with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy]
    | tmul m a =>
      rw [LinearMap.rTensor_tmul, LinearMap.rTensor_tmul]
      change act (act ((HopfAlgebra.antipode R).lTensor M (ρ m)) ⊗ₜ a) = _
      generalize ρ m = r
      induction r with
      | zero => simp
      | add u v hu hv => simp only [map_add, add_tmul, hu, hv]
      | tmul u v => simp [D, h.act_mul]
  have h2 : ∀ s : M ⊗[R] A, D (comul.lTensor M s) = TensorProduct.rid R M (counit.lTensor M s) := fun s => by
    induction s with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy]
    | tmul m a =>
      rw [LinearMap.lTensor_tmul]
      change act (m ⊗ₜ LinearMap.mul' R A ((HopfAlgebra.antipode R).rTensor A (comul a))) = _
      rw [HopfAlgebra.mul_antipode_rTensor_comul_apply, Algebra.algebraMap_eq_smul_one, tmul_smul, map_smul, h.act_one]
      simp
  rw [h1, h.coassoc, h2, h.counit]

/-- The projection to the coinvariants. -/
noncomputable def prC : M →ₗ[R] coinv ρ := (pr act ρ).codRestrict _ (pr_mem h)

/-- **The fundamental theorem of Hopf modules**: `Mᶜᵒ ⊗ A ≅ M`. -/
noncomputable def hopfModuleEquiv : coinv ρ ⊗[R] A ≃ₗ[R] M :=
  LinearEquiv.ofLinear (act ∘ₗ (coinv ρ).subtype.rTensor A) ((prC h).rTensor A ∘ₗ ρ)
    (LinearMap.ext fun m => by
      change act ((coinv ρ).subtype.rTensor A ((prC h).rTensor A (ρ m))) = m
      rw [← LinearMap.rTensor_comp_apply]
      exact act_pr h m)
    (TensorProduct.ext' fun n a => by
      change (prC h).rTensor A (ρ (act (n.1 ⊗ₜ a))) = n ⊗ₜ a
      have h1 : ∀ t : A ⊗[R] A, (prC h).rTensor A (both act ((n.1 ⊗ₜ 1) ⊗ₜ t)) = n ⊗ₜ TensorProduct.lid R A (counit.rTensor A t) :=
          fun t => by
        induction t with
        | zero => simp
        | add x y hx hy => simp only [map_add, tmul_add, hx, hy]
        | tmul x y =>
          have e : prC h (act (n.1 ⊗ₜ x)) = counit (R := R) x • n := Subtype.ext (pr_act h n.2 x)
          rw [both_tmul, one_mul, LinearMap.rTensor_tmul, e, LinearMap.rTensor_tmul, TensorProduct.lid_tmul, smul_tmul]
      rw [h.compat, mem_coinv.1 n.2, h1, Coalgebra.rTensor_counit_comul]
      simp)

theorem hopfModuleEquiv_tmul (n : coinv ρ) (a : A) : hopfModuleEquiv h (n ⊗ₜ a) = act (n.1 ⊗ₜ a) := rfl

end MathlibExt.HopfModule
