import QOU.MassTheory.HadronicMass
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import QOU.Transcendental.MassTheory.HadronicMassData.Row3DeuteronFormula
import QOU.Transcendental.MassTheory.HadronicMassData.Row4BindingFromSkein

/-!
# `pair_skein_denom_hypothesis_false`

One link of `QOU.Transcendental.MassTheory.HadronicMassData`:
QOU.HadronicMass — measured-value record and real-power checks (behind the cut).
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 pair_skein_denom_hypothesis_false
-/

open QOU.MassDerivation QOU.KnotRegistry
open QOU.KnotTheory hiding vol_figure_eight

namespace QOU.HadronicMass

/-! ## Section 1: NIST CODATA 2022 Experimental Constants

All values from the 2022 CODATA adjustment of the fundamental physical constants.
Ref: https://physics.nist.gov/cuu/Constants/
Ref: https://physics.nist.gov/cuu/pdf/wall_2022.pdf -/

/-- **The denominator hypothesis the two former context classes bound is false.**
`q^{1/2} + q^{-1/2} = 2.0027092783…` at `q = 1.1097`, so its distance from
`2.00228` is `4.293e-4`, over four times the asserted `1e-4`. -/
theorem pair_skein_denom_hypothesis_false :
    ¬ (|substrate_q ^ (1/2 : ℝ) + substrate_q ^ (-(1/2 : ℝ)) - 2.00228| < 1e-4) := by
  unfold substrate_q
  have hxp : (0:ℝ) < 11097/10000 := by norm_num
  have hx : (0:ℝ) ≤ 11097/10000 := by norm_num
  rw [show (1.1097 : ℝ) = 11097/10000 by norm_num]
  set s : ℝ := (11097/10000 : ℝ) ^ (1/2 : ℝ) with hsdef
  have hs0 : 0 < s := Real.rpow_pos_of_pos hxp _
  have hs2 : s * s = 11097/10000 := by rw [hsdef, ← Real.rpow_add hxp]; norm_num
  have hneg : (11097/10000 : ℝ) ^ (-(1/2) : ℝ) = s⁻¹ := by
    rw [hsdef, ← Real.rpow_neg hx]
  rw [hneg]
  have hub : s < 10535/10000 := by nlinarith
  have hlb : 10534/10000 < s := by nlinarith
  have hinv : s⁻¹ * s = 1 := inv_mul_cancel₀ (ne_of_gt hs0)
  rw [abs_lt]
  push_neg
  intro _
  nlinarith [hinv, hs0, hub, hlb, hs2]

/-! ## Section 6: Cross-Row Consistency Checks -/

end QOU.HadronicMass
