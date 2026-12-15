---
# qou-sp1t
$schema: bean/1.0.0
title: 'S-polynomial table of the particle words in H3: read the lepton-vertex relation; extend past H3'
status: todo
type: task
priority: normal
created_at: 2026-12-04T14:05:00Z
updated_at: 2026-12-14T23:38:52Z
parent: qou-10v9
---

Owner 2026-12-04: "the S poly table we were supposed to build. For the braids... That might pull out some relations between particles we need."

Done (PR #11281, issue #11280): 120 GS compositions of 11 particle words in H3(q);
order-independent relations, Lean sorry-free in `QOU/StandardModel/ParticleSPolyRelations.lean`:
(1+h^2)(e - tau) = hV + h^2 mu; V^3 = 1 + h^2 V - h^2 V^2; mu = s0^3 V; tau = s0 V^2.
Electron is the only listed word with chi_(2,1) = 0. Write-up:
`computations/probes/spoly_particle_table/findings.md`.

Open:
- physical reading of the lepton-vertex relation (none tested; no measured input used);
- extend the table to nucleon/nucleus words on more strands (H6+).

2026-12-04: Four-strand table done (144 cross-slot compositions, none zero; no new cross-slot relations, scope-(a)). All 112 3-strand rows and the relations proved in Lean (ParticleSPolyTable.lean, ParticleSPolyRelations.lean incl. torus_ladder, electron_torus_composition). Electron on the (2,1) block is an involution (ElectronTwoOneInvolution.lean); weight U-2 = q^3(q^4+1)/(q^2+1)^2 is a Reading only, a different function of q from the E0 thread's U-1. PR 11281.
