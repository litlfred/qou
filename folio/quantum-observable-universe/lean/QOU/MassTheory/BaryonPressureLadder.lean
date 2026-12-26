import QOU.MassTheory.GammaGammaStageLadderAlg

/-!
# Baryon emergence in the quantum pressure, and the baryon-number recurrence

Exploratory audit `docs/audits/2026-12-15-baryon-pressure-ladder.md` (preregistered).
No measured value appears.

1. **Pressure form.** With `P = q + q⁻¹ − 2` (the negative of the quantum-pressure bulk
   factor `qPressureBulkL`), `(q − q⁻¹)² = P(P + 4)` over any commutative ring with
   `q · qi = 1`. So every confinement edge in `x = h²` is an edge in `P`.
2. **Baryon-number recurrence.** If `M² = tM − 1` in an `R`-algebra, then
   `(M³)² = (t³ − 3t)M³ − 1`. With `t = −1 − x`, `t³ − 3t = 2 − 3x² − x³`, so the nucleon
   word `W = V³` satisfies its own Chebyshev recurrence in the baryon number.
3. **Elliptic exactly below φ.** `2 − c = x²(x + 3)` and `c + 2 = (1 − x)(x + 2)²`, so for
   `x > 0` (that is `q > 1`) one has `−2 < c < 2` iff `x < 1` (that is `q < φ`).
4. **Nucleon multiples.** On the Hoefsmit block, reading 3 for `V^{3m}` is
   `0 ≤ C_m(2 − 3x² − x³)`, by `C_{3m} = C_m ∘ C_3`.

The coherence count `⌊π/(6δ)⌋` of the audit is the angle form of item 4 and is not
formalised here (it needs `arccos`).
-/

namespace QOU.Mass.BaryonPressureLadder

open QOU.Mass.GammaGammaWordSelection
open QOU.Mass.GammaGammaSelectorH3
open QOU.Mass.GammaGammaFrobeniusSelection
open QOU.Mass.GammaGammaNucleonThreshold
open QOU.Mass.GammaGammaStageLadder
open Polynomial

/-! ### 1. Pressure form -/

section CommRing

variable {R : Type*} [CommRing R]

/-- `h² = P(P + 4)` with `P = δ − 2`, on the vacuum ring: for `δ = [2]` and any `h` with
`h² = δ² − 4`. At `δ = q + q⁻¹`, `h = q − q⁻¹` (`q · qi = 1`) this is
`(q − q⁻¹)² = P(P + 4)`; no chiral root is needed. -/
theorem h_sq_eq_pressure (δ h : R) (hh : h ^ 2 = δ ^ 2 - 4) :
    h ^ 2 = (δ - 2) * ((δ - 2) + 4) := by
  linear_combination hh

/-- The quantum pressure is a perfect square over `q`: `q · P = (q − 1)²`. -/
theorem q_mul_pressure (q qi : R) (h : q * qi = 1) :
    q * (q + qi - 2) = (q - 1) ^ 2 := by
  linear_combination h

/-- `t³ − 3t` at `t = −1 − x` is `2 − 3x² − x³ = −(1 + x)(x² + 2x − 2)`. -/
theorem chi3_eq (x : R) :
    (-1 - x) ^ 3 - 3 * (-1 - x) = 2 - 3 * x ^ 2 - x ^ 3 ∧
      2 - 3 * x ^ 2 - x ^ 3 = -(1 + x) * (x ^ 2 + 2 * x - 2) := by
  constructor <;> ring

/-- `2 − c = x²(x + 3)` and `c + 2 = (1 − x)(x + 2)²` for `c = 2 − 3x² − x³`. -/
theorem chi3_factor (x : R) :
    2 - (2 - 3 * x ^ 2 - x ^ 3) = x ^ 2 * (x + 3) ∧
      (2 - 3 * x ^ 2 - x ^ 3) + 2 = (1 - x) * (x + 2) ^ 2 := by
  constructor <;> ring

end CommRing

/-! ### 2. Baryon-number recurrence -/

section Algebra

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The polynomial identity behind the recurrence:
`X⁶ − (t³ − 3t)X³ + 1 = (X² − tX + 1)(X⁴ + tX³ + (t² − 1)X² + tX + 1)`. -/
theorem sextic_factor (t : R) :
    (X ^ 6 - Polynomial.C (t ^ 3 - 3 * t) * X ^ 3 + 1 : R[X]) =
      (X ^ 2 - Polynomial.C t * X + 1) *
        (X ^ 4 + Polynomial.C t * X ^ 3 + Polynomial.C (t ^ 2 - 1) * X ^ 2 +
          Polynomial.C t * X + 1) := by
  simp only [map_sub, map_pow, map_mul, map_ofNat, map_one]
  ring

/-- If `M² = tM − 1`, then `(M³)² = (t³ − 3t)M³ − 1`. -/
theorem cube_sq_eq (M : A) (t : R) (hM : M * M = t • M - 1) :
    M ^ 3 * M ^ 3 = (t ^ 3 - 3 * t) • M ^ 3 - 1 := by
  have hq : aeval M (X ^ 2 - Polynomial.C t * X + 1 : R[X]) = 0 := by
    rw [map_add, map_sub, map_mul, aeval_C, map_pow, aeval_X, map_one, sq, hM,
      Algebra.smul_def]
    abel
  have h6 := congrArg (aeval M) (sextic_factor (R := R) t)
  rw [map_mul, hq, zero_mul, map_add, map_sub, map_mul, aeval_C, map_one] at h6
  simp only [map_pow, aeval_X] at h6
  rw [Algebra.smul_def, ← pow_add, show (3 : ℕ) + 3 = 6 from rfl, ← sub_eq_zero, ← h6]
  abel

end Algebra

/-! ### 3. Elliptic exactly below the golden threshold -/

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- For `x > 0`: `c = 2 − 3x² − x³` lies strictly between `−2` and `2` iff `x < 1`. -/
theorem chi3_elliptic_iff {x : R} (hx : 0 < x) :
    (-2 < 2 - 3 * x ^ 2 - x ^ 3 ∧ 2 - 3 * x ^ 2 - x ^ 3 < 2) ↔ x < 1 := by
  obtain ⟨h1, h2⟩ := chi3_factor x
  have hx2 : 0 < x ^ 2 * (x + 3) := by positivity
  have hsq : 0 < (x + 2) ^ 2 := by positivity
  constructor
  · rintro ⟨hlo, -⟩
    have : 0 < (1 - x) * (x + 2) ^ 2 := by linarith
    by_contra hge
    push_neg at hge
    have : (1 - x) * (x + 2) ^ 2 ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg (by linarith) hsq.le
    linarith
  · intro hlt
    refine ⟨?_, by linarith⟩
    have : 0 < (1 - x) * (x + 2) ^ 2 := mul_pos (by linarith) hsq
    linarith

end Ordered

/-! ### 4. Nucleon multiples on the Hoefsmit block -/

/-- Reading 3 for `V^{3m}` is `0 ≤ C_m(2 − 3h⁴ − h⁶)`: the baryon-number recurrence
decides every nucleon multiple. -/
theorem nucleonMultiple_feasible_iff {q b : ℝ} (hq1 : 1 < q) (hbr : HoefsmitRoot q b)
    (y : H3Block → ℝ) (hy : 0 < y .std) (m : ℕ) :
    FrobeniusFeasible (hoefsmitH3 q b) y (vertexPow (3 * m)) ↔
      0 ≤ (Chebyshev.C ℝ m).eval (2 - 3 * (hOf q ^ 2) ^ 2 - (hOf q ^ 2) ^ 3) := by
  rw [vertexPow_feasible_iff_chebyshev hq1 hbr y hy (3 * m)]
  have e : ((3 * m : ℕ) : ℤ) = (m : ℤ) * 3 := by push_cast; ring
  rw [e, Chebyshev.C_mul, eval_comp]
  have hC3 : Chebyshev.C ℝ 3 = X ^ 3 - 3 * X := by
    have h := Chebyshev.C_add_two ℝ 1
    norm_num at h
    rw [h, Chebyshev.C_two]
    ring
  have h3 : (Chebyshev.C ℝ 3).eval (-1 - hOf q ^ 2) =
      2 - 3 * (hOf q ^ 2) ^ 2 - (hOf q ^ 2) ^ 3 := by
    rw [hC3]
    simp only [eval_sub, eval_pow, eval_mul, eval_X, eval_ofNat]
    ring
  rw [h3]

end QOU.Mass.BaryonPressureLadder
