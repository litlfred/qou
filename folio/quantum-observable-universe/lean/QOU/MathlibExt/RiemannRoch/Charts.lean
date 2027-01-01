import QOU.MathlibExt.RiemannRoch.EulerChar
import QOU.MathlibExt.RiemannRoch.InftyRing
import Mathlib.NumberTheory.FunctionField
import Mathlib.RingTheory.DedekindDomain.IntegralClosure
import QOU.MathlibExt.RiemannRoch.FiniteQuotient

/-!
# Riemann–Roch for a function field: the two charts

Let `F` be a finite separable extension of `k(x)`. Its affine chart is the integral closure
`R₁` of `k[x]` in `F`, its chart at infinity the integral closure `R₂` of the ring
`inftyRing k` of rational functions regular at `∞`. Both are Dedekind domains with fraction
field `F`, and their primes are the places of `F` over `k[x]` and over `∞`.
-/

set_option autoImplicit false

open Polynomial IsDedekindDomain

namespace RiemannRoch

variable (k : Type*) [Field k] (F : Type*) [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- The affine chart: the integral closure of `k[x]` in `F`. -/
abbrev chart₁ : Type _ := integralClosure k[X] F

/-- The chart at infinity: the integral closure in `F` of the functions regular at `∞`. -/
abbrev chart₂ : Type _ := integralClosure (RatFunc.inftyRing k) F

instance : IsDedekindDomain (chart₁ k F) :=
  inferInstanceAs (IsDedekindDomain (FunctionField.ringOfIntegers k F))

instance : IsDedekindDomain (chart₂ k F) :=
  integralClosure.isDedekindDomain (RatFunc.inftyRing k) (RatFunc k) F

instance : IsFractionRing (chart₁ k F) F :=
  inferInstanceAs (IsFractionRing (FunctionField.ringOfIntegers k F) F)

instance : IsFractionRing (chart₂ k F) F :=
  integralClosure.isFractionRing_of_finite_extension (RatFunc k) F

instance : IsScalarTower k (RatFunc.inftyRing k) F :=
  IsScalarTower.of_algebraMap_eq fun c => by
    rw [IsScalarTower.algebraMap_apply k (RatFunc k) F]; rfl

instance : IsScalarTower k (chart₁ k F) F :=
  IsScalarTower.of_algebraMap_eq fun c => by
    rfl

instance : IsScalarTower k (chart₂ k F) F :=
  IsScalarTower.of_algebraMap_eq fun _ => rfl

omit [Algebra k F] [Algebra k[X] F] [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F]
  [IsScalarTower k k[X] F] [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F] in
theorem finite_polyQuot (p : Ideal k[X]) (hp : p ≠ ⊥) : Module.Finite k (k[X] ⧸ p) := by
  obtain ⟨f, rfl⟩ := (IsPrincipalIdealRing.principal p).principal
  have hf : f ≠ 0 := by rintro rfl; exact hp (by simp)
  exact (AdjoinRoot.powerBasis hf).finite

theorem comap_ne_bot {A B : Type*} [CommRing A] [IsDomain A] [CommRing B] [IsDomain B]
    [Algebra A B] [Algebra.IsIntegral A B] (P : Ideal B) (hP : P ≠ ⊥) :
    P.comap (algebraMap A B) ≠ ⊥ := by
  obtain ⟨x, hx, hx0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hP
  exact Ideal.comap_ne_bot_of_integral_mem hx0 hx (Algebra.IsIntegral.isIntegral x)

instance : Module.Finite k[X] (chart₁ k F) :=
  IsIntegralClosure.finite k[X] (RatFunc k) F (chart₁ k F)

instance : Module.Finite (RatFunc.inftyRing k) (chart₂ k F) :=
  IsIntegralClosure.finite (RatFunc.inftyRing k) (RatFunc k) F (chart₂ k F)

/-- `k[x]` acts on the affine chart without zero divisors (Mathlib no longer infers this). -/
instance : NoZeroSMulDivisors k[X] (chart₁ k F) :=
  ⟨fun {c x} h => by
    have hinj : Function.Injective (algebraMap k[X] (chart₁ k F)) := by
      intro a b hab
      have := congrArg (algebraMap (chart₁ k F) F) hab
      rw [← IsScalarTower.algebraMap_apply, ← IsScalarTower.algebraMap_apply,
        IsScalarTower.algebraMap_apply k[X] (RatFunc k) F,
        IsScalarTower.algebraMap_apply k[X] (RatFunc k) F] at this
      exact IsFractionRing.injective k[X] (RatFunc k) ((algebraMap (RatFunc k) F).injective this)
    rw [Algebra.smul_def] at h
    rcases mul_eq_zero.1 h with h | h
    · exact Or.inl (hinj (h.trans (map_zero _).symm))
    · exact Or.inr h⟩

/-- The ring regular at `∞` acts on the chart at infinity without zero divisors. -/
instance : NoZeroSMulDivisors (RatFunc.inftyRing k) (chart₂ k F) :=
  ⟨fun {c x} h => by
    have hinj : Function.Injective (algebraMap (RatFunc.inftyRing k) (chart₂ k F)) := by
      intro a b hab
      have := congrArg (algebraMap (chart₂ k F) F) hab
      rw [← IsScalarTower.algebraMap_apply, ← IsScalarTower.algebraMap_apply,
        IsScalarTower.algebraMap_apply (RatFunc.inftyRing k) (RatFunc k) F,
        IsScalarTower.algebraMap_apply (RatFunc.inftyRing k) (RatFunc k) F] at this
      exact Subtype.val_injective ((algebraMap (RatFunc k) F).injective this)
    rw [Algebra.smul_def] at h
    rcases mul_eq_zero.1 h with h | h
    · exact Or.inl (hinj (h.trans (map_zero _).symm))
    · exact Or.inr h⟩

instance : IsScalarTower k (RatFunc.inftyRing k) (chart₂ k F) :=
  IsScalarTower.of_algebraMap_eq fun c => Subtype.ext <| by
    change algebraMap k F c = algebraMap (RatFunc k) F (algebraMap k (RatFunc k) c)
    exact IsScalarTower.algebraMap_apply k (RatFunc k) F c

instance (v : HeightOneSpectrum (chart₁ k F)) :
    FiniteDimensional k (chart₁ k F ⧸ v.asIdeal) := by
  haveI := finite_polyQuot k _ (comap_ne_bot (A := k[X]) v.asIdeal v.ne_bot)
  exact finite_quot (A := k[X]) v.asIdeal

instance (v : HeightOneSpectrum (chart₂ k F)) :
    FiniteDimensional k (chart₂ k F ⧸ v.asIdeal) := by
  haveI : Fact (v.asIdeal.comap (algebraMap (RatFunc.inftyRing k) (chart₂ k F)) ≠ ⊥) :=
    ⟨comap_ne_bot v.asIdeal v.ne_bot⟩
  exact finite_quot (A := RatFunc.inftyRing k) v.asIdeal

end RiemannRoch
