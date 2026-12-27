import QOU.Transcendental.MathlibExt.KhesinClosed.Punctures.AddDir

/-!
# The winding number on a disc with finitely many punctures: `continuousOn_dir`

One step towards `isVar_punctured`; see `Punctures.lean`.

Archimedean step: T2 continuousOn_dir
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

lemma continuousOn_dir : ContinuousOn (fun p : ℂ × ℂ => dir p.1 p.2) {p | p.2 ≠ p.1} := by
  suffices h : ContinuousOn (fun p : ℂ × ℂ => (dir p.1 p.2 : ℂ)) {p | p.2 ≠ p.1} from
    continuousOn_iff_continuous_restrict.2 (IsInducing.subtypeVal.continuous_iff.2
      (continuousOn_iff_continuous_restrict.1 h))
  refine ContinuousOn.congr (f := fun p : ℂ × ℂ => (p.2 - p.1) / (‖p.2 - p.1‖ : ℂ)) ?_
    fun p hp => coe_dir hp
  refine ContinuousOn.div (by fun_prop) (by fun_prop) fun p hp => ?_
  rw [Complex.ofReal_ne_zero]
  exact norm_ne_zero_iff.2 (sub_ne_zero.2 hp)

end MathlibExt.KhesinClosed
