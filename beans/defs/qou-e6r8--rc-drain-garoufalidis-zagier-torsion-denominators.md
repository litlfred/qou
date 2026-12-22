---
# qou-e6r8
$schema: bean/1.0.0
title: 'RC drain: garoufalidis-zagier-torsion-denominators (agreement)'
status: completed
type: task
tags:
    - result-completeness
created_at: 2026-12-07T23:50:00Z
updated_at: 2026-12-22T17:10:00Z
parent: qou-vwtg
---

folio/quantum-observable-universe/appendix-surreals/garoufalidis-zagier-torsion-denominators.ts — result-completeness finding `agreement` on main dff81ab26. Claimed by thread "Drain surreals appendix proofs".

## Done when
The block leaves the result-completeness findings (baseline entry drained), via an independent agreement review, a tracking bean, a provedIn citation, or an owner-approved restatement.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed
Thread "Complete the surreals appendix results" (round-5 lane R5-F4).

## 2026-12-22 closed with evidence
`scripts/result-completeness-ratchet.py --paths folio/quantum-observable-universe/appendix-surreals/garoufalidis-zagier-torsion-denominators.ts` (run with the 28 sibling blocks on main): "blocks: 29 (a) proved here 25, (b) conjecture 3, (c) proved elsewhere 1, none 0 ... new 0"; no appendix-surreals entry is in the baseline. This block: proved here: statement, narrative proof and Lean agree. The linked Lean compiled in the 190-module build (exit 0); #print axioms shows at most propext, Classical.choice, Quot.sound. Re-read after the auxiliary 1925 lemma was strengthened: bundled theorem unchanged, pass.
