---
# qou-s7gn
$schema: bean/1.0.0
title: 'nu_q opt M: reconcile brane-fluid mass normalisation (jet-coaction m=hbar_q vs Madelung m=1)'
status: completed
type: task
created_at: 2026-11-30T12:16:34Z
updated_at: 2026-12-17T23:10:00Z
parent: qou-qrrb
---

Sibling of qou-0nqs (nu_q). Audit docs/audits/2026-11-30-qns-nu-q-derivation-options.md §0.1, §3 M. Probe C7. Prerequisite for every Nelson route. Owner-gated content change; generalise nelson_consistency to D=hbar_q/(2m) in Lean.

2026-11-30T17:40Z: owner 'Let B* decide'. B* implies m -> hbar_q at leading order (rem:schrodinger-jet-coaction normalisation), not m=1; not exact (depends on lattice spacing and clock). Mass inconsistency (Q_q m=1 vs jet-coaction m=hbar_q) still unresolved in the paper; owner-gated.


## 2026-12-03 — tracker drain (thread "Drain the bean tracker", session https://claude.ai/code/session_0151ZZJypLeTKo9DvKHHZBmx)

Status in-progress -> todo. No update since 2026-11-30 or earlier and no live owner in the 2026-12-03 swarm status (/mnt/project-files/swarm-status/status.md, section 4). Not closed: the bean's own open items still stand. Nothing in the body was changed. Re-claim with `beans update <id> --status in-progress` when working it.

2026-12-17 (session_01EucfRm6SxmV46zcaaJMjVb, PR #15427 draft): chart check, probe M1-M4 exact. Jet-coaction (kinetic -1/2 hbar_q Delta in Reeb phase s) split in fluid time t = c s gives m = hbar_q c, Bohm prefactor hbar_q/(2c), D = 1/(2c). The Madelung/HJ blocks as written hold iff c = t_P (the owner-chosen q-NS chart, c_q = 1), where m = 1; in Reeb time m = hbar_q. So the m=1 vs m=hbar_q "inconsistency" is two time units, not two masses. Chart sentences drafted for rem:madelung-fluid and rem:hamilton-jacobi-phase (owner review). def:q-heat-equation: coefficient 1 or hbar_q^2 in the q-NS chart depending on the reading of "t in units of t_P"; never nu_q; owner question, not edited.

2026-12-17: owner approved the chart sentences (card: "madelung-fluid", "hamilton-jacobi-phase") and "Say what it is" for def:q-heat-equation. PR #15427 ready (head c67063c22). Resolution: m = hbar_q c (chart-relative); the paper values are the q-NS chart c = t_P. Completed on approval; lands with #15427.
