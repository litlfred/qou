import QOU.MathlibExt.Bombieri.Frobenius

/-!
# Bombieri, step 3: pole orders at a place

Adding a place `P` to a divisor raises `l` by at most `deg P`. At a place of degree one, the
orders of pole at `P` of the functions in `L(m P)` take at least `l(m P)` distinct values in
`[0, m]`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

variable {k : Type*} [Field k]
variable {F : Type*} [Field F] [Algebra k F]
variable {R₁ : Type*} [CommRing R₁] [IsDedekindDomain R₁] [Algebra R₁ F] [IsFractionRing R₁ F]
  [Algebra k R₁] [IsScalarTower k R₁ F]
variable {R₂ : Type*} [CommRing R₂] [IsDedekindDomain R₂] [Algebra R₂ F] [IsFractionRing R₂ F]
  [Algebra k R₂] [IsScalarTower k R₂ F]
variable [∀ v : HeightOneSpectrum R₁, FiniteDimensional k (R₁ ⧸ v.asIdeal)]
  [∀ v : HeightOneSpectrum R₂, FiniteDimensional k (R₂ ⧸ v.asIdeal)]

theorem finrank_L_add_le (c : ℤ) (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F c D)
    (D : Divisor R₁ R₂) (P : HeightOneSpectrum R₁) :
    Module.finrank k (L k F (D + (Finsupp.single P 1, 0))) ≤
      Module.finrank k (L k F D) + primeDeg k P := by
  set D' := D + ((Finsupp.single P 1, 0) : Divisor R₁ R₂)
  obtain ⟨_, _, _⟩ := hχ D
  obtain ⟨_, _, _⟩ := hχ D'
  let f : L k F D' →ₗ[k] (U₁ k F D' ⧸ (U₁ k F D).comap (U₁ k F D').subtype) :=
    (Submodule.mkQ _).comp (Submodule.inclusion (inf_le_left : L k F D' ≤ U₁ k F D'))
  have hker : ∀ x ∈ LinearMap.ker f, (x : F) ∈ L k F D := by
    intro x hx
    rw [LinearMap.mem_ker] at hx
    simp only [f, LinearMap.coe_comp, Function.comp_apply, Submodule.mkQ_apply,
      Submodule.Quotient.mk_eq_zero, Submodule.mem_comap, Submodule.coe_subtype,
      Submodule.coe_inclusion] at hx
    refine ⟨hx, ?_⟩
    have := x.2.2
    rwa [show U₂ k F D' = U₂ k F D from U₂_add_single₁ D P] at this
  let g : LinearMap.ker f →ₗ[k] L k F D :=
    { toFun := fun x => ⟨x.1.1, hker x.1 x.2⟩
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  have hg : Function.Injective g := fun x y h => by
    apply Subtype.ext; apply Subtype.ext
    exact congrArg (fun z : L k F D => (z : F)) h
  have h1 := LinearMap.finrank_le_finrank_of_injective hg
  have h2 := LinearMap.finrank_range_add_finrank_ker f
  haveI : FiniteDimensional k (U₁ k F D' ⧸ (U₁ k F D).comap (U₁ k F D').subtype) :=
    LinearEquiv.finiteDimensional (quot₁Equiv D P).symm
  have h3 : Module.finrank k (LinearMap.range f) ≤ primeDeg k P := by
    refine (Submodule.finrank_le _).trans ?_
    rw [(quot₁Equiv D P).finrank_eq]; rfl
  omega

end RiemannRoch
