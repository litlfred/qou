import Mathlib.LinearAlgebra.CrossProduct
import Mathlib.Tactic

/-!
# The algebra of the monopole potential and its transition function

Let `R` be a commutative ring, `N`, `M` and `r` in `R³` with `N · N = M · M = 1`, and `p ∈ R` with
`p² = r · r`. The potential of the field `r / p³` in the gauge of `N` is `(N × r) / (p (p + N · r))`. Two such
potentials differ by the logarithmic derivative of `X + iY`, where `X = p (1 + N · M) + N · r + M · r` and
`Y = (N × M) · r`. This file proves the polynomial identities behind these statements:

* `norm_sq`: `X² + Y² = 2 (1 + N · M)(p + N · r)(p + M · r)`;
* `arg_key`: the numerator of the derivative of the argument of `X + iY`;
* `curl_eq`: `curl ((N × r) / (p (p + N · r))) = r / p³` when `p` and `p + N · r` are units;
* `crossing_key`: the orientation of a crossing, read off from `X + iY`.
-/

set_option autoImplicit false

namespace MathlibExt.Monopole

variable {R : Type*} [CommRing R]

local infixl:74 " ⨯₃ " => crossProduct

theorem add_smul_sq {N r : Fin 3 → R} {p : R} (hN : N ⬝ᵥ N = 1) (hs : p ^ 2 = r ⬝ᵥ r) :
    (r + p • N) ⬝ᵥ (r + p • N) = 2 * p * (p + N ⬝ᵥ r) := by
  rw [add_dotProduct, dotProduct_add, dotProduct_add, smul_dotProduct, dotProduct_smul,
    smul_dotProduct, dotProduct_smul, hN, ← hs, dotProduct_comm r N]
  simp only [smul_eq_mul]
  ring

theorem norm_sq {N M r : Fin 3 → R} {p : R} (hN : N ⬝ᵥ N = 1) (hM : M ⬝ᵥ M = 1) (hs : p ^ 2 = r ⬝ᵥ r) :
    (p * (1 + N ⬝ᵥ M) + N ⬝ᵥ r + M ⬝ᵥ r) ^ 2 + ((N ⨯₃ M) ⬝ᵥ r) ^ 2 =
      2 * (1 + N ⬝ᵥ M) * ((p + N ⬝ᵥ r) * (p + M ⬝ᵥ r)) := by
  simp only [cross_apply, dotProduct, Fin.sum_univ_three, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val] at *
  generalize N 0 = n0 at *; generalize N 1 = n1 at *; generalize N 2 = n2 at *
  generalize M 0 = m0 at *; generalize M 1 = m1 at *; generalize M 2 = m2 at *
  generalize r 0 = r0 at *; generalize r 1 = r1 at *; generalize r 2 = r2 at *
  linear_combination ((m0*n0 + m1*n1 + m2*n2 - 1)*(m0*n0 + m1*n1 + m2*n2 + 1)) * hs + (-m0^2*r0^2 + m0^2*r1^2 + m0^2*r2^2 - 2*m0*m1*r0*r1 - 2*m0*m2*r0*r2 + m1^2*r2^2 -
      2*m1*m2*r1*r2 + m2^2*r1^2 + r0^2) * hN + (-2*n0*n1*r0*r1 - 2*n0*n2*r0*r2 + n1^2*r0^2 - n1^2*r1^2 - 2*n1*n2*r1*r2 + n2^2*r0^2 -
      n2^2*r2^2 + r1^2 + r2^2) * hM

/-- The numerator of the derivative of the argument of `X + iY` in the direction `a`. -/
theorem arg_key {N M r : Fin 3 → R} {p : R} (hN : N ⬝ᵥ N = 1) (hM : M ⬝ᵥ M = 1) (hs : p ^ 2 = r ⬝ᵥ r)
    (a : Fin 3 → R) :
    (N ⨯₃ M) ⬝ᵥ a * (p * (1 + N ⬝ᵥ M) + N ⬝ᵥ r + M ⬝ᵥ r) * p -
      (N ⨯₃ M) ⬝ᵥ r * (r ⬝ᵥ a * (1 + N ⬝ᵥ M) + p * (N ⬝ᵥ a + M ⬝ᵥ a)) =
      (1 + N ⬝ᵥ M) * ((N ⨯₃ r) ⬝ᵥ a * (p + M ⬝ᵥ r) - (M ⨯₃ r) ⬝ᵥ a * (p + N ⬝ᵥ r)) := by
  simp only [cross_apply, dotProduct, Fin.sum_univ_three, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val] at *
  generalize N 0 = n0 at *; generalize N 1 = n1 at *; generalize N 2 = n2 at *
  generalize M 0 = m0 at *; generalize M 1 = m1 at *; generalize M 2 = m2 at *
  generalize r 0 = r0 at *; generalize r 1 = r1 at *; generalize r 2 = r2 at *
  generalize a 0 = a0; generalize a 1 = a1; generalize a 2 = a2
  linear_combination (-(m0*n0 + m1*n1 + m2*n2 + 1)*(a0*m1*n2 - a0*m2*n1 - a1*m0*n2 + a1*m2*n0 + a2*m0*n1 -
      a2*m1*n0)) * hs + (-p*(a0*m1*r2 - a0*m2*r1 - a1*m0*r2 + a1*m2*r0 + a2*m0*r1 - a2*m1*r0)) * hN + (p*(a0*n1*r2 - a0*n2*r1 - a1*n0*r2 + a1*n2*r0 + a2*n0*r1 - a2*n1*r0)) * hM

/-- The numerator of `curl ((N × r) / (p (p + N · r))) = r / p³`, on the pair `(a, b)`. -/
theorem curl_key {N r : Fin 3 → R} {p : R} (hN : N ⬝ᵥ N = 1) (hs : p ^ 2 = r ⬝ᵥ r) (a b : Fin 3 → R) :
    ((N ⨯₃ a) ⬝ᵥ b - (N ⨯₃ b) ⬝ᵥ a) * p ^ 2 * (p + N ⬝ᵥ r) -
      ((N ⨯₃ r) ⬝ᵥ b * (2 * (r ⬝ᵥ a) * p + r ⬝ᵥ a * (N ⬝ᵥ r) + p ^ 2 * (N ⬝ᵥ a)) -
        (N ⨯₃ r) ⬝ᵥ a * (2 * (r ⬝ᵥ b) * p + r ⬝ᵥ b * (N ⬝ᵥ r) + p ^ 2 * (N ⬝ᵥ b))) =
      r ⬝ᵥ (a ⨯₃ b) * (p + N ⬝ᵥ r) ^ 2 := by
  simp only [cross_apply, dotProduct, Fin.sum_univ_three, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val] at *
  generalize N 0 = n0 at *; generalize N 1 = n1 at *; generalize N 2 = n2 at *
  generalize r 0 = r0 at *; generalize r 1 = r1 at *; generalize r 2 = r2 at *
  generalize a 0 = a0; generalize a 1 = a1; generalize a 2 = a2
  generalize b 0 = b0; generalize b 1 = b1; generalize b 2 = b2
  linear_combination (a0*b1*n0^2*r2 + a0*b1*n0*n2*r0 + a0*b1*n1^2*r2 + a0*b1*n1*n2*r1 + 2*a0*b1*n2^2*r2 +
      2*a0*b1*n2*p - a0*b1*r2 - a0*b2*n0^2*r1 - a0*b2*n0*n1*r0 - 2*a0*b2*n1^2*r1 -
      a0*b2*n1*n2*r2 - 2*a0*b2*n1*p - a0*b2*n2^2*r1 + a0*b2*r1 - a1*b0*n0^2*r2 -
      a1*b0*n0*n2*r0 - a1*b0*n1^2*r2 - a1*b0*n1*n2*r1 - 2*a1*b0*n2^2*r2 - 2*a1*b0*n2*p +
      a1*b0*r2 + 2*a1*b2*n0^2*r0 + a1*b2*n0*n1*r1 + a1*b2*n0*n2*r2 + 2*a1*b2*n0*p +
      a1*b2*n1^2*r0 + a1*b2*n2^2*r0 - a1*b2*r0 + a2*b0*n0^2*r1 + a2*b0*n0*n1*r0 +
      2*a2*b0*n1^2*r1 + a2*b0*n1*n2*r2 + 2*a2*b0*n1*p + a2*b0*n2^2*r1 - a2*b0*r1 -
      2*a2*b1*n0^2*r0 - a2*b1*n0*n1*r1 - a2*b1*n0*n2*r2 - 2*a2*b1*n0*p - a2*b1*n1^2*r0 -
      a2*b1*n2^2*r0 + a2*b1*r0) * hs + ((r0^2 + r1^2 + r2^2)*(a0*b1*r2 - a0*b2*r1 - a1*b0*r2 + a1*b2*r0 + a2*b0*r1 - a2*b1*r0)) * hN

/-- **`curl W_N = r / |r|³`** over a commutative ring, where `u` and `v` are inverses of `p` and
`p + N · r`. -/
theorem curl_eq {N r : Fin 3 → R} {p u v : R} (hN : N ⬝ᵥ N = 1) (hs : p ^ 2 = r ⬝ᵥ r) (hu : u * p = 1)
    (hv : v * (p + N ⬝ᵥ r) = 1) (a b : Fin 3 → R) :
    ((N ⨯₃ a) ⬝ᵥ b * (u * v) -
        (N ⨯₃ r) ⬝ᵥ b * (2 * (r ⬝ᵥ a) + r ⬝ᵥ a * u * (N ⬝ᵥ r) + p * (N ⬝ᵥ a)) * (u * v) ^ 2) -
      ((N ⨯₃ b) ⬝ᵥ a * (u * v) -
        (N ⨯₃ r) ⬝ᵥ a * (2 * (r ⬝ᵥ b) + r ⬝ᵥ b * u * (N ⬝ᵥ r) + p * (N ⬝ᵥ b)) * (u * v) ^ 2) =
      r ⬝ᵥ (a ⨯₃ b) * u ^ 3 := by
  have key := curl_key hN hs a b
  have hp : IsUnit (p ^ 3 * (p + N ⬝ᵥ r) ^ 2) := by
    refine IsUnit.of_mul_eq_one (a := _) (u ^ 3 * v ^ 2) ?_
    calc _ = (u * p) ^ 3 * (v * (p + N ⬝ᵥ r)) ^ 2 := by ring
      _ = 1 := by rw [hu, hv]; ring
  refine hp.mul_left_cancel ?_
  generalize p + N ⬝ᵥ r = D at *
  generalize (N ⨯₃ a) ⬝ᵥ b = A at *
  generalize (N ⨯₃ b) ⬝ᵥ a = B at *
  generalize (N ⨯₃ r) ⬝ᵥ b = X at *
  generalize (N ⨯₃ r) ⬝ᵥ a = Y at *
  generalize r ⬝ᵥ (a ⨯₃ b) = V at *
  generalize N ⬝ᵥ r = n at *
  generalize r ⬝ᵥ a = ra at *
  generalize r ⬝ᵥ b = rb at *
  generalize N ⬝ᵥ a = na at *
  generalize N ⬝ᵥ b = nb at *
  have e1 : ∀ z, p ^ 3 * D ^ 2 * (z * (u * v)) = z * p ^ 2 * D := fun z => by
    calc _ = z * p ^ 2 * D * ((u * p) * (v * D)) := by ring
      _ = _ := by rw [hu, hv]; ring
  have e2 : ∀ z c d f, p ^ 3 * D ^ 2 * (z * (2 * c + c * u * d + p * f) * (u * v) ^ 2) =
      z * (2 * c * p + c * d + p ^ 2 * f) := fun z c d f => by
    calc _ = z * (2 * c * p + c * (u * p) * d + p ^ 2 * f) * ((u * p) ^ 2 * (v * D) ^ 2) := by ring
      _ = _ := by rw [hu, hv]; ring
  have e3 : p ^ 3 * D ^ 2 * (V * u ^ 3) = V * D ^ 2 := by
    calc _ = V * D ^ 2 * (u * p) ^ 3 := by ring
      _ = _ := by rw [hu]; ring
  rw [mul_sub, mul_sub, mul_sub, e1, e1, e2, e2, e3]
  linear_combination key

/-- The orientation of a crossing: at a point of the ray `-R≥0 N` the derivative of `X + iY` in the
direction `a` is `(-(N · a)(1 + N · M) + N · a + M · a) + i (N × M) · a`, and the determinant of two such
values is `(1 - (N · M)²) N · (g × e)`. -/
theorem crossing_key {N M : Fin 3 → R} (hN : N ⬝ᵥ N = 1) (hM : M ⬝ᵥ M = 1) (g e : Fin 3 → R) :
    (N ⨯₃ M) ⬝ᵥ g * (-(N ⬝ᵥ (-e)) * (1 + N ⬝ᵥ M) + N ⬝ᵥ (-e) + M ⬝ᵥ (-e)) -
      (-(N ⬝ᵥ g) * (1 + N ⬝ᵥ M) + N ⬝ᵥ g + M ⬝ᵥ g) * (N ⨯₃ M) ⬝ᵥ (-e) =
      (1 - (N ⬝ᵥ M) ^ 2) * N ⬝ᵥ (g ⨯₃ e) := by
  simp only [cross_apply, dotProduct, Fin.sum_univ_three, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val, Pi.neg_apply] at *
  generalize N 0 = n0 at *; generalize N 1 = n1 at *; generalize N 2 = n2 at *
  generalize M 0 = m0 at *; generalize M 1 = m1 at *; generalize M 2 = m2 at *
  generalize g 0 = g0 at *; generalize g 1 = g1 at *; generalize g 2 = g2 at *
  generalize e 0 = e0 at *; generalize e 1 = e1 at *; generalize e 2 = e2 at *
  linear_combination (-(m0*n0 + m1*n1 + m2*n2)*(e0*g1*m2 - e0*g2*m1 - e1*g0*m2 + e1*g2*m0 +
      e2*g0*m1 - e2*g1*m0)) * hN + (-e0*g1*n2 + e0*g2*n1 + e1*g0*n2 - e1*g2*n0 - e2*g0*n1 +
      e2*g1*n0) * hM

end MathlibExt.Monopole
