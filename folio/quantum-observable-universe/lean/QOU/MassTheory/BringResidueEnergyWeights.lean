import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The residue dependence of the Bring energy: the two algebraic facts

Two facts behind `QOU.Transcendental.BraidKnotOctonion.BringResidueEnergy`, neither of which
uses a real power, a cosine or a logarithm:

* `six_pairs_full_twist`: the six fibre pairs in the torsion class make one full negative
  twist, `6·(2ℓ) = −2` at `ℓ = −1/6` (a statement over `ℚ`).
* `chiral_factor_pos_conventionD`: under convention D the second factor of the chiral split,
  `w_S − c·w_A = (q⁴ + (1 − c)q² + 1)/(q² + 1)²`, is positive for every `c ≤ 1`. Stated over an
  ordered commutative ring with an inverse witness `u` of `(q² + 1)²` in place of the division;
  over `ℝ` take `u = ((q² + 1)²)⁻¹`.

Moved out of `QOU/Transcendental/BraidKnotOctonion/BringResidueEnergy.lean` (strangler
ratchet `transcendental-per-theorem`); the names and namespace are unchanged.
-/

namespace QOU.MassTheory.BringResidueEnergy

/-- **Six fibre pairs make one full negative twist**: `e·ℓ = 6·(−1/6) = −1`, i.e. `6·(2ℓ) = −2`. -/
theorem six_pairs_full_twist : (6 : ℚ) * (2 * (-1 / 6)) = -2 := by norm_num

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Under convention D the second factor is positive** for every `c ≤ 1`:
with `u = 1/(q² + 1)²`, `w_S − c w_A = (q⁴ + q² + 1)u − c·(q²u) = (q⁴ + (1 − c)q² + 1)u > 0`. -/
theorem chiral_factor_pos_conventionD (q c u : R) (hu : (q ^ 2 + 1) ^ 2 * u = 1) (hc : c ≤ 1) :
    0 < (q ^ 4 + q ^ 2 + 1) * u - c * (q ^ 2 * u) := by
  have hd : 0 < (q ^ 2 + 1) ^ 2 := by positivity
  have hu0 : 0 < u := pos_of_mul_pos_right (by rw [hu]; exact one_pos) hd.le
  have hn : 0 < q ^ 4 + (1 - c) * q ^ 2 + 1 := by nlinarith [sq_nonneg (q ^ 2), sq_nonneg q]
  have heq : (q ^ 4 + q ^ 2 + 1) * u - c * (q ^ 2 * u) = (q ^ 4 + (1 - c) * q ^ 2 + 1) * u := by
    ring
  rw [heq]
  exact mul_pos hn hu0

end QOU.MassTheory.BringResidueEnergy
