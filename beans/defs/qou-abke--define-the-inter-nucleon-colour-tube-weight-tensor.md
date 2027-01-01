---
# qou-abke
$schema: bean/1.0.0
title: Define the inter-nucleon colour-tube weight tensor W from the SO(3)-fibre data over Bring's surface
status: todo
type: task
priority: normal
created_at: 2026-12-11T20:30:00Z
updated_at: 2027-01-01T20:00:00Z
parent: qou-0uga
targets:
    - 'conj:inter-nucleon-channel-color-tube'
    - 'conj:c-from-color-flavor-swap'
---

The owner card of 2026-12-11 on conjectures with empty Lean (docs/coordination/owner-rulings.md): in `conj:inter-nucleon-channel-color-tube` the weight tensor W is undefined; the Lean class `QOU.BraidsAndKnots.InterNucleonChannelColorTube` accepts any probability weights on the 9 colour pairs (uniform 1/9 satisfies it). The block's Lean link is cleared. The class itself stays in the library because `QOU.BraidsAndKnots.CFromColorFlavorSwap` (conj:c-from-color-flavor-swap) takes it as a hypothesis; retiring it needs that block's owner decision.

Missing object: W_{c1 c2}(F1, F2) as a closed-form tensor in the SO(3)-fibre data over Bring (T1 colour sheets), with no free weights (free weights would be a fit).

Done when: W is a definition and the conjecture is a named Prop about it.

## 2027-01-01T19:30Z claimed (thread "Narrow the mass tower's unknowns")
Claimed for the Jan 1 one-rule sort of the mass and spectrum group plus loose singles (list: /mnt/project-files/conjecture-tally-2027-01-01/tally.md). Verdicts: /mnt/project-files/conjecture-tally-2027-01-01/mass-loose-verdicts.md.

## 2027-01-01T20:00Z claim released (thread "Narrow the mass tower's unknowns")
PR 22581 merged 19:56Z applied the one rule to its block (see the verdict file). This bean's own task is not finished by that, so it returns to the pool.
