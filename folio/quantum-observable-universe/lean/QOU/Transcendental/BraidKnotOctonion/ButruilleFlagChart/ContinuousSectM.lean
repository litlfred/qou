import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart.ContinuousInvQ

/-!
# The chart of the flag manifold `SU(3)/U(1)²`, step 15 of 16: `continuous_sectM`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.continuous_sectM`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem continuous_sectM : Continuous sectM := by
  have hp (i : Fin 3) : Continuous fun x : C3 => (invP x : ℂ) * ptP x i :=
    continuous_invP.mul (continuous_ptP i)
  have hq (i : Fin 3) : Continuous fun x : C3 => (invQ x : ℂ) * ptQ x i :=
    continuous_invQ.mul (continuous_ptQ i)
  refine Continuous.subtype_mk (continuous_pi fun i => continuous_pi fun j => ?_) _
  fin_cases j
  · exact hp i
  · have hc (a b : Fin 3) : Continuous fun x : C3 =>
        ((invQ x : ℂ) * ptQ x a) * star ((invP x : ℂ) * ptP x b) :=
      (hq a).mul (continuous_star.comp (hp b))
    fin_cases i
    · refine ((hc 1 2).sub (hc 2 1)).congr fun x =>
        (cross0 ((invQ x : ℂ) • ptQ x) (star ((invP x : ℂ) • ptP x))).symm
    · refine ((hc 2 0).sub (hc 0 2)).congr fun x =>
        (cross1 ((invQ x : ℂ) • ptQ x) (star ((invP x : ℂ) • ptP x))).symm
    · refine ((hc 0 1).sub (hc 1 0)).congr fun x =>
        (cross2 ((invQ x : ℂ) • ptQ x) (star ((invP x : ℂ) • ptP x))).symm
  · exact continuous_star.comp (hq i)

end QOU.Eightfold.ButruilleNK.Flag
