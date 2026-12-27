---
# qou-faxu
$schema: bean/1.0.0
title: 'Nucleon colour tower: coloured Jones J_k of the 3-braid closures for all k, and closureJones3 = Ocneanu trace'
status: in-progress
type: task
priority: normal
tags:
    - lean
    - formalise-now
created_at: 2026-12-11T20:51:01Z
updated_at: 2026-12-27T00:50:00Z
parent: qou-0uga
---

Block prop:mtower-nucleon-colour-recurrence-and-jtp (mass-theory). On 2026-12-11 the colour-one polynomials were computed in Lean from the braid closures (QOU.MassTheory.MTower.NucleonColourTowerRecurrence.closureJones3, nucleon_colour_one_from_braid_closures). Remaining: (1) prove closureJones3 agrees with HeckeTemperleyLieb.normalizedOcneanuTrace at d = 2, n = 3 (so the Markov property, hence link invariance, is a theorem rather than the cited Jones 1987 result); (2) define the colour-k coloured Jones of the closures (cabling or the 6j state sum the probe uses) and prove the extreme-degree laws delta_min = -7k^2-11k, delta_max(p) = 4k^2+4k, delta_max(n) = 6k^2+6k, which item 3 currently takes as hypotheses.

## Fill-lean 2026-12-26 (qou PR #19951, W10)

Item 1 done: colour-one polynomials = q^(15-2e) ocneanuRankTrace of the lift words (nucleon_colour_one_from_ocneanu_trace), block item (3). Remaining: item 2 (colour-k Jones for k>=2 and the degree laws).

## Claimed 2026-12-27 00:50Z (thread "Fill in Lean for the Vol drain beans", worker W17)

Item 2: colour-k coloured Jones of the 3-braid closures and the extreme-degree laws.
