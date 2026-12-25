/-
Copyright (c) 2026 litlfred. Released under CC BY 4.0.
-/
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Algebra.Star.Basic

/-!
# The bar involution is the star at a unitary point

Bean `qou-t1n8` (the three complex readings of `tr_M`).

The bar involution `q ↦ q⁻¹` on Laurent polynomials is `LaurentPolynomial.invert`.
Evaluate at a unit `u` of a commutative star ring `S` with `star u = u⁻¹` (a
unitary point: on `ℂ`, a point of the unit circle), through a ring map `f`
whose values are self-adjoint (real coefficients). Then

  `eval₂ f u (invert p) = star (eval₂ f u p)`.

So at a unitary point the bar-even part `p + invert p` lands on a self-adjoint
element ("twice the real part"), and the bar-odd part `p - invert p` lands on a
skew-adjoint one ("2i times the imaginary part"). This is the exact content of
the sentence "the bar-even/bar-odd split becomes a Re/Im split" in
`conj:binding-qbeta-complex-volume`, stated ring-first: no `ℂ`, no field, no
choice of square root.

At a real point (`star = id` and `u` self-adjoint, for example the substrate's
real `q₀`) the same lemma says nothing about Re/Im: there the bar image is
evaluation at `u⁻¹`, a different point. The two evaluations are different
archimedean readings of one Laurent polynomial, which is the fibre-level caveat
of `sec:complex-volume-intro`.
-/

namespace QOU.MassTheory.BarIsStarOnUnitary

open LaurentPolynomial

variable {R S : Type*} [CommRing R] [CommRing S] [StarRing S]

/-- **Bar is star at a unitary point.** For coefficients sent to self-adjoint
elements and a unit `u` with `star u = u⁻¹`, evaluating the bar image of `p`
at `u` is the star of evaluating `p` at `u`. -/
theorem eval₂_invert_of_unitary (f : R →+* S) (hf : ∀ r, star (f r) = f r)
    (u : Sˣ) (hu : star (u : S) = ((u⁻¹ : Sˣ) : S)) (p : R[T;T⁻¹]) :
    eval₂ f u (invert p) = star (eval₂ f u p) := by
  have hu' : star (((u⁻¹ : Sˣ) : S)) = (u : S) := by
    have h1 : (u : S) * ((u⁻¹ : Sˣ) : S) = 1 := Units.mul_inv u
    have h2 := congrArg star h1
    rw [star_mul, star_one, hu] at h2
    -- h2 : star ↑u⁻¹ * ↑u⁻¹ = 1
    calc star (((u⁻¹ : Sˣ) : S))
        = star (((u⁻¹ : Sˣ) : S)) * (((u⁻¹ : Sˣ) : S) * (u : S)) := by
          rw [Units.inv_mul, mul_one]
      _ = (star (((u⁻¹ : Sˣ) : S)) * ((u⁻¹ : Sˣ) : S)) * (u : S) := by ring
      _ = (u : S) := by rw [h2, one_mul]
  induction p using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [map_add, map_add, hp, hq, map_add, star_add]
  | C_mul_T n a =>
    rw [map_mul, invert_C, invert_T, eval₂_C_mul_T, eval₂_C_mul_T, star_mul', hf]
    congr 1
    rcases Int.eq_nat_or_neg n with ⟨m, rfl | rfl⟩
    · simp only [zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val, star_pow, hu]
    · simp only [neg_neg, zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val,
        star_pow, hu']

/-- **Bar-even lands on a self-adjoint element.** -/
theorem eval₂_barEven_selfAdjoint (f : R →+* S) (hf : ∀ r, star (f r) = f r)
    (u : Sˣ) (hu : star (u : S) = ((u⁻¹ : Sˣ) : S)) (p : R[T;T⁻¹]) :
    star (eval₂ f u (p + invert p)) = eval₂ f u (p + invert p) := by
  rw [map_add, star_add, eval₂_invert_of_unitary f hf u hu, star_star, add_comm]

/-- **Bar-odd lands on a skew-adjoint element.** -/
theorem eval₂_barOdd_skewAdjoint (f : R →+* S) (hf : ∀ r, star (f r) = f r)
    (u : Sˣ) (hu : star (u : S) = ((u⁻¹ : Sˣ) : S)) (p : R[T;T⁻¹]) :
    star (eval₂ f u (p - invert p)) = -eval₂ f u (p - invert p) := by
  rw [map_sub, star_sub, eval₂_invert_of_unitary f hf u hu, star_star, neg_sub]

end QOU.MassTheory.BarIsStarOnUnitary
