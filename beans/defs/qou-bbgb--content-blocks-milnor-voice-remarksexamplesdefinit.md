---
# qou-bbgb
$schema: bean/1.0.0
title: 'Content blocks (Milnor voice): remarks/examples/definitions covering HH, HKR, distinguished triangles, ch, K_0, categorical trace = Markov trace, S^1, FM, Orlov, DG/Cech-de Rham'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-09-15T18:28:10Z
updated_at: 2026-12-22T10:00:00Z
parent: qou-mub3
---

Definitions as general as possible; examples concrete for a 2nd-year grad audience; no assumption stated as theorem.

2026-09-15: starting E2 — blocks referenced by E1 first (rem:three-euler-characteristics, rem:hkr-theorem, conj:wigner-axiom, rem:euler-characteristic-of-the-regular-representation, rem:trace-ledger, rem:chern-character-and-riemann-roch), then the rest of analysis §12 B.

2026-09-15 owner: 'bean up and roast as recommended' — proceeding with the MINIMAL mergeable set first: rem:three-euler-characteristics, rem:hkr-theorem, conj:wigner-axiom (+ Lean class), rem:euler-characteristic-of-the-regular-representation, rem:trace-ledger, rem:chern-character-and-riemann-roch, plus references brown-zhang-2008 / hadfield-krahmer-2005 / feng-tsygan-1991; the wider §12-B list follows on the same branch unless the owner says merge first.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-09-15 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## 2026-12-22: closed, every listed block is on main (thread "Work the backlog, lane 3 of 3 (evening)")

Checked on origin/main 2ac0bf9141, by file, label and chapter manifest entry:
- The minimal set of 2026-09-15 (six blocks) and the whole section 12-B list of docs/audits/2026-09-15-chi-as-a-component-of-the-chern-character.md exist and are included in a chapter. One label differs from the list: rem:classical-shadow-of-the-aether (the list said "of-the-substrate").
- The glossary entries for distinguished triangles, derived category, dg category and the Fourier-Mukai transform exist; the Grothendieck group is def:grothendieck-group-of-a-qou.
- Cech-de Rham (title only) is a row of rem:yekutieli-setting-explicit.
This is a presence check, not a fresh review of the mathematics in those blocks.
Left over, named by the paper itself in that row and never on the 12-B list: one statement of the cosimplicial dg Lie algebra and its Maurer-Cartan equation, with solution set the descent condition.
