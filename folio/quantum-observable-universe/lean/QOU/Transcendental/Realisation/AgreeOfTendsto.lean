import QOU.Core.CutAtlas
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Rational towers with one real limit agree

`Agree s t` is a statement about two rational sequences: the difference is eventually below each positive
rational. If both tend to the same real number, they agree. This is the converse direction of
`AgreeRealisation.tendsto_of_agree`.

Archimedean step: T2 agree_of_tendsto
-/

namespace QOU.Transcendental.Realisation.AgreeOfTendsto

open QOU.Core.Atlas Filter

/-- **Two rational sequences with the same real limit agree.** -/
theorem agree_of_tendsto {s t : ℕ → ℚ} {a : ℝ} (hs : Tendsto (fun n => (s n : ℝ)) atTop (nhds a))
    (ht : Tendsto (fun n => (t n : ℝ)) atTop (nhds a)) : Agree s t := by
  intro ε hε
  have h := hs.sub ht
  rw [sub_self, Metric.tendsto_atTop] at h
  obtain ⟨N, hN⟩ := h ε (by exact_mod_cast hε)
  refine ⟨N, fun n hn => ?_⟩
  have := hN n hn
  rw [Real.dist_eq, sub_zero] at this
  exact_mod_cast this.le

end QOU.Transcendental.Realisation.AgreeOfTendsto
