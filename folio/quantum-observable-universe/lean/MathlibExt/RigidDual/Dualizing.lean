import MathlibExt.RigidDual.Unique

/-!
# The dual of an algebra is a dualizing bimodule

* `homOmega`: `Hom_A (M, Omega) ≃ Hom_R (M, R)`, for every left `A`-module `M`.
* `omega_isDualizing`: `Omega R A` is dualizing, for `A` finite and projective over `R`.
* `isDualizing_iff`: a bimodule that is finite and projective over `R` is dualizing exactly when it is balanced
  and relatively injective. Over a field, relatively injective means injective.
-/

set_option autoImplicit false

open TensorProduct MulOpposite

noncomputable section

namespace MathlibExt.RigidDual

section Hom

variable (R A : Type*) [CommRing R] [Ring A] [Algebra R A] (M : Type*) [AddCommGroup M] [Module R M]
  [Module A M] [IsScalarTower R A M]

/-- `Hom_A (M, Omega)` is the `R`-dual of `M`: a map `g` goes to `m ↦ g m 1`. -/
def homOmega : (M →ₗ[A] Omega R A) ≃+ (M →ₗ[R] R) where
  toFun g := ev 1 ∘ₗ g.restrictScalars R
  invFun v :=
    { toFun := fun w => show A →ₗ[R] R from v ∘ₗ (LinearMap.toSpanSingleton A M w).restrictScalars R
      map_add' := fun w w' => Omega.ext fun b => (congrArg v (smul_add b w w')).trans (map_add v _ _)
      map_smul' := fun x w => Omega.ext fun b => congrArg v (smul_smul b x w) }
  left_inv g := LinearMap.ext fun m => Omega.ext fun b => by
    change g (b • m) 1 = g m b
    rw [map_smul, Omega.left_apply, one_mul]
  right_inv v := LinearMap.ext fun m => congrArg v (one_smul A m)
  map_add' _ _ := rfl

variable {R A M}

@[simp] theorem homOmega_apply (g : M →ₗ[A] Omega R A) (m : M) : homOmega R A M g m = g m 1 := rfl
@[simp] theorem homOmega_symm_apply (v : M →ₗ[R] R) (m : M) (b : A) :
    (homOmega R A M).symm v m b = v (b • m) := rfl

end Hom

section Omega

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **The dual is a dualizing bimodule.** -/
theorem omega_isDualizing [Module.Finite R A] [Module.Projective R A] : IsDualizing R A (Omega R A) where
  balanced g := by
    obtain ⟨c, hc⟩ := exists_ev (homOmega R A _ g)
    refine ⟨c, fun f => Omega.ext fun b => ?_, fun c' hc' => ext_dual (R := R) fun v => ?_⟩
    · have := LinearMap.congr_fun hc (b • f)
      rw [homOmega_apply, map_smul, Omega.left_apply, one_mul] at this
      exact this
    · have h1 := LinearMap.congr_fun hc (show Omega R A from v)
      rw [homOmega_apply, hc' (show Omega R A from v), Omega.right_apply, mul_one] at h1
      exact h1
  summand := ⟨1, LinearMap.pi fun _ => LinearMap.id, LinearMap.proj 0, rfl⟩

end Omega

section Relative

universe v

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

variable (R A) in
/-- `W` is relatively injective: an `A`-linear map out of `W` with an `R`-linear retraction has an `A`-linear
retraction. Over a field this is injectivity of the left module `W`. -/
def RelInjective (W : Type*) [AddCommGroup W] [Module R W] [Module A W] : Prop :=
  ∀ (F : Type v) [AddCommGroup F] [Module R F] [Module A F] [IsScalarTower R A F] (i : W →ₗ[A] F)
    (p : F →ₗ[R] W), (∀ w, p (i w) = w) → ∃ q : F →ₗ[A] W, ∀ w, q (i w) = w

variable {W : Type*} [AddCommGroup W] [Module R W] [Module A W] [IsScalarTower R A W]

/-- A module is a summand of a finite power of the dual exactly when it is relatively injective, if it is finite
and projective over `R`. -/
theorem summand_of_relInjective [Module.Finite R W] [Module.Projective R W]
    (h : ∀ (n : ℕ) (i : W →ₗ[A] (Fin n → Omega R A)) (p : (Fin n → Omega R A) →ₗ[R] W), (∀ w, p (i w) = w) →
      ∃ q : (Fin n → Omega R A) →ₗ[A] W, ∀ w, q (i w) = w) :
    ∃ (n : ℕ) (i : W →ₗ[A] (Fin n → Omega R A)) (p : (Fin n → Omega R A) →ₗ[A] W), p ∘ₗ i = LinearMap.id := by
  obtain ⟨n, e, e', he⟩ := exists_dualBasis (R := R) (M := W)
  let i : W →ₗ[A] (Fin n → Omega R A) := LinearMap.pi fun l => (homOmega R A W).symm (e' l)
  let p : (Fin n → Omega R A) →ₗ[R] W :=
    ∑ l : Fin n, (ev (1 : A) ∘ₗ LinearMap.proj l).smulRight (e l)
  obtain ⟨q, hq⟩ := h n i p fun w => by
    simp only [p, LinearMap.sum_apply, LinearMap.smulRight_apply, LinearMap.comp_apply, LinearMap.proj_apply,
      ev_apply, i, LinearMap.pi_apply, homOmega_symm_apply, one_smul]
    exact he w
  exact ⟨n, i, q, LinearMap.ext hq⟩

theorem relInjective_of_summand (h : ∃ (n : ℕ) (i : W →ₗ[A] (Fin n → Omega R A))
    (p : (Fin n → Omega R A) →ₗ[A] W), p ∘ₗ i = LinearMap.id) : RelInjective.{v} R A W := by
  obtain ⟨n, j, q, hjq⟩ := h
  intro F _ _ _ _ i p hp
  refine ⟨q ∘ₗ LinearMap.pi fun l => (homOmega R A F).symm (homOmega R A W (LinearMap.proj l ∘ₗ j) ∘ₗ p),
    fun w => ?_⟩
  refine Eq.trans (congrArg q (funext fun l => Omega.ext fun b => ?_)) (LinearMap.congr_fun hjq w)
  rw [LinearMap.pi_apply, homOmega_symm_apply, LinearMap.comp_apply, ← map_smul, hp, homOmega_apply,
    LinearMap.comp_apply, map_smul, LinearMap.proj_apply, Pi.smul_apply, Omega.left_apply, one_mul]

end Relative

section Iff

universe u

variable {R A W : Type u} [CommRing R] [Ring A] [Algebra R A] [AddCommGroup W] [Module R W] [Module A W]
  [IsScalarTower R A W] [Module Aᵐᵒᵖ W] [Module.Finite R W] [Module.Projective R W]

/-- **Dualizing means balanced and relatively injective.** -/
theorem isDualizing_iff : IsDualizing R A W ↔
    (∀ g : W →ₗ[A] W, ∃! c : A, ∀ w, g w = op c • w) ∧ RelInjective.{u} R A W :=
  ⟨fun h => ⟨h.balanced, relInjective_of_summand h.summand⟩,
    fun h => ⟨h.1, summand_of_relInjective fun n i p hp => h.2 (Fin n → Omega R A) i p hp⟩⟩

end Iff

end MathlibExt.RigidDual
