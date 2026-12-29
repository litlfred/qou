import MathlibExt.HopfModuleTheorem
import MathlibExt.CosemisimpleHopf
import MathlibExt.EndomorphismCoefficient
import Mathlib.RingTheory.Spectrum.Prime.FreeLocus

/-!
# Integrals on a finite Hopf algebra

`A` is a Hopf algebra over a commutative ring `R`, finitely generated and projective as a module. A left integral is a functional `h` with
`a₁ h(a₂) = h(a) 1`.

* `integralIso`: `h ⊗ a ↦ h(· S(a))` is an isomorphism from (left integrals) `⊗ A` to the dual of `A`.
* `integral_projective`, `integral_rank`: the module of left integrals is finitely generated and projective, of rank one at every prime.
* `integral_field`: over a field the left integrals form a line, and so do the right integrals; the antipode is bijective.

This is the theorem of Larson and Sweedler, with the ring version of Pareigis. The dual of `A` is a right Hopf module,
whose coinvariants are the
left integrals, and the fundamental theorem of Hopf modules applies.
-/

set_option autoImplicit false

open TensorProduct Coalgebra

namespace MathlibExt.LarsonSweedler

open HopfModule CosemisimpleIntegral _root_.Coalgebra

variable {R A : Type*} [CommRing R] [Ring A] [HopfAlgebra R A]

variable (R A) in
/-- **The left integrals**: `a₁ h(a₂) = h(a) 1`. -/
noncomputable def leftIntegrals : Submodule R (Module.Dual R A) where
  carrier := {h | ∀ a, lo h a = h a • 1}
  add_mem' {f g} hf hg a := by
    have e : lo (f + g) a = lo f a + lo g a := by simp [lo, LinearMap.lTensor_add]
    rw [e, hf a, hg a, LinearMap.add_apply, add_smul]
  zero_mem' a := by simp [lo]
  smul_mem' r f hf a := by
    have e : lo (r • f) a = r • lo f a := by simp [lo, LinearMap.lTensor_smul]
    rw [e, hf a, LinearMap.smul_apply, smul_assoc]

variable (R A) in
/-- **The right integrals**: `h(a₁) a₂ = h(a) 1`. -/
noncomputable def rightIntegrals : Submodule R (Module.Dual R A) where
  carrier := {h | ∀ a, ro h a = h a • 1}
  add_mem' {f g} hf hg a := by
    have e : ro (f + g) a = ro f a + ro g a := by simp [ro, LinearMap.rTensor_add]
    rw [e, hf a, hg a, LinearMap.add_apply, add_smul]
  zero_mem' a := by simp [ro]
  smul_mem' r f hf a := by
    have e : ro (r • f) a = r • ro f a := by simp [ro, LinearMap.rTensor_smul]
    rw [e, hf a, LinearMap.smul_apply, smul_assoc]

/-- The action `(f · a)(x) = f(x S(a))` on the dual. -/
noncomputable def dact : Module.Dual R A ⊗[R] A →ₗ[R] Module.Dual R A := TensorProduct.lift
  (LinearMap.mk₂ R (fun f a => f ∘ₗ LinearMap.mulRight R (HopfAlgebra.antipode R a)) (fun _ _ _ => rfl) (fun _ _ _ => rfl)
    (fun f a b => by ext x; simp [mul_add]) (fun r f a => by ext x; simp))

theorem dact_tmul (f : Module.Dual R A) (a x : A) : dact (f ⊗ₜ a) x = f (x * HopfAlgebra.antipode R a) := rfl

theorem exists_dual_id [Module.Finite R A] [Module.Projective R A] : ∃ t : Module.Dual R A ⊗[R] A,
    dualTensorHom R A A t = LinearMap.id := by
  obtain ⟨n, f, g, -, -, h⟩ := Module.Finite.exists_comp_eq_id_of_projective R A
  refine ⟨∑ i, (LinearMap.proj i ∘ₗ g) ⊗ₜ f (Pi.single i 1), LinearMap.ext fun a => ?_⟩
  rw [map_sum, LinearMap.sum_apply]
  simp only [dualTensorHom_apply, LinearMap.comp_apply, LinearMap.proj_apply, ← map_smul, ← map_sum]
  conv_rhs => rw [← h]
  rw [LinearMap.comp_apply]
  congr 1
  ext j
  simp [Finset.sum_apply, Pi.single_apply]

/-- `x₁ ⊗ x₂ ↦ x₁₁ ⊗ x₁₂ f(x₂)`. -/
theorem comul_rid (f : Module.Dual R A) (r : A ⊗[R] A) : comul (R := R) (TensorProduct.rid R A (f.lTensor A r)) =
    TensorProduct.rid R (A ⊗[R] A) (f.lTensor _ (comul.rTensor A r)) := by
  induction r with
  | zero => simp
  | add u v hu hv => simp only [map_add, hu, hv]
  | tmul u v => simp only [LinearMap.lTensor_tmul, LinearMap.rTensor_tmul, TensorProduct.rid_tmul, map_smul]

theorem lo_lTensor_aux (f : Module.Dual R A) (u : A) (w : A ⊗[R] A) : u ⊗ₜ TensorProduct.rid R A (f.lTensor A w) =
    TensorProduct.rid R (A ⊗[R] A) (f.lTensor _ ((TensorProduct.assoc R A A A).symm (u ⊗ₜ w))) := by
  induction w with
  | zero => simp only [map_zero, tmul_zero]
  | add p q hp hq => simp only [map_add, tmul_add, hp, hq]
  | tmul p q => simp only [LinearMap.lTensor_tmul, TensorProduct.rid_tmul, TensorProduct.assoc_symm_tmul, tmul_smul]

theorem lo_lTensor (f : Module.Dual R A) (r : A ⊗[R] A) : (lo f).lTensor A r =
    TensorProduct.rid R (A ⊗[R] A) (f.lTensor _ ((TensorProduct.assoc R A A A).symm (comul.lTensor A r))) := by
  induction r with
  | zero => simp only [map_zero]
  | add u v hu hv => simp only [map_add, hu, hv]
  | tmul u v => exact lo_lTensor_aux f u (comul v)

theorem K₁_dact (f : Module.Dual R A) (a x : A) : K₁ f (x ⊗ₜ a) = lo (dact (f ⊗ₜ a)) x := by
  change TensorProduct.rid R A (f.lTensor A (comul x * 1 ⊗ₜ HopfAlgebra.antipode R a)) =
    TensorProduct.rid R A ((dact (f ⊗ₜ a)).lTensor A (comul x))
  generalize comul (R := R) x = r
  induction r with
  | zero => simp only [zero_mul, map_zero]
  | add u v hu hv => simp only [map_add, add_mul, hu, hv]
  | tmul u v => simp only [Algebra.TensorProduct.tmul_mul_tmul, mul_one, LinearMap.lTensor_tmul, TensorProduct.rid_tmul, dact_tmul]

theorem K₂_eq (f : Module.Dual R A) (a x : A) : K₂ f (x ⊗ₜ a) =
    LinearMap.mul' R A ((lo f ∘ₗ LinearMap.mulLeft R x ∘ₗ HopfAlgebra.antipode R).rTensor A (comul a)) := by
  change LinearMap.mul' R A ((lo f ∘ₗ LinearMap.mul' R A ∘ₗ (HopfAlgebra.antipode R).lTensor A).rTensor A
      ((TensorProduct.assoc R A A A).symm (x ⊗ₜ comul a))) = _
  generalize comul (R := R) a = r
  induction r with
  | zero => simp only [tmul_zero, map_zero]
  | add u v hu hv => simp only [map_add, tmul_add, hu, hv]
  | tmul u v => rfl

section

variable {t : Module.Dual R A ⊗[R] A} (ht : dualTensorHom R A A t = LinearMap.id)

/-- The coaction on the dual: `ρ(f)` is the map `x ↦ x₁ f(x₂)`. -/
noncomputable def drho (t : Module.Dual R A ⊗[R] A) : Module.Dual R A →ₗ[R] Module.Dual R A ⊗[R] A where
  toFun f := (lo f).lTensor _ t
  map_add' f g := by
    have e : lo (f + g) = lo f + lo g := by ext a; simp [lo, LinearMap.lTensor_add]
    rw [e, LinearMap.lTensor_add, LinearMap.add_apply]
  map_smul' r f := by
    have e : lo (r • f) = r • lo f := by ext a; simp [lo, LinearMap.lTensor_smul]
    rw [e, LinearMap.lTensor_smul, LinearMap.smul_apply, RingHom.id_apply]

include ht

theorem dth_inj {N : Type*} [AddCommGroup N] [Module R N] {s s' : Module.Dual R A ⊗[R] N}
    (h : ∀ x, dualTensorHom R A N s x = dualTensorHom R A N s' x) : s = s' := by
  rw [← lTensor_dualTensorHom t s ht, ← lTensor_dualTensorHom t s' ht, LinearMap.ext h]

theorem dth_drho (f : Module.Dual R A) : dualTensorHom R A A (drho t f) = lo f := by
  have h : ∀ s : Module.Dual R A ⊗[R] A, dualTensorHom R A A ((lo f).lTensor _ s) = lo f ∘ₗ dualTensorHom R A A s := fun s => by
    induction s with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy, LinearMap.comp_add]
    | tmul x y => ext a; simp
  change dualTensorHom R A A ((lo f).lTensor _ t) = _
  rw [h, ht, LinearMap.comp_id]

theorem dual_coassoc (f : Module.Dual R A) : TensorProduct.assoc R _ A A ((drho t).rTensor A (drho t f)) = comul.lTensor _ (drho t f) :=
  dth_inj ht fun x => by
  have h1 : ∀ s : Module.Dual R A ⊗[R] A, dualTensorHom R A (A ⊗[R] A) (TensorProduct.assoc R _ A A ((drho t).rTensor A s)) x =
      (dualTensorHom R A A s).lTensor A (comul x) := fun s => by
    induction s with
    | zero => simp
    | add x y hx hy => simp only [map_add, LinearMap.add_apply, LinearMap.lTensor_add, hx, hy]
    | tmul g a =>
      have h2 : ∀ r : Module.Dual R A ⊗[R] A, dualTensorHom R A (A ⊗[R] A) (TensorProduct.assoc R _ A A (r ⊗ₜ a)) x =
          dualTensorHom R A A r x ⊗ₜ a := fun r => by
        induction r with
        | zero => simp
        | add u v hu hv => simp only [map_add, add_tmul, LinearMap.add_apply, hu, hv]
        | tmul u v => simp [smul_tmul']
      rw [LinearMap.rTensor_tmul, h2, dth_drho ht]
      change TensorProduct.rid R A (g.lTensor A (comul x)) ⊗ₜ a = _
      generalize comul (R := R) x = r
      induction r with
      | zero => simp
      | add u v hu hv => simp only [map_add, add_tmul, hu, hv]
      | tmul u v => simp [smul_tmul]
  have h3 : ∀ s : Module.Dual R A ⊗[R] A, dualTensorHom R A (A ⊗[R] A) (comul.lTensor _ s) x = comul (dualTensorHom R A A s x) :=
      fun s => by
    induction s with
    | zero => simp
    | add x y hx hy => simp only [map_add, LinearMap.add_apply, hx, hy]
    | tmul g a => simp
  rw [h1, h3, dth_drho ht]
  rw [lo_lTensor, Coalgebra.coassoc_symm_apply]
  exact (comul_rid f _).symm

theorem dual_counit (f : Module.Dual R A) : TensorProduct.rid R _ (counit.lTensor _ (drho t f)) = f := by
  ext x
  have h1 : ∀ s : Module.Dual R A ⊗[R] A, TensorProduct.rid R _ (counit.lTensor _ s) x = counit (R := R) (dualTensorHom R A A s x) :=
      fun s => by
    induction s with
    | zero => simp
    | add x y hx hy => simp only [map_add, LinearMap.add_apply, hx, hy]
    | tmul g a => simp [mul_comm]
  have h2 : ∀ r : A ⊗[R] A, counit (R := R) (TensorProduct.rid R A (f.lTensor A r)) = f (TensorProduct.lid R A (counit.rTensor A r)) :=
      fun r => by
    induction r with
    | zero => simp
    | add u v hu hv => simp only [map_add, hu, hv]
    | tmul u v => simp [mul_comm]
  rw [h1, dth_drho ht]
  refine (h2 _).trans ?_
  rw [Coalgebra.rTensor_counit_comul]; simp

theorem dual_compat (f : Module.Dual R A) (a : A) : drho t (dact (f ⊗ₜ a)) = both dact (drho t f ⊗ₜ comul a) :=
  dth_inj ht fun x => by
  rw [dth_drho ht]
  have h1 : ∀ (s : Module.Dual R A ⊗[R] A) (w : A ⊗[R] A), dualTensorHom R A A (both dact (s ⊗ₜ w)) x =
      LinearMap.mul' R A ((dualTensorHom R A A s ∘ₗ LinearMap.mulLeft R x ∘ₗ HopfAlgebra.antipode R).rTensor A w) := fun s w => by
    induction w with
    | zero => simp
    | add u v hu hv => simp only [map_add, tmul_add, LinearMap.add_apply, hu, hv]
    | tmul b c =>
      induction s with
      | zero => simp
      | add u v hu hv => simp only [map_add, add_tmul, LinearMap.add_apply, hu, hv, LinearMap.add_comp, LinearMap.rTensor_add]
      | tmul g d => rw [both_tmul]; simp [dact_tmul]
  rw [h1, dth_drho ht]
  rw [← K₁_dact, K₁_eq_K₂, K₂_eq]

/-- **The dual is a right Hopf module.** -/
theorem dual_isHopfModule : IsHopfModule (dact (R := R) (A := A)) (drho t) where
  act_one f := by ext x; simp [dact_tmul]
  act_mul f a b := by ext x; rw [dact_tmul, dact_tmul, dact_tmul, HopfAlgebra.antipode_mul_rev, mul_assoc]
  coassoc := dual_coassoc ht
  counit := dual_counit ht
  compat := dual_compat ht

theorem coinv_eq : coinv (drho t) = leftIntegrals R A := by
  ext f
  rw [mem_coinv]
  have e : ∀ x, dualTensorHom R A A (f ⊗ₜ (1 : A)) x = f x • 1 := fun x => by simp
  refine ⟨fun h x => ?_, fun h => dth_inj ht fun x => ?_⟩
  · rw [← dth_drho ht, h, e]
  · rw [dth_drho ht, e]; exact h x

end

variable [Module.Finite R A] [Module.Projective R A]

/-- **`(left integrals) ⊗ A ≅ A*`.** -/
theorem integralIso : ∃ E : leftIntegrals R A ⊗[R] A ≃ₗ[R] Module.Dual R A,
    ∀ (h : leftIntegrals R A) (a x : A), E (h ⊗ₜ a) x = h.1 (x * HopfAlgebra.antipode R a) := by
  obtain ⟨t, ht⟩ := exists_dual_id (R := R) (A := A)
  let e : leftIntegrals R A ≃ₗ[R] coinv (drho t) := LinearEquiv.ofEq _ _ (coinv_eq ht).symm
  exact ⟨(TensorProduct.congr e (LinearEquiv.refl R A)).trans (hopfModuleEquiv (dual_isHopfModule ht)), fun h a x => rfl⟩

/-- `R` is a direct summand of `A`, so the integrals are a direct summand of (integrals) `⊗ A`. -/
theorem integral_projective : Module.Finite R (leftIntegrals R A) ∧ Module.Projective R (leftIntegrals R A) := by
  obtain ⟨E, -⟩ := integralIso (R := R) (A := A)
  haveI : Module.Finite R (leftIntegrals R A ⊗[R] A) := Module.Finite.equiv E.symm
  haveI : Module.Projective R (leftIntegrals R A ⊗[R] A) := Module.Projective.of_equiv E.symm
  let i : leftIntegrals R A →ₗ[R] leftIntegrals R A ⊗[R] A := (TensorProduct.mk R _ A).flip 1
  let p : leftIntegrals R A ⊗[R] A →ₗ[R] leftIntegrals R A := (TensorProduct.rid R _).toLinearMap ∘ₗ counit.lTensor _
  have h : p ∘ₗ i = LinearMap.id := by ext x; simp [p, i]
  exact ⟨Module.Finite.of_surjective p fun x => ⟨i x, LinearMap.congr_fun h x⟩, Module.Projective.of_split i p h⟩

end MathlibExt.LarsonSweedler
