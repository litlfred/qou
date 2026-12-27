import MathlibExt.BlochSuslinAndGoncharovB3
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.LinearAlgebra.TensorProduct.Tower
import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.RingTheory.Flat.Localization
import Mathlib.Data.Nat.Prime.Infinite

/-!
# Weight-two polylogarithms with their coproduct

Let `R` be a commutative ring and `U = ℚ ⊗ Rˣ`, the space of the logarithms of units. A `DepthTwoModel` is the part of weight two of a commutative
Hopf algebra whose part of weight one is `U`: a space `A` with the products of two logarithms, the reduced coproduct `A → U ⊗ U`, and an element
`Li₂(z)` for every unit `z` such that `1 - z` is a unit, with coproduct `Li₁(z) ⊗ log z = - log (1 - z) ⊗ log z`.

* `DepthTwoModel.linearIndependent_li`: over a nontrivial `ℚ`-algebra the classes of `Li₂(p)`, `p` an odd prime number, are linearly independent
  modulo products, in every model.
* `DepthTwoModel.not_finite_span_li`: so the classes of all `Li₂(z)` span a space of infinite dimension.
-/

set_option autoImplicit false

namespace MathlibExt

open TensorProduct BlochSuslinAndGoncharovB3

/-- The logarithms of units, with rational coefficients. -/
abbrev LogUnits (R : Type*) [CommRing R] : Type _ := ℚ ⊗[ℤ] Additive Rˣ

/-- The logarithm of a unit. -/
def logUnit {R : Type*} [CommRing R] (u : Rˣ) : LogUnits R := 1 ⊗ₜ Additive.ofMul u

/-- **The part of weight two of a Hopf algebra of polylogarithms** over `R`. -/
structure DepthTwoModel (R A : Type*) [CommRing R] [AddCommGroup A] [Module ℚ A] where
  /-- The product of two logarithms. -/
  mul : LogUnits R →ₗ[ℚ] LogUnits R →ₗ[ℚ] A
  /-- The reduced coproduct. -/
  coprod : A →ₗ[ℚ] LogUnits R ⊗[ℚ] LogUnits R
  /-- Logarithms are primitive and the coproduct is multiplicative. -/
  coprod_mul : ∀ a b, coprod (mul a b) = a ⊗ₜ b + b ⊗ₜ a
  /-- The dilogarithm. -/
  li : AdmissibleUnit R → A
  /-- The coproduct of the dilogarithm. -/
  coprod_li : ∀ z, coprod (li z) = -(logUnit z.oneSub ⊗ₜ logUnit z.u)

namespace DepthTwoModel

variable {R A : Type*} [CommRing R] [AddCommGroup A] [Module ℚ A] (M : DepthTwoModel R A)

/-- The space of products of logarithms. -/
def products : Submodule ℚ A := Submodule.span ℚ (Set.range fun x : LogUnits R × LogUnits R => M.mul x.1 x.2)

/-- The dilogarithm modulo products. -/
def liClass (z : AdmissibleUnit R) : A ⧸ M.products := M.products.mkQ (M.li z)

/-- The contraction of the cobracket with a linear form on the logarithms. -/
def contraction (v : LogUnits R →ₗ[ℚ] ℚ) : A ⧸ M.products →ₗ[ℚ] LogUnits R :=
  M.products.liftQ (((TensorProduct.rid ℚ _).toLinearMap ∘ₗ v.lTensor _ - (TensorProduct.lid ℚ _).toLinearMap ∘ₗ v.rTensor _) ∘ₗ M.coprod) <|
    Submodule.span_le.2 (by
      rintro _ ⟨x, rfl⟩
      simp only [SetLike.mem_coe, LinearMap.mem_ker, LinearMap.comp_apply, coprod_mul]
      simp only [LinearMap.sub_apply, LinearMap.comp_apply, map_add, LinearMap.lTensor_tmul, LinearMap.rTensor_tmul, LinearEquiv.coe_coe,
        TensorProduct.rid_tmul, TensorProduct.lid_tmul]
      abel)

theorem contraction_liClass (v : LogUnits R →ₗ[ℚ] ℚ) (z : AdmissibleUnit R) :
    M.contraction v (M.liClass z) = v (logUnit z.oneSub) • logUnit z.u - v (logUnit z.u) • logUnit z.oneSub := by
  change (((TensorProduct.rid ℚ (LogUnits R)).toLinearMap ∘ₗ v.lTensor _ - (TensorProduct.lid ℚ (LogUnits R)).toLinearMap ∘ₗ v.rTensor _ :
    LogUnits R ⊗[ℚ] LogUnits R →ₗ[ℚ] LogUnits R) (M.coprod (M.li z))) = _
  rw [coprod_li]
  simp only [LinearMap.sub_apply, LinearMap.comp_apply, map_neg, LinearMap.lTensor_tmul, LinearMap.rTensor_tmul, LinearEquiv.coe_coe,
    TensorProduct.rid_tmul, TensorProduct.lid_tmul]
  abel

end DepthTwoModel

section Valuation

variable (R : Type*) [CommRing R] [Algebra ℚ R] [Nontrivial R]

/-- The `p`-adic valuation of rational numbers extends to a linear form on the logarithms of the units of a nontrivial `ℚ`-algebra. -/
theorem exists_valuation (p : ℕ) [Fact p.Prime] : ∃ v : LogUnits R →ₗ[ℚ] ℚ, ∀ x : ℚˣ,
    v (logUnit (Units.map (algebraMap ℚ R).toMonoidHom x)) = padicValRat p x := by
  let val : Additive ℚˣ →+ ℚ :=
    { toFun := fun x => (padicValRat p (x.toMul : ℚ) : ℚ)
      map_zero' := by simp
      map_add' := fun x y => by
        rw [toMul_add, Units.val_mul, padicValRat.mul x.toMul.ne_zero y.toMul.ne_zero]
        push_cast
        rfl }
  let i : Additive ℚˣ →+ Additive Rˣ := (Units.map (algebraMap ℚ R).toMonoidHom).toAdditive
  have hi : Function.Injective i.toIntLinearMap := fun x y h =>
    Additive.toMul.injective (Units.map_injective (algebraMap ℚ R).injective (Additive.ofMul.injective h))
  haveI := IsLocalization.flat ℚ (nonZeroDivisors ℤ)
  have hj : Function.Injective (i.toIntLinearMap.baseChange ℚ) := Module.Flat.lTensor_preserves_injective_linearMap (M := ℚ) i.toIntLinearMap hi
  obtain ⟨r, hr⟩ := LinearMap.exists_leftInverse_of_injective _ (LinearMap.ker_eq_bot.2 hj)
  refine ⟨val.toIntLinearMap.liftBaseChange ℚ ∘ₗ r, fun x => ?_⟩
  have h : logUnit (Units.map (algebraMap ℚ R).toMonoidHom x) = i.toIntLinearMap.baseChange ℚ (1 ⊗ₜ Additive.ofMul x) := rfl
  rw [LinearMap.comp_apply, h, ← LinearMap.comp_apply r, hr]
  simp [val]

/-- The admissible unit given by a prime number other than `2`. -/
noncomputable def primeUnit (p : {p : ℕ // p.Prime ∧ p ≠ 2}) : AdmissibleUnit R where
  u := Units.map (algebraMap ℚ R).toMonoidHom (Units.mk0 (p.1 : ℚ) (by exact_mod_cast p.2.1.ne_zero))
  oneSub := Units.map (algebraMap ℚ R).toMonoidHom (Units.mk0 (1 - (p.1 : ℚ)) (sub_ne_zero.2 (by exact_mod_cast p.2.1.one_lt.ne)))
  val_oneSub := by simp

end Valuation

namespace DepthTwoModel

variable {R A : Type*} [CommRing R] [Algebra ℚ R] [Nontrivial R] [AddCommGroup A] [Module ℚ A] (M : DepthTwoModel R A)

theorem padicValRat_one_sub (p : ℕ) {n : ℕ} (hn : 1 ≤ n) : padicValRat p (1 - (n : ℚ)) = padicValNat p (n - 1) := by
  rw [← padicValRat.neg, neg_sub, ← padicValRat.of_nat, Nat.cast_sub hn, Nat.cast_one]

/-- **The dilogarithms of the odd prime numbers are linearly independent modulo products**, in every model over a nontrivial `ℚ`-algebra. -/
theorem linearIndependent_li : LinearIndependent ℚ fun p : {p : ℕ // p.Prime ∧ p ≠ 2} => M.liClass (primeUnit R p) := by
  rw [linearIndependent_iff']
  intro s g hs
  by_contra hcon
  push_neg at hcon
  have hne : (s.filter fun p => g p ≠ 0).Nonempty := by
    obtain ⟨p, hp, h⟩ := hcon
    exact ⟨p, Finset.mem_filter.2 ⟨hp, h⟩⟩
  obtain ⟨P, hP, hmax⟩ := (s.filter fun p => g p ≠ 0).exists_max_image (fun p => p.1) hne
  obtain ⟨hPs, hgP⟩ := Finset.mem_filter.1 hP
  haveI : Fact P.1.Prime := ⟨P.2.1⟩
  obtain ⟨v, hv⟩ := exists_valuation R P.1
  have h1 := congrArg (M.contraction v) hs
  rw [map_sum, map_zero, Finset.sum_eq_single P] at h1
  · have h3 : v (logUnit (primeUnit R P).u) = 1 := by
      rw [primeUnit, hv]; simp
    have h4 : v (logUnit (primeUnit R P).oneSub) = 0 := by
      rw [primeUnit, hv, Units.val_mk0, padicValRat_one_sub _ P.2.1.one_le]
      rw [padicValNat.eq_zero_of_not_dvd fun h => absurd (Nat.le_of_dvd (by have := P.2.1.two_le; omega) h) (by have := P.2.1.two_le; omega)]
      simp
    rw [map_smul, contraction_liClass, h3, h4, zero_smul, zero_sub, one_smul, smul_neg, neg_eq_zero] at h1
    obtain ⟨l, hl, hdvd⟩ := Nat.exists_prime_and_dvd (show P.1 - 1 ≠ 1 by have := P.2.2; have := P.2.1.two_le; omega)
    haveI : Fact l.Prime := ⟨hl⟩
    obtain ⟨w, hw⟩ := exists_valuation R l
    have h5 := congrArg w h1
    rw [map_smul, map_zero, primeUnit, hw, Units.val_mk0, padicValRat_one_sub _ P.2.1.one_le, smul_eq_mul] at h5
    refine (mul_eq_zero.1 h5).elim hgP fun h => ?_
    have h6 : padicValNat l (P.1 - 1) = 0 := by exact_mod_cast h
    have h7 := one_le_padicValNat_of_dvd (by have := P.2.1.two_le; omega) hdvd
    omega
  · intro p hp hpP
    by_cases hg : g p = 0
    · rw [hg, zero_smul, map_zero]
    · have hlt : p.1 < P.1 := lt_of_le_of_ne (hmax p (Finset.mem_filter.2 ⟨hp, hg⟩)) fun h => hpP (Subtype.ext h)
      have h3 : v (logUnit (primeUnit R p).u) = 0 := by
        rw [primeUnit, hv, Units.val_mk0, padicValRat.of_nat, padicValNat.eq_zero_of_not_dvd fun h => absurd (Nat.le_of_dvd p.2.1.pos h) (by omega)]
        simp
      have h4 : v (logUnit (primeUnit R p).oneSub) = 0 := by
        rw [primeUnit, hv, Units.val_mk0, padicValRat_one_sub _ p.2.1.one_le,
          padicValNat.eq_zero_of_not_dvd fun h => absurd (Nat.le_of_dvd (by have := p.2.1.two_le; omega) h) (by omega)]
        simp
      rw [map_smul, contraction_liClass, h3, h4, zero_smul, zero_smul, sub_zero, smul_zero]
  · exact fun h => absurd hPs h

/-- **The dilogarithms span a space of infinite dimension modulo products**, in every model over a nontrivial `ℚ`-algebra. -/
theorem not_finite_span_li : ¬ Module.Finite ℚ (Submodule.span ℚ (Set.range M.liClass)) := fun h => by
  let f : {p : ℕ // p.Prime ∧ p ≠ 2} → Submodule.span ℚ (Set.range M.liClass) := fun p =>
    ⟨M.liClass (primeUnit R p), Submodule.subset_span ⟨_, rfl⟩⟩
  have hf : LinearIndependent ℚ f := LinearIndependent.of_comp (Submodule.subtype _) M.linearIndependent_li
  have h2 : (setOf Nat.Prime \ {2}).Infinite := Nat.infinite_setOf_prime.diff (Set.finite_singleton 2)
  haveI : Infinite {p : ℕ // p.Prime ∧ p ≠ 2} := Set.infinite_coe_iff.2 h2
  exact Module.Finite.not_linearIndependent_of_infinite (R := ℚ) f hf

end DepthTwoModel

end MathlibExt
