---
# qou-f11a
$schema: bean/1.0.0
title: 'F11 Premise A (electron Yukawa map): open, tracked here and not in the paper'
status: todo
type: task
tags:
    - standard-model
    - f-table
created_at: 2026-12-29T08:30:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-htfv
---

Owner decision 2026-12-29 (card "Give F11 Premise A (electron Yukawa map) a conjecture block?", option "Bean only, not in the paper"; owner said "go" on the recommended option in thread "Finish mixing and electroweak PRs"): Premise A stays out of the paper until it has a precise statement. This bean is its tracker.

## What Premise A is
F11 needs a map from the electron's braid data to its Yukawa coupling y_e(q). The only Lean carrier today is `QOU.StandardModel.F11PremiseAYukawaAndElectronScaleBridge.F11PremiseAYukawaReadoutPremise`, which has no content fields: it asserts nothing about the Yukawa map. There is no content block.

## Results already on record (all scope (a) unless noted)
Probe `computations/standard_model/f11_premise_a_and_ye_bridge_probe.py` (docstring re-pointed in PR 20026):
- Bar-odd parity of the chirality-sandwich amplitudes is proved.
- The electron's Specht (2,1) block gives zero (Y_0 = 0).
- Linear-readout no-go: Y_8/Y_2 = 4.449 < 6, against m_tau/m_e = 3477, so no linear readout of the sandwich amplitudes reaches the lepton ladder.
- Exact multiplicative sector cancellation in the q-Georgi-Jarlskog and charm-lock ratios.
- A pre-registered catalog of proton-free candidates for y_e(q) and y_tau(q) gives zero single-monomial hits.
- y_e(q) is isolated as the one open link that Route B needs to derive m_p/m_e.

## Done when
Either a precise, falsifiable statement of the map exists (then ask the owner whether to write a conjecture block and give the Lean premise real content fields), or a scope-(b) exclusion is proved. Do not close while the question is open.

## Next steps
- Point the probe docstring at this bean once PR 20026 has merged.
- Literature first: Yukawa-from-braid or Yukawa-from-knot-invariant readouts beyond linear.
