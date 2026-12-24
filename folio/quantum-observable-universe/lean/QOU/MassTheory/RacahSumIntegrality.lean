/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Integrality of the Racah sum of the quantum 6j symbol

Owner question (2026-12-04): "would this let us turn formulas into exact, know that they are
polynomial, and all on q-tetrahedra?"

The quantum 6j symbol (Racah–Wigner form, Kirillov–Reshetikhin 1989) is a product of triangle
coefficients and the **Racah sum**

  Σ_z (-1)^z [z+1]! / ( Π_{i=1}^4 [z - a_i]! · Π_{j=1}^3 [b_j - z]! ),

where `a_i` are the four face sums and `b_j` the three opposite-edge-pair sums of the
tetrahedron. We prove, over `ℤ[X]` with `X = q²` and unbalanced quantum integers
`⟦n⟧ = 1 + X + ⋯ + X^(n-1)`, that **every term of the Racah sum is a polynomial with integer
coefficients**: it is `⟦z+1⟧` times a `q`-multinomial coefficient. The key fact is that the
seven factorial arguments sum to `z` (`racahParts_sum`), because every edge lies in exactly
two faces and in exactly two opposite pairs.

The balanced integer `[n]_q = (q^n - q^-n)/(q - q^-1)` equals `q^(-(n-1)) ⟦n⟧` at `X = q²`, so each
balanced term is a unit of `ℤ[q, q⁻¹]` times the matching unbalanced term, and hence the balanced
Racah sum lies in `ℤ[q, q⁻¹]`. The unit differs from term to term (at labels `(3,2,3,2,3,2)` it is
`q^-32`, `q^-42`, `q^-46`), so `racahSum` below is **not** a unit multiple of the balanced q-6j Racah
sum; it is the unbalanced analogue only. The balanced sum itself is `racahSumB` (PR #11379, with the
bridge `racahSumB_eq_quotients`). Only the triangle coefficients carry denominators (and, in the
unitary normalisation, square roots).

No `sorry`, no axiom, no `ℝ`.
-/

namespace QOU.MassTheory.RacahIntegrality

open Polynomial Finset

/-- Unbalanced quantum integer `⟦n⟧ = 1 + X + ⋯ + X^(n-1)` in `ℤ[X]`. -/
noncomputable def qint (n : ℕ) : ℤ[X] := ∑ i ∈ range n, (X : ℤ[X]) ^ i

/-- Quantum factorial `⟦n⟧! = ⟦1⟧⟦2⟧⋯⟦n⟧`. -/
noncomputable def qfact : ℕ → ℤ[X]
  | 0 => 1
  | n + 1 => qint (n + 1) * qfact n

/-- Gaussian binomial `G a b = [a+b choose a]` by the `q`-Pascal rule, polynomial by construction. -/
noncomputable def gauss : ℕ → ℕ → ℤ[X]
  | 0, _ => 1
  | _ + 1, 0 => 1
  | a + 1, b + 1 => gauss a (b + 1) + (X : ℤ[X]) ^ (a + 1) * gauss (a + 1) b

theorem qint_add (m n : ℕ) : qint (m + n) = qint m + (X : ℤ[X]) ^ m * qint n := by
  unfold qint
  rw [Finset.sum_range_add, Finset.mul_sum]
  congr 1
  refine Finset.sum_congr rfl fun i _ => by ring

theorem qfact_succ (n : ℕ) : qfact (n + 1) = qint (n + 1) * qfact n := rfl

/-- The Gaussian binomial clears the quantum factorials: `G a b · ⟦a⟧! · ⟦b⟧! = ⟦a+b⟧!`. -/
theorem gauss_mul_qfact : ∀ a b : ℕ, gauss a b * qfact a * qfact b = qfact (a + b)
  | 0, b => by simp [gauss, qfact]
  | a + 1, 0 => by simp [gauss, qfact]
  | a + 1, b + 1 => by
    have h1 := gauss_mul_qfact a (b + 1)
    have h2 := gauss_mul_qfact (a + 1) b
    have hq : qint (a + 1) + (X : ℤ[X]) ^ (a + 1) * qint (b + 1) = qint (a + b + 1 + 1) := by
      rw [show a + b + 1 + 1 = (a + 1) + (b + 1) by omega]
      exact (qint_add (a + 1) (b + 1)).symm
    have e1 : a + (b + 1) = a + b + 1 := by omega
    have e2 : a + 1 + b = a + b + 1 := by omega
    rw [e1] at h1
    rw [e2] at h2
    calc gauss (a + 1) (b + 1) * qfact (a + 1) * qfact (b + 1)
        = qint (a + 1) * (gauss a (b + 1) * qfact a * qfact (b + 1))
          + (X : ℤ[X]) ^ (a + 1) * qint (b + 1) * (gauss (a + 1) b * qfact (a + 1) * qfact b) := by
            simp only [gauss, qfact_succ]; ring
      _ = (qint (a + 1) + (X : ℤ[X]) ^ (a + 1) * qint (b + 1)) * qfact (a + b + 1) := by
            rw [h1, h2]; ring
      _ = qfact (a + 1 + (b + 1)) := by
            rw [hq, show a + 1 + (b + 1) = (a + b + 1) + 1 by omega]; rfl

/-- `q`-multinomial coefficient of a list of parts, a product of Gaussian binomials. -/
noncomputable def qmult : List ℕ → ℤ[X]
  | [] => 1
  | p :: ps => gauss p ps.sum * qmult ps

/-- The `q`-multinomial clears the quantum factorials of its parts. -/
theorem qmult_mul_prod_qfact : ∀ ps : List ℕ,
    qmult ps * (ps.map qfact).prod = qfact ps.sum
  | [] => by simp [qmult, qfact]
  | p :: ps => by
    have ih := qmult_mul_prod_qfact ps
    simp only [qmult, List.map_cons, List.prod_cons, List.sum_cons]
    calc gauss p ps.sum * qmult ps * (qfact p * (ps.map qfact).prod)
        = gauss p ps.sum * qfact p * (qmult ps * (ps.map qfact).prod) := by ring
      _ = qfact (p + ps.sum) := by rw [ih, gauss_mul_qfact]

/-- The seven factorial arguments of the Racah term at summation index `z`, for edge labels
`j₁ … j₆` (edges `j₁ j₄`, `j₂ j₅`, `j₃ j₆` opposite). -/
def racahParts (j₁ j₂ j₃ j₄ j₅ j₆ z : ℕ) : List ℕ :=
  [z - (j₁ + j₂ + j₃), z - (j₁ + j₅ + j₆), z - (j₂ + j₄ + j₆), z - (j₃ + j₄ + j₅),
   (j₁ + j₂ + j₄ + j₅) - z, (j₁ + j₃ + j₄ + j₆) - z, (j₂ + j₃ + j₅ + j₆) - z]

/-- The parts sum to `z` on the summation range (every edge lies in two faces and in two
opposite pairs, so the face sums and the pair sums have the same total). -/
theorem racahParts_sum (j₁ j₂ j₃ j₄ j₅ j₆ z : ℕ)
    (h1 : j₁ + j₂ + j₃ ≤ z) (h2 : j₁ + j₅ + j₆ ≤ z) (h3 : j₂ + j₄ + j₆ ≤ z)
    (h4 : j₃ + j₄ + j₅ ≤ z) (h5 : z ≤ j₁ + j₂ + j₄ + j₅) (h6 : z ≤ j₁ + j₃ + j₄ + j₆)
    (h7 : z ≤ j₂ + j₃ + j₅ + j₆) :
    (racahParts j₁ j₂ j₃ j₄ j₅ j₆ z).sum = z := by
  simp only [racahParts, List.sum_cons, List.sum_nil]
  omega

/-- The Racah term as an integer polynomial: `⟦z+1⟧ · qmult(parts)`. -/
noncomputable def racahTerm (j₁ j₂ j₃ j₄ j₅ j₆ z : ℕ) : ℤ[X] :=
  qint (z + 1) * qmult (racahParts j₁ j₂ j₃ j₄ j₅ j₆ z)

/-- **Racah integrality.** On the summation range, the integer polynomial `racahTerm` times the
seven denominator factorials equals the numerator `⟦z+1⟧!`. So each Racah term
`⟦z+1⟧! / Π ⟦part⟧!` is the polynomial `racahTerm`, with integer coefficients. -/
theorem racahTerm_mul_denominators (j₁ j₂ j₃ j₄ j₅ j₆ z : ℕ)
    (h1 : j₁ + j₂ + j₃ ≤ z) (h2 : j₁ + j₅ + j₆ ≤ z) (h3 : j₂ + j₄ + j₆ ≤ z)
    (h4 : j₃ + j₄ + j₅ ≤ z) (h5 : z ≤ j₁ + j₂ + j₄ + j₅) (h6 : z ≤ j₁ + j₃ + j₄ + j₆)
    (h7 : z ≤ j₂ + j₃ + j₅ + j₆) :
    racahTerm j₁ j₂ j₃ j₄ j₅ j₆ z * ((racahParts j₁ j₂ j₃ j₄ j₅ j₆ z).map qfact).prod
      = qfact (z + 1) := by
  unfold racahTerm
  rw [mul_assoc, qmult_mul_prod_qfact, racahParts_sum _ _ _ _ _ _ _ h1 h2 h3 h4 h5 h6 h7,
    qfact_succ]

/-- The Racah sum, as an integer polynomial in `X = q²`, summed over the admissible range
`[max a_i, min b_j]` (alternating signs). -/
noncomputable def racahSum (j₁ j₂ j₃ j₄ j₅ j₆ : ℕ) : ℤ[X] :=
  let lo := max (max (j₁ + j₂ + j₃) (j₁ + j₅ + j₆)) (max (j₂ + j₄ + j₆) (j₃ + j₄ + j₅))
  let hi := min (min (j₁ + j₂ + j₄ + j₅) (j₁ + j₃ + j₄ + j₆)) (j₂ + j₃ + j₅ + j₆)
  ∑ z ∈ Icc lo hi, (-1 : ℤ[X]) ^ z * racahTerm j₁ j₂ j₃ j₄ j₅ j₆ z

/-- Every summand of `racahSum` satisfies the clearing identity, so the classical Racah sum
of ratios of quantum factorials is the integer polynomial `racahSum`. -/
theorem racahSum_terms_integral (j₁ j₂ j₃ j₄ j₅ j₆ z : ℕ)
    (hz : z ∈ Icc (max (max (j₁ + j₂ + j₃) (j₁ + j₅ + j₆)) (max (j₂ + j₄ + j₆) (j₃ + j₄ + j₅)))
      (min (min (j₁ + j₂ + j₄ + j₅) (j₁ + j₃ + j₄ + j₆)) (j₂ + j₃ + j₅ + j₆))) :
    racahTerm j₁ j₂ j₃ j₄ j₅ j₆ z * ((racahParts j₁ j₂ j₃ j₄ j₅ j₆ z).map qfact).prod
      = qfact (z + 1) := by
  simp only [Finset.mem_Icc, max_le_iff, le_min_iff] at hz
  obtain ⟨⟨⟨h1, h2⟩, h3, h4⟩, ⟨h5, h6⟩, h7⟩ := hz
  exact racahTerm_mul_denominators _ _ _ _ _ _ _ h1 h2 h3 h4 h5 h6 h7

end QOU.MassTheory.RacahIntegrality
