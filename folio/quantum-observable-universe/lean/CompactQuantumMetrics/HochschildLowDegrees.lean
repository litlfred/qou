import CompactQuantumMetrics.HaarMomentKernel
import HeckeTemperleyLieb.OcneanuTraceAnyRing
import MathlibExt.HochschildCategoryZero
import MathlibExt.HochschildChainComplexAndHKR
import MathlibExt.RibbonTrace

/-!
# Hochschild homology in degrees zero and one, and for a linear category

`low_degrees_every_item` states every claim of the page. `HH R A n` is the homology of the Hochschild complex, `CatHH0 R C` its degree-zero
group for an `R`-linear category, and `TwistedHH0 R ν` the coinvariants of the bimodule `₁A_ν`: `A` with left multiplication on the left
and multiplication by `ν(a)` on the right.
-/

namespace QOU.QuantumUniverses.HochschildLowDegrees

open MathlibExt.HochschildChainComplexAndHKR MathlibExt.HochschildCategoryZero CategoryTheory TensorProduct
open QOU.AlgebraicSubstrate.OqSU2 QOU.SchurWeyl

section algebra
variable (R : Type*) [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- The span of the twisted commutators `ab - b ν(a)`. -/
def twistedCommutators (ν : A → A) : Submodule R A := Submodule.span R {x | ∃ a b : A, a * b - b * ν a = x}

/-- Hochschild homology in degree zero with coefficients in `₁A_ν`. -/
abbrev TwistedHH0 (ν : A → A) := A ⧸ twistedCommutators R ν

/-- The class of `a` in `HH₀(A)`. -/
noncomputable def cl0 (a : A) : HH R A 0 := (hh0EquivCocenter R A).symm (Submodule.Quotient.mk a)

/-- A functional with `ψ(ab) = ψ(b ν(a))` factors through the twisted group, in one way, and only such functionals do. -/
theorem twisted_factor {M : Type*} [AddCommGroup M] [Module R M] (ν : A → A) (ψ : A →ₗ[R] M) :
    (∀ a b, ψ (a * b) = ψ (b * ν a)) ↔ ∃! t : TwistedHH0 R ν →ₗ[R] M, ∀ a, t (Submodule.Quotient.mk a) = ψ a := by
  constructor
  · intro h
    refine ⟨Submodule.liftQ _ ψ ?_, fun a => rfl, fun t ht => Submodule.linearMap_qext _ (LinearMap.ext ht)⟩
    rw [twistedCommutators, Submodule.span_le]
    rintro _ ⟨a, b, rfl⟩
    rw [SetLike.mem_coe, LinearMap.mem_ker, map_sub, h, sub_self]
  · rintro ⟨t, ht, -⟩ a b
    rw [← ht, ← ht]
    congr 1
    exact (Submodule.Quotient.eq _).2 (Submodule.subset_span ⟨a, b, rfl⟩)

theorem lift_cl {M : Type*} [AddCommGroup M] [Module R M] (ψ : A →ₗ[R] M) (h : ∀ a b, ψ (a * b) = ψ (b * a)) (a : A) :
    hh0LiftTrace ψ h (cl0 R a) = ψ a := by
  rw [hh0LiftTrace, LinearMap.comp_apply, cl0, LinearEquiv.coe_coe, LinearEquiv.apply_symm_apply]
  rfl

theorem trace_factor {M : Type*} [AddCommGroup M] [Module R M] (ψ : A →ₗ[R] M) :
    (∀ a b, ψ (a * b) = ψ (b * a)) ↔ ∃! t : HH R A 0 →ₗ[R] M, ∀ a, t (cl0 R a) = ψ a := by
  have mk : ∀ x : HH R A 0, ∃ a, x = cl0 R a := fun x => by
    obtain ⟨a, ha⟩ := Submodule.Quotient.mk_surjective _ (hh0EquivCocenter R A x)
    exact ⟨a, by rw [cl0, ha, LinearEquiv.symm_apply_apply]⟩
  constructor
  · intro h
    refine ⟨hh0LiftTrace ψ h, fun a => ?_, fun t ht => LinearMap.ext fun x => ?_⟩
    · exact lift_cl R ψ h a
    · obtain ⟨a, rfl⟩ := mk x
      rw [ht, lift_cl R ψ h]
  · rintro ⟨t, ht, -⟩ a b
    rw [← ht, ← ht, cl0, cl0]
    congr 2
    exact (Submodule.Quotient.eq _).2 (commutator_mem_commutatorSubmodule R a b)

end algebra

/-- The class of `a₀ ⊗ a₁` in `HH₁(A)`, for `A` commutative, where every chain of degree one is a cycle. -/
noncomputable def cl1 (R : Type*) [CommRing R] {A : Type*} [CommRing A] [Algebra R A] (a₀ a₁ : A) : HH R A 1 :=
  (hhEquivQuotientOfCyclesEqTop R A 1 (hochschildCycles_one_eq_top R A)).symm
    (Submodule.Quotient.mk (chainTprod R ![a₀, a₁]))

/-- The second half of the isomorphism, on classes of chains. -/
theorem hkr_quot (R : Type*) [CommRing R] {A : Type*} [CommRing A] [Algebra R A] (a₀ a₁ : A) :
    leibnizQuotEquivKaehler R A (Submodule.Quotient.mk (a₀ ⊗ₜ[R] a₁)) = a₀ • KaehlerDifferential.D R A a₁ := by
  change hkrDeg1FwdA R A (Submodule.Quotient.mk (a₀ ⊗ₜ[R] a₁)) = _
  exact tensorToKaehlerR_tmul R a₀ a₁

theorem hkr_one (R : Type*) [CommRing R] {A : Type*} [CommRing A] [Algebra R A] (a₀ a₁ : A) :
    hkr_deg1_linearEquiv R A (cl1 R a₀ a₁) = a₀ • KaehlerDifferential.D R A a₁ := by
  rw [cl1, hkr_deg1_linearEquiv, LinearEquiv.trans_apply, LinearEquiv.apply_symm_apply]
  erw [LinearEquiv.trans_apply]
  rw [Submodule.Quotient.equiv_apply, Submodule.mapQ_apply, LinearEquiv.coe_coe, chainTprod, chain1Equiv_tprod]
  exact hkr_quot R a₀ a₁

/-- The twisted group of `₁A_ν` is the group of the left-twisted bimodule for `ν⁻¹`. -/
theorem twisted_left (R : Type*) [CommRing R] {A : Type*} [Ring A] [Algebra R A] (ν : A ≃ₐ[R] A) :
    twistedCommutators R ν = Submodule.span R {x | ∃ a m : A, ν.symm a * m - m * a = x} := by
  unfold twistedCommutators
  congr 1
  ext x
  constructor
  · rintro ⟨a, b, rfl⟩; exact ⟨ν a, b, by rw [ν.symm_apply_apply]⟩
  · rintro ⟨a, m, rfl⟩; exact ⟨ν.symm a, m, by rw [ν.apply_symm_apply]⟩

/-- The Haar state on `α δ` and `δ α`. -/
theorem haar_values {K : Type*} [CommRing K] (q : Kˣ) (hq : ∀ k, IsUnit (qSqNum q k)) :
    (haarState q (α q * δ q) = haarState q (δ q * α q) ↔ (q : K) ^ 2 = 1) ∧
    (haarState q (modularAut q (α q) * δ q) = haarState q (δ q * α q) ↔ (q : K) ^ 4 = 1) := by
  have h1 : IsUnit (1 + (q : K) ^ 2) := by simpa [qSqNum, Finset.sum_range_succ] using hq 1
  obtain ⟨p, hp⟩ := isUnit_iff_exists_inv.1 h1
  obtain ⟨-, ha, hd⟩ := haarState_rankOne q h1
  rw [haarState_one] at ha hd
  have ha' : haarState q (α q * δ q) = p := by linear_combination p * ha - haarState q (α q * δ q) * hp
  have hd' : haarState q (δ q * α q) = (q : K) ^ 2 * p := by linear_combination p * hd - haarState q (δ q * α q) * hp
  have hi : (q : K) * ((q⁻¹ : Kˣ) : K) = 1 := q.mul_inv
  have hi2 : (q : K) ^ 2 * ((q⁻¹ : Kˣ) : K) ^ 2 = 1 := by rw [← mul_pow, hi, one_pow]
  rw [modularAut_alpha, smul_mul_assoc, map_smul, smul_eq_mul, ha', hd']
  refine ⟨⟨fun h => ?_, fun h => ?_⟩, ⟨fun h => ?_, fun h => ?_⟩⟩
  · linear_combination -(1 + (q : K) ^ 2) * h + (1 - (q : K) ^ 2) * hp
  · linear_combination -p * h
  · linear_combination -(1 + (q : K) ^ 2) * (q : K) ^ 2 * h + (1 - (q : K) ^ 4) * hp + (1 + (q : K) ^ 2) * p * hi2
  · linear_combination -((q⁻¹ : Kˣ) : K) ^ 2 * p * h + (q : K) ^ 2 * p * hi2

/-- **Hochschild homology in low degrees: every statement of the page.** -/
theorem low_degrees_every_item :
    -- degree zero is the cocentre, and the symmetric traces are the functionals on it
    (∀ (R A : Type*) [CommRing R] [Ring A] [Algebra R A],
      (∃ e : HH R A 0 ≃ₗ[R] A ⧸ Submodule.span R {x : A | ∃ a b : A, a * b - b * a = x}, ∀ a, e (cl0 R a) = Submodule.Quotient.mk a) ∧
      ∀ (M : Type*) [AddCommGroup M] [Module R M] (τ : A →ₗ[R] M),
        (∀ a b, τ (a * b) = τ (b * a)) ↔ ∃! t : HH R A 0 →ₗ[R] M, ∀ a, t (cl0 R a) = τ a) ∧
    -- the ribbon trace, the Markov trace and the character of a representation are symmetric
    (∀ (C : Type*) [Category C] [MonoidalCategory C] [BraidedCategory C] [RightRigidCategory C] [MathlibExt.RibbonCategory C]
      (X Y : C) (f : X ⟶ Y) (g : Y ⟶ X), MathlibExt.RibbonTrace.trR (f ≫ g) = MathlibExt.RibbonTrace.trR (g ≫ f)) ∧
    (∀ (K : Type*) [CommRing K] [Nontrivial K] (q qi z : K) (n : ℕ) (x y : Hecke K q qi n),
      OcneanuTraceAnyRing.tr q qi z n (x * y) = OcneanuTraceAnyRing.tr q qi z n (y * x)) ∧
    (∀ (R A V : Type*) [CommRing R] [Ring A] [Algebra R A] [AddCommGroup V] [Module R V] (ρ : A →ₐ[R] Module.End R V) (a b : A),
      LinearMap.trace R V (ρ (a * b)) = LinearMap.trace R V (ρ (b * a))) ∧
    -- a form with Nakayama automorphism `ν` is a functional on the twisted group
    (∀ (R A : Type*) [CommRing R] [Ring A] [Algebra R A] (ν : A ≃ₐ[R] A),
      twistedCommutators R ν = Submodule.span R {x | ∃ a m : A, ν.symm a * m - m * a = x} ∧
      ∀ (M : Type*) [AddCommGroup M] [Module R M] (ψ : A →ₗ[R] M),
        (∀ a b, ψ (a * b) = ψ (b * ν a)) ↔ ∃! t : TwistedHH0 R ν →ₗ[R] M, ∀ a, t (Submodule.Quotient.mk a) = ψ a) ∧
    -- the Haar state of the quantised coordinate ring of `SU(2)`
    (∀ (K : Type*) [CommRing K] (q : Kˣ), (∀ k, IsUnit (qSqNum q k)) →
      (∀ a b, haarState q (a * b) = haarState q (b * modularAut q a)) ∧
      (haarState q (α q * δ q - δ q * α q) = 0 ↔ (q : K) ^ 2 = 1) ∧
      ((∀ a b, haarState q (a * b) = haarState q (b * a)) → (q : K) ^ 2 = 1) ∧
      ((∀ a b, haarState q (modularAut q a * b) = haarState q (b * a)) → (q : K) ^ 4 = 1)) ∧
    -- degree one of a commutative algebra
    (∀ (R A : Type*) [CommRing R] [CommRing A] [Algebra R A], hochschildDiff R A 0 = 0 ∧
      ∃ e : HH R A 1 ≃ₗ[R] Ω[A⁄R], ∀ a₀ a₁ : A, e (cl1 R a₀ a₁) = a₀ • KaehlerDifferential.D R A a₁) ∧
    -- the category version
    (∀ (R C : Type*) [CommRing R] [Category C] [Preadditive C] [Linear R C] [DecidableEq C],
      LinearMap.range (boundary R C) = Submodule.span R {z | ∃ (X Y : C) (f : X ⟶ Y) (g : Y ⟶ X),
        DirectSum.lof R C (fun X => (X ⟶ X)) X (f ≫ g) - DirectSum.lof R C (fun X => (X ⟶ X)) Y (g ≫ f) = z} ∧
      (∀ (M : Type*) [AddCommGroup M] [Module R M] (τ : ∀ X : C, (X ⟶ X) →ₗ[R] M),
        (∀ (X Y : C) (f : X ⟶ Y) (g : Y ⟶ X), τ X (f ≫ g) = τ Y (g ≫ f)) →
          ∃! t : CatHH0 R C →ₗ[R] M, ∀ X f, t (cls R X f) = τ X f) ∧
      (∀ (X Y : C), (X ≅ Y) → cls R X (𝟙 X) = cls R Y (𝟙 Y)) ∧
      (∀ (X Y : C) [Limits.HasBinaryBiproduct X Y], cls R (X ⊞ Y) (𝟙 (X ⊞ Y)) = cls R X (𝟙 X) + cls R Y (𝟙 Y)) ∧
      ∀ [Unique C] (X : C), ∃ e : CatHH0 R C ≃ₗ[R] (X ⟶ X) ⧸ Submodule.span R {z : X ⟶ X | ∃ f g : X ⟶ X, f ≫ g - g ≫ f = z},
        ∀ f : X ⟶ X, e (cls R X f) = Submodule.Quotient.mk f) := by
  refine ⟨fun R A _ _ _ => ⟨⟨hh0EquivCocenter R A, fun a => LinearEquiv.apply_symm_apply _ _⟩, fun M _ _ τ => trace_factor R τ⟩,
    fun C _ _ _ _ _ X Y f g => MathlibExt.RibbonTrace.trR_comp_comm f g,
    fun K _ _ q qi z n x y => (OcneanuTraceAnyRing.cyc_sym q qi z n).1 x y,
    fun R A V _ _ _ _ _ ρ a b => by rw [map_mul ρ, map_mul ρ, LinearMap.trace_mul_comm],
    fun R A _ _ _ ν => ⟨twisted_left R ν, fun M _ _ ψ => twisted_factor R ν ψ⟩,
    fun K _ q hq => ⟨haarState_modular q hq, by rw [map_sub, sub_eq_zero]; exact (haar_values q hq).1,
      fun h => (haar_values q hq).1.1 (h _ _), fun h => (haar_values q hq).2.1 (h _ _)⟩,
    fun R A _ _ _ => ⟨hochschildDiff_zero_of_commRing R A, hkr_deg1_linearEquiv R A, hkr_one R⟩,
    fun R C _ _ _ _ _ => ⟨range_boundary R, fun M _ _ τ h => lift R τ h, fun X Y e => cls_id_iso R e, fun X Y _ => cls_id_biprod R X Y,
      fun X => one_object R X⟩⟩

end QOU.QuantumUniverses.HochschildLowDegrees
