import Mathlib.RingTheory.Derivation.MapCoeffs
import Mathlib.FieldTheory.PrimitiveElement
import Mathlib.Algebra.Polynomial.Derivation

/-!
# Extending a derivation along a finite separable extension

If `F / K` is finite separable and `D₀` is a `k`-derivation of `K`, then `D₀` extends to a
`k`-derivation of `F` (`exists_derivation_extend`). With `F = K(θ)` and `f` the minimal
polynomial of `θ`, the extension sends `p(θ)` to `p^{D₀}(θ) + p'(θ) u`, where
`u = -f^{D₀}(θ) / f'(θ)` and `p^{D₀}` applies `D₀` to the coefficients; it is well defined
because it kills `f`.
-/

set_option autoImplicit false

open Polynomial IntermediateField

namespace RiemannRoch

variable {k K F : Type*} [CommRing k] [IsDomain k] [Field K] [Field F] [Algebra k K] [Algebra K F]
    [Algebra k F]
  [IsScalarTower k K F] [FiniteDimensional K F] [Algebra.IsSeparable K F]

/-- **Derivations extend along finite separable extensions.** -/
theorem exists_derivation_extend (D₀ : Derivation k K K) :
    ∃ D : Derivation k F F, ∀ a : K, D (algebraMap K F a) = algebraMap K F (D₀ a) := by
  obtain ⟨θ, hθ⟩ := Field.exists_primitive_element K F
  have hint : IsIntegral K θ := Algebra.IsIntegral.isIntegral θ
  have hsep : (minpoly K θ).Separable := Algebra.IsSeparable.isSeparable K θ
  have hf' : aeval θ (derivative (minpoly K θ)) ≠ 0 :=
    hsep.aeval_derivative_ne_zero (minpoly.aeval K θ)
  let φ : K[X] →ₐ[k] F := (aeval θ : K[X] →ₐ[K] F).restrictScalars k
  have hφ : ∀ p : K[X], φ p = aeval θ p := fun _ => rfl
  have hsurj : Function.Surjective φ := by
    intro y
    have hy : y ∈ (K⟮θ⟯).toSubalgebra := by rw [hθ]; trivial
    rw [IntermediateField.adjoin_simple_toSubalgebra_of_isAlgebraic hint.isAlgebraic,
      Algebra.adjoin_singleton_eq_range_aeval] at hy
    obtain ⟨p, hp⟩ := hy
    exact ⟨p, hp⟩
  let dC : Derivation k K[X] K[X] :=
    (PolynomialModule.equivPolynomialSelf (R := K)).toLinearMap.compDer D₀.mapCoeffs
  obtain ⟨U, hU⟩ := hsurj (-(aeval θ (dC (minpoly K θ))) / aeval θ (derivative (minpoly K θ)))
  let d' : Derivation k K[X] K[X] := dC + U • (Polynomial.derivative' (R := K)).restrictScalars k
  have hd'f : φ (d' (minpoly K θ)) = 0 := by
    change φ (dC (minpoly K θ) + U * derivative (minpoly K θ)) = 0
    rw [map_add, map_mul, hU, hφ, hφ, neg_div, neg_mul, div_mul_cancel₀ _ hf']
    ring
  have hd : ∀ p, φ p = 0 → φ (d' p) = 0 := by
    intro p hp
    obtain ⟨h, rfl⟩ := minpoly.dvd K θ hp
    rw [Derivation.leibniz, map_add, smul_eq_mul, smul_eq_mul, map_mul, map_mul, hd'f, hφ,
      minpoly.aeval]
    ring
  refine ⟨Derivation.liftOfSurjective hsurj hd, fun a => ?_⟩
  have e : algebraMap K F a = φ (C a) := by rw [hφ, aeval_C]
  rw [e, Derivation.liftOfSurjective_apply]
  change φ (dC (C a) + U * derivative (C a)) = _
  rw [derivative_C, mul_zero, add_zero, hφ]
  have : dC (C a) = C (D₀ a) := by
    change PolynomialModule.equivPolynomialSelf (D₀.mapCoeffs (C a)) = _
    rw [Derivation.mapCoeffs_C]
    ext i
    simp [PolynomialModule.equivPolynomialSelf_apply_eq, coeff_C]
  rw [this, aeval_C]

end RiemannRoch
