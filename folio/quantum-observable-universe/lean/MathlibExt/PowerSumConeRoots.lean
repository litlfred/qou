import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Tactic.LinearCombination

/-!
# Three coordinates of a power-sum cone as the roots of a cubic

On the cone `∑ xᵢ = ∑ xᵢ² = ∑ xᵢ³ = 0` in five variables, two coordinates `a, b` determine the
other three as the roots, with multiplicity, of

  `T³ + (a + b) T² + (a² + a b + b²) T + (a + b) (a² + b²)`.

* `cone_iff_prod`: over a commutative ring in which `2` and `3` can be cancelled, `(a, b, c, d, e)`
  lies on the cone if and only if that cubic is `(T - c) (T - d) (T - e)`.

The direction from the cubic to the cone holds over every commutative ring.
-/

set_option autoImplicit false

namespace MathlibExt.PowerSumCone

open Polynomial

variable {R : Type*} [CommRing R]

/-- The cubic whose roots are the remaining three coordinates. -/
noncomputable def cubic (a b : R) : R[X] :=
  X ^ 3 + C (a + b) * X ^ 2 + C (a ^ 2 + a * b + b ^ 2) * X + C ((a + b) * (a ^ 2 + b ^ 2))

/-- The cone in five variables. -/
def OnCone (a b c d e : R) : Prop :=
  a + b + c + d + e = 0 ∧ a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 + e ^ 2 = 0 ∧
    a ^ 3 + b ^ 3 + c ^ 3 + d ^ 3 + e ^ 3 = 0

/-- The product `(T - c) (T - d) (T - e)` in terms of its coefficients. -/
lemma prod_eq (c d e : R) :
    (X - C c) * (X - C d) * (X - C e) =
      X ^ 3 + C (-(c + d + e)) * X ^ 2 + C (c * d + c * e + d * e) * X + C (-(c * d * e)) := by
  simp only [map_neg, map_add, map_mul]
  ring

/-- A monic cubic in normal form determines its coefficients. -/
lemma monic_cubic_inj {p q r p' q' r' : R}
    (h : (X ^ 3 + C p * X ^ 2 + C q * X + C r : R[X]) = X ^ 3 + C p' * X ^ 2 + C q' * X + C r') :
    p = p' ∧ q = q' ∧ r = r' := by
  refine ⟨?_, ?_, ?_⟩
  · simpa [coeff_X, coeff_C, coeff_X_pow] using congrArg (fun f => f.coeff 2) h
  · simpa [coeff_X, coeff_C, coeff_X_pow] using congrArg (fun f => f.coeff 1) h
  · simpa [coeff_X, coeff_C, coeff_X_pow] using congrArg (fun f => f.coeff 0) h

/-- The cubic splits as `(T - c) (T - d) (T - e)` exactly when its coefficients do. -/
lemma cubic_eq_prod_iff (a b c d e : R) :
    cubic a b = (X - C c) * (X - C d) * (X - C e) ↔
      a + b = -(c + d + e) ∧ a ^ 2 + a * b + b ^ 2 = c * d + c * e + d * e ∧
        (a + b) * (a ^ 2 + b ^ 2) = -(c * d * e) := by
  rw [prod_eq, cubic]
  refine ⟨monic_cubic_inj, ?_⟩
  rintro ⟨h1, h2, h3⟩
  rw [h3, h2, h1]

/-- **The remaining coordinates are the three roots.** -/
theorem cone_iff_prod (h2 : IsLeftRegular (2 : R)) (h3 : IsLeftRegular (3 : R)) (a b c d e : R) :
    OnCone a b c d e ↔ cubic a b = (X - C c) * (X - C d) * (X - C e) := by
  rw [cubic_eq_prod_iff]
  constructor
  · rintro ⟨p1, p2, p3⟩
    have q2 : a ^ 2 + a * b + b ^ 2 = c * d + c * e + d * e := h2 (by
      show (2 : R) * _ = 2 * _
      linear_combination (a + b - c - d - e) * p1 + p2)
    refine ⟨by linear_combination p1, q2, h3 ?_⟩
    show (3 : R) * _ = 3 * _
    linear_combination p3 + (3 * (a ^ 2 + a * b + b ^ 2) - ((a + b) ^ 2 - (a + b) * (c + d + e) + (c + d + e) ^ 2)) * p1
      - 3 * (c + d + e) * q2
  · rintro ⟨e1, e2, e3⟩
    have p1 : a + b + c + d + e = 0 := by linear_combination e1
    have p2 : a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 + e ^ 2 = 0 := by
      linear_combination (-(a + b - c - d - e)) * p1 + 2 * e2
    refine ⟨p1, p2, ?_⟩
    linear_combination 3 * e3 - (3 * (a ^ 2 + a * b + b ^ 2) - ((a + b) ^ 2 - (a + b) * (c + d + e) + (c + d + e) ^ 2)) * p1
      + 3 * (c + d + e) * e2

end MathlibExt.PowerSumCone
