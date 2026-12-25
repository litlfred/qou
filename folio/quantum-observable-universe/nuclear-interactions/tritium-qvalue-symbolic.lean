import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# `prop:tritium-qvalue-symbolic` — ring-first closed form

Sibling Lean file for [`prop:tritium-qvalue-symbolic`](tritium-qvalue-symbolic.md).

The branching factorisation at `(Z, N) = (1, 2)` gives the configuration sum
`Σ = a · b · (a − b)` with channel sums `a = −(q² − 1)/(2q)` and
`b = −3(q² − 1)(q² + 1)²/(4q³)`, and the modelling input `Q = Σ · m_e`.
Here the channel sums enter with their denominators cleared,

  `2q · a = −(q² − 1)`,   `4q³ · b = −3(q² − 1)(q² + 1)²`,

over any commutative ring, and the closed form is derived as

  `32 q⁷ · Q = 3 m_e (q² − 1)³ (q² + 1)² (3q⁴ + 4q² + 3)`,

which over a field with `q ≠ 0` is the stated
`Q = 3(q² − 1)³(q² + 1)²(3q⁴ + 4q² + 3) m_e / (32 q⁷)`.

The sign claim of the proof (every factor positive for `q > 1`, so `Q > 0`)
is a separate lemma over a strictly ordered commutative ring: `a < 0`,
`b < 0`, `a − b > 0`, hence `a · b · (a − b) > 0`.

The older field-based form is `QOU.ParticleInteractions.tritium_qvalue_symbolic`
in `lean/QOU/Confinement/tritium_qvalue_symbolic.lean` (over `ℝ`, `field_simp`,
with the inputs carried as a class); it is kept and not edited here.

-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/tritium-qvalue-symbolic.md
-/

set_option autoImplicit false

namespace QOU.Nuclear.TritiumQvalueSymbolic

/-- Step 2 of the proof, cleared: `4q³ (a − b) = (q² − 1)(3q⁴ + 4q² + 3)`. -/
theorem tritium_channel_difference_cleared {R : Type*} [CommRing R] (q a b : R)
    (ha : 2 * q * a = -(q ^ 2 - 1))
    (hb : 4 * q ^ 3 * b = -(3 * (q ^ 2 - 1) * (q ^ 2 + 1) ^ 2)) :
    4 * q ^ 3 * (a - b) = (q ^ 2 - 1) * (3 * q ^ 4 + 4 * q ^ 2 + 3) := by
  linear_combination (2 * q ^ 2) * ha - hb

/-- **Proposition `prop:tritium-qvalue-symbolic`, ring form.** Over any
    commutative ring, from the cleared channel sums and `Q = a b (a − b) m_e`,

      `32 q⁷ · Q = 3 m_e (q² − 1)³ (q² + 1)² (3q⁴ + 4q² + 3)`. -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/tritium-qvalue-symbolic.md
theorem tritium_qvalue_cleared {R : Type*} [CommRing R] (q a b m_e Q : R)
    (ha : 2 * q * a = -(q ^ 2 - 1))
    (hb : 4 * q ^ 3 * b = -(3 * (q ^ 2 - 1) * (q ^ 2 + 1) ^ 2))
    (hQ : Q = a * b * (a - b) * m_e) :
    32 * q ^ 7 * Q
      = 3 * m_e * (q ^ 2 - 1) ^ 3 * (q ^ 2 + 1) ^ 2 * (3 * q ^ 4 + 4 * q ^ 2 + 3) := by
  have hd := tritium_channel_difference_cleared q a b ha hb
  have e : 32 * q ^ 7 * Q = (2 * q * a) * (4 * q ^ 3 * b) * (4 * q ^ 3 * (a - b)) * m_e := by
    rw [hQ]; ring
  rw [e, ha, hb, hd]
  ring

/-- **Sign of the configuration sum.** Over a strictly ordered commutative
    ring, for `q > 1` the cleared channel sums force `a < 0`, `b < 0`,
    `a − b > 0`, and hence `a · b · (a − b) > 0`. -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/tritium-qvalue-symbolic.md
theorem tritium_config_sum_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q a b : R) (hq : 1 < q)
    (ha : 2 * q * a = -(q ^ 2 - 1))
    (hb : 4 * q ^ 3 * b = -(3 * (q ^ 2 - 1) * (q ^ 2 + 1) ^ 2)) :
    a < 0 ∧ b < 0 ∧ 0 < a - b ∧ 0 < a * b * (a - b) := by
  have hq0 : 0 < q := by linarith
  have hq21 : 0 < q ^ 2 - 1 := by nlinarith
  have hq3 : 0 < q ^ 3 := by positivity
  have hd := tritium_channel_difference_cleared q a b ha hb
  have haneg : a < 0 := by
    by_contra hge; push_neg at hge
    have : 0 ≤ 2 * q * a := mul_nonneg (by positivity) hge
    linarith
  have hbneg : b < 0 := by
    by_contra hge; push_neg at hge
    have : 0 ≤ 4 * q ^ 3 * b := mul_nonneg (by positivity) hge
    have : 0 < 3 * (q ^ 2 - 1) * (q ^ 2 + 1) ^ 2 := by positivity
    linarith
  have hdpos : 0 < a - b := by
    by_contra hle; push_neg at hle
    have : 4 * q ^ 3 * (a - b) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by positivity) hle
    have : 0 < (q ^ 2 - 1) * (3 * q ^ 4 + 4 * q ^ 2 + 3) := by positivity
    linarith
  refine ⟨haneg, hbneg, hdpos, ?_⟩
  exact mul_pos (mul_pos_of_neg_of_neg haneg hbneg) hdpos

/-- With `m_e > 0`, the predicted `Q`-value is positive for `q > 1`. -/
theorem tritium_qvalue_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q a b m_e Q : R) (hq : 1 < q) (hme : 0 < m_e)
    (ha : 2 * q * a = -(q ^ 2 - 1))
    (hb : 4 * q ^ 3 * b = -(3 * (q ^ 2 - 1) * (q ^ 2 + 1) ^ 2))
    (hQ : Q = a * b * (a - b) * m_e) : 0 < Q := by
  rw [hQ]; exact mul_pos (tritium_config_sum_pos q a b hq ha hb).2.2.2 hme

/-- **Package for `prop:tritium-qvalue-symbolic`**: the cleared closed form
    (any commutative ring) and, for `q > 1` and `m_e > 0`, positivity of
    `Q` (strictly ordered commutative ring). -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/tritium-qvalue-symbolic.md
theorem tritium_qvalue_symbolic_package {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (q a b m_e Q : R) (hq : 1 < q) (hme : 0 < m_e)
    (ha : 2 * q * a = -(q ^ 2 - 1))
    (hb : 4 * q ^ 3 * b = -(3 * (q ^ 2 - 1) * (q ^ 2 + 1) ^ 2))
    (hQ : Q = a * b * (a - b) * m_e) :
    32 * q ^ 7 * Q
        = 3 * m_e * (q ^ 2 - 1) ^ 3 * (q ^ 2 + 1) ^ 2 * (3 * q ^ 4 + 4 * q ^ 2 + 3) ∧
      0 < Q :=
  ⟨tritium_qvalue_cleared q a b m_e Q ha hb hQ, tritium_qvalue_pos q a b m_e Q hq hme ha hb hQ⟩

end QOU.Nuclear.TritiumQvalueSymbolic
