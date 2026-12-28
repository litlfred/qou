/-
  The mirror is complex conjugation on the unit circle.

  Companion: complex-chirality-rotation.md (prop:mirror-conjugation-unit-circle)
  Path: folio/quantum-observable-universe/observations/

  Owner card tap 17:28:39Z 2026-12-15, option "Restate on the unit circle"
  (thread "Define and report the T3 braid conjectures", issue #14939).  The
  previous file stated the audited-false phase law as three opaque Props; it
  is in fsh-guts at retired-blocks/t3-braid-pullback-2026-12-15.

  Ring-first: integer Laurent polynomials, any commutative star ring, no
  fractions.  The mirror of a braid sends its trace `f(q)` to `f(q⁻¹)`
  (`LaurentPolynomial.invert`); on a unit `z` with `star z = z⁻¹` that is
  `star (f z)`, so a word and its mirror have equal modulus there.
-/
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Algebra.Star.Basic

namespace QOU.Observations.MirrorConjugation

open LaurentPolynomial

/-- Substituting `T ↦ T⁻¹` and evaluating at `x` is evaluating at `x⁻¹`. -/
theorem eval₂_invert {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) (x : Sˣ)
    (p : R[T;T⁻¹]) : eval₂ f x (invert p) = eval₂ f x⁻¹ p := by
  induction p using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [map_add, map_add, hp, hq, map_add]
  | C_mul_T n a =>
    rw [map_mul, invert_C, invert_T, eval₂_C_mul_T, eval₂_C_mul_T, inv_zpow', zpow_neg]

/-- A ring map commutes with evaluation. -/
theorem map_eval₂ {R S S' : Type*} [CommRing R] [CommRing S] [CommRing S'] (f : R →+* S)
    (g : S →+* S') (x : Sˣ) (p : R[T;T⁻¹]) :
    g (eval₂ f x p) = eval₂ (g.comp f) (Units.map g.toMonoidHom x) p := by
  induction p using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [map_add, map_add, hp, hq, map_add]
  | C_mul_T n a =>
    rw [eval₂_C_mul_T, eval₂_C_mul_T, map_mul, RingHom.comp_apply, ← map_zpow, Units.coe_map]
    rfl

/-- **The mirror is complex conjugation on the unit circle.** For an integer
    Laurent polynomial `p`, evaluated in a commutative star ring at a unit `z`
    whose conjugate is its inverse, the mirror `p(T⁻¹)` takes the conjugate value. -/
theorem eval_invert_unit_circle {S : Type*} [CommRing S] [StarRing S] (p : ℤ[T;T⁻¹]) (z : Sˣ)
    (hz : star (z : S) = ((z⁻¹ : Sˣ) : S)) :
    eval₂ (Int.castRingHom S) z (invert p) = star (eval₂ (Int.castRingHom S) z p) := by
  have h1 : star (eval₂ (Int.castRingHom S) z p)
      = eval₂ ((starRingEnd S).comp (Int.castRingHom S))
          (Units.map (starRingEnd S).toMonoidHom z) p := map_eval₂ _ (starRingEnd S) _ _
  have h2 : (starRingEnd S).comp (Int.castRingHom S) = Int.castRingHom S := RingHom.ext_int _ _
  have h3 : Units.map (starRingEnd S).toMonoidHom z = z⁻¹ := by
    ext; simpa [starRingEnd_apply] using hz
  rw [h1, h2, h3, eval₂_invert]

/-- **Equal modulus on the unit circle.** A word and its mirror have the
    same `value * star value` there. -/
theorem mirror_same_modulus {S : Type*} [CommRing S] [StarRing S] (p : ℤ[T;T⁻¹]) (z : Sˣ)
    (hz : star (z : S) = ((z⁻¹ : Sˣ) : S)) :
    eval₂ (Int.castRingHom S) z (invert p) * star (eval₂ (Int.castRingHom S) z (invert p))
      = eval₂ (Int.castRingHom S) z p * star (eval₂ (Int.castRingHom S) z p) := by
  rw [eval_invert_unit_circle p z hz, star_star, mul_comm]

/-- **Every item of `prop:mirror-conjugation-unit-circle`.** For an integer Laurent polynomial `f` and a unit `z` of a commutative
ring with an involution `star` that respects sums and products, with `star z = z⁻¹`: the mirror `f(T⁻¹)` has at `z` the value of `f` at
`z⁻¹`, this value is `star (f z)`, and `f(z⁻¹) · star f(z⁻¹) = f(z) · star f(z)`. -/
theorem mirror_conjugation_every_item {S : Type*} [CommRing S] [StarRing S] (f : ℤ[T;T⁻¹]) (z : Sˣ)
    (hz : star (z : S) = ((z⁻¹ : Sˣ) : S)) :
    eval₂ (Int.castRingHom S) z (invert f) = eval₂ (Int.castRingHom S) z⁻¹ f ∧
    eval₂ (Int.castRingHom S) z⁻¹ f = star (eval₂ (Int.castRingHom S) z f) ∧
    eval₂ (Int.castRingHom S) z⁻¹ f * star (eval₂ (Int.castRingHom S) z⁻¹ f)
      = eval₂ (Int.castRingHom S) z f * star (eval₂ (Int.castRingHom S) z f) := by
  have h := eval₂_invert (Int.castRingHom S) z f
  exact ⟨h, h ▸ eval_invert_unit_circle f z hz, h ▸ mirror_same_modulus f z hz⟩

end QOU.Observations.MirrorConjugation
