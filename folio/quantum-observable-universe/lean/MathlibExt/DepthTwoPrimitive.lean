import MathlibExt.DepthTwoModel
import MathlibExt.SuslinTheorem

/-!
# The primitive part in weight two

A `DepthTwoModel` *has only the five-term relations* if the linear relations between its elements `Li₂(z)` modulo products are exactly those that
follow from the five-term relation. In such a model the cobracket cuts the indecomposable `K₃` out of the span of the dilogarithms.

* `DepthTwoModel.cobracket`: the antisymmetrised coproduct, on the quotient by the products.
* `DepthTwoModel.primitive`: the combinations of dilogarithms modulo products with zero cobracket.
* `DepthTwoModel.exists_onlyFiveTerm`: every commutative ring has a model with only the five-term relations.
* `DepthTwoModel.exists_primitive_equiv`: **the primitive part is `K₃^ind(R) ⊗ ℚ`**, for every such model over a ring with many units.
-/

set_option autoImplicit false

namespace MathlibExt

open TensorProduct BlochSuslinAndGoncharovB3 KTheory SuslinTheorem PlaneBlochImage

section Wedge

variable (R : Type*) [CommRing R]

/-- `a ↦ b ↦ a ⊗ b - b ⊗ a` on units. -/
def antisymHom : Additive Rˣ →+ Additive Rˣ →+ LogUnits R ⊗[ℚ] LogUnits R :=
  AddMonoidHom.mk' (fun a => AddMonoidHom.mk' (fun b => (1 ⊗ₜ a : LogUnits R) ⊗ₜ (1 ⊗ₜ b : LogUnits R) - (1 ⊗ₜ b : LogUnits R) ⊗ₜ (1 ⊗ₜ a : LogUnits R))
    fun b c => by simp only [tmul_add, add_tmul]; abel) fun a b => AddMonoidHom.ext fun c => by
      simp only [AddMonoidHom.mk'_apply, AddMonoidHom.add_apply, tmul_add, add_tmul]; abel

/-- The exterior square of the units, with rational coefficients, as antisymmetric tensors. -/
def wedgeToTensor : ℚ ⊗[ℤ] ExteriorSquareZ Rˣ →ₗ[ℚ] LogUnits R ⊗[ℚ] LogUnits R :=
  (liftAlternating (antisymHom R) fun _ => sub_self _).toIntLinearMap.liftBaseChange ℚ

/-- The projection of the tensor square to the exterior square. -/
def tensorToWedge : LogUnits R ⊗[ℚ] LogUnits R →ₗ[ℚ] ℚ ⊗[ℤ] ExteriorSquareZ Rˣ :=
  TensorProduct.lift (LinearMap.liftBaseChange ℚ (AddMonoidHom.toIntLinearMap (AddMonoidHom.mk' (fun a =>
    LinearMap.liftBaseChange ℚ ((TensorProduct.mk ℤ ℚ (ExteriorSquareZ Rˣ) 1).comp (wedgeZ (G := Rˣ) a).toIntLinearMap)) fun a b => by
      ext c
      simp [tmul_add])))

theorem tensorToWedge_wedgeToTensor (x : ℚ ⊗[ℤ] ExteriorSquareZ Rˣ) : tensorToWedge R (wedgeToTensor R x) = (2 : ℚ) • x := by
  induction x with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, smul_add]
  | tmul c x =>
    obtain ⟨t, rfl⟩ := QuotientAddGroup.mk_surjective x
    induction t with
    | zero => simp
    | add t s ht hs => rw [QuotientAddGroup.mk_add, tmul_add, map_add, map_add, ht, hs, smul_add]
    | tmul a b =>
      change tensorToWedge R (wedgeToTensor R (c ⊗ₜ wedgeZ a b)) = (2 : ℚ) • (c ⊗ₜ wedgeZ a b)
      have h1 : wedgeToTensor R (c ⊗ₜ wedgeZ a b) =
          c • ((1 ⊗ₜ a : LogUnits R) ⊗ₜ (1 ⊗ₜ b : LogUnits R) - (1 ⊗ₜ b : LogUnits R) ⊗ₜ (1 ⊗ₜ a : LogUnits R)) := rfl
      have h2 : ∀ a b : Additive Rˣ, tensorToWedge R ((1 ⊗ₜ a : LogUnits R) ⊗ₜ (1 ⊗ₜ b : LogUnits R)) = 1 ⊗ₜ wedgeZ a b := fun a b => by
        simp [tensorToWedge]
      rw [h1, map_smul, map_sub, h2, h2, wedgeZ_swap a b, tmul_neg, sub_neg_eq_add, ← two_smul ℚ, smul_comm, smul_tmul', smul_eq_mul, mul_one]

theorem wedgeToTensor_injective : Function.Injective (wedgeToTensor R) := fun x y h => by
  have h1 := congrArg (tensorToWedge R) h
  rw [tensorToWedge_wedgeToTensor, tensorToWedge_wedgeToTensor] at h1
  exact smul_right_injective _ (two_ne_zero (α := ℚ)) h1

end Wedge

namespace DepthTwoModel

section Model

variable {R A : Type*} [CommRing R] [AddCommGroup A] [Module ℚ A] (M : DepthTwoModel R A)

theorem mul_mem_products (a b : LogUnits R) : M.mul a b ∈ M.products := Submodule.subset_span ⟨(a, b), rfl⟩

/-- **The cobracket**: the antisymmetrised coproduct on the quotient by the products. -/
def cobracket : A ⧸ M.products →ₗ[ℚ] LogUnits R ⊗[ℚ] LogUnits R :=
  M.products.liftQ (M.coprod - (TensorProduct.comm ℚ _ _).toLinearMap ∘ₗ M.coprod) <| Submodule.span_le.2 (by
    rintro _ ⟨x, rfl⟩
    simp only [SetLike.mem_coe, LinearMap.mem_ker, LinearMap.sub_apply, LinearMap.comp_apply, coprod_mul, map_add, LinearEquiv.coe_coe,
      TensorProduct.comm_tmul]
    abel)

theorem cobracket_liClass (z : AdmissibleUnit R) :
    M.cobracket (M.liClass z) = logUnit z.u ⊗ₜ logUnit z.oneSub - logUnit z.oneSub ⊗ₜ logUnit z.u := by
  change M.coprod (M.li z) - TensorProduct.comm ℚ (LogUnits R) (LogUnits R) (M.coprod (M.li z)) = _
  rw [coprod_li, ← LinearEquiv.coe_coe, LinearMap.map_neg, LinearEquiv.coe_coe, TensorProduct.comm_tmul]
  abel

/-- **The primitive part**: the combinations of dilogarithms modulo products with zero cobracket. -/
def primitive : Submodule ℚ (A ⧸ M.products) := Submodule.span ℚ (Set.range M.liClass) ⊓ LinearMap.ker M.cobracket

/-- The linear map from the pre-Bloch group is injective: the relations between the dilogarithms modulo products are those that follow from the
five-term relation. -/
def OnlyFiveTerm (φ : ℚ ⊗[ℤ] PreBlochGroup₂ R →ₗ[ℚ] A ⧸ M.products) : Prop :=
  Function.Injective φ ∧ ∀ z, φ (1 ⊗ₜ preBlochClass z) = M.liClass z

variable {M}

theorem span_preBlochClass : Submodule.span ℚ (Set.range fun z : AdmissibleUnit R => (1 ⊗ₜ preBlochClass z : ℚ ⊗[ℤ] PreBlochGroup₂ R)) = ⊤ := by
  refine eq_top_iff.2 fun x _ => ?_
  induction x with
  | zero => exact zero_mem _
  | add x y hx hy => exact add_mem (hx trivial) (hy trivial)
  | tmul c x =>
    have h : (1 ⊗ₜ x : ℚ ⊗[ℤ] PreBlochGroup₂ R) ∈
        Submodule.span ℚ (Set.range fun z : AdmissibleUnit R => (1 ⊗ₜ preBlochClass z : ℚ ⊗[ℤ] PreBlochGroup₂ R)) := by
      clear * -
      obtain ⟨t, rfl⟩ := QuotientAddGroup.mk_surjective x
      induction t using FreeAbelianGroup.induction_on with
      | C0 => rw [QuotientAddGroup.mk_zero, tmul_zero]; exact zero_mem _
      | C1 z => exact Submodule.subset_span ⟨z, rfl⟩
      | Cn z h => rw [QuotientAddGroup.mk_neg, tmul_neg]; exact neg_mem h
      | Cp x y hx hy => rw [QuotientAddGroup.mk_add, tmul_add]; exact add_mem hx hy
    have h1 := Submodule.smul_mem _ c h
    rwa [smul_tmul', smul_eq_mul, mul_one] at h1

theorem OnlyFiveTerm.range_eq {φ : ℚ ⊗[ℤ] PreBlochGroup₂ R →ₗ[ℚ] A ⧸ M.products} (h : M.OnlyFiveTerm φ) :
    LinearMap.range φ = Submodule.span ℚ (Set.range M.liClass) := by
  rw [LinearMap.range_eq_map, ← span_preBlochClass, Submodule.map_span, ← Set.range_comp]
  exact congrArg _ (congrArg _ (funext h.2))

end Model

/-- The cobracket of a model with only the five-term relations is the Dehn–Suslin map. -/
theorem OnlyFiveTerm.cobracket_apply {R A : Type} [CommRing R] [AddCommGroup A] [Module ℚ A] {M : DepthTwoModel R A}
    {φ : ℚ ⊗[ℤ] PreBlochGroup₂ R →ₗ[ℚ] A ⧸ M.products} (h : M.OnlyFiveTerm φ) (x : ℚ ⊗[ℤ] PreBlochGroup₂ R) :
    M.cobracket (φ x) = wedgeToTensor R (dehnSuslin R ℚ x) := by
  have h1 : M.cobracket ∘ₗ φ = wedgeToTensor R ∘ₗ dehnSuslin R ℚ := by
    refine LinearMap.ext_on_range span_preBlochClass fun z => ?_
    rw [LinearMap.comp_apply, h.2, cobracket_liClass]
    exact (one_smul ℚ (logUnit z.u ⊗ₜ[ℚ] logUnit z.oneSub - logUnit z.oneSub ⊗ₜ[ℚ] logUnit z.u)).symm
  exact LinearMap.congr_fun h1 x

/-- **The primitive part is the indecomposable `K₃`.** Let `R` be a commutative ring with many units, for example an infinite field, and take a model
with only the five-term relations. The combinations of dilogarithms modulo products with zero cobracket form a space that Suslin's Bloch map identifies
with `K₃^ind(R) ⊗ ℚ`. -/
theorem OnlyFiveTerm.exists_primitive_equiv {R A : Type} [CommRing R] [ManyUnits R] [DecidableEq R] [AddCommGroup A] [Module ℚ A]
    {M : DepthTwoModel R A} {φ : ℚ ⊗[ℤ] PreBlochGroup₂ R →ₗ[ℚ] A ⧸ M.products} (h : M.OnlyFiveTerm φ) :
    ∃ e : RationalKInd R 3 ≃ₗ[ℚ] M.primitive, ∀ x, (e x : A ⧸ M.products) = φ (indBloch R x) := by
  have h1 : LinearMap.range (φ ∘ₗ indBloch R) = M.primitive := by
    rw [LinearMap.range_comp, range_indBloch, range_inclBloch, primitive, ← h.range_eq]
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      refine ⟨⟨x, rfl⟩, ?_⟩
      rw [SetLike.mem_coe, LinearMap.mem_ker, h.cobracket_apply, LinearMap.mem_ker.1 hx, map_zero]
    · rintro ⟨⟨x, rfl⟩, hx⟩
      refine ⟨x, ?_, rfl⟩
      rw [SetLike.mem_coe, LinearMap.mem_ker] at hx
      rw [h.cobracket_apply] at hx
      exact wedgeToTensor_injective R (hx.trans (map_zero _).symm)
  let e := LinearEquiv.ofInjective (φ ∘ₗ indBloch R) (h.1.comp (indBloch_injective (R := R)))
  exact ⟨e.trans (LinearEquiv.ofEq _ _ h1), fun x => rfl⟩

/-- **Every commutative ring has a model with only the five-term relations.** The space is `(U ⊗ U) × (ℚ ⊗ P(R))` for the pre-Bloch group `P(R)`,
with the products in the first factor. -/
theorem exists_onlyFiveTerm (R : Type) [CommRing R] :
    ∃ (M : DepthTwoModel R ((LogUnits R ⊗[ℚ] LogUnits R) × (ℚ ⊗[ℤ] PreBlochGroup₂ R)))
      (φ : ℚ ⊗[ℤ] PreBlochGroup₂ R →ₗ[ℚ] _ ⧸ M.products), M.OnlyFiveTerm φ := by
  let s : LogUnits R →ₗ[ℚ] LogUnits R →ₗ[ℚ] LogUnits R ⊗[ℚ] LogUnits R :=
    TensorProduct.mk ℚ (LogUnits R) (LogUnits R) + (TensorProduct.mk ℚ (LogUnits R) (LogUnits R)).flip
  have hs : ∀ a b, s a b = a ⊗ₜ b + b ⊗ₜ a := fun a b => rfl
  let M : DepthTwoModel R ((LogUnits R ⊗[ℚ] LogUnits R) × (ℚ ⊗[ℤ] PreBlochGroup₂ R)) :=
    { mul := s.compr₂ (LinearMap.inl ℚ _ _)
      coprod := LinearMap.coprod LinearMap.id ((2⁻¹ : ℚ) • (wedgeToTensor R ∘ₗ dehnSuslin R ℚ))
      coprod_mul := fun a b => by
        rw [LinearMap.compr₂_apply, LinearMap.coprod_apply, LinearMap.inl_apply, map_zero, add_zero, LinearMap.id_apply, hs]
      li := fun z => (-((2⁻¹ : ℚ) • s (logUnit z.oneSub) (logUnit z.u)), 1 ⊗ₜ preBlochClass z)
      coprod_li := fun z => by
        have h : wedgeToTensor R (dehnSuslin R ℚ (1 ⊗ₜ preBlochClass z)) =
            (1 : ℚ) • (logUnit z.u ⊗ₜ logUnit z.oneSub - logUnit z.oneSub ⊗ₜ logUnit z.u) := rfl
        rw [LinearMap.coprod_apply, LinearMap.id_apply, LinearMap.smul_apply, LinearMap.comp_apply, h, one_smul, hs]
        module }
  refine ⟨M, M.products.mkQ ∘ₗ LinearMap.inr ℚ _ _, ?_, fun z => ?_⟩
  · refine (injective_iff_map_eq_zero _).2 fun x hx => ?_
    have h1 : M.products ≤ LinearMap.ker (LinearMap.snd ℚ (LogUnits R ⊗[ℚ] LogUnits R) (ℚ ⊗[ℤ] PreBlochGroup₂ R)) :=
      Submodule.span_le.2 (by rintro _ ⟨y, rfl⟩; exact LinearMap.mem_ker.2 rfl)
    exact h1 ((Submodule.Quotient.mk_eq_zero _).1 hx)
  · refine (Submodule.Quotient.eq _).2 ?_
    have h1 : LinearMap.inr ℚ (LogUnits R ⊗[ℚ] LogUnits R) _ (1 ⊗ₜ preBlochClass z) - M.li z =
        (2⁻¹ : ℚ) • M.mul (logUnit z.oneSub) (logUnit z.u) := by
      refine Prod.ext ?_ ?_
      · change (0 : LogUnits R ⊗[ℚ] LogUnits R) - -((2⁻¹ : ℚ) • s (logUnit z.oneSub) (logUnit z.u)) = (2⁻¹ : ℚ) • s (logUnit z.oneSub) (logUnit z.u)
        rw [zero_sub, neg_neg]
      · change (1 ⊗ₜ preBlochClass z : ℚ ⊗[ℤ] PreBlochGroup₂ R) - 1 ⊗ₜ preBlochClass z = (2⁻¹ : ℚ) • (0 : ℚ ⊗[ℤ] PreBlochGroup₂ R)
        rw [sub_self, smul_zero]
    rw [h1]
    exact Submodule.smul_mem _ _ (M.mul_mem_products _ _)

end DepthTwoModel

end MathlibExt
