import QOU.MathlibExt.RiemannHurwitz.GaloisFormula
import QOU.MathlibExt.RiemannRoch.Main

/-!
# The Riemann–Hurwitz formula for function fields

Let `F` and `E` be function fields over `k` (finite separable extensions of `k(x)` in which `k`
is algebraically closed), with `E / F` finite separable. The charts of `E` are the integral
closures of the charts of `F` (`isIntegralClosure_closure`), so the framework applies and

  `2 g_E - 2 = [E : F] (2 g_F - 2) + deg 𝔇`  (`riemannHurwitz_functionField`).

For `E / F` Galois, `k` perfect and every ramification index nonzero in `k`,

  `2 g_E - 2 = [E : F] (2 g_F - 2 + Σ_v (1 - 1/e_v) deg v)`  (`riemannHurwitz_functionField_galois`).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain Ideal

namespace RiemannRoch

section closure

variable {A F E : Type*} [CommRing A] [Field F] [Field E] [Algebra A F] [Algebra A E]
  [Algebra F E] [IsScalarTower A F E]

/-- The integral closure of `A` in `F` maps into that in `E`. -/
noncomputable instance algebraClosure : Algebra (integralClosure A F) (integralClosure A E) :=
  RingHom.toAlgebra <|
    ((algebraMap F E).comp (algebraMap (integralClosure A F) F)).codRestrict
      (integralClosure A E).toSubring fun x => x.2.map (IsScalarTower.toAlgHom A F E)

instance : IsScalarTower (integralClosure A F) (integralClosure A E) E :=
  IsScalarTower.of_algebraMap_eq fun _ => rfl

instance : FaithfulSMul (integralClosure A F) (integralClosure A E) := by
  refine (faithfulSMul_iff_algebraMap_injective _ _).2 fun x y h => ?_
  have h2 := congrArg (fun z : integralClosure A E => (z : E)) h
  exact Subtype.ext ((algebraMap F E).injective h2)

instance : NoZeroSMulDivisors (integralClosure A F) (integralClosure A E) where
  eq_zero_or_eq_zero_of_smul_eq_zero {c x} h := by
    rw [Algebra.smul_def] at h
    exact (mul_eq_zero.1 h).imp_left fun h =>
      FaithfulSMul.algebraMap_injective _ _ (h.trans (map_zero _).symm)

instance : Algebra.IsIntegral (integralClosure A F) (integralClosure A E) := by
  refine ⟨fun x => ?_⟩
  have hx : IsIntegral (integralClosure A F) (x : E) := x.2.tower_top
  exact (isIntegral_algHom_iff (IsScalarTower.toAlgHom (integralClosure A F)
    (integralClosure A E) E) Subtype.val_injective).1 hx

end closure

variable (k : Type*) [Field k] (F : Type*) [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]
variable (E : Type*) [Field E] [Algebra k E] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]
variable [Algebra F E] [IsScalarTower k F E] [IsScalarTower k[X] F E]
  [IsScalarTower (RatFunc k) F E] [FiniteDimensional F E] [Algebra.IsSeparable F E]

instance : IsScalarTower (RatFunc.inftyRing k) F E :=
  IsScalarTower.of_algebraMap_eq fun c => by
    change algebraMap (RatFunc k) E c = algebraMap F E (algebraMap (RatFunc k) F c)
    exact IsScalarTower.algebraMap_apply (RatFunc k) F E c

instance : IsScalarTower k (chart₁ k F) (chart₁ k E) :=
  IsScalarTower.of_algebraMap_eq fun c => Subtype.ext <| by
    change algebraMap k E c = algebraMap F E (algebraMap k F c)
    exact IsScalarTower.algebraMap_apply k F E c

instance : IsScalarTower k (chart₂ k F) (chart₂ k E) :=
  IsScalarTower.of_algebraMap_eq fun c => Subtype.ext <| by
    change algebraMap k E c = algebraMap F E (algebraMap k F c)
    exact IsScalarTower.algebraMap_apply k F E c

instance isIntegralClosure_closure₁ : IsIntegralClosure (chart₁ k E) (chart₁ k F) E :=
  IsIntegralClosure.of_isIntegrallyClosed _ _ _

instance isIntegralClosure_closure₂ : IsIntegralClosure (chart₂ k E) (chart₂ k F) E :=
  IsIntegralClosure.of_isIntegrallyClosed _ _ _

instance : Module.Finite (chart₁ k F) (chart₁ k E) :=
  IsIntegralClosure.finite (A := chart₁ k F) (K := F) (L := E) (C := chart₁ k E)

instance : Module.Finite (chart₂ k F) (chart₂ k E) :=
  IsIntegralClosure.finite (A := chart₂ k F) (K := F) (L := E) (C := chart₂ k E)

/-- The Euler characteristic of a function field is `1 - g`. -/
theorem eulerChar_genus (hk : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F))
    (D : Divisor (chart₁ k F) (chart₂ k F)) :
    EulerChar k F (1 - genus k F) D := by
  have h := riemann k F D
  rw [finrank_L_zero k F hk] at h
  exact_mod_cast h

/-- **The Riemann–Hurwitz formula.** For function fields `E / F` finite separable over `k`,
`2 g_E - 2 = [E : F] (2 g_F - 2) + deg 𝔇`. -/
theorem riemannHurwitz_functionField
    (hkF : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F))
    (hkE : ∀ f : E, IsAlgebraic k f → f ∈ Set.range (algebraMap k E)) :
    (2 * genus k E - 2 : ℤ) = Module.finrank F E * (2 * genus k F - 2) +
      deg k (diffDiv (chart₁ k F) (chart₂ k F) (chart₁ k E) (chart₂ k E)) := by
  obtain ⟨P⟩ := nonempty_place₁ k F
  obtain ⟨Q⟩ := nonempty_place₁ k E
  have h := riemannHurwitz (k := k) (E := E) (S₁ := chart₁ k E) (S₂ := chart₂ k E) _
    (eulerChar_genus k F hkF) (L_zero_eq k F hkF) P _ (eulerChar_genus k E hkE)
    (L_zero_eq k E hkE) Q
  linear_combination h

/-- **The Riemann–Hurwitz formula for a tame Galois extension of function fields.** -/
theorem riemannHurwitz_functionField_galois [IsGalois F E] [PerfectField k]
    (hkF : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F))
    (hkE : ∀ f : E, IsAlgebraic k f → f ∈ Set.range (algebraMap k E))
    (htame₁ : ∀ P : HeightOneSpectrum (chart₁ k E),
      ((ramificationIdx' (below (chart₁ k F) P).asIdeal
        P.asIdeal : ℕ) : k) ≠ 0)
    (htame₂ : ∀ P : HeightOneSpectrum (chart₂ k E),
      ((ramificationIdx' (below (chart₂ k F) P).asIdeal
        P.asIdeal : ℕ) : k) ≠ 0)
    (T₁ : Finset (HeightOneSpectrum (chart₁ k F)))
    (hT₁ : ∀ P : HeightOneSpectrum (chart₁ k E), below (chart₁ k F) P ∉ T₁ →
      ramificationIdx' (below (chart₁ k F) P).asIdeal
        P.asIdeal = 1)
    (T₂ : Finset (HeightOneSpectrum (chart₂ k F)))
    (hT₂ : ∀ P : HeightOneSpectrum (chart₂ k E), below (chart₂ k F) P ∉ T₂ →
      ramificationIdx' (below (chart₂ k F) P).asIdeal
        P.asIdeal = 1) :
    (2 * genus k E - 2 : ℚ) = Module.finrank F E * (2 * genus k F - 2 +
      ∑ v ∈ T₁, (1 - 1 / (ramificationIdxIn v.asIdeal (chart₁ k E) : ℚ)) * primeDeg k v +
      ∑ v ∈ T₂, (1 - 1 / (ramificationIdxIn v.asIdeal (chart₂ k E) : ℚ)) * primeDeg k v) := by
  obtain ⟨P⟩ := nonempty_place₁ k F
  obtain ⟨Q⟩ := nonempty_place₁ k E
  have h := riemannHurwitz_galois (k := k) (F := F) (R₁ := chart₁ k F) (R₂ := chart₂ k F)
    (E := E) (S₁ := chart₁ k E) (S₂ := chart₂ k E) _
    (eulerChar_genus k F hkF) (L_zero_eq k F hkF) P _ (eulerChar_genus k E hkE)
    (L_zero_eq k E hkE) Q htame₁ htame₂ T₁ hT₁ T₂ hT₂
  push_cast at h
  linear_combination h

end RiemannRoch
