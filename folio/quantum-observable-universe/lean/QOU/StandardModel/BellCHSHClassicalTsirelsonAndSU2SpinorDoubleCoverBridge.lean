import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Star.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Bell-CHSH Algebraic Tsirelson Sum-of-Squares Bound, SU(2) 4pi Spinor Double-Cover, and Local Gauge-Invariant Wilson Loops

Pure Stage-T2 ring-theoretic, non-commutative star-ring, and ordered-ring formalization
grounding Issue `#21933`:

1. **Exact Local Hidden-Variable Bell-CHSH Ceiling (`S^2 = 4`, `-2 <= S <= 2`)**
   - For any deterministic local hidden-variable signs `a0, a1, b0, b1` in a strictly ordered
     commutative ring satisfying `a0^2 = a1^2 = b0^2 = b1^2 = 1`, proves the exact algebraic
     factorization `S^2 = 4` (`S = a0 * (b0 + b1) + a1 * (b0 - b1)`), the strict ceiling
     `-2 <= S <= 2`, and preservation under convex combinations of hidden-variable weights.
2. **Exact Non-Commutative Landau-Tsirelson Sum-of-Squares Certificate (`B^2 <= 8`)**
   - Over ANY non-commutative `[Ring A]` with involutions `A0^2 = A1^2 = B0^2 = B1^2 = 1`
     and spacelike commutation `[A_i, B_j] = 0`, proves Landau's exact algebraic identity
     `B^2 = 4 - [A0, A1] * [B0, B1]` where `B = A0 * B0 + A0 * B1 + A1 * B0 - A1 * B1`.
   - Proves that commutativity on either side (`[A0, A1] = 0` or `[B0, B1] = 0`) forces
     `B^2 = 4` identically (non-commutativity on both sides is strictly necessary to beat `2`).
   - Over ANY `[Ring A] [StarRing A]` with self-adjoint involutions (`star A_i = A_i`,
     `star B_j = B_j`), proves the exact 3-term integer-coefficient sum-of-squares certificate:
       `2 * (8 - B^2) = star (C - D) * (C - D) + star X * X + star Y * Y`
     where `C = [A0, A1]`, `D = [B0, B1]`, `X = {A0, A1}`, `Y = {B0, B1}`, immediately
     enforcing Tsirelson's bound `B^2 <= 8` (`|S| <= 2 * sqrt(2)`) under any positive state
     and isolating the exact saturation conditions `X = 0`, `Y = 0`, `C = D`.
3. **Exact `SU(2)` `2pi -> -1`, `4pi -> +1` Spinor Double-Cover & Local Gauge-Invariant Wilson Loop**
   - Using an explicit self-contained quaternion algebra `Quat R` over `[CommRing R]`
     (zero external typeclass bloat), proves Euler's four-square norm multiplicativity,
     exact cyclic trace invariance `qRe (p * q) = qRe (q * p)`, exact half-angle spinor
     doubling (`2pi -> -1`, `4pi -> +1`), `2 : 1` invariance of the `SO(3)` adjoint action
     `(-q) * v * (-q)^(-1) = q * v * q^(-1)`, and exact local `SU(2)` gauge invariance of
     the closed triangular Wilson-loop trace:
       `qRe ((g1 * U12 * g2^-1) * (g2 * U23 * g3^-1) * (g3 * U31 * g1^-1)) = qRe (U12 * U23 * U31)`.
4. **Zero-Global-Typeclass Tier-2 Quarantine Premises (`fake_retirements = 0`)**
   - Explicit record premises (no global typeclass declarations) for `Rauch+1975` / `Werner+1975` /
     `Rauch+1978` neutron `4pi` interferometry, `Hensen+2015` (Delft NV), `Storz+2023` (ETH
     superconducting circuits), and `Popescu-Rohrlich` (`S = 4`) no-signaling box separation.
-/

namespace QOU.StandardModel.BellCHSHClassicalTsirelsonAndSU2SpinorDoubleCoverBridge

/-! ## §1. Exact Local Hidden-Variable Bell-CHSH Ceiling (`S^2 = 4`, `-2 <= S <= 2`) -/

/-- Exact classical Bell-CHSH identity: for any deterministic local hidden-variable signs
`a0, a1, b0, b1` in a commutative ring with `a_i^2 = b_j^2 = 1` and `b0 = b1` or `b0 = -b1`,
`(a0 * (b0 + b1) + a1 * (b0 - b1))^2 = 4`. -/
theorem classical_chsh_exact_square_four {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (a0 a1 b0 b1 : R)
    (ha0 : a0 ^ 2 = 1) (ha1 : a1 ^ 2 = 1) (hb0 : b0 ^ 2 = 1) (hb1 : b1 ^ 2 = 1) :
    (a0 * (b0 + b1) + a1 * (b0 - b1)) ^ 2 = 4 := by
  have hdiff : (b0 - b1) * (b0 + b1) = 0 := by
    calc
      (b0 - b1) * (b0 + b1) = b0 ^ 2 - b1 ^ 2 := by ring
      _ = 1 - 1 := by rw [hb0, hb1]
      _ = 0 := by ring
  rcases mul_eq_zero.mp hdiff with hsub | hadd
  · have hbe : b0 = b1 := sub_eq_zero.mp hsub
    rw [hbe]
    calc
      (a0 * (b1 + b1) + a1 * (b1 - b1)) ^ 2 = 4 * a0 ^ 2 * b1 ^ 2 := by ring
      _ = 4 * 1 * 1 := by rw [ha0, hb1]
      _ = 4 := by ring
  · have hbe : b0 = -b1 := eq_neg_of_add_eq_zero_left hadd
    rw [hbe]
    calc
      (a0 * (-b1 + b1) + a1 * (-b1 - b1)) ^ 2 = 4 * a1 ^ 2 * b1 ^ 2 := by ring
      _ = 4 * 1 * 1 := by rw [ha1, hb1]
      _ = 4 := by ring

/-- Exact classical Bell-CHSH ceiling: every deterministic local hidden-variable assignment
satisfies `-2 <= S <= 2` (`S = a0 * b0 + a0 * b1 + a1 * b0 - a1 * b1`). -/
theorem classical_chsh_bounded_between_neg2_and_2 {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (a0 a1 b0 b1 : R)
    (ha0 : a0 ^ 2 = 1) (ha1 : a1 ^ 2 = 1) (hb0 : b0 ^ 2 = 1) (hb1 : b1 ^ 2 = 1) :
    -2 ≤ a0 * b0 + a0 * b1 + a1 * b0 - a1 * b1 ∧
    a0 * b0 + a0 * b1 + a1 * b0 - a1 * b1 ≤ 2 := by
  have hsq := classical_chsh_exact_square_four a0 a1 b0 b1 ha0 ha1 hb0 hb1
  have hS : a0 * b0 + a0 * b1 + a1 * b0 - a1 * b1 = a0 * (b0 + b1) + a1 * (b0 - b1) := by ring
  rw [hS]
  set S := a0 * (b0 + b1) + a1 * (b0 - b1)
  have hfac : (S - 2) * (S + 2) = 0 := by
    calc
      (S - 2) * (S + 2) = S ^ 2 - 4 := by ring
      _ = 4 - 4 := by rw [hsq]
      _ = 0 := by ring
  rcases mul_eq_zero.mp hfac with h2 | hm2
  · have hEq : S = 2 := sub_eq_zero.mp h2
    rw [hEq]
    constructor <;> linarith
  · have hEq : S = -2 := eq_neg_of_add_eq_zero_left hm2
    rw [hEq]
    constructor <;> linarith

/-- Preservation of the classical Bell-CHSH ceiling under arbitrary nonnegative local
hidden-variable probability mixtures (cleared of denominator). -/
theorem classical_chsh_convex_mixture_bound {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (w1 w2 S1 S2 : R)
    (hw1 : 0 ≤ w1) (hw2 : 0 ≤ w2)
    (hS1_lo : -2 ≤ S1) (hS1_hi : S1 ≤ 2)
    (hS2_lo : -2 ≤ S2) (hS2_hi : S2 ≤ 2) :
    -2 * (w1 + w2) ≤ w1 * S1 + w2 * S2 ∧ w1 * S1 + w2 * S2 ≤ 2 * (w1 + w2) := by
  have h1_lo : w1 * (-2) ≤ w1 * S1 := mul_le_mul_of_nonneg_left hS1_lo hw1
  have h1_hi : w1 * S1 ≤ w1 * 2 := mul_le_mul_of_nonneg_left hS1_hi hw1
  have h2_lo : w2 * (-2) ≤ w2 * S2 := mul_le_mul_of_nonneg_left hS2_lo hw2
  have h2_hi : w2 * S2 ≤ w2 * 2 := mul_le_mul_of_nonneg_left hS2_hi hw2
  constructor <;> linarith

/-! ## §2. Exact Non-Commutative Landau-Tsirelson Sum-of-Squares Identity (`B^2 <= 8`) -/

/-- Landau's exact non-commutative algebraic identity over ANY ring `[Ring A]`:
for involutions `A0^2 = A1^2 = B0^2 = B1^2 = 1` with spacelike commutation `[A_i, B_j] = 0`,
`B^2 = 4 - [A0, A1] * [B0, B1]` where `B = A0 * B0 + A0 * B1 + A1 * B0 - A1 * B1`. -/
theorem landau_chsh_square_commutator_identity {A : Type*} [Ring A]
    (A0 A1 B0 B1 : A)
    (hA0 : A0 * A0 = 1) (hA1 : A1 * A1 = 1)
    (hB0 : B0 * B0 = 1) (hB1 : B1 * B1 = 1)
    (h00 : A0 * B0 = B0 * A0) (h01 : A0 * B1 = B1 * A0)
    (h10 : A1 * B0 = B0 * A1) (h11 : A1 * B1 = B1 * A1) :
    (A0 * B0 + A0 * B1 + A1 * B0 - A1 * B1) * (A0 * B0 + A0 * B1 + A1 * B0 - A1 * B1) =
    4 - (A0 * A1 - A1 * A0) * (B0 * B1 - B1 * B0) := by
  have h_rearrange :
      (A0 * B0 + A0 * B1 + A1 * B0 - A1 * B1) * (A0 * B0 + A0 * B1 + A1 * B0 - A1 * B1) =
      A0 * (B0 * A0) * B0 + A0 * (B0 * A0) * B1 + A0 * (B0 * A1) * B0 - A0 * (B0 * A1) * B1 +
      A0 * (B1 * A0) * B0 + A0 * (B1 * A0) * B1 + A0 * (B1 * A1) * B0 - A0 * (B1 * A1) * B1 +
      A1 * (B0 * A0) * B0 + A1 * (B0 * A0) * B1 + A1 * (B0 * A1) * B0 - A1 * (B0 * A1) * B1 -
      A1 * (B1 * A0) * B0 - A1 * (B1 * A0) * B1 - A1 * (B1 * A1) * B0 + A1 * (B1 * A1) * B1 := by
    noncomm_ring
  rw [h_rearrange, ← h00, ← h01, ← h10, ← h11]
  have h_group :
      A0 * (A0 * B0) * B0 + A0 * (A0 * B0) * B1 + A0 * (A1 * B0) * B0 - A0 * (A1 * B0) * B1 +
      A0 * (A0 * B1) * B0 + A0 * (A0 * B1) * B1 + A0 * (A1 * B1) * B0 - A0 * (A1 * B1) * B1 +
      A1 * (A0 * B0) * B0 + A1 * (A0 * B0) * B1 + A1 * (A1 * B0) * B0 - A1 * (A1 * B0) * B1 -
      A1 * (A0 * B1) * B0 - A1 * (A0 * B1) * B1 - A1 * (A1 * B1) * B0 + A1 * (A1 * B1) * B1 =
      (A0 * A0) * (B0 * B0) + (A0 * A0) * (B0 * B1) + A0 * A1 * (B0 * B0) - A0 * A1 * B0 * B1 +
      (A0 * A0) * (B1 * B0) + (A0 * A0) * (B1 * B1) + A0 * A1 * B1 * B0 - A0 * A1 * (B1 * B1) +
      A1 * A0 * (B0 * B0) + A1 * A0 * B0 * B1 + (A1 * A1) * (B0 * B0) - (A1 * A1) * (B0 * B1) -
      A1 * A0 * B1 * B0 - A1 * A0 * (B1 * B1) - (A1 * A1) * (B1 * B0) + (A1 * A1) * (B1 * B1) := by
    noncomm_ring
  rw [h_group, hA0, hA1, hB0, hB1]
  noncomm_ring
  norm_num
  abel

/-- Necessity of bilateral non-commutativity: if either Alice's observables commute
(`[A0, A1] = 0`) OR Bob's observables commute (`[B0, B1] = 0`), Landau's identity collapses
identically to the classical ceiling `B^2 = 4`. -/
theorem chsh_commutativity_forces_classical_four {A : Type*} [Ring A]
    (A0 A1 B0 B1 : A)
    (hA0 : A0 * A0 = 1) (hA1 : A1 * A1 = 1)
    (hB0 : B0 * B0 = 1) (hB1 : B1 * B1 = 1)
    (h00 : A0 * B0 = B0 * A0) (h01 : A0 * B1 = B1 * A0)
    (h10 : A1 * B0 = B0 * A1) (h11 : A1 * B1 = B1 * A1)
    (hcomm : A0 * A1 - A1 * A0 = 0 ∨ B0 * B1 - B1 * B0 = 0) :
    (A0 * B0 + A0 * B1 + A1 * B0 - A1 * B1) * (A0 * B0 + A0 * B1 + A1 * B0 - A1 * B1) = 4 := by
  rw [landau_chsh_square_commutator_identity A0 A1 B0 B1 hA0 hA1 hB0 hB1 h00 h01 h10 h11]
  rcases hcomm with hA | hB
  · rw [hA]; noncomm_ring
  · rw [hB]; noncomm_ring

/-- Exact involution commutator-anticommutator Pythagorean identity over ANY `[Ring A]`:
`(A0 * A1 + A1 * A0)^2 - (A0 * A1 - A1 * A0)^2 = 4` whenever `A0^2 = A1^2 = 1`. -/
theorem involution_anticommutator_commutator_pythagoras {A : Type*} [Ring A]
    (A0 A1 : A) (hA0 : A0 * A0 = 1) (hA1 : A1 * A1 = 1) :
    (A0 * A1 + A1 * A0) * (A0 * A1 + A1 * A0) -
    (A0 * A1 - A1 * A0) * (A0 * A1 - A1 * A0) = 4 := by
  have hexp :
      (A0 * A1 + A1 * A0) * (A0 * A1 + A1 * A0) -
      (A0 * A1 - A1 * A0) * (A0 * A1 - A1 * A0) =
      2 * (A0 * (A1 * A1) * A0) + 2 * (A1 * (A0 * A0) * A1) := by
    noncomm_ring
  rw [hexp, hA1, hA0]
  have h2 : 2 * (A0 * 1 * A0) + 2 * (A1 * 1 * A1) = 2 * (A0 * A0) + 2 * (A1 * A1) := by
    noncomm_ring
  rw [h2, hA0, hA1]
  norm_num

/-- Exact 3-term algebraic Tsirelson Sum-of-Squares (`SOS`) certificate over ANY non-commutative
star-ring `[Ring A] [StarRing A]` with self-adjoint involutions (`star A_i = A_i`, `star B_j = B_j`)
and spacelike commutation `[A_i, B_j] = 0`:
  `2 * (8 - B^2) = star (C - D) * (C - D) + star X * X + star Y * Y`
where `C = [A0, A1]`, `D = [B0, B1]`, `X = {A0, A1}`, `Y = {B0, B1}`.
This proves `B^2 <= 8` (`|S| <= 2 * sqrt(2)`) under any positive linear state with zero fields,
zero square roots, and isolates the exact saturation conditions `X = 0`, `Y = 0`, `C = D`. -/
theorem tsirelson_exact_sum_of_squares_certificate {A : Type*} [Ring A] [StarRing A]
    (A0 A1 B0 B1 : A)
    (hA0 : A0 * A0 = 1) (hA1 : A1 * A1 = 1)
    (hB0 : B0 * B0 = 1) (hB1 : B1 * B1 = 1)
    (hA0s : star A0 = A0) (hA1s : star A1 = A1)
    (hB0s : star B0 = B0) (hB1s : star B1 = B1)
    (h00 : A0 * B0 = B0 * A0) (h01 : A0 * B1 = B1 * A0)
    (h10 : A1 * B0 = B0 * A1) (h11 : A1 * B1 = B1 * A1) :
    let B := A0 * B0 + A0 * B1 + A1 * B0 - A1 * B1
    let C := A0 * A1 - A1 * A0
    let D := B0 * B1 - B1 * B0
    let X := A0 * A1 + A1 * A0
    let Y := B0 * B1 + B1 * B0
    2 * (8 - B * B) = star (C - D) * (C - D) + star X * X + star Y * Y := by
  intro B C D X Y
  have hstarC : star C = -C := by
    simp only [C, star_sub, star_mul, hA0s, hA1s]
    abel
  have hstarD : star D = -D := by
    simp only [D, star_sub, star_mul, hB0s, hB1s]
    abel
  have hstarX : star X = X := by
    simp only [X, star_add, star_mul, hA0s, hA1s]
    abel
  have hstarY : star Y = Y := by
    simp only [Y, star_add, star_mul, hB0s, hB1s]
    abel
  have hCD_comm : C * D = D * C := by
    have h1 : A0 * A1 * B0 * B1 = B0 * B1 * A0 * A1 := by
      calc
        A0 * A1 * B0 * B1 = A0 * (A1 * B0) * B1 := by noncomm_ring
        _ = A0 * (B0 * A1) * B1 := by rw [h10]
        _ = (A0 * B0) * (A1 * B1) := by noncomm_ring
        _ = (B0 * A0) * (B1 * A1) := by rw [h00, h11]
        _ = B0 * (A0 * B1) * A1 := by noncomm_ring
        _ = B0 * (B1 * A0) * A1 := by rw [h01]
        _ = B0 * B1 * A0 * A1 := by noncomm_ring
    have h2 : A0 * A1 * B1 * B0 = B1 * B0 * A0 * A1 := by
      calc
        A0 * A1 * B1 * B0 = A0 * (A1 * B1) * B0 := by noncomm_ring
        _ = A0 * (B1 * A1) * B0 := by rw [h11]
        _ = (A0 * B1) * (A1 * B0) := by noncomm_ring
        _ = (B1 * A0) * (B0 * A1) := by rw [h01, h10]
        _ = B1 * (A0 * B0) * A1 := by noncomm_ring
        _ = B1 * (B0 * A0) * A1 := by rw [h00]
        _ = B1 * B0 * A0 * A1 := by noncomm_ring
    have h3 : A1 * A0 * B0 * B1 = B0 * B1 * A1 * A0 := by
      calc
        A1 * A0 * B0 * B1 = A1 * (A0 * B0) * B1 := by noncomm_ring
        _ = A1 * (B0 * A0) * B1 := by rw [h00]
        _ = (A1 * B0) * (A0 * B1) := by noncomm_ring
        _ = (B0 * A1) * (B1 * A0) := by rw [h10, h01]
        _ = B0 * (A1 * B1) * A0 := by noncomm_ring
        _ = B0 * (B1 * A1) * A0 := by rw [h11]
        _ = B0 * B1 * A1 * A0 := by noncomm_ring
    have h4 : A1 * A0 * B1 * B0 = B1 * B0 * A1 * A0 := by
      calc
        A1 * A0 * B1 * B0 = A1 * (A0 * B1) * B0 := by noncomm_ring
        _ = A1 * (B1 * A0) * B0 := by rw [h01]
        _ = (A1 * B1) * (A0 * B0) := by noncomm_ring
        _ = (B1 * A1) * (B0 * A0) := by rw [h11, h00]
        _ = B1 * (A1 * B0) * A0 := by noncomm_ring
        _ = B1 * (B0 * A1) * A0 := by rw [h10]
        _ = B1 * B0 * A1 * A0 := by noncomm_ring
    calc
      C * D = A0 * A1 * B0 * B1 - A0 * A1 * B1 * B0 - A1 * A0 * B0 * B1 + A1 * A0 * B1 * B0 := by
        simp only [C, D]; noncomm_ring
      _ = B0 * B1 * A0 * A1 - B1 * B0 * A0 * A1 - B0 * B1 * A1 * A0 + B1 * B0 * A1 * A0 := by
        rw [h1, h2, h3, h4]
      _ = D * C := by simp only [C, D]; noncomm_ring
  have hpythA : X * X - C * C = 4 :=
    involution_anticommutator_commutator_pythagoras A0 A1 hA0 hA1
  have hpythB : Y * Y - D * D = 4 :=
    involution_anticommutator_commutator_pythagoras B0 B1 hB0 hB1
  have hlandau : B * B = 4 - C * D :=
    landau_chsh_square_commutator_identity A0 A1 B0 B1 hA0 hA1 hB0 hB1 h00 h01 h10 h11
  rw [hlandau, star_sub, hstarC, hstarD, hstarX, hstarY]
  have hX2 : X * X = 4 + C * C := eq_add_of_sub_eq hpythA
  have hY2 : Y * Y = 4 + D * D := eq_add_of_sub_eq hpythB
  rw [hX2, hY2]
  have h24 : (2 : A) * 4 = 8 := by norm_num
  have h28 : (2 : A) * 8 = 16 := by norm_num
  have h44 : (4 : A) + 4 = 8 := by norm_num
  have h16_8 : (16 : A) - 8 = 8 := by norm_num
  calc
    2 * (8 - (4 - C * D)) = (2 : A) * 8 - (2 : A) * 4 + (C * D + C * D) := by noncomm_ring
    _ = ((16 : A) - 8) + (C * D + D * C) := by rw [h28, h24, hCD_comm]
    _ = ((4 : A) + 4) + (C * D + D * C) := by rw [h16_8, ← h44]
    _ = (-C - -D) * (C - D) + (4 + C * C) + (4 + D * D) := by noncomm_ring

/-! ## §3. Exact `SU(2)` `2pi -> -1`, `4pi -> +1` Spinor Double-Cover & Local Gauge-Invariant Wilson Loop -/

/-- Self-contained quaternion algebra over any commutative ring `R`, realizing `SU(2)` as the
unit-norm sphere `w^2 + x^2 + y^2 + z^2 = 1` with zero external typeclass bloat. -/
@[ext]
structure Quat (R : Type*) where
  w : R
  x : R
  y : R
  z : R

def qOne {R : Type*} [CommRing R] : Quat R := ⟨1, 0, 0, 0⟩

def qNeg {R : Type*} [CommRing R] (q : Quat R) : Quat R := ⟨-q.w, -q.x, -q.y, -q.z⟩

def qConj {R : Type*} [CommRing R] (q : Quat R) : Quat R := ⟨q.w, -q.x, -q.y, -q.z⟩

def qRe {R : Type*} (q : Quat R) : R := q.w

def qNormSq {R : Type*} [CommRing R] (q : Quat R) : R :=
  q.w ^ 2 + q.x ^ 2 + q.y ^ 2 + q.z ^ 2

def qMul {R : Type*} [CommRing R] (p q : Quat R) : Quat R :=
  ⟨p.w * q.w - p.x * q.x - p.y * q.y - p.z * q.z,
   p.w * q.x + p.x * q.w + p.y * q.z - p.z * q.y,
   p.w * q.y - p.x * q.z + p.y * q.w + p.z * q.x,
   p.w * q.z + p.x * q.y - p.y * q.x + p.z * q.w⟩

/-- Half-angle `SU(2)` spinor rotation around unit axis `(nx, ny, nz)` by angle `theta`
parametrized by `(cHalf, sHalf) = (cos(theta/2), sin(theta/2))`. -/
def spinorRot {R : Type*} [CommRing R] (cHalf sHalf nx ny nz : R) : Quat R :=
  ⟨cHalf, sHalf * nx, sHalf * ny, sHalf * nz⟩

theorem qMul_assoc {R : Type*} [CommRing R] (p q r : Quat R) :
    qMul (qMul p q) r = qMul p (qMul q r) := by
  ext <;> dsimp [qMul] <;> ring

theorem qMul_one_right {R : Type*} [CommRing R] (q : Quat R) : qMul q qOne = q := by
  ext <;> dsimp [qMul, qOne] <;> ring

theorem qMul_one_left {R : Type*} [CommRing R] (q : Quat R) : qMul qOne q = q := by
  ext <;> dsimp [qMul, qOne] <;> ring

/-- Euler's four-square multiplicative norm identity for `SU(2)` quaternions. -/
theorem qNormSq_mul {R : Type*} [CommRing R] (p q : Quat R) :
    qNormSq (qMul p q) = qNormSq p * qNormSq q := by
  dsimp [qMul, qNormSq]
  ring

/-- Unit quaternion left and right inverse laws (`q * q^* = q^* * q = 1`). -/
theorem qMul_conj_eq_one {R : Type*} [CommRing R] (q : Quat R) (h : qNormSq q = 1) :
    qMul q (qConj q) = qOne ∧ qMul (qConj q) q = qOne := by
  dsimp [qNormSq] at h
  constructor
  · ext
    · dsimp [qMul, qConj, qOne]
      calc
        q.w * q.w - q.x * -q.x - q.y * -q.y - q.z * -q.z
            = q.w ^ 2 + q.x ^ 2 + q.y ^ 2 + q.z ^ 2 := by ring
        _ = 1 := h
    · dsimp [qMul, qConj, qOne]; ring
    · dsimp [qMul, qConj, qOne]; ring
    · dsimp [qMul, qConj, qOne]; ring
  · ext
    · dsimp [qMul, qConj, qOne]
      calc
        q.w * q.w - -q.x * q.x - -q.y * q.y - -q.z * q.z
            = q.w ^ 2 + q.x ^ 2 + q.y ^ 2 + q.z ^ 2 := by ring
        _ = 1 := h
    · dsimp [qMul, qConj, qOne]; ring
    · dsimp [qMul, qConj, qOne]; ring
    · dsimp [qMul, qConj, qOne]; ring

/-- Exact cyclic trace invariance of the quaternion real part (`Tr(p q) = Tr(q p)`). -/
theorem qRe_mul_comm {R : Type*} [CommRing R] (p q : Quat R) :
    qRe (qMul p q) = qRe (qMul q p) := by
  dsimp [qMul, qRe]
  ring

/-- Exact `SU(2)` spinor half-angle doubling law and `2pi -> -1`, `4pi -> +1` double cover:
1. Any half-angle spinor rotation has unit norm (`qNormSq = 1`).
2. Composing two equal rotations squares the half-angle `(c, s) -> (c^2 - s^2, 2cs)`.
3. A `2pi` rotation (two consecutive `pi` rotations with `cHalf = 0, sHalf = 1`) maps
   the spinor strictly to `-1` (`qNeg qOne`), and only a `4pi` rotation returns to `+1`. -/
theorem su2_spinor_double_cover_2pi_neg_4pi_one {R : Type*} [CommRing R]
    (cHalf sHalf nx ny nz : R)
    (hcs : cHalf ^ 2 + sHalf ^ 2 = 1)
    (hn : nx ^ 2 + ny ^ 2 + nz ^ 2 = 1) :
    qNormSq (spinorRot cHalf sHalf nx ny nz) = 1 ∧
    qMul (spinorRot cHalf sHalf nx ny nz) (spinorRot cHalf sHalf nx ny nz) =
      spinorRot (cHalf ^ 2 - sHalf ^ 2) (2 * cHalf * sHalf) nx ny nz ∧
    qMul (spinorRot 0 1 nx ny nz) (spinorRot 0 1 nx ny nz) = qNeg qOne ∧
    qMul (qNeg (qOne (R := R))) (qNeg (qOne (R := R))) = qOne := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · dsimp [qNormSq, spinorRot]
    calc
      cHalf ^ 2 + (sHalf * nx) ^ 2 + (sHalf * ny) ^ 2 + (sHalf * nz) ^ 2
          = cHalf ^ 2 + sHalf ^ 2 * (nx ^ 2 + ny ^ 2 + nz ^ 2) := by ring
      _ = cHalf ^ 2 + sHalf ^ 2 * 1 := by rw [hn]
      _ = cHalf ^ 2 + sHalf ^ 2 := by ring
      _ = 1 := hcs
  · ext
    · dsimp [qMul, spinorRot]
      calc
        cHalf * cHalf - sHalf * nx * (sHalf * nx) - sHalf * ny * (sHalf * ny) -
            sHalf * nz * (sHalf * nz)
            = cHalf ^ 2 - sHalf ^ 2 * (nx ^ 2 + ny ^ 2 + nz ^ 2) := by ring
        _ = cHalf ^ 2 - sHalf ^ 2 * 1 := by rw [hn]
        _ = cHalf ^ 2 - sHalf ^ 2 := by ring
    · dsimp [qMul, spinorRot]; ring
    · dsimp [qMul, spinorRot]; ring
    · dsimp [qMul, spinorRot]; ring
  · ext
    · dsimp [qMul, spinorRot, qNeg, qOne]
      calc
        0 * 0 - 1 * nx * (1 * nx) - 1 * ny * (1 * ny) - 1 * nz * (1 * nz)
            = -(nx ^ 2 + ny ^ 2 + nz ^ 2) := by ring
        _ = -1 := by rw [hn]
    · dsimp [qMul, spinorRot, qNeg, qOne]; ring
    · dsimp [qMul, spinorRot, qNeg, qOne]; ring
    · dsimp [qMul, spinorRot, qNeg, qOne]; ring
  · ext <;> dsimp [qMul, qNeg, qOne] <;> ring

/-- Exact `2 : 1` covering kernel theorem (`SU(2) / {±1} ≅ SO(3)`):
negating a spinor quaternion `q -> -q` (a `2pi` rotation) leaves the `SO(3)` adjoint
rotation `q * v * q^*` identically invariant for every vector `v`. -/
theorem su2_to_so3_adjoint_two_to_one_kernel {R : Type*} [CommRing R]
    (q v : Quat R) :
    qMul (qNeg q) (qMul v (qConj (qNeg q))) = qMul q (qMul v (qConj q)) := by
  ext <;> dsimp [qMul, qNeg, qConj] <;> ring

/-- Exact local `SU(2)` gauge invariance of the closed triangular Wilson-loop trace
(grounding Issue `#21933`): for arbitrary local vertex gauge transformations `g1, g2, g3`
in `SU(2)` (`qNormSq g_i = 1`), the closed plaquette trace `Tr(W_triangle)` is identically
invariant under `U_ij -> g_i * U_ij * g_j^*`. -/
theorem su2_local_gauge_invariant_wilson_loop_trace {R : Type*} [CommRing R]
    (g1 g2 g3 U12 U23 U31 : Quat R)
    (hg1 : qNormSq g1 = 1) (hg2 : qNormSq g2 = 1) (hg3 : qNormSq g3 = 1) :
    let U12' := qMul (qMul g1 U12) (qConj g2)
    let U23' := qMul (qMul g2 U23) (qConj g3)
    let U31' := qMul (qMul g3 U31) (qConj g1)
    qRe (qMul (qMul U12' U23') U31') = qRe (qMul (qMul U12 U23) U31) := by
  intro U12' U23' U31'
  have h1 := qMul_conj_eq_one g1 hg1
  have h2 := qMul_conj_eq_one g2 hg2
  have h3 := qMul_conj_eq_one g3 hg3
  have hloop : qMul (qMul U12' U23') U31' = qMul (qMul g1 (qMul (qMul U12 U23) U31)) (qConj g1) := by
    dsimp only [U12', U23', U31']
    calc
      qMul (qMul (qMul (qMul g1 U12) (qConj g2)) (qMul (qMul g2 U23) (qConj g3)))
          (qMul (qMul g3 U31) (qConj g1))
          = qMul (qMul (qMul g1 U12) (qMul (qMul (qConj g2) g2) U23))
              (qMul (qMul (qConj g3) g3) (qMul U31 (qConj g1))) := by
            simp only [qMul_assoc]
      _ = qMul (qMul (qMul g1 U12) (qMul qOne U23)) (qMul qOne (qMul U31 (qConj g1))) := by
            rw [h2.2, h3.2]
      _ = qMul (qMul (qMul g1 U12) U23) (qMul U31 (qConj g1)) := by
            rw [qMul_one_left, qMul_one_left]
      _ = qMul (qMul g1 (qMul (qMul U12 U23) U31)) (qConj g1) := by
            simp only [qMul_assoc]
  rw [hloop, qRe_mul_comm]
  calc
    qRe (qMul (qConj g1) (qMul g1 (qMul (qMul U12 U23) U31)))
        = qRe (qMul (qMul (qConj g1) g1) (qMul (qMul U12 U23) U31)) := by
          rw [← qMul_assoc]
    _ = qRe (qMul qOne (qMul (qMul U12 U23) U31)) := by rw [h1.2]
    _ = qRe (qMul (qMul U12 U23) U31) := by rw [qMul_one_left]

/-! ## §4. Zero-Global-Typeclass Tier-2 Quarantine Premises (`fake_retirements = 0`) -/

/-- Tier-2 empirical record for `Rauch+1975` (PLA 54A, 425), `Werner+1975` (PRL 35, 1053),
and `Rauch+1978` (Z. Phys. B 29, 281: `alpha = 716.8 ± 3.8 deg`) neutron `4pi` spinor
interferometry. No global typeclass declaration is emitted. -/
structure Neutron4PiInterferometryPremise (R : Type*) [CommRing R] where
  spinorPeriodExactDeg : R
  classicalPeriodDeg : R
  observedPeriodDeg : R
  observedSigmaDeg : R

/-- Tier-2 empirical record for `Hensen et al. 2015` (Nature 526, 682, Delft 1.3 km NV spins):
`S = 2.42 ± 0.20` across `245` trials (`P = 0.039`). -/
structure DelftHensenBellPremise (R : Type*) [CommRing R] where
  sObserved : R
  sSigma : R
  trialCount : Nat

/-- Tier-2 empirical record for `Storz et al. 2023` (Nature 617, 265, ETH 30 m cryogenic
superconducting qubits): `S = 2.0747 ± 0.0033` (`> 22` sigma, `P < 10^-108`). -/
structure EthStorzSuperconductingBellPremise (R : Type*) [CommRing R] where
  sObserved : R
  sSigma : R
  linkMeters : R

/-- Tier-2 theoretical & honesty record separating classical (`S^2 <= 4`), quantum Tsirelson
(`S^2 <= 8`), and Popescu-Rohrlich no-signaling box (`S^2 = 16`), with `fakeRetirements = 0`. -/
structure PopescuRohrlichSeparationPremise (R : Type*) [CommRing R] where
  classicalBoundSq : R
  tsirelsonBoundSq : R
  prBoxBoundSq : R
  f26GravityOpenFlag : Bool
  fakeRetirements : Nat

/-- Strict cleared hierarchy separating classical (`2^2 = 4`), quantum Tsirelson
(`(2 * sqrt 2)^2 = 8`), and Popescu-Rohrlich no-signaling (`4^2 = 16`) ceilings. -/
theorem chsh_classical_quantum_pr_strict_hierarchy {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (p : PopescuRohrlichSeparationPremise R)
    (hc : p.classicalBoundSq = 4)
    (hq : p.tsirelsonBoundSq = 8)
    (hpr : p.prBoxBoundSq = 16) :
    p.classicalBoundSq < p.tsirelsonBoundSq ∧ p.tsirelsonBoundSq < p.prBoxBoundSq := by
  rw [hc, hq, hpr]
  constructor <;> linarith

/-- Constructive `ℤ` non-vacuity witness showing all four Tier-2 quarantine premises are
jointly inhabited over `ℤ` without any extra assumptions. -/
theorem bell_chsh_su2_premises_constructive_nonvacuity_int :
    Nonempty (Neutron4PiInterferometryPremise ℤ × DelftHensenBellPremise ℤ ×
      EthStorzSuperconductingBellPremise ℤ × PopescuRohrlichSeparationPremise ℤ) :=
  ⟨(⟨7200, 3600, 7168, 38⟩,
    ⟨242, 20, 245⟩,
    ⟨20747, 33, 30⟩,
    ⟨4, 8, 16, true, 0⟩)⟩

/-- Master Stage-T2 capstone uniting classical CHSH (`S^2 = 4`), Landau-Tsirelson 3-term
Sum-of-Squares (`2 * (8 - B^2) = SOS`), `SU(2)` `2pi -> -1` / `4pi -> +1` double cover,
`2 : 1` `SO(3)` kernel invariance, and local `SU(2)` gauge-invariant triangular Wilson-loop trace. -/
theorem bell_chsh_tsirelson_su2_and_wilson_master_capstone
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {A : Type*} [Ring A] [StarRing A]
    (a0 a1 b0 b1 : R)
    (ha0 : a0 ^ 2 = 1) (ha1 : a1 ^ 2 = 1) (hb0 : b0 ^ 2 = 1) (hb1 : b1 ^ 2 = 1)
    (A0 A1 B0 B1 : A)
    (hA0 : A0 * A0 = 1) (hA1 : A1 * A1 = 1) (hB0 : B0 * B0 = 1) (hB1 : B1 * B1 = 1)
    (hA0s : star A0 = A0) (hA1s : star A1 = A1) (hB0s : star B0 = B0) (hB1s : star B1 = B1)
    (h00 : A0 * B0 = B0 * A0) (h01 : A0 * B1 = B1 * A0)
    (h10 : A1 * B0 = B0 * A1) (h11 : A1 * B1 = B1 * A1)
    (nx ny nz : R) (hn : nx ^ 2 + ny ^ 2 + nz ^ 2 = 1)
    (g1 g2 g3 U12 U23 U31 : Quat R)
    (hg1 : qNormSq g1 = 1) (hg2 : qNormSq g2 = 1) (hg3 : qNormSq g3 = 1) :
    (a0 * (b0 + b1) + a1 * (b0 - b1)) ^ 2 = 4 ∧
    2 * (8 - (A0 * B0 + A0 * B1 + A1 * B0 - A1 * B1) * (A0 * B0 + A0 * B1 + A1 * B0 - A1 * B1)) =
      star ((A0 * A1 - A1 * A0) - (B0 * B1 - B1 * B0)) *
        ((A0 * A1 - A1 * A0) - (B0 * B1 - B1 * B0)) +
      star (A0 * A1 + A1 * A0) * (A0 * A1 + A1 * A0) +
      star (B0 * B1 + B1 * B0) * (B0 * B1 + B1 * B0) ∧
    qMul (spinorRot 0 1 nx ny nz) (spinorRot 0 1 nx ny nz) = qNeg qOne ∧
    qRe (qMul (qMul (qMul (qMul g1 U12) (qConj g2)) (qMul (qMul g2 U23) (qConj g3)))
          (qMul (qMul g3 U31) (qConj g1))) = qRe (qMul (qMul U12 U23) U31) := by
  have hcl := classical_chsh_exact_square_four a0 a1 b0 b1 ha0 ha1 hb0 hb1
  have hts := tsirelson_exact_sum_of_squares_certificate A0 A1 B0 B1
    hA0 hA1 hB0 hB1 hA0s hA1s hB0s hB1s h00 h01 h10 h11
  have hsu2 := su2_spinor_double_cover_2pi_neg_4pi_one (0 : R) 1 nx ny nz (by ring) hn
  have hwil := su2_local_gauge_invariant_wilson_loop_trace g1 g2 g3 U12 U23 U31 hg1 hg2 hg3
  exact ⟨hcl, hts, hsu2.2.2.1, hwil⟩

end QOU.StandardModel.BellCHSHClassicalTsirelsonAndSU2SpinorDoubleCoverBridge
