import QOU.Transcendental.Nuclear.LogTraceAdditiveEnergy.NoKappaForIndexCharacter
import QOU.Transcendental.Nuclear.LogTraceAdditiveEnergy

/-!
# `LogTraceAdditiveEnergy`, step 10 of 10: `markov_log_signs`

Split from `QOU.Transcendental.Nuclear.LogTraceAdditiveEnergy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 markov_log_signs
-/

namespace QOU.QBeta.LogTraceAdditiveEnergy

open QOU.MathlibExt.DisjointBlockTrace

/-- **Markov-trace signs.** For `0 < t_e < 1`, `0 < t_n`, `0 < t_p` and `t_n < t_p · t_e`:
the decay balance `κ (log t_n − log t_p − log t_e)` is positive iff `κ < 0`, and the electron's
log-energy `κ log t_e` is positive iff `κ < 0`. The probe checks the four hypotheses exactly
for the P2 words (`nuc11` p, n; backup trefoil model `σ₀³`). -/
theorem markov_log_signs (κ te tn tp : ℝ) (he0 : 0 < te) (he1 : te < 1) (hn : 0 < tn)
    (hp : 0 < tp) (hnp : tn < tp * te) :
    (0 < κ * (Real.log tn - Real.log tp - Real.log te) ↔ κ < 0) ∧
      (0 < κ * Real.log te ↔ κ < 0) := by
  have hle : Real.log te < 0 := Real.log_neg he0 he1
  have hD : Real.log tn - Real.log tp - Real.log te < 0 := by
    have := Real.log_lt_log hn hnp
    rw [Real.log_mul hp.ne' he0.ne'] at this
    linarith
  constructor
  · constructor
    · intro h
      by_contra hk
      push_neg at hk
      nlinarith
    · intro hk; nlinarith
  · constructor
    · intro h
      by_contra hk
      push_neg at hk
      nlinarith
    · intro hk; nlinarith

end QOU.QBeta.LogTraceAdditiveEnergy
