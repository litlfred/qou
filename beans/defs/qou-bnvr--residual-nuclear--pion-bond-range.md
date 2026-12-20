---
# qou-bnvr
$schema: bean/1.0.0
title: 'Residual nuclear: pion bond range'
status: todo
type: task
priority: high
parent: qou-bukc
created_at: 2026-12-12T12:10:00Z
updated_at: 2026-12-12T12:10:00Z
---

Part of milestone qou-bukc. Missing: instance of CrossingStrandBondRangeHypothesis and the step length lambda_pi (input). Route: chain Green function (PR 13813), StrandPairBondRange.lean.

Owner thread: cmsg_011bkBLBMGfXd4kzKFRJBWKuP2KymjvFMVbMkdYFwmjtWE (catalogue thread). Status: todo. PR: https://github.com/litlfred/qou/pull/13815. Table: docs/audits/2026-12-12-forces-and-vertex-operators-catalogue.md (section 0 table).

## 2026-12-20 narrowing (thread "Plan the attack on the proton mass law", backlog drain; corpus check, no compute)
Both items listed as "missing" are not gaps as stated:
1. **Instance.** `QOU/Transcendental/Nuclear/CrossingStrandBondRangeReal.lean` already gives `expDecay lam hlam : CrossingStrandBondRangeHypothesis ℝ lam` (r ↦ exp(−r/λ)) for every λ > 0. The catalogue rows (docs/audits/2026-12-12-forces-and-vertex-operators-catalogue.md lines 19, 33, 81: "no instance") are behind the corpus. No instance can exist over ℚ: amp(λ/n)ⁿ = amp(λ) = c ∈ ℚ, 0 < c < 1, would make c an n-th power in ℚ for every n, forcing every prime valuation of c to vanish, so c = 1. So the transcendental file is the right and only home of an instance.
2. **λ̄_π.** λ̄_π = ħc/m_π with m_π = Cal_π, one of the three sanctioned calibration inputs (ACCURACY.md, calibration discipline). An input by ruling, not a fit.
What genuinely remains: (a) derive the premise, that one crossing strand's bond decays exponentially with step ratio q per strand, from the chain Green function g(x) = r^{−|x|}/(r − r⁻¹) (`QOU/Observations/ChainGreenFunctionFiltered.lean`, PR 13813 merged), with r tied to a strand; (b) derive production's k = 2 (one conjugate strand pair) against reading W6 (one port). The λ̄_π/2 ≈ two-pion range match stays a labelled coincidence. Left todo, unclaimed.
