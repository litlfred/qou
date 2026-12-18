import BraidKnotOctonion.QuantumSl2StateModelEnd

/-!
# Crossing symmetry and the twist for `Ř`, as endomorphisms, over a commutative ring

Basis-free form of `QuantumSl2CrossingSymmetry` (matrix-to-end strangler, Layer D2).

* `eq_zero_of_dF_comm`: an endomorphism of `V ⊗ V` commuting with `Δ(F) = K⁻¹ ⊗ F + F ⊗ 1`
  that kills every `v_0 ⊗ v_k` is zero, when the q-integers `[1], …, [m]` are units.

## Base ring (§7c)

`[CommRing R]`; the q-integers enter only as units.
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2
open scoped TensorProduct

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option synthInstance.maxHeartbeats 200000
set_option maxHeartbeats 1000000

variable {R : Type*} [CommRing R]

section Generation

variable (q qi : R) (m : ℕ)

/-- `Δ(F) = K⁻¹ ⊗ F + F ⊗ 1` on `V ⊗ V`. -/
noncomputable abbrev dF : Module.End R (V R m ⊗[R] V R m) :=
  emb m m (irrepKm q qi m ⊗ₜ irrepF q qi m + irrepF q qi m ⊗ₜ 1)

theorem dF_vb (i k : Fin (m + 1)) :
    dF q qi m (vb m i ⊗ₜ vb m k)
      = irrepKm q qi m (vb m i) ⊗ₜ irrepF q qi m (vb m k) + irrepF q qi m (vb m i) ⊗ₜ vb m k := by
  have e : emb m m (irrepKm q qi m ⊗ₜ irrepF q qi m + irrepF q qi m ⊗ₜ (1 : Module.End R (V R m)))
      = emb m m (irrepKm q qi m ⊗ₜ irrepF q qi m) + emb m m (irrepF q qi m ⊗ₜ 1) :=
    (emb m m).toRingHom.map_add _ _
  rw [dF, e, LinearMap.add_apply, emb_tmul_apply, emb_tmul_apply, Module.End.one_apply]

/-- **A `Δ(F)`-module map on `V ⊗ V` that kills every `v_0 ⊗ v_k` is zero.** -/
theorem eq_zero_of_dF_comm (hF : ∀ i < m, IsUnit (qintOf q qi (i + 1)))
    (Z : Module.End R (V R m ⊗[R] V R m)) (hZ : Z * dF q qi m = dF q qi m * Z)
    (h0 : ∀ k : Fin (m + 1), Z (vb m ⟨0, by omega⟩ ⊗ₜ vb m k) = 0) : Z = 0 := by
  have key : ∀ i : ℕ, ∀ hi : i ≤ m, ∀ k : Fin (m + 1), Z (vb m ⟨i, by omega⟩ ⊗ₜ vb m k) = 0 := by
    intro i
    induction i with
    | zero => intro _ k; exact h0 k
    | succ i ih =>
      intro hi k
      have IH := ih (by omega)
      have h := congrArg (fun g : Module.End R (V R m ⊗[R] V R m) =>
        g (vb m ⟨i, by omega⟩ ⊗ₜ vb m k)) hZ
      simp only [Module.End.mul_apply, IH k, LinearMap.map_zero] at h
      rw [dF_vb, irrepKm_vb, irrepF_vb m ⟨i, by omega⟩, dif_pos (show i < m by omega),
        ← TensorProduct.smul_tmul', ← TensorProduct.smul_tmul', LinearMap.map_add,
        LinearMap.map_smul, LinearMap.map_smul] at h
      have h1 : Z (vb m ⟨i, by omega⟩ ⊗ₜ irrepF q qi m (vb m k)) = 0 := by
        rw [irrepF_vb]
        split_ifs with hk
        · rw [TensorProduct.tmul_smul, LinearMap.map_smul, IH, smul_zero]
        · rw [TensorProduct.tmul_zero, LinearMap.map_zero]
      rw [h1, smul_zero, zero_add] at h
      exact ((hF i (by omega)).smul_eq_zero).mp h
  refine ext_tb fun p r => ?_
  rw [LinearMap.zero_apply]
  exact key p (by omega) r

end Generation

/-! ### Modules with `F` and `K⁻¹`, and their intertwiners -/

/-- A module with the action of `F` and `K⁻¹` (the part of `U_q(sl₂)` that crossing symmetry
uses). -/
structure FK (M : Type*) [AddCommGroup M] [Module R M] where
  F : M →ₗ[R] M
  Km : M →ₗ[R] M

namespace FK

variable {M N P : Type*} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]
  [AddCommGroup P] [Module R P]

/-- The tensor product action `F ↦ K⁻¹ ⊗ F + F ⊗ 1`, `K⁻¹ ↦ K⁻¹ ⊗ K⁻¹`. -/
noncomputable def tensor (A : FK (R := R) M) (B : FK (R := R) N) : FK (R := R) (M ⊗[R] N) where
  F := TensorProduct.map A.Km B.F + TensorProduct.map A.F LinearMap.id
  Km := TensorProduct.map A.Km B.Km

/-- The trivial action on `R`. -/
def triv : FK (R := R) R where
  F := 0
  Km := LinearMap.id

/-- `f` intertwines the actions. -/
def Hom (A : FK (R := R) M) (B : FK (R := R) N) (f : M →ₗ[R] N) : Prop :=
  f ∘ₗ A.F = B.F ∘ₗ f ∧ f ∘ₗ A.Km = B.Km ∘ₗ f

theorem Hom.comp {A : FK (R := R) M} {B : FK (R := R) N} {C : FK (R := R) P} {f : M →ₗ[R] N}
    {g : N →ₗ[R] P} (hg : Hom B C g) (hf : Hom A B f) : Hom A C (g ∘ₗ f) :=
  ⟨by rw [LinearMap.comp_assoc, hf.1, ← LinearMap.comp_assoc, hg.1, LinearMap.comp_assoc],
   by rw [LinearMap.comp_assoc, hf.2, ← LinearMap.comp_assoc, hg.2, LinearMap.comp_assoc]⟩

theorem Hom.id (A : FK (R := R) M) : Hom A A LinearMap.id :=
  ⟨by rw [LinearMap.id_comp, LinearMap.comp_id], by rw [LinearMap.id_comp, LinearMap.comp_id]⟩

variable {M' N' : Type*} [AddCommGroup M'] [Module R M'] [AddCommGroup N'] [Module R N']

theorem Hom.tensorMap {A : FK (R := R) M} {B : FK (R := R) N} {A' : FK (R := R) M'}
    {B' : FK (R := R) N'} {f : M →ₗ[R] M'} {g : N →ₗ[R] N'} (hf : Hom A A' f) (hg : Hom B B' g) :
    Hom (A.tensor B) (A'.tensor B') (TensorProduct.map f g) := by
  constructor
  · apply TensorProduct.ext'
    intro x y
    simp only [tensor, LinearMap.comp_apply, LinearMap.add_apply, TensorProduct.map_tmul,
      LinearMap.id_apply, TensorProduct.tmul_add, TensorProduct.add_tmul, LinearMap.map_add]
    rw [← LinearMap.comp_apply f A.Km, hf.2, ← LinearMap.comp_apply g B.F, hg.1,
      ← LinearMap.comp_apply f A.F, hf.1]
    rfl
  · apply TensorProduct.ext'
    intro x y
    simp only [tensor, LinearMap.comp_apply, TensorProduct.map_tmul]
    rw [← LinearMap.comp_apply f A.Km, hf.2, ← LinearMap.comp_apply g B.Km, hg.2]
    rfl

theorem Hom.assoc (A : FK (R := R) M) (B : FK (R := R) N) (C : FK (R := R) P) :
    Hom ((A.tensor B).tensor C) (A.tensor (B.tensor C))
      (TensorProduct.assoc R M N P).toLinearMap := by
  constructor
  · apply TensorProduct.ext_threefold
    intro x y z
    simp only [tensor, LinearMap.comp_apply, LinearMap.add_apply, TensorProduct.map_tmul,
      LinearMap.id_apply, LinearEquiv.coe_coe, TensorProduct.assoc_tmul, TensorProduct.tmul_add,
      TensorProduct.add_tmul, LinearEquiv.map_add, add_assoc]
  · apply TensorProduct.ext_threefold
    intro x y z
    simp only [tensor, LinearMap.comp_apply, TensorProduct.map_tmul, LinearEquiv.coe_coe,
      TensorProduct.assoc_tmul]

theorem Hom.symm {A : FK (R := R) M} {B : FK (R := R) N} {e : M ≃ₗ[R] N}
    (h : Hom A B e.toLinearMap) : Hom B A e.symm.toLinearMap := by
  constructor
  · refine LinearMap.ext fun y => ?_
    have := LinearMap.congr_fun h.1 (e.symm y)
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.apply_symm_apply] at this ⊢
    rw [← this, LinearEquiv.symm_apply_apply]
  · refine LinearMap.ext fun y => ?_
    have := LinearMap.congr_fun h.2 (e.symm y)
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.apply_symm_apply] at this ⊢
    rw [← this, LinearEquiv.symm_apply_apply]

theorem Hom.rid (A : FK (R := R) M) :
    Hom (A.tensor triv) A (TensorProduct.rid R M).toLinearMap := by
  constructor
  · apply TensorProduct.ext'
    intro x r
    simp [tensor, triv]
  · apply TensorProduct.ext'
    intro x r
    simp [tensor, triv]

theorem Hom.lid (A : FK (R := R) M) :
    Hom (triv.tensor A) A (TensorProduct.lid R M).toLinearMap := by
  constructor
  · apply TensorProduct.ext'
    intro r x
    simp [tensor, triv]
  · apply TensorProduct.ext'
    intro r x
    simp [tensor, triv]

end FK

end QOU.Mass.QuantumSl2.Alg
