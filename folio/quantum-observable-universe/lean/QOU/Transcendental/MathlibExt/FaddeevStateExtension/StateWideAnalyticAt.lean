import QOU.Transcendental.MathlibExt.FaddeevStateExtension.Defs
import QOU.Transcendental.MathlibExt.FaddeevStateExtension.PickLineAdmissible
import QOU.Transcendental.MathlibExt.FaddeevStateExtension.AnalyticAtStateStrip
import QOU.Transcendental.MathlibExt.FaddeevStateExtension.StateStripEq
import QOU.Transcendental.MathlibExt.FaddeevStateExtension.ContinuousAtStripWidth

/-!
# `FaddeevStateExtension`, step 6 of 8: `stateWide_analyticAt`

One archimedean step per module; the overview is in `FaddeevStateExtension.lean`.

Archimedean step: T2 stateWide_analyticAt
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory

theorem stateWide_analyticAt {b ζ : ℂ} (hb : 0 < b.re) (hζ : |ζ.re| < stripWidth b) :
    AnalyticAt ℂ (fun p : ℂ × ℂ => stateWide p.1 p.2) (ζ, b) := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have ha := pickLine_admissible hb hζ
  refine (analyticAt_stateStrip hb ha).congr ?_
  have c1 : ContinuousAt (fun p : ℂ × ℂ => p.2.re) (ζ, b) := by fun_prop
  have c2 : ContinuousAt (fun p : ℂ × ℂ => p.2⁻¹.re) (ζ, b) :=
    continuous_re.continuousAt.comp (continuousAt_snd.inv₀ hb0)
  have c3 : ContinuousAt (fun p : ℂ × ℂ => (p.2 + p.2⁻¹).re) (ζ, b) :=
    continuous_re.continuousAt.comp (continuousAt_snd.add (continuousAt_snd.inv₀ hb0))
  have c4 : ContinuousAt (fun p : ℂ × ℂ => |p.1.re|) (ζ, b) := by fun_prop
  have c5 : ContinuousAt (fun p : ℂ × ℂ => stripWidth p.2) (ζ, b) :=
    ContinuousAt.comp (g := stripWidth) (f := fun p : ℂ × ℂ => p.2)
      (continuousAt_stripWidth hb0) continuousAt_snd
  filter_upwards [c1.eventually (lt_mem_nhds hb), c1.neg.eventually (gt_mem_nhds ha.2.1),
    c2.neg.eventually (gt_mem_nhds ha.2.2.1),
    c4.eventually_lt ((c3.div_const 2).sub continuousAt_const) ha.2.2.2,
    c4.eventually_lt c5 hζ] with p h1 h2 h3 h4 h5
  exact stateStrip_eq h1 ⟨ha.1, h2, h3, h4⟩ (pickLine_admissible h1 h5)

end Complex.Faddeev
