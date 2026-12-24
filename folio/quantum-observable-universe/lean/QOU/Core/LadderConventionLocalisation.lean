import Mathlib.Tactic

/-!
# The D-frame Wedderburn weights of `H₃(q)`: the algebraic half

Algebraic half of `QOU.Transcendental.BraidsAndKnots.LadderConventionLocalisation`
(per-theorem strangler, shard S1-nuclear). Same namespace, so every old name still resolves.

The D-frame weights `y_(2,1)^D = q²/(q²+1)²`, `y_(3)^D = (q⁴+1)/(q²+1)²` over a commutative
ring, with `1/(q²+1)` as `Ring.inverse (q² + 1)` of a unit (over `ℝ`, `q² + 1 > 0`): they are a
normalised trace (`y_(3) + 2 y_(2,1) = 1`), `y_(2,1)^D = 1/[2]_q²`, and they solve the σ and σσ
Markov equations at `z_D = q³/(q²+1)`. The quantum-integer identity `[2]_q² − [3]_q = 1` holds
for a unit `q`. The Hoefsmit coupling `b = √(1 − y_(2,1)^D)` and the tail stay in the
transcendental file.
-/

namespace QOU.BraidKnot

variable {K : Type*} [CommRing K]

/-- D-frame standard-block `(2,1)` Wedderburn weight of `H₃(q)` (S2 PR #5185,
    `gram-radical-exact`): `y_(2,1)^D = q²/(q²+1)²`. At `z_D = q³/(q²+1)` the
    three Markov equations force `y_(1³) = 0` (two-row Temperley–Lieb) and pin
    this value. -/
noncomputable def stdWeightD (q : K) : K := q ^ 2 * Ring.inverse ((q ^ 2 + 1) ^ 2)

/-- D-frame trivial-block `(3)` Wedderburn weight (S2): `y_(3)^D = (q⁴+1)/(q²+1)²`. -/
noncomputable def trivWeightD (q : K) : K := (q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2)

/-- **D-weight normalisation** `y_(3)^D + 2·y_(2,1)^D = 1` (with `y_(1³)^D = 0`):
    the S2 weight vector is a normalised trace on `H₃(q)`. -/
theorem dWeights_normalised (q : K) (hd : IsUnit (q ^ 2 + 1)) :
    trivWeightD q + 2 * stdWeightD q = 1 := by
  unfold trivWeightD stdWeightD
  have e := Ring.mul_inverse_cancel ((q ^ 2 + 1) ^ 2) (hd.pow 2)
  · linear_combination (1) * e

/-- `y_(3)^D = 1 − 2·y_(2,1)^D` (two-row relation). -/
theorem trivWeightD_eq (q : K) (hd : IsUnit (q ^ 2 + 1)) :
    trivWeightD q = 1 - 2 * stdWeightD q := by
  have := dWeights_normalised q hd; linear_combination this

/-- **`y_(2,1)^D = 1/[2]_q²`** — the standard-block weight is the Jones-closure
    value, matching the `(q+q⁻¹)²·y₂₁ = 1` conclusion of
    `QOU.BraidsAndKnots.markovWeights_eq_jones_of_threeRow_eq_zero`. -/
theorem stdWeightD_eq_jones (q : K) (hq : IsUnit q) (hd : IsUnit (q ^ 2 + 1)) :
    stdWeightD q = Ring.inverse ((q + Ring.inverse q) ^ 2) := by
  unfold stdWeightD
  have e1 := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel ((q ^ 2 + 1) ^ 2) (hd.pow 2)
  have h2 : IsUnit (q + Ring.inverse q) := by
    have : q + Ring.inverse q = (q ^ 2 + 1) * Ring.inverse q := by
      linear_combination (-q) * e1
    rw [this]; exact hd.mul hq.ringInverse
  have e3 := Ring.mul_inverse_cancel ((q + Ring.inverse q) ^ 2) (h2.pow 2)
  · linear_combination (Ring.inverse ((q ^ 2 + 1) ^ 2)*Ring.inverse ((q
      + Ring.inverse q) ^ 2)*(2*q^2 + q*Ring.inverse q + 1)) * e1 + (q^4*Ring.inverse ((q ^ 2
      + 1) ^ 2)*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + 2*q^3*Ring.inverse q*Ring.inverse ((q ^ 2 + 1) ^ 2)*Ring.inverse ((q
      + Ring.inverse q) ^ 2) + q^2*Ring.inverse q^2*Ring.inverse ((q ^ 2
      + 1) ^ 2)*Ring.inverse ((q + Ring.inverse q) ^ 2) - q^2*Ring.inverse ((q ^ 2 + 1) ^ 2)
      + Ring.inverse ((q + Ring.inverse q) ^ 2)) * e2 + (-q^2*Ring.inverse ((q ^ 2
      + 1) ^ 2)^2*(q^2 + 1)^2) * e3

/-- **The S2 D-weights solve the σ Markov equation at `z_D = q³/(q²+1)`:**
    `q·y_(3)^D + (q−q⁻¹)·y_(2,1)^D = z_D` (with `y_(1³)^D = 0`). Formalises the
    S2 symbolic solution (`gram-radical-exact`) in Lean. -/
theorem dWeights_markov_sigma (q : K) (hq : IsUnit q) (hd : IsUnit (q ^ 2 + 1)) :
    q * trivWeightD q + (q - Ring.inverse q) * stdWeightD q
      = q ^ 3 * Ring.inverse (q ^ 2 + 1) := by
  unfold trivWeightD stdWeightD
  have e1 := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel ((q ^ 2 + 1) ^ 2) (hd.pow 2)
  have e3 := Ring.mul_inverse_cancel (q ^ 2 + 1) hd
  · linear_combination (-q*(q^4*Ring.inverse ((q ^ 2 + 1) ^ 2)
      + q^3*Ring.inverse q*Ring.inverse ((q ^ 2 + 1) ^ 2)*Ring.inverse (q ^ 2 + 1)
      + q^2*Ring.inverse ((q ^ 2 + 1) ^ 2) - q^2*Ring.inverse (q ^ 2 + 1)
      + q*Ring.inverse q*Ring.inverse ((q ^ 2 + 1) ^ 2)*Ring.inverse (q ^ 2
      + 1) - q*Ring.inverse q*Ring.inverse ((q ^ 2 + 1) ^ 2) + Ring.inverse ((q ^ 2
      + 1) ^ 2))) * e1 + (q^2*Ring.inverse q*(q^6*Ring.inverse ((q ^ 2
      + 1) ^ 2)*Ring.inverse (q ^ 2 + 1) + 2*q^4*Ring.inverse ((q ^ 2
      + 1) ^ 2)*Ring.inverse (q ^ 2 + 1) - q^4*Ring.inverse ((q ^ 2
      + 1) ^ 2) - q^3*Ring.inverse q*Ring.inverse ((q ^ 2 + 1) ^ 2)*Ring.inverse (q ^ 2 + 1)
      + 2*q^2*Ring.inverse ((q ^ 2 + 1) ^ 2)*Ring.inverse (q ^ 2 + 1) - q^2*Ring.inverse ((q ^ 2
      + 1) ^ 2) + q^2*Ring.inverse (q ^ 2 + 1) - q*Ring.inverse q*Ring.inverse ((q ^ 2
      + 1) ^ 2)*Ring.inverse (q ^ 2 + 1) + q*Ring.inverse q*Ring.inverse ((q ^ 2 + 1) ^ 2)
      + Ring.inverse ((q ^ 2 + 1) ^ 2)*Ring.inverse (q ^ 2 + 1) - Ring.inverse ((q ^ 2
      + 1) ^ 2))) * e2 + (-q^2*Ring.inverse q*Ring.inverse ((q ^ 2 + 1) ^ 2)^2*(q^2 + 1)^2*(q^4
      + q^2 - q*Ring.inverse q + 1)) * e3

/-- **The S2 D-weights solve the σσ Markov equation at `z_D`:**
    `q²·y_(3)^D − y_(2,1)^D = z_D²`. -/
theorem dWeights_markov_sigmasigma (q : K) (hd : IsUnit (q ^ 2 + 1)) :
    q ^ 2 * trivWeightD q + (-1) * stdWeightD q
      = (q ^ 3 * Ring.inverse (q ^ 2 + 1)) ^ 2 := by
  unfold trivWeightD stdWeightD
  have e2 := Ring.mul_inverse_cancel ((q ^ 2 + 1) ^ 2) (hd.pow 2)
  have e3 := Ring.mul_inverse_cancel (q ^ 2 + 1) hd
  · linear_combination (q^6*(q^4*Ring.inverse ((q ^ 2 + 1) ^ 2)*Ring.inverse (q ^ 2 + 1)^2
      + 2*q^2*Ring.inverse ((q ^ 2 + 1) ^ 2)*Ring.inverse (q ^ 2 + 1)^2 + Ring.inverse ((q ^ 2
      + 1) ^ 2)*Ring.inverse (q ^ 2 + 1)^2 - Ring.inverse ((q ^ 2 + 1) ^ 2) + Ring.inverse (q ^ 2
      + 1)^2)) * e2 + (-q^6*Ring.inverse ((q ^ 2 + 1) ^ 2)^2*(q^2 + 1)^2*(q^2*Ring.inverse (q ^ 2
      + 1) + Ring.inverse (q ^ 2 + 1) + 1)) * e3

/-- **`[2]_q² − [3]_q = 1`** — the quantum-integer identity behind the `N=2` collapse.
    With `[2]_q = q + q⁻¹` and `[3]_q = q² + 1 + q⁻²`: `(q + q⁻¹)² = q² + 2 + q⁻²`, so
    subtracting `[3]_q` leaves exactly `1`. -/
theorem bracketTwo_sq_sub_bracketThree_eq_one (q : K) (hq : IsUnit q) :
    (q + Ring.inverse q) ^ 2 - (q ^ 2 + 1 + Ring.inverse (q ^ 2)) = 1 := by
  have e1 := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel (q ^ 2) (hq.pow 2)
  · linear_combination (2*q^4*Ring.inverse q^2*Ring.inverse (q ^ 2)
      + q^3*Ring.inverse q^3*Ring.inverse (q ^ 2)
      + q^2*Ring.inverse q^2*Ring.inverse (q ^ 2) - 2*q^2*Ring.inverse q^2 - q*Ring.inverse q^3
      + q*Ring.inverse q*Ring.inverse (q ^ 2) - Ring.inverse q^2 + Ring.inverse (q ^ 2) + 2) * e1
      + (-q^2*Ring.inverse q^2*(2*q*Ring.inverse q + Ring.inverse q^2 - 2)) * e2

end QOU.BraidKnot
