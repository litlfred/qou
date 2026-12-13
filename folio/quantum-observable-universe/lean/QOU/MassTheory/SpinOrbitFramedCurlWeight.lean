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

Owner 2026-12-13 ("can we make an instance?", card: add content field, test instance): the class
`SpinOrbitCurlWeightReading` now carries a content field `ls_match` tying `w` to the braid
monodromy's `l·s` coefficient, and `no_instance_of_one_lt` proves it has NO instance over `ℝ` for
`q > 1`. The refutation uses only `w ≠ 0`, so it rules out any `l`-independent weight read off the
monodromy, not just `1/[2]`; it holds beyond first order in `log q` (the two agree at first order).
-/
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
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

/-- **Conditional class (Reading).** The N43 spin-orbit weight `w` is the framed curl factor on
the two-row fibre (`w = q⁻²·z`), AND it is the weight the braid monodromy gives the `l·s` term.

Content field `ls_match`. On `V_l ⊗ V_{1/2}` the monodromy `R₂₁R₁₂` has eigenvalues `q^(2l)`
(`j = l + 1/2`) and `q^(−2l−2)` (`j = l − 1/2`) (probe `computations/probes/n43_braid_monodromy/`,
exact, `l = 1, 2, 3`). Any operator commuting with the diagonal action there is `a + b·(2L·S)`, and
`2L·S` takes the values `l` and `−(l+1)`, so the monodromy's `l·s` coefficient is
`b_l = (q^(2l) − q^(−2l−2))/(2l+1)`. The Reading says the spin-orbit coefficient `(q − 1)·w` equals
`b_l` up to one normalisation constant `c` fixed once for all `l`:
`(q − 1)·w·(2l+1) = c·(q^(2l) − q^(−2l−2))` for every `l ≥ 1`.

`no_instance_of_one_lt` below proves this has no instance over `ℝ` with `1 < q`: the monodromy
coefficient has the `l`-shape `[2l+1]/(2l+1)`, which no constant weight matches. -/
class SpinOrbitCurlWeightReading (R : Type*) [CommRing R] where
  q : R
  qi : R
  z : R
  w : R
  c : R
  unit : q * qi = 1
  fibre : z * (q + qi) = q ^ 2
  w_framed : w = qi ^ 2 * z
  ls_match : ∀ l : ℕ, 1 ≤ l →
    ((q - 1) * w) * (2 * (l : R) + 1) = c * (q ^ (2 * l) - qi ^ (2 * l + 2))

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

/-! ### No instance over `ℝ` at `q > 1`

The two lowest rungs `l = 1, 2` already force `5·(q² − q⁻⁴) = 3·(q⁴ − q⁻⁶)` once `c ≠ 0`, and
`5(q² − q⁻⁴) − 3(q⁴ − q⁻⁶) = −q⁻¹(q − q⁻¹)³·(3(q² + q⁻²) + 4)`, which is strictly negative for
`q > 1`. So the Reading fails at the substrate point (`q₀ > 1`; no numerical value is used). At first
order in `log q` the two rungs agree, so a constant weight survives only as a leading-order
statement. The argument never uses `w = q⁻²·z` beyond `w ≠ 0`, so it refutes ANY `l`-independent
spin-orbit weight read off the monodromy, the curl factor included. -/

theorem rung_identity (q qi : ℝ) (hq : q * qi = 1) :
    5 * (q ^ 2 - qi ^ 4) - 3 * (q ^ 4 - qi ^ 6)
      = -qi * (q - qi) ^ 3 * (3 * (q ^ 2 + qi ^ 2) + 4) := by
  have hq0 : q ≠ 0 := left_ne_zero_of_mul_eq_one hq
  have hqi : qi = q⁻¹ := eq_inv_of_mul_eq_one_right hq
  subst hqi
  field_simp
  ring

theorem no_instance_of_one_lt (inst : SpinOrbitCurlWeightReading ℝ) (hq1 : 1 < inst.q) : False := by
  have hq := inst.unit
  have hqpos : 0 < inst.q := by linarith
  have hqi_pos : 0 < inst.qi := by
    by_contra h
    push_neg at h
    nlinarith [mul_nonpos_of_nonneg_of_nonpos hqpos.le h]
  have hqi_lt : inst.qi < inst.q := by nlinarith
  -- `w ≠ 0` from `w·[2] = 1`
  have hw : inst.w * (inst.q + inst.qi) = 1 := by
    rw [inst.w_framed]; exact framed_pos_curl_weight _ _ _ hq inst.fibre
  have hk : (inst.q - 1) * inst.w ≠ 0 := by
    intro h0
    have : inst.w = 0 := by
      rcases mul_eq_zero.mp h0 with h | h
      · linarith
      · exact h
    rw [this, zero_mul] at hw; exact zero_ne_one hw
  have h1 := inst.ls_match 1 le_rfl
  have h2 := inst.ls_match 2 (by norm_num)
  push_cast at h1 h2
  norm_num at h1 h2
  -- eliminate `c` and the common factor
  have hc : inst.c * (5 * (inst.q ^ 2 - inst.qi ^ 4) - 3 * (inst.q ^ 4 - inst.qi ^ 6)) = 0 := by
    linear_combination 3 * h2 - 5 * h1
  have hcne : inst.c ≠ 0 := by
    intro hc0
    rw [hc0, zero_mul] at h1
    exact hk (by linarith [mul_eq_zero.mp (show ((inst.q - 1) * inst.w) * 3 = 0 by linarith)])
  have hneg : 5 * (inst.q ^ 2 - inst.qi ^ 4) - 3 * (inst.q ^ 4 - inst.qi ^ 6) < 0 := by
    rw [rung_identity _ _ hq]
    have : 0 < (inst.q - inst.qi) ^ 3 := pow_pos (sub_pos.mpr hqi_lt) 3
    nlinarith [sq_nonneg inst.q, sq_nonneg inst.qi, mul_pos hqi_pos this]
  rcases mul_eq_zero.mp hc with h | h
  · exact hcne h
  · linarith

end QOU.MassTheory.SpinOrbitFramedCurlWeight
