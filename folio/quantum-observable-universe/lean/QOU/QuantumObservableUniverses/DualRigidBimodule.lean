import MathlibExt.RigidDual.ExtVanishing

/-!
# The dual of a finite projective algebra is its rigid dualizing bimodule

Content block `thm:dual-rigid-bimodule`. `A` is an algebra over a commutative ring `R`, finite and projective as
a module, `Omega R A` is its dual with the actions `(x f y)(b) = f (y b x)`, and `Outer R (Omega R A) A` is
`Omega ⊗ Omega` with the outer action of `A ⊗ Aᵐᵒᵖ`.
-/

set_option autoImplicit false

open TensorProduct MulOpposite CategoryTheory Abelian MathlibExt.RigidDual

namespace QOU.QuantumObservableUniverses

universe u w w'

/-- **The dual is the rigid dualizing bimodule.**

1. The dual is balanced and relatively injective; a homomorphism `g` from a left module `M` to it is the linear
   form `m ↦ g m 1`, and `Extⁱ (M, Omega) = 0` for `i > 0` when `M` is projective over `R`.
2. There is a rigidifying isomorphism `ρ₀`, given by `ρ₀ f (a, b) = f (a b)`. It is an isomorphism, linear for the
   inner action, onto `Hom (A, Omega ⊗ Omega)` over the enveloping algebra, and the higher `Ext` groups of `A` into
   `Omega ⊗ Omega` vanish.
3. Every bimodule `W` that is finite and projective over `R`, balanced and relatively injective, with a rigidifying
   isomorphism `ρ`, is isomorphic to the dual by exactly one isomorphism of bimodules compatible with `ρ₀` and `ρ`.
4. If `A` has a Frobenius form, then `Extⁱ (M, A) = 0` for `i > 0` and every left module `M` projective over `R`. -/
theorem dual_rigid_bimodule (R A : Type u) [CommRing R] [Ring A] [Algebra R A] [Module.Finite R A]
    [Module.Projective R A] [HasExt.{w} (ModuleCat.{u} A)] [HasExt.{w'} (ModuleCat.{u} (A ⊗[R] Aᵐᵒᵖ))] :
    ((∀ g : Omega R A →ₗ[A] Omega R A, ∃! c : A, ∀ f, g f = op c • f) ∧ RelInjective.{u} R A (Omega R A) ∧
      ∀ (M : Type u) [AddCommGroup M] [Module R M] [Module A M] [IsScalarTower R A M],
        (∀ v : M →ₗ[R] R, ∃! g : M →ₗ[A] Omega R A, ∀ m, g m 1 = v m) ∧
        (Module.Projective R M → ∀ (i : ℕ) (x : Ext (ModuleCat.of A M) (ModuleCat.of A (Omega R A)) (i + 1)),
          x = 0)) ∧
    (∃ r₀ : Rigid R A (Omega R A), (∀ (f : Omega R A) (a b : A), evl (ev a) (r₀.ρ f) b = f (a * b)) ∧
      (∃ θ : Omega R A ≃+ (Env R A A →ₗ[A ⊗[R] Aᵐᵒᵖ] Outer R (Omega R A) A),
        ∀ f, θ f (show Env R A A from (1 : A)) = (show Outer R (Omega R A) A from r₀.ρ f)) ∧
      (∀ (i : ℕ) (x : Ext (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (Env R A A))
        (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (Outer R (Omega R A) A)) (i + 1)), x = 0) ∧
      ∀ (W : Type u) [AddCommGroup W] [Module R W] [Module A W] [Module Aᵐᵒᵖ W] [IsScalarTower R A W]
        [IsScalarTower R Aᵐᵒᵖ W] [SMulCommClass A Aᵐᵒᵖ W] [Module.Finite R W] [Module.Projective R W],
        (∀ g : W →ₗ[A] W, ∃! c : A, ∀ w, g w = op c • w) → RelInjective.{u} R A W → ∀ r : Rigid R A W,
          ∃! φ : Omega R A ≃ₗ[R] W, (∀ (x : A) f, φ (x • f) = x • φ f) ∧
            (∀ (y : A) f, φ (op y • f) = op y • φ f) ∧
            ∀ f, r.ρ (φ f) = TensorProduct.map φ.toLinearMap φ.toLinearMap (r₀.ρ f)) ∧
    ((∃ lam : A →ₗ[R] R, IsFrobenius lam) → ∀ (M : Type u) [AddCommGroup M] [Module R M] [Module A M]
      [IsScalarTower R A M] [Module.Projective R M] (i : ℕ)
      (x : Ext (ModuleCat.of A M) (ModuleCat.of A A) (i + 1)), x = 0) := by
  have hD : IsDualizing R A (Omega R A) := omega_isDualizing
  obtain ⟨r₀, hr₀⟩ := exists_omegaRigid (R := R) (A := A)
  refine ⟨⟨hD.balanced, relInjective_of_summand hD.summand, fun M _ _ _ _ => ⟨fun v => ?_, fun _ i x =>
    ext_omega_eq_zero i M x⟩⟩, ⟨r₀, fun f a b => ?_, ?_, ext_env_eq_zero R A, ?_⟩, fun ⟨lam, h⟩ M _ _ _ _ _ i x =>
    h.ext_eq_zero i M x⟩
  · refine ⟨(homOmega R A M).symm v, fun m => congrArg v (one_smul A m), fun g hg =>
      (homOmega R A M).injective (LinearMap.ext fun m => ?_)⟩
    rw [AddEquiv.apply_symm_apply]
    exact hg m
  · rw [hr₀]; rfl
  · let ρ' : Omega R A ≃+ outerCentre R A (Omega R A) := AddEquiv.ofBijective
      ({ toFun := fun f => ⟨r₀.ρ f, r₀.range ▸ ⟨f, rfl⟩⟩
         map_zero' := Subtype.ext (map_zero _)
         map_add' := fun f g => Subtype.ext (map_add _ f g) } : Omega R A →+ outerCentre R A (Omega R A))
      ⟨fun f g h => r₀.injective (congrArg Subtype.val h), fun z => by
        obtain ⟨f, hf⟩ : z.1 ∈ LinearMap.range r₀.ρ := r₀.range.symm ▸ z.2
        exact ⟨f, Subtype.ext hf⟩⟩
    refine ⟨ρ'.trans (homOuter R A (Omega R A)).symm, fun f => ?_⟩
    have := congrArg Subtype.val ((homOuter R A (Omega R A)).apply_symm_apply (ρ' f))
    exact this
  · intro W _ _ _ _ _ _ _ _ _ hb hi r
    exact r.existsUnique_iso (isDualizing_iff.2 ⟨hb, hi⟩) r₀ hr₀

end QOU.QuantumObservableUniverses
