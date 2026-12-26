import QOU.Transcendental.BraidsAndKnots.LadderConventionLocalisation.QBetaCategoricalOfPhaseTailCommon
import QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal
import QOU.Core.LadderConventionLocalisation

/-!
# `LadderConventionLocalisation`, step 3 of 8: `hoefsmitB_sq_eq_one_sub_stdWeightD`

Split from `QOU.Transcendental.BraidsAndKnots.LadderConventionLocalisation` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 hoefsmitB_sq_eq_one_sub_stdWeightD
-/

namespace QOU.BraidKnot

/-! ## The N=2..5 coupling `b` is a convention-D object

`N2..N5` are built from the Hoefsmit coupling `b = hoefsmitB` and `hbarQ'`.
The following ties `b` to the convention-D Wedderburn weights of `H₃(q)`, and the
identity is D-specific (it fails in C). Symbolic cross-check (exact over ℚ(q),
solving the three Markov equations at both `z_C` and `z_D`):
`computations/qbeta/hoefsmit_b_vs_d_weights_probe.py` (7/7). -/

/-- **The Hoefsmit coupling squared is the complement of the D standard-block
    weight: `b² = 1 − y_(2,1)^D`.**

    This is the D-frame structural anchor of the whole `N2..N5` tail: the
    coupling `b` that generates the Kashiwara/Hopf rungs is exactly
    `√(1 − y_(2,1)^D)`. The identity is **convention-D specific** — under C the
    `H₃(q)` weights carry `√q` and keep `y_(1³) ≠ 0`, and `b² ≠ 1 − y_(2,1)^C`
    (`hoefsmit_b_vs_d_weights_probe.py`). So `b`, hence `N2..N5`, is naturally a
    D-frame object, a positive structural reason the categorical tails are
    correctly framed in D (bean `qou-cds1`). -/
theorem hoefsmitB_sq_eq_one_sub_stdWeightD (q : ℝ) :
    hoefsmitB q ^ 2 = 1 - stdWeightD q := by
  unfold hoefsmitB stdWeightD
  simp only [Ring.inverse_eq_inv']
  have hnn : (0 : ℝ) ≤ q ^ 4 + q ^ 2 + 1 := by positivity
  have hd : (q ^ 2 + 1) ≠ 0 := by positivity
  rw [div_pow, Real.sq_sqrt hnn]
  field_simp
  ring
end QOU.BraidKnot
