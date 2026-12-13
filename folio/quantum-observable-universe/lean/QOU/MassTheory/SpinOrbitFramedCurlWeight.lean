/-
Copyright (c) 2026 Carl Leitner. Released under CC BY 4.0.

# N43: the candidate weight `1/[2]_q` is the framed curl factor on the two-row fibre

Thread "Derive N43 spin-orbit normalisation" (owner, 2026-12-13: "does 1/[2] work? derivable?").
Preregistration `computations/probes/n43_qdim_half/PREREGISTRATION.md`; audit
`docs/audits/2026-12-13-n43-lorentz-channel.md` (section "The weight 1/[2]").

Corpus objects (`QOU.Core.FramedTrace`): the two-row fibre value `z` with `z·(q + q⁻¹) = q²`
(so `z = q²/[2]`, convention D), `h = q − q⁻¹`, and the framed stabilisation factors
`q^(−N)·z` (a new positive curl) and `q^N·(z − h)` (a new negative curl).

Derived here, division-free over a generic commutative ring (§7c):
* `framed_pos_curl_weight` : at `N = 2`, `(q⁻²·z)·[2] = 1`, i.e. the positive framed curl factor is `1/[2]`;
* `framed_neg_curl_weight` : at `N = 2`, `(q²·(z − h))·[2] = 1`; the negative one is `1/[2]` too;
* `framed_curl_weight_sign_blind` : with `[2]` a unit the two are equal.

So `1/[2]` is a corpus object: the writhe-blind framed curl factor on the spin doublet. What is NOT
derived: that the spin-orbit (Reeb cross-term) weight of N43 equals this curl factor. That link
is a Reading, and N43 stays counted. No measured value and no numerical `q` enter.
-/
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace QOU.MassTheory.SpinOrbitFramedCurlWeight

variable {R : Type*} [CommRing R]

/-- The positive framed curl factor at `N = 2` inverts `[2] = q + q⁻¹`. -/
theorem framed_pos_curl_weight (q qi z : R) (hq : q * qi = 1) (hz : z * (q + qi) = q ^ 2) :
    (qi ^ 2 * z) * (q + qi) = 1 := by
  linear_combination qi ^ 2 * hz + (q * qi + 1) * hq

/-- The negative framed curl factor at `N = 2` also inverts `[2]`. -/
theorem framed_neg_curl_weight (q qi z : R) (hq : q * qi = 1) (hz : z * (q + qi) = q ^ 2) :
    (q ^ 2 * (z - (q - qi))) * (q + qi) = 1 := by
  linear_combination q ^ 2 * hz + (q * qi + 1) * hq

/-- With `[2]` a unit, the two signs give the same weight `1/[2]`: the factor is writhe-blind. -/
theorem framed_curl_weight_sign_blind (q qi z : R) (hq : q * qi = 1)
    (hz : z * (q + qi) = q ^ 2) (hu : IsUnit (q + qi)) :
    qi ^ 2 * z = q ^ 2 * (z - (q - qi)) := by
  apply hu.mul_right_cancel
  rw [framed_pos_curl_weight q qi z hq hz, framed_neg_curl_weight q qi z hq hz]

/-- The spin-orbit coefficient on the candidate reading `κ = (q − 1)·w`, `w = q⁻²·z`, satisfies
`κ·[2] = q − 1` (the q-analogue of `κ·2 = q − 1`, the premise). -/
theorem kappa_qdim (q qi z : R) (hq : q * qi = 1) (hz : z * (q + qi) = q ^ 2) :
    ((q - 1) * (qi ^ 2 * z)) * (q + qi) = q - 1 := by
  rw [mul_assoc, framed_pos_curl_weight q qi z hq hz, mul_one]

/-- **Conditional class (Reading, no instance).** The N43 spin-orbit weight `w` is the framed curl
factor on the two-row fibre: `w = q⁻²·z`. The fields are the corpus fibre data (`q` a unit with
inverse `qi`, `z·[2] = q²`) and the Reading `w_framed`; nothing downstream is stored here.

Not derived, and the linearised braid monodromy does not support it: on `V_l ⊗ V_{1/2}` the
monodromy `R₂₁R₁₂` is exactly `q^(4 L·S)` (probe `computations/probes/n43_braid_monodromy/`,
`l = 1, 2, 3`), an integer multiple of `log q` per `L·S` with no `1/[2]`; `1/[2]` enters only as the
normalised trace over the spin factor. Rows that use this weight are Conditional on this class. -/
class SpinOrbitCurlWeightReading (R : Type*) [CommRing R] where
  q : R
  qi : R
  z : R
  w : R
  unit : q * qi = 1
  fibre : z * (q + qi) = q ^ 2
  w_framed : w = qi ^ 2 * z

namespace SpinOrbitCurlWeightReading

variable {R : Type*} [CommRing R] [inst : SpinOrbitCurlWeightReading R]

/-- Under the Reading, `w·[2] = 1`. -/
theorem weight_mul_qdim : inst.w * (inst.q + inst.qi) = 1 := by
  rw [inst.w_framed]; exact framed_pos_curl_weight _ _ _ inst.unit inst.fibre

/-- Under the Reading, the spin-orbit coefficient `κ = (q − 1)·w` satisfies `κ·[2] = q − 1`. -/
theorem kappa_mul_qdim : ((inst.q - 1) * inst.w) * (inst.q + inst.qi) = inst.q - 1 := by
  rw [mul_assoc, weight_mul_qdim, mul_one]

/-- Under the Reading (with `[2]` a unit) the weight is the same for a negative curl. -/
theorem weight_sign_blind (hu : IsUnit (inst.q + inst.qi)) :
    inst.w = inst.q ^ 2 * (inst.z - (inst.q - inst.qi)) := by
  rw [inst.w_framed]; exact framed_curl_weight_sign_blind _ _ _ inst.unit inst.fibre hu

end SpinOrbitCurlWeightReading

end QOU.MassTheory.SpinOrbitFramedCurlWeight
