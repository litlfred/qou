/-
# QOU.Hecke.WedderburnWeightDegeneracy

The Wedderburn weights of the Markov trace on `H_3(q)` with the loop parameter
`z` left **free**, and where they vanish.

Bean `qou-vvv4`.  Companion probe:
`computations/hecke/h3_gram_degeneracy_is_wedderburn_weight_vanishing.py` (19/19).

## Why this file exists

`QOU.Interactions.GramMatrixH3Symbolic` records the convention-C Gram
determinant's factorisation as *computed output*:

    det G(u) = -(u-1)(u+1)(u^3+u-1)^5 (u^3+u^2+1)^5 S1(u) S2(u) / (u^10 (u^2+1)^12)

and `QOU.Archimedean.spectrahedral_phase_collapse` reads the `(u^3+u-1)^5` zero
as a hadronic phase transition.  The probe measures that

    det G / (y_(3) * y_(2,1)^4 * y_(1^3))|_{z = z_C}
      = -(u^4+1)^2 (u^2-u+1)^6 (u^2+u+1)^6 (u^4-u^2+1)^6 / u^28,

which has no positive real zero and no positive real pole — so on `u > 0` every
Gram degeneracy IS a Wedderburn weight vanishing, and the two multiplicity-5
factors are exactly the two roots of `y_(2,1)`, each also killing one
one-dimensional block.

What is proved here is the algebraic half of that: the closed forms, the root
structure of `y_(2,1)`, and the consequence that **convention D reaches neither
root at any real `q`**.  The determinant identity itself is not restated in Lean
(it needs the 36 Gram entries, which live in the file above).

## Base ring (§7c)

This file is entirely generic: every statement here is a rational-function
identity or a root count over an arbitrary commutative ring `K`, needing no ordering.  The
statements that ARE about signs and reachability — where `ℝ` is genuine — live
in the sibling `WedderburnWeightDegeneracyReal`.

Note `zD_ne_self` is here rather than there: "`z_D = q` forces `q = 0`" holds
over any commutative ring.  Its companion `z_D = -1/q` does not — that forces
`q⁴+q²+1 = 0`, which has no REAL root but is satisfied by a primitive 12th root
of unity, so it is genuinely archimedean and sits in the sibling.

## Provenance of the closed forms

The three weights below are transcribed from the probe's derivation (it solves
the three-by-three linear system from the character table); this file states and
uses them, it does not re-derive them.  What is proved here is everything
downstream: the normalisation, the root structure, and the convention-D values.
-/
import Mathlib.Tactic

namespace QOU.Hecke.WedderburnWeightDegeneracy

section GenericRing

variable {K : Type*} [CommRing K]

/-- Wedderburn weight of the trivial block `(3)`, with the Markov loop `z` free. -/
noncomputable def y3 (q z : K) : K :=
  (q * z + 1) * (q ^ 3 * z + q * z + 1) *
    (Ring.inverse (q ^ 2 + 1) * Ring.inverse (q ^ 2 - q + 1) * Ring.inverse (q ^ 2 + q + 1))

/-- Wedderburn weight of the two-dimensional block `(2,1)`, with `z` free. -/
noncomputable def y21 (q z : K) : K :=
  -q * (z - q) * (q * z + 1) * (Ring.inverse (q ^ 2 - q + 1) * Ring.inverse (q ^ 2 + q + 1))

/-- Wedderburn weight of the sign block `(1^3)`, with `z` free. -/
noncomputable def y111 (q z : K) : K :=
  q ^ 2 * (z - q) * (q ^ 2 * z + z - q ^ 3) *
    (Ring.inverse (q ^ 2 + 1) * Ring.inverse (q ^ 2 - q + 1) * Ring.inverse (q ^ 2 + q + 1))

/-- The canonical (convention-D) Markov parameter. -/
noncomputable def zD (q : K) : K := q ^ 3 * Ring.inverse (q ^ 2 + 1)

/-- The convention-C Markov parameter in the square-root variable `u`, `q = u^2`. -/
noncomputable def zC (u : K) : K := u * Ring.inverse (u ^ 2 + 1)

/-- **Markov normalisation.**  `y_(3) + 2 y_(2,1) + y_(1^3) = 1` for EVERY `z` —
the weights are a partition of the trace, not three independent quantities. -/
theorem weights_sum_to_one (q z : K) (h1 : IsUnit (q ^ 2 + 1))
    (h2 : IsUnit (q ^ 2 - q + 1)) (h3 : IsUnit (q ^ 2 + q + 1)) :
    y3 q z + 2 * y21 q z + y111 q z = 1 := by
  have e1 := Ring.mul_inverse_cancel _ h1
  have e2 := Ring.mul_inverse_cancel _ h2
  have e3 := Ring.mul_inverse_cancel _ h3
  unfold y3 y21 y111
  generalize Ring.inverse (q ^ 2 + 1) = a at *
  generalize Ring.inverse (q ^ 2 - q + 1) = b at *
  generalize Ring.inverse (q ^ 2 + q + 1) = c at *
  linear_combination (-2*b*c*q^3*z + 2*b*c*q^2*z^2 - 2*b*c*q^2 + 2*b*c*q*z + 1) * e1
    + (a*(q^2 + 1)) * e2 + (a*b*(q^2 + 1)*(q^2 - q + 1)) * e3

/-- **The `(2,1)` block degenerates exactly where `(z - q)(q z + 1) = 0`.** Both roots are needed below: under
convention C they are the corpus `detFactor3` and `detFactor4`. -/
theorem y21_eq_zero_iff_mul (q z : K) (hq : IsUnit q)
    (h2 : IsUnit (q ^ 2 - q + 1)) (h3 : IsUnit (q ^ 2 + q + 1)) :
    y21 q z = 0 ↔ (z - q) * (q * z + 1) = 0 := by
  have h : y21 q z = -(q * (Ring.inverse (q ^ 2 - q + 1) * Ring.inverse (q ^ 2 + q + 1))) *
      ((z - q) * (q * z + 1)) := by unfold y21; ring
  rw [h]
  exact (hq.mul (h2.ringInverse.mul h3.ringInverse)).neg.mul_right_eq_zero

/-- Over a ring without zero divisors the two factors separate: `y_(2,1)(z) = 0` iff `z = q`
or `z = -1/q`. -/
theorem y21_eq_zero_iff [NoZeroDivisors K] (q z : K) (hq : IsUnit q)
    (h2 : IsUnit (q ^ 2 - q + 1)) (h3 : IsUnit (q ^ 2 + q + 1)) :
    y21 q z = 0 ↔ z = q ∨ z = -Ring.inverse q := by
  have e := Ring.mul_inverse_cancel _ hq
  rw [y21_eq_zero_iff_mul q z hq h2 h3, mul_eq_zero, sub_eq_zero]
  refine or_congr Iff.rfl ⟨fun h => ?_, fun h => ?_⟩
  · linear_combination Ring.inverse q * h - z * e
  · rw [h]; linear_combination -e

/-- **`y_(1^3)` vanishes identically at the canonical loop value.**  This is the
same fact as `gramMatrixD_det_eq_zero`: convention D annihilates the sign block,
which is why the D determinant is identically singular and cannot be used to
locate a transition — the question has to be put to the block weight instead. -/
theorem y111_at_zD (q : K) (h1 : IsUnit (q ^ 2 + 1)) : y111 q (zD q) = 0 := by
  have e1 := Ring.mul_inverse_cancel _ h1
  unfold y111 zD
  generalize Ring.inverse (q ^ 2 + 1) = a at *
  generalize Ring.inverse (q ^ 2 - q + 1) = b at *
  generalize Ring.inverse (q ^ 2 + q + 1) = c at *
  linear_combination (a*b*c*q^6*(a*q^2 - 1)) * e1

/-- **The `(2,1)` weight at the canonical loop value is `q²/(q²+1)²`.**
The `(q²−q+1)(q²+q+1) = q⁴+q²+1` of the denominator cancels against the
numerator; nothing of the block structure survives except a square. -/
theorem y21_at_zD (q : K) (h1 : IsUnit (q ^ 2 + 1))
    (h2 : IsUnit (q ^ 2 - q + 1)) (h3 : IsUnit (q ^ 2 + q + 1)) :
    y21 q (zD q) = q ^ 2 * Ring.inverse (q ^ 2 + 1) ^ 2 := by
  have e1 := Ring.mul_inverse_cancel _ h1
  have e2 := Ring.mul_inverse_cancel _ h2
  have e3 := Ring.mul_inverse_cancel _ h3
  unfold y21 zD
  generalize Ring.inverse (q ^ 2 + 1) = a at *
  generalize Ring.inverse (q ^ 2 - q + 1) = b at *
  generalize Ring.inverse (q ^ 2 + q + 1) = c at *
  linear_combination (-b*c*q^2*(a*q^4 + a + 1)) * e1 + (a^2*q^2) * e2
    + (a^2*b*q^2*(q^2 - q + 1)) * e3

/-- **The trivial block at the canonical loop value.** -/
theorem y3_at_zD (q : K) (h1 : IsUnit (q ^ 2 + 1))
    (h2 : IsUnit (q ^ 2 - q + 1)) (h3 : IsUnit (q ^ 2 + q + 1)) :
    y3 q (zD q) = (q ^ 4 + 1) * Ring.inverse (q ^ 2 + 1) ^ 2 := by
  have e1 := Ring.mul_inverse_cancel _ h1
  have e2 := Ring.mul_inverse_cancel _ h2
  have e3 := Ring.mul_inverse_cancel _ h3
  unfold y3 zD
  generalize Ring.inverse (q ^ 2 + 1) = a at *
  generalize Ring.inverse (q ^ 2 - q + 1) = b at *
  generalize Ring.inverse (q ^ 2 + q + 1) = c at *
  linear_combination (-a*(a*b*c*q^6 + 2*a*b*c*q^4 + a*b*c*q^2 + a*b*c - a*q^4 - a + b*c)) * e1
    + (a^3*(q^2 + 1)*(q^4 + 1)) * e2
    + (a^3*b*(q^2 + 1)*(q^4 + 1)*(q^2 - q + 1)) * e3

/-- **`z_D = 1` iff `q³ = q²+1`** — the supergolden equation.  This is a
DIFFERENT point from the convention-C Gram degeneracy `u³+u−1 = 0` (there
`u = √q`, so `q = 1/ψ²`); here it is `q = ψ` itself.  It is where the Markov
trace collapses onto the Frobenius counit. -/
theorem zD_eq_one_iff (q : K) (h1 : IsUnit (q ^ 2 + 1)) :
    zD q = 1 ↔ q ^ 3 = q ^ 2 + 1 := by
  have e1 := Ring.mul_inverse_cancel _ h1
  unfold zD
  constructor <;> intro h
  · linear_combination (q ^ 2 + 1) * h - q ^ 3 * e1
  · linear_combination Ring.inverse (q ^ 2 + 1) * h + e1

/-- **The convention-C degeneracy `z_C = q` is the corpus `detFactor3`.**
With `q = u²` and `z_C(u) = u/(u²+1)`, the condition `z_C = q` is `u(u³+u−1) = 0`,
whose only nonzero root is the corpus threshold. -/
theorem zC_eq_qsq_iff (u : K) (hu : IsUnit u) (h1 : IsUnit (u ^ 2 + 1)) :
    zC u = u ^ 2 ↔ u ^ 3 + u - 1 = 0 := by
  have e1 := Ring.mul_inverse_cancel _ h1
  unfold zC
  constructor <;> intro h
  · refine hu.mul_right_eq_zero.mp ?_
    linear_combination -(u ^ 2 + 1) * h + u * e1
  · linear_combination u ^ 2 * e1 - Ring.inverse (u ^ 2 + 1) * u * h

/-- **The other convention-C degeneracy `z_C = −1/q` is the corpus `detFactor4`.**
Its only real root is `u = −ψ`, outside the `u > 0` regime — which is why the
corpus sees just one positive-`u` threshold despite two roots of `y_(2,1)`. -/
theorem zC_eq_neg_inv_qsq_iff (u : K) (hu : IsUnit u) (h1 : IsUnit (u ^ 2 + 1)) :
    zC u = -Ring.inverse u ^ 2 ↔ u ^ 3 + u ^ 2 + 1 = 0 := by
  have e1 := Ring.mul_inverse_cancel _ h1
  have e2 := Ring.mul_inverse_cancel _ hu
  unfold zC
  generalize Ring.inverse (u ^ 2 + 1) = w at *
  generalize Ring.inverse u = v at *
  constructor <;> intro h
  · linear_combination u ^ 2 * (u ^ 2 + 1) * h
      + (u^4*v^2 - u^3 + u^2*v^2 - u^2 - 1) * e1 + (-w*(u^2 + 1)^2*(u*v + 1)) * e2
  · linear_combination w * v ^ 2 * h + (-v^2) * e1 + (-u*w*(u*v + 1)) * e2

/-- **`z_D = q` forces `q = 0`.**  Convention D never reaches the first root of
`y_(2,1)`, over ANY field — this one needs no ordering. -/
theorem zD_ne_self (q : K) (hq : q ≠ 0) (h1 : IsUnit (q ^ 2 + 1)) : zD q ≠ q := by
  have e1 := Ring.mul_inverse_cancel _ h1
  unfold zD
  intro h
  exact hq (by linear_combination -(q ^ 2 + 1) * h + q ^ 3 * e1)

end GenericRing

end QOU.Hecke.WedderburnWeightDegeneracy
