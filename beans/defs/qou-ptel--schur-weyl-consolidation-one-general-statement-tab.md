---
# qou-ptel
$schema: bean/1.0.0
title: 'Schur-Weyl consolidation: one general statement, table of pages that shorten, three sample rewrites (proposal only)'
status: in-progress
type: task
priority: normal
created_at: 2027-01-01T18:30:16Z
updated_at: 2027-01-01T23:34:10Z
---


_2027-01-01T18:54:28Z_ — Proposal note written: docs/audits/2027-01-01-schur-weyl-consolidation-proposal.md on branch claude/schur-weyl-consolidation-proposal-2027-01-01. No page changed; waits for the owner's card.

_2027-01-01T19:04:44Z_ — Layer 1 (every commutative ring, q a unit, every k and n) is proved in draft PR #22562, isHom_iff_mem_crossings; proposal note updated. Item 1 waits for that merge.

_2027-01-01T19:30:04Z_ — Kernel, change of ring and vacuum-ring form proved in draft PR #22562 (5e64dc66e0); proposal items 1 and 6 updated, both wait for that merge.

_2027-01-01T20:53:18Z_ — 2027-01-01: step a approved by the owner (A Land), #22605 head 0b7f0b99e4 handed over. Step b text drafted on claude/schur-weyl-every-ring-2027-01-01: items 1 (every ring) and 3 (loop value) of prop:quantum-schur-weyl-duality. Needs owner card and one Lean theorem for all items (missing links: rank count, antisymmetriser as the T_w sum).

_2027-01-01T23:13:07Z_ — 2027-01-01: #22623 approved by the owner (card 21:58:18Z). Joint Lean theorem QuantumSchurWeyl.schur_weyl_and_loop_value written for items 1 and 3; item 2 stays with quantum_schur_weyl_duality. The checker passed 77108541888f; left: one added condition (n >= 1) to reread, then the agreement verdict. Old page text is in the Recycle Bin.

_2027-01-01T23:34:10Z_ — 2027-01-01: #22623 merged 23:33:07Z (7093f879d88); page, proof and Lean on main are the checked versions. The checker's agreement verdict is recorded, with n >= 1 added. Open: the title of the proof block (still says away from roots of unity), which waits for the owner; steps c and d of the proposal.
