import QOU.MathlibExt.CurveRH.OneField
import QOU.MathlibExt.CurveRH.BringZeta
import QOU.MathlibExt.WeilLowerBound.NoDec

/-!
# The Riemann hypothesis for curves over finite fields, with the lower bound proved

`oneFieldLowerBound`: the input `OneFieldLowerBound` of `CurveRH.OneField` follows from
`lowerBound_nd`, the lower bound on rational places, which needs no decidability of places.

* `curveRH`: **every function field over a finite field satisfies the Riemann hypothesis**.
* `isWeilZeta`: the Weil datum of every genus-4 function field.
* `IsBring.isWeilZeta`: the Weil datum of Bring's curve over `𝔽_q`, `q` prime to 10.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain Polynomial QOU.AlgebraicSubstrate

universe u

namespace RiemannRoch

theorem placeCount_one {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
    [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
    [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
    [Algebra.IsSeparable (RatFunc k) F] [Finite k] :
    (placeCount k F 1 : ℤ) = Nat.card {v : HeightOneSpectrum (chart₁ k F) // primeDeg k v = 1} +
      Nat.card {v : HeightOneSpectrum (chart₂ k F) // primeDeg k v = 1} := by
  have hfin : Finite {p // placeDeg k (chart₁ k F) (chart₂ k F) p = 1} :=
    (finite_places (k := k) (F := F) 1).to_subtype
  haveI : Finite {a : HeightOneSpectrum (chart₁ k F) //
      placeDeg k (chart₁ k F) (chart₂ k F) (Sum.inl a) = 1} :=
    Finite.of_injective (fun a => (⟨Sum.inl a.1, a.2⟩ :
      {p // placeDeg k (chart₁ k F) (chart₂ k F) p = 1})) fun a b h => by
        simpa [Subtype.ext_iff] using h
  haveI : Finite {b : HeightOneSpectrum (chart₂ k F) //
      placeDeg k (chart₁ k F) (chart₂ k F) (Sum.inr b) = 1} :=
    Finite.of_injective (fun a => (⟨Sum.inr a.1, a.2⟩ :
      {p // placeDeg k (chart₁ k F) (chart₂ k F) p = 1})) fun a b h => by
        simpa [Subtype.ext_iff] using h
  rw [placeCount, pointCount, Nat.divisors_one, Finset.sum_singleton, one_mul,
    Nat.card_congr Equiv.subtypeSum, Nat.card_sum]
  push_cast
  rfl

/-- **The lower bound over one field**, from `lowerBound_nd`. -/
theorem oneFieldLowerBound : OneFieldLowerBound.{u} := by
  intro K _ _ F _ _ _ _ _ _ _ _ _ E _ _ _ _ _ _ _ _ _ _ _ _ hk hP q₀ hq hq₀
  obtain ⟨P₀, hP₀⟩ := hP
  rw [placeCount_one]
  exact lowerBound_nd hk P₀ hP₀ q₀ hq hq₀

variable {k : Type*} [Field k] [Finite k] {F : Type u} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- **The Riemann hypothesis for curves over finite fields.** -/
theorem curveRH : CurveRH k F :=
  curveRH_of_oneField oneFieldLowerBound

/-- **The Weil datum of every genus-4 function field over a finite field.** -/
theorem isWeilZeta {Z : LocalQZetaFunction} (hZ : IsZetaOf k F Z) :
    IsWeilZeta Z :=
  isWeilZeta_of_oneField oneFieldLowerBound hZ

/-- **Bring's curve over `𝔽_q`, `q` prime to 10: its zeta function is a Weil datum.** -/
theorem IsBring.isWeilZeta {z : Fin 5 → F} (h : IsBring k z)
    (h2 : (2 : k) ≠ 0) (h5 : (5 : k) ≠ 0) :
    ∃ Z : LocalQZetaFunction, IsZetaOf k F Z ∧ IsWeilZeta Z :=
  h.isWeilZeta_of_oneField oneFieldLowerBound h2 h5

end RiemannRoch
