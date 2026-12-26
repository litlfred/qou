import QOU.MathlibExt.BringGenus.Coordinate
import QOU.MathlibExt.CurveRH.OneField

/-!
# The zeta function of Bring's curve over a finite field

Over a finite field `k` with `10 ≠ 0` (characteristic neither 2 nor 5, so 3 is allowed):

* `exists_bring_functionField`: there is a function field of Bring's curve, finite and separable
  over `k(x)`, of genus 4, with `k` as its field of constants.
* `IsBring.exists_isZetaOf`: its zeta function is a `LocalQZetaFunction`.
* `IsBring.isWeilZeta_of_oneField`: that zeta function satisfies `IsWeilZeta`, given the
  point-count lower bound `OneFieldLowerBound`, which is still an input here.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial QOU.AlgebraicSubstrate

universe u

namespace RiemannRoch

/-- **Bring's curve gives a genus-4 function field over every field in which `10 ≠ 0`.** -/
theorem exists_bring_functionField (k : Type u) [Field k] (h2 : (2 : k) ≠ 0) (h5 : (5 : k) ≠ 0) :
    ∃ (F : Type u) (_ : Field F) (_ : Algebra k F) (z : Fin 5 → F)
      (_ : Algebra k[X] F) (_ : Algebra (RatFunc k) F) (_ : IsScalarTower k[X] (RatFunc k) F)
      (_ : IsScalarTower k k[X] F) (_ : IsScalarTower k (RatFunc k) F)
      (_ : FiniteDimensional (RatFunc k) F) (_ : Algebra.IsSeparable (RatFunc k) F),
      IsBring k z ∧ genus k F = 4 ∧ constDeg k F = 1 ∧
        ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F) := by
  obtain ⟨F, _, _, z, hz⟩ := exists_isBring k
  obtain ⟨i1, i2, i3, i4, i5, i6, i7, -⟩ := hz.exists_functionField h2
  obtain ⟨hg, hc⟩ := hz.genus_eq h2 h5
  exact ⟨F, _, _, z, i1, i2, i3, i4, i5, i6, i7, hz, hg, hc, hz.closed' h2 h5⟩

section finite

variable {k : Type*} [Field k] [Finite k] {F : Type u} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F] {z : Fin 5 → F}

theorem IsBring.exists_isZetaOf (h : IsBring k z) (h2 : (2 : k) ≠ 0) (h5 : (5 : k) ≠ 0) :
    ∃ Z : LocalQZetaFunction, IsZetaOf k F Z :=
  RiemannRoch.exists_isZetaOf k F (h.genus_eq h2 h5).1

/-- The Weil datum of Bring's curve, from the lower bound over one field. -/
theorem IsBring.isWeilZeta_of_oneField (H : OneFieldLowerBound.{u}) (h : IsBring k z)
    (h2 : (2 : k) ≠ 0) (h5 : (5 : k) ≠ 0) :
    ∃ Z : LocalQZetaFunction, IsZetaOf k F Z ∧ IsWeilZeta Z := by
  obtain ⟨Z, hZ⟩ := h.exists_isZetaOf h2 h5
  exact ⟨Z, hZ, RiemannRoch.isWeilZeta_of_oneField H hZ⟩

end finite

end RiemannRoch
