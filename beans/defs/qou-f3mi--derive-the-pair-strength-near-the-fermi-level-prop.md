---
# qou-f3mi
$schema: bean/1.0.0
title: Derive the pair strength near the Fermi level (prop:wigner-term-range-active-orbitals)
status: completed
type: task
priority: normal
created_at: 2026-12-27T07:41:52Z
updated_at: 2026-12-27T16:01:21Z
parent: qou-mfx1
---

What is left after qou-nvth refuted the [5]_q! Wigner coefficient (2026-12-27): no derived statement gives the strength of the np pair interaction among the active orbitals near the Fermi level, which is the input prop:wigner-term-range-active-orbitals needs. Derive it from the postulates, from the braid and Hecke structure over a commutative ring, with no measured values in proofs, or show it is not determined.

## 2026-12-27 07:43Z claimed
Claimed by 'Derive shell closures and magic numbers', coordinating with 'Derive the energies from first principles', which holds the energy chain.



## 2026-12-27 07:46Z partial result (the energy thread keeps the size of a word)
Proved in Lean, over ordered commutative rings with no measured value: the strength need not follow the Fermi level. If an np pair may move from a shared full orbital to an empty one and back, then at second order exclusion alone makes every isobar step towards N = Z release energy, and the steps grow strictly towards N = Z. This holds for one strength for all orbitals and any increasing list of levels.
Also proved: a contact force has one strength for all pairs of waves, and the isospin energy of one braid word is an energy per shared orbital only when q = 1.
Not derived: the strength g, the levels, and the sufficiency of second order. The remaining gap is the combination g²/K. The argument covers a pair that stays in one orbital, not two nucleons moving to different orbitals. Local in batch 2 at f62ae8892d; note and bundle in /mnt/project-files/pair-blocking-2026-12-27/. Strangler and KG pass; preflight and merge guard not yet run. Keep open.



## 2026-12-27 16:02Z: litlfred/qou#20706 merged (97609e3bc0)
Closed by the round-5 swarm manager. The work recorded above for this bean is now on main.
