import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge.KashaevEventuallyNeZero
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import QOU.Transcendental.MassTheory.BlochWignerSymmetry
import QOU.Transcendental.MassTheory.BlochWignerSymmetry.BlochWignerLobConjInv
import QOU.Transcendental.MathlibExt.ExponentialGrowthRate
import QOU.Transcendental.BraidKnotOctonion.KummerRadial
import QOU.Transcendental.BraidKnotOctonion.KummerRadial.Kummer
import QOU.Core.FiveTwoFormalGaussian
import QOU.MassTheory.FiveTwoOhtsukiAlgebra

/-!
# `FiveTwoOhtsukiBridge`, step 11 of 15: `growth_rate_eq_two_pi_re_zeta`

Split from `QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 growth_rate_eq_two_pi_re_zeta
-/

set_option autoImplicit false

namespace QOU.Archimedean.FiveTwoOhtsukiBridge

open _root_.BlochWignerLobachevsky
open Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint
open _root_.BlochWignerLobachevsky

/-- **(C).** From the asymptotic form alone, the Kashaev growth rate is
`2π·Re ζ`.

`log‖e^{Nζ}·N^{3/2}·ω·(1+o(1))‖ = N·Re ζ + (3/2)·log N + log‖ω‖ + o(1)`, and
everything but the first term dies after dividing by `N`.

No steepest descent, no geometry — this is the step that makes the shrink pay,
because it shows the volume-conjecture *conclusion* follows from the asymptotic
*form* by analysis Mathlib already has. Both side conditions it needs — `ω ≠ 0`
and `⟨5₂⟩_N ≠ 0` — are the two theorems above rather than assumptions.

The content is entirely generic, and lives in
`MathlibExt.tendsto_log_norm_div_of_tendsto_one`: *a sub-exponential factor
cannot change an exponential growth rate*. Nothing here is about `5₂`, which is
why it is stated once for every knot with such an expansion rather than per
knot. -/
theorem growth_rate_eq_two_pi_re_zeta
    (kashaev : ℕ → ℂ) (y ζ ω : ℂ) [h : OhtsukiAsymptotic kashaev y ζ ω] :
    Filter.Tendsto
      (fun N : ℕ => (2 * Real.pi / N) * Real.log ‖kashaev N‖)
      Filter.atTop (nhds (2 * Real.pi * ζ.re)) := by
  have hgr := MathlibExt.tendsto_log_norm_div_of_tendsto_one
    (omega_ne_zero kashaev y ζ ω) (3 / 2 : ℝ)
    (kashaev_eventually_ne_zero kashaev y ζ ω) h.ratio_tendsto_one
  have := hgr.const_mul (2 * Real.pi)
  refine this.congr fun N => ?_
  ring


end QOU.Archimedean.FiveTwoOhtsukiBridge
