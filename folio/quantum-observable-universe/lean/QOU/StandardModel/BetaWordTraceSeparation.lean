/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Trace & Operator Separation of `w_{γγ} = (σ₁ σ₂⁻¹)³` vs `Δ^{2k} w_β = (σ₁ σ₂)^{5 + 3k}` on `I = 1/2`

Closes the trace and matrix-element loophole noted in PR `#18846` over arbitrary commutative
and strictly ordered commutative rings (`[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]`,
zero `ℝ`/`ℂ`, zero `[Field]`, zero `Matrix`, zero `sorry`, zero empirical literals):

Working in the 2-dimensional Specht `(2, 1)` (`I = 1/2` nucleon isospin) representation of
the Convention-D Hecke algebra `H₃(q)` (`σᵢ² = (q - q⁻¹) σᵢ + 1`, encoded division-free via
4-tuples `Mat2 R := R × R × R × R` and reciprocal pair `q * qi = 1`):

1. **Hecke & Braid Verification (`sigma1_hecke`, `sigma2_hecke`, `braid_relation`,
   `sigma2_mul_inv`):** verifies `σ₁`, `σ₂`, `σ₂⁻¹` satisfy the Convention-D Hecke and braid
   relations over every `[CommRing R]`.
2. **Central Full-Twist Triviality on `(2, 1)` (`fullTwist_eq_eye2`, `fullTwistPow_eq_eye2`):**
   proves `Δ² = (σ₁ σ₂)³ = I₂` on the `(2, 1)` representation, so `Δ^{2k} w_β = w_β` for every
   `k : ℕ`, with closed form `w_β = (-1, -q, qi, 0)` and constant trace `tr(Δ^{2k} w_β) = -1`.
3. **Exact Sum-of-Squares Determinant Identity (`det_Ihalf_eq_laurent`,
   `det_Ihalf_sum_of_squares`):** proves over every `[CommRing R]` with `q * qi = 1`:
   `det(w_{γγ} - Δ^{2k} w_β) = q⁴ - q² + 3 - qi² + qi⁴`, and
   `4 * det(w_{γγ} - Δ^{2k} w_β) = (2 * (q² + qi²) - 1)² + 3`.
4. **Unconditional Positivity & Trivial Kernel (`det_Ihalf_pos`,
   `ker_wGammaGamma_sub_twist_wBeta_trivial`):** over every strictly ordered commutative ring
   (including `ℚ` and `ℝ`), `0 < det(w_{γγ} - Δ^{2k} w_β)` for every unit `q` and every `k : ℕ`,
   so no nonzero `I = 1/2` nucleon state satisfies `w_{γγ} v = (Δ^{2k} w_β) v`.

-- Ref: [jones1987] V. F. R. Jones, Hecke algebra representations of braid groups and link polynomials, Ann. of Math. 126 (1987) 335–388.
-/

set_option autoImplicit false

namespace QOU.StandardModel.BetaWordTraceSeparation

section RingAlgebra

variable {R : Type*} [CommRing R]

/-- Division-free `2 × 2` matrix over `R`, encoded as `(a, b, c, d)` for `[[a, b], [c, d]]`. -/
abbrev Mat2 (R : Type*) := R × R × R × R

/-- `2 × 2` identity matrix. -/
def eye2 : Mat2 R := (1, 0, 0, 1)

/-- `2 × 2` matrix multiplication. -/
def mm (A B : Mat2 R) : Mat2 R :=
  (A.1 * B.1 + A.2.1 * B.2.2.1,
   A.1 * B.2.1 + A.2.1 * B.2.2.2,
   A.2.2.1 * B.1 + A.2.2.2 * B.2.2.1,
   A.2.2.1 * B.2.1 + A.2.2.2 * B.2.2.2)

/-- `2 × 2` matrix addition. -/
def madd (A B : Mat2 R) : Mat2 R :=
  (A.1 + B.1, A.2.1 + B.2.1, A.2.2.1 + B.2.2.1, A.2.2.2 + B.2.2.2)

/-- `2 × 2` matrix subtraction. -/
def msub (A B : Mat2 R) : Mat2 R :=
  (A.1 - B.1, A.2.1 - B.2.1, A.2.2.1 - B.2.2.1, A.2.2.2 - B.2.2.2)

/-- Scalar multiplication on `2 × 2` matrices. -/
def msmul (c : R) (A : Mat2 R) : Mat2 R :=
  (c * A.1, c * A.2.1, c * A.2.2.1, c * A.2.2.2)

/-- Natural-number matrix power `A ^ k`. -/
def mpow (A : Mat2 R) : ℕ → Mat2 R
  | 0 => eye2
  | k + 1 => mm (mpow A k) A

/-- `2 × 2` trace `a + d`. -/
def tr2 (A : Mat2 R) : R := A.1 + A.2.2.2

/-- `2 × 2` determinant `a d - b c`. -/
def det2 (A : Mat2 R) : R := A.1 * A.2.2.2 - A.2.1 * A.2.2.1

/-- Matrix-vector action on `R × R`. -/
def mvec (A : Mat2 R) (v : R × R) : R × R :=
  (A.1 * v.1 + A.2.1 * v.2, A.2.2.1 * v.1 + A.2.2.2 * v.2)

theorem mm_eye2_left (A : Mat2 R) : mm eye2 A = A := by
  rcases A with ⟨a, b, c, d⟩
  simp only [mm, eye2, Prod.mk.injEq]
  exact ⟨by ring, by ring, by ring, by ring⟩

theorem mm_eye2_right (A : Mat2 R) : mm A eye2 = A := by
  rcases A with ⟨a, b, c, d⟩
  simp only [mm, eye2, Prod.mk.injEq]
  exact ⟨by ring, by ring, by ring, by ring⟩

/-- Specht `(2, 1)` generator `σ₁ = [[q, 1], [0, -q⁻¹]]`. -/
def sigma1 (q qi : R) : Mat2 R := (q, 1, 0, -qi)

/-- Specht `(2, 1)` generator `σ₂ = [[-q⁻¹, 0], [1, q]]`. -/
def sigma2 (q qi : R) : Mat2 R := (-qi, 0, 1, q)

/-- Inverse generator `σ₂⁻¹ = σ₂ - (q - q⁻¹) I = [[-q, 0], [1, q⁻¹]]`. -/
def sigma2Inv (q qi : R) : Mat2 R := (-q, 0, 1, qi)

/-- Central full twist `Δ² = (σ₁ σ₂)³` on `(2, 1)`. -/
def fullTwist (q qi : R) : Mat2 R :=
  let s12 := mm (sigma1 q qi) (sigma2 q qi)
  mm (mm s12 s12) s12

/-- Paper `def:beta-decay-skein` word `w_β = (σ₁ σ₂)⁵` on `(2, 1)`. -/
def wBeta (q qi : R) : Mat2 R :=
  let s12 := mm (sigma1 q qi) (sigma2 q qi)
  mm (mm (fullTwist q qi) s12) s12

/-- `γγ` / Borromean word `w_{γγ} = (σ₁ σ₂⁻¹)³` on `(2, 1)`. -/
def wGammaGamma (q qi : R) : Mat2 R :=
  let p := mm (sigma1 q qi) (sigma2Inv q qi)
  mm (mm p p) p

/-- Closed-form matrix of `w_{γγ}` on `(2, 1)`. -/
def wGammaGammaClosed (q qi : R) : Mat2 R :=
  (-q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 3 - 2 * qi ^ 2 + qi ^ 4,
   q ^ 3 - 2 * q + 2 * qi - 2 * qi ^ 3 + qi ^ 5,
   -q ^ 3 + 2 * q - 2 * qi + 2 * qi ^ 3 - qi ^ 5,
   1 - qi ^ 2 + 2 * qi ^ 4 - qi ^ 6)

/-- Closed-form matrix of `w_β` on `(2, 1)`. -/
def wBetaClosed (q qi : R) : Mat2 R := (-1, -q, qi, 0)

theorem sigma1_hecke {q qi : R} (hq : q * qi = 1) :
    mm (sigma1 q qi) (sigma1 q qi) = madd (msmul (q - qi) (sigma1 q qi)) eye2 := by
  simp only [mm, madd, msmul, sigma1, eye2, Prod.mk.injEq]
  refine ⟨by linear_combination hq, by ring, by ring, by linear_combination hq⟩

theorem sigma2_hecke {q qi : R} (hq : q * qi = 1) :
    mm (sigma2 q qi) (sigma2 q qi) = madd (msmul (q - qi) (sigma2 q qi)) eye2 := by
  simp only [mm, madd, msmul, sigma2, eye2, Prod.mk.injEq]
  refine ⟨by linear_combination hq, by ring, by ring, by linear_combination hq⟩

theorem braid_relation {q qi : R} (hq : q * qi = 1) :
    mm (mm (sigma1 q qi) (sigma2 q qi)) (sigma1 q qi) =
      mm (mm (sigma2 q qi) (sigma1 q qi)) (sigma2 q qi) := by
  simp only [mm, sigma1, sigma2, Prod.mk.injEq]
  refine ⟨by linear_combination (-q - qi) * hq,
          by linear_combination -hq,
          by linear_combination hq,
          by linear_combination (q + qi) * hq⟩

theorem sigma2_mul_inv {q qi : R} (hq : q * qi = 1) :
    mm (sigma2 q qi) (sigma2Inv q qi) = eye2 := by
  simp only [mm, sigma2, sigma2Inv, eye2, Prod.mk.injEq]
  refine ⟨by linear_combination hq, by ring, by ring, by linear_combination hq⟩

theorem sigma2_inv_mul {q qi : R} (hq : q * qi = 1) :
    mm (sigma2Inv q qi) (sigma2 q qi) = eye2 := by
  simp only [mm, sigma2, sigma2Inv, eye2, Prod.mk.injEq]
  refine ⟨by linear_combination hq, by ring, by ring, by linear_combination hq⟩

theorem s1s2_eq {q qi : R} (hq : q * qi = 1) :
    mm (sigma1 q qi) (sigma2 q qi) = (0, q, -qi, -1) := by
  simp only [mm, sigma1, sigma2, Prod.mk.injEq]
  refine ⟨by linear_combination -hq, by ring, by ring, by linear_combination -hq⟩

/-- **Central full twist acts trivially on `(2, 1)` (`I = 1/2`):** `Δ² = (σ₁ σ₂)³ = I₂`. -/
theorem fullTwist_eq_eye2 {q qi : R} (hq : q * qi = 1) :
    fullTwist q qi = eye2 := by
  unfold fullTwist
  rw [s1s2_eq hq]
  simp only [mm, eye2, Prod.mk.injEq]
  refine ⟨by linear_combination hq, by linear_combination -q * hq,
          by linear_combination qi * hq, by linear_combination 2 * hq⟩

/-- Every power `Δ^{2k}` acts as `I₂` on `(2, 1)`. -/
theorem fullTwistPow_eq_eye2 {q qi : R} (hq : q * qi = 1) (k : ℕ) :
    mpow (fullTwist q qi) k = eye2 := by
  induction k with
  | zero => rfl
  | succ k ih =>
    simp only [mpow]
    rw [ih, fullTwist_eq_eye2 hq, mm_eye2_left]

/-- Exact closed form of `w_β = (σ₁ σ₂)⁵` on `(2, 1)`. -/
theorem wBeta_eq {q qi : R} (hq : q * qi = 1) :
    wBeta q qi = wBetaClosed q qi := by
  unfold wBeta
  dsimp only
  rw [fullTwist_eq_eye2 hq, s1s2_eq hq, mm_eye2_left]
  simp only [mm, wBetaClosed, Prod.mk.injEq]
  refine ⟨by linear_combination -hq, by ring, by ring, by linear_combination -hq⟩

/-- `Δ^{2k} w_β = w_β` on `(2, 1)` for every `k : ℕ`. -/
theorem twist_wBeta_eq {q qi : R} (hq : q * qi = 1) (k : ℕ) :
    mm (mpow (fullTwist q qi) k) (wBeta q qi) = wBetaClosed q qi := by
  rw [fullTwistPow_eq_eye2 hq k, mm_eye2_left, wBeta_eq hq]

/-- Constant trace `tr_{(2,1)}(Δ^{2k} w_β) = -1` for every `k : ℕ`. -/
theorem twist_wBeta_trace_eq_neg_one {q qi : R} (hq : q * qi = 1) (k : ℕ) :
    tr2 (mm (mpow (fullTwist q qi) k) (wBeta q qi)) = -1 := by
  rw [twist_wBeta_eq hq k]
  unfold tr2 wBetaClosed
  ring

/-- Exact closed form of `w_{γγ} = (σ₁ σ₂⁻¹)³` on `(2, 1)`. -/
theorem wGammaGamma_eq {q qi : R} (hq : q * qi = 1) :
    wGammaGamma q qi = wGammaGammaClosed q qi := by
  unfold wGammaGamma wGammaGammaClosed
  simp only [mm, sigma1, sigma2Inv, Prod.mk.injEq]
  refine ⟨by linear_combination (2 * q * qi + 2) * hq,
          by linear_combination (q ^ 3 + q * qi ^ 2 - 2 * q + qi) * hq,
          by linear_combination (-q ^ 3 - q * qi ^ 2 + 2 * q - qi) * hq,
          by linear_combination (q * qi + 1) * hq⟩

/-- Exact trace of `w_{γγ}` on `(2, 1)`. -/
theorem wGammaGamma_trace_eq {q qi : R} (hq : q * qi = 1) :
    tr2 (wGammaGamma q qi) =
      -q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 4 - 3 * qi ^ 2 + 3 * qi ^ 4 - qi ^ 6 := by
  rw [wGammaGamma_eq hq]
  unfold tr2 wGammaGammaClosed
  ring

/-- **Exact Laurent determinant on `(2, 1)` for EVERY central twist `Δ^{2k}`:**
`det(w_{γγ} - Δ^{2k} w_β) = q⁴ - q² + 3 - qi² + qi⁴`. -/
theorem det_Ihalf_eq_laurent {q qi : R} (hq : q * qi = 1) (k : ℕ) :
    det2 (msub (wGammaGamma q qi) (mm (mpow (fullTwist q qi) k) (wBeta q qi))) =
      q ^ 4 - q ^ 2 + 3 - qi ^ 2 + qi ^ 4 := by
  rw [wGammaGamma_eq hq, twist_wBeta_eq hq k]
  unfold det2 msub wGammaGammaClosed wBetaClosed
  linear_combination
    (q ^ 5 * qi ^ 5 - 2 * q ^ 5 * qi ^ 3 + q ^ 5 * qi + q ^ 4 * qi ^ 4 - 2 * q ^ 4 * qi ^ 2 +
      q ^ 4 - 3 * q ^ 3 * qi ^ 5 + 7 * q ^ 3 * qi ^ 3 - 5 * q ^ 3 * qi - q ^ 2 * qi ^ 4 +
      3 * q ^ 2 * qi ^ 2 + 3 * q * qi ^ 5 - 7 * q * qi ^ 3 + 6 * q * qi - qi ^ 2 - 1) * hq

/-- **Exact Sum-of-Squares Determinant Identity (`#18846` Trace-Loophole Closure):**
Over any `[CommRing R]` with `q * qi = 1` and any `k : ℕ`,
`4 * det_{I=1/2}(w_{γγ} - Δ^{2k} w_β) = (2 * (q² + qi²) - 1)² + 3`. -/
theorem det_Ihalf_sum_of_squares {q qi : R} (hq : q * qi = 1) (k : ℕ) :
    4 * det2 (msub (wGammaGamma q qi) (mm (mpow (fullTwist q qi) k) (wBeta q qi))) =
      (2 * (q ^ 2 + qi ^ 2) - 1) ^ 2 + 3 := by
  rw [det_Ihalf_eq_laurent hq k]
  linear_combination (-8 * q * qi - 8) * hq

/-- Cramer-rule kernel identity: `mvec A v = (0, 0) → det2 A * v.1 = 0 ∧ det2 A * v.2 = 0`. -/
theorem det2_mul_eq_zero_of_mvec_eq_zero (A : Mat2 R) (v : R × R)
    (hv : mvec A v = (0, 0)) :
    det2 A * v.1 = 0 ∧ det2 A * v.2 = 0 := by
  rcases A with ⟨a, b, c, d⟩
  rcases v with ⟨v1, v2⟩
  simp only [mvec, Prod.mk.injEq] at hv
  obtain ⟨h1, h2⟩ := hv
  unfold det2
  exact ⟨by linear_combination d * h1 - b * h2, by linear_combination -c * h1 + a * h2⟩

end RingAlgebra

section OrderedRingPositivity

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma eq_zero_of_pos_mul_eq_zero {a x : R} (ha : 0 < a) (hax : a * x = 0) : x = 0 := by
  rcases lt_trichotomy x 0 with hx | hx | hx
  · have hneg : a * x < 0 := mul_neg_of_pos_of_neg ha hx
    linarith
  · exact hx
  · have hpos : 0 < a * x := mul_pos ha hx
    linarith

/-- **`4 * det_{I=1/2}(w_{γγ} - Δ^{2k} w_β) ≥ 3 > 0`** over any strictly ordered commutative ring. -/
theorem four_mul_det_Ihalf_pos {q qi : R} (hq : q * qi = 1) (k : ℕ) :
    3 ≤ 4 * det2 (msub (wGammaGamma q qi) (mm (mpow (fullTwist q qi) k) (wBeta q qi))) ∧
      0 < 4 * det2 (msub (wGammaGamma q qi) (mm (mpow (fullTwist q qi) k) (wBeta q qi))) := by
  rw [det_Ihalf_sum_of_squares hq k]
  have hsq : 0 ≤ (2 * (q ^ 2 + qi ^ 2) - 1) ^ 2 := sq_nonneg _
  exact ⟨by linarith, by linarith⟩

/-- **Unconditional Strict Positivity:** `0 < det_{I=1/2}(w_{γγ} - Δ^{2k} w_β)` for every unit `q`
and every `k : ℕ`. -/
theorem det_Ihalf_pos {q qi : R} (hq : q * qi = 1) (k : ℕ) :
    0 < det2 (msub (wGammaGamma q qi) (mm (mpow (fullTwist q qi) k) (wBeta q qi))) := by
  have h4 := (four_mul_det_Ihalf_pos hq k).2
  linarith

/-- **No Nonzero `I = 1/2` Nucleon State Agrees Between `w_{γγ}` and `Δ^{2k} w_β`:**
for every unit `q` in any strictly ordered commutative ring and every `k : ℕ`,
`mvec (w_{γγ} - Δ^{2k} w_β) v = (0, 0) → v = (0, 0)`. -/
theorem ker_wGammaGamma_sub_twist_wBeta_trivial {q qi : R} (hq : q * qi = 1) (k : ℕ)
    (v : R × R)
    (hv : mvec (msub (wGammaGamma q qi) (mm (mpow (fullTwist q qi) k) (wBeta q qi))) v = (0, 0)) :
    v = (0, 0) := by
  have hdet := det_Ihalf_pos hq k
  obtain ⟨h1, h2⟩ := det2_mul_eq_zero_of_mvec_eq_zero _ v hv
  rcases v with ⟨v1, v2⟩
  simp only [Prod.mk.injEq]
  exact ⟨eq_zero_of_pos_mul_eq_zero hdet h1, eq_zero_of_pos_mul_eq_zero hdet h2⟩

end OrderedRingPositivity

end QOU.StandardModel.BetaWordTraceSeparation
