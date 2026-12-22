import QOU.Transcendental.BraidsAndKnots.LadderConventionLocalisation.DWeightsAtOne
import QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal
import QOU.Core.LadderConventionLocalisation

/-!
# `LadderConventionLocalisation`, step 6 of 8: `hoefsmitB_sq_eq_bracketThree_div_bracketTwo_sq`

Split from `QOU.Transcendental.BraidsAndKnots.LadderConventionLocalisation` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 hoefsmitB_sq_eq_bracketThree_div_bracketTwo_sq
-/

namespace QOU.BraidKnot

/-! ## The D-frame N=2 rung is forced — `b² = [3]_q / [2]_q²`

Bean `qou-cds1` asks, as its own named next step, to *"state the invariant a
forced D `c₂` must satisfy (D analogue of `c₂ = −1 = 1 − b²ℏ⁴`) and check if
exact weights + `α_D − h²/4` determine it"*.

The answer is that the **phase leg does not enter at all**, and the weight leg
determines the rung completely. `Q_beta_categorical_ofPhase_tail_common` (above)
already localises every `z`-dependence to the `N=1` phase, so `α_D − h²/4` is
irrelevant to `N2_factor`. And `stdWeightD_eq_jones` pins `y_(2,1)^D = 1/[2]_q²`,
so with `hoefsmitB_sq_eq_one_sub_stdWeightD` the coupling collapses to a bare
quantum-integer ratio, via the identity `[2]_q² − [3]_q = 1`.

So under D there is **no free parameter in the `N=2` rung**: `b` is not an
independent Hoefsmit input but a function of the D weights, which are themselves
forced. This is the contrast with C, where `b² ≠ 1 − y_(2,1)^C` and the coupling
is genuinely separate data.

**Scope.** This states and settles the invariant for `c₂` ONLY. It says nothing
about `c₃`/`c₄`/`c₅`, whose values remain fitted near-matches (see
`dWeights_at_one`), and it closes no part of the numerical gap — the `41.94×C`
residual recorded in `qou-cds1` is untouched. What it removes is the possibility
that a D-frame `c₂` could be *chosen*.
-/

/-- **`b² = [3]_q / [2]_q²`** — the Hoefsmit coupling squared IS a quantum-integer
    ratio in the D frame.

    Immediate from `hoefsmitB_sq_eq_one_sub_stdWeightD` (`b² = 1 − y_(2,1)^D`)
    and `stdWeightD_eq_jones` (`y_(2,1)^D = 1/[2]_q²`), using
    `bracketTwo_sq_sub_bracketThree_eq_one`. -/
theorem hoefsmitB_sq_eq_bracketThree_div_bracketTwo_sq (q : ℝ) (hq : q ≠ 0) :
    hoefsmitB q ^ 2 = (q ^ 2 + 1 + (q ^ 2)⁻¹) / (q + q⁻¹) ^ 2 := by
  rw [hoefsmitB_sq_eq_one_sub_stdWeightD]
  unfold stdWeightD
  simp only [Ring.inverse_eq_inv']
  have hd : (q ^ 2 + 1) ≠ 0 := by positivity
  field_simp
  ring
end QOU.BraidKnot
