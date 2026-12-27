import Mathlib.LinearAlgebra.TensorProduct.Tower
import Mathlib.RingTheory.TensorProduct.Basic

/-!
# Operators built from a coaction commute with every map that respects it

`R` is a commutative ring, `A` an `R`-algebra, `X` a module with a linear map `ρ : X → A ⊗ X`, and
`u` a linear map of `A`. The operator `T ρ u` on `A ⊗ X` is `a ⊗ x ↦ a u(x₋₁) ⊗ x₀`.

* `T_natural`: it commutes with every map that respects the coactions. `T_no_hop`: so it has no matrix
  element between two complementary projections that respect the coaction.
* `labelled_natural`: if the coaction on `Y ⊗ M` ignores `M`, every linear map of `M` respects it.
-/

set_option autoImplicit false

namespace CoactionOperator

open TensorProduct

variable {R A X Y : Type*} [CommRing R] [Ring A] [Algebra R A] [AddCommGroup X] [Module R X]
  [AddCommGroup Y] [Module R Y]

/-- `a ⊗ b ⊗ x ↦ a u(b) ⊗ x`. -/
noncomputable def act (X : Type*) [AddCommGroup X] [Module R X] (u : A →ₗ[R] A) :
    A ⊗[R] (A ⊗[R] X) →ₗ[R] A ⊗[R] X :=
  (LinearMap.mul' R A ∘ₗ u.lTensor A).rTensor X ∘ₗ (TensorProduct.assoc R A A X).symm.toLinearMap

/-- `a ⊗ x ↦ a u(x₋₁) ⊗ x₀`: the operator on `A ⊗ X` built from the coaction `ρ` of `X` and a linear
map `u` of the aether. -/
noncomputable def T (ρ : X →ₗ[R] A ⊗[R] X) (u : A →ₗ[R] A) : A ⊗[R] X →ₗ[R] A ⊗[R] X :=
  act X u ∘ₗ ρ.lTensor A

theorem act_natural (u : A →ₗ[R] A) (f : X →ₗ[R] Y) :
    act Y u ∘ₗ (f.lTensor A).lTensor A = f.lTensor A ∘ₗ act X u := by
  apply TensorProduct.ext'
  intro a s
  refine TensorProduct.induction_on s (by simp) (fun b x => by simp [act]) (fun s t hs ht => by
    rw [tmul_add, map_add, map_add, hs, ht])

/-- **`T` commutes with every map that respects the coactions.** -/
theorem T_natural {ρ : X →ₗ[R] A ⊗[R] X} {ρ' : Y →ₗ[R] A ⊗[R] Y} (u : A →ₗ[R] A) (f : X →ₗ[R] Y)
    (hf : ρ' ∘ₗ f = f.lTensor A ∘ₗ ρ) : T ρ' u ∘ₗ f.lTensor A = f.lTensor A ∘ₗ T ρ u := by
  rw [T, T, LinearMap.comp_assoc, ← LinearMap.lTensor_comp, hf, LinearMap.lTensor_comp,
    ← LinearMap.comp_assoc, act_natural, LinearMap.comp_assoc]

/-- An operator `L ⊗ 1` on the aether factor also commutes with every map of `X`. -/
theorem rTensor_natural (L : A →ₗ[R] A) (f : X →ₗ[R] Y) :
    L.rTensor Y ∘ₗ f.lTensor A = f.lTensor A ∘ₗ L.rTensor X := by
  rw [LinearMap.rTensor_comp_lTensor, LinearMap.lTensor_comp_rTensor]

/-- **No hopping between labels, for the operator seen in the frame of the particle.** `D` is
`T S ∘ (L ⊗ 1) ∘ T 1`, with `S` any linear map of `A`; for the antipode and `L` a left translation it
is one entry of the Dirac matrix. If `p` and `p'` respect the coaction and `p' p = 0`, then `D` has no
matrix element from `p` to `p'`. -/
theorem T_no_hop (ρ : X →ₗ[R] A ⊗[R] X) (S L : A →ₗ[R] A) {p p' : X →ₗ[R] X}
    (hp : ρ ∘ₗ p = p.lTensor A ∘ₗ ρ) (h0 : p' ∘ₗ p = 0) :
    p'.lTensor A ∘ₗ (T ρ S ∘ₗ L.rTensor X ∘ₗ T ρ .id) ∘ₗ p.lTensor A = 0 := by
  have h : (T ρ S ∘ₗ L.rTensor X ∘ₗ T ρ .id) ∘ₗ p.lTensor A
      = p.lTensor A ∘ₗ (T ρ S ∘ₗ L.rTensor X ∘ₗ T ρ .id) := by
    calc (T ρ S ∘ₗ L.rTensor X ∘ₗ T ρ .id) ∘ₗ p.lTensor A
        = T ρ S ∘ₗ L.rTensor X ∘ₗ (T ρ .id ∘ₗ p.lTensor A) := rfl
      _ = T ρ S ∘ₗ (L.rTensor X ∘ₗ p.lTensor A) ∘ₗ T ρ .id := by rw [T_natural _ p hp]; rfl
      _ = (T ρ S ∘ₗ p.lTensor A) ∘ₗ L.rTensor X ∘ₗ T ρ .id := by rw [rTensor_natural]; rfl
      _ = _ := by rw [T_natural _ p hp]; rfl
  rw [h, ← LinearMap.comp_assoc, ← LinearMap.lTensor_comp, h0, LinearMap.lTensor_zero,
    LinearMap.zero_comp]

/-- The coaction of `Y` on `Y ⊗ M`, ignoring the label space `M`. -/
noncomputable def labelled (M : Type*) [AddCommGroup M] [Module R M] (ρ : Y →ₗ[R] A ⊗[R] Y) :
    Y ⊗[R] M →ₗ[R] A ⊗[R] (Y ⊗[R] M) :=
  (TensorProduct.assoc R A Y M).toLinearMap ∘ₗ ρ.rTensor M

/-- **Every linear map of the label space respects the coaction**, the projections onto sites and
all hops included. With `T_natural` the operator commutes with all of them. -/
theorem labelled_natural {M : Type*} [AddCommGroup M] [Module R M] (ρ : Y →ₗ[R] A ⊗[R] Y)
    (g : M →ₗ[R] M) :
    labelled M ρ ∘ₗ g.lTensor Y = (g.lTensor Y).lTensor A ∘ₗ labelled M ρ := by
  apply TensorProduct.ext'
  intro y m
  simp only [labelled, LinearMap.comp_apply, LinearMap.lTensor_tmul, LinearMap.rTensor_tmul,
    LinearEquiv.coe_coe]
  refine TensorProduct.induction_on (ρ y) (by simp) (fun b x => by simp) (fun s t hs ht => by
    simp only [add_tmul, map_add, hs, ht])

end CoactionOperator
