import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# The logarithmic slope of the Bloch defect at `x → 0⁺`

Bean `qou-l4t2`. `F₂(x) = log(1 − e^{−x}) = −Li₁(e^{−x})` differs from `log x` by a term that
tends to `0` as `x → 0⁺`: `(1 − e^{−x})/x → 1` is the derivative of `1 − e^{−x}` at `0`. This is
the boundary value the all-weight Bernoulli jet (`Polylog.BernoulliJet`) needs at weight one.

The Li₃-only route to the expansion of `ζ(3) − Li₃(e^{−x})` that used to live here (the series
calculus `F₀′ = F₁`, `F₁′ = F₂`, `F₂′ = 1/(eˣ − 1)` and its boundary values) is the weight-3 case
of `Polylog.BernoulliJet.realPolylog_exp_neg_eq_jet`; it is in the Recycle Bin
(`fsh-guts/retired-lean/mass-theory/`), and the expansion is now
`BlochDefectCalculus.blochDefectJetExpansion` in `BlochDefectCalculusInstance`.

Archimedean step: T2 tendsto_F2_sub_log
-/

namespace QOU.Archimedean
namespace BlochDefectCalculus

open Real Filter Topology Set

/-- `F₂(y) = log(1 − e^{−y}) = −Li₁(e^{−y})`. -/
noncomputable def F2 (y : ℝ) : ℝ := log (1 - exp (-y))

/-- **`F₂(x) − log x → 0` as `x → 0⁺`.** -/
theorem tendsto_F2_sub_log : Tendsto (fun y => F2 y - log y) (𝓝[>] 0) (𝓝 0) := by
  -- slope of `1 − e^{−y}` at `0` tends to its derivative `1`
  have hd : HasDerivAt (fun y : ℝ => 1 - exp (-y)) 1 0 := by
    have := ((hasDerivAt_neg (0:ℝ)).exp).const_sub 1
    simpa using this
  have hs := (hasDerivAt_iff_tendsto_slope.mp hd).mono_left (nhdsWithin_mono _ (fun y (hy : 0 < y) => hy.ne'))
  have hlog : Tendsto (fun y => log (slope (fun y : ℝ => 1 - exp (-y)) 0 y)) (𝓝[>] 0)
      (𝓝 (log 1)) := ((continuousAt_log one_ne_zero).tendsto).comp hs
  rw [log_one] at hlog
  refine hlog.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with y (hy : 0 < y)
  have hlt : exp (-y) < 1 := by rw [Real.exp_lt_one_iff]; linarith
  rw [slope_def_field]
  simp only [neg_zero, exp_zero, sub_self, sub_zero]
  rw [log_div (by linarith) hy.ne', F2]

end BlochDefectCalculus
end QOU.Archimedean
