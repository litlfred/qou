---
# qou-4xrs
$schema: bean/1.0.0
title: 'Gist §1.3: Cite Raynal FCC/BCC spinor QCA O(k^3) dispersion and formalize Fredkin radiative ancilla-sink homomorphism'
status: todo
type: task
priority: normal
tags:
    - qca
    - hardware-soundness
    - bib
created_at: 2026-12-08T14:04:38Z
updated_at: 2026-12-15T13:00:00Z
parent: qou-o9iw
---

From Gist `35e9fe5c41880fc549b66e553a6bc00b` §1.3 (focusing on the concrete BCC/FCC Cayley-graph spinor QCA dispersion theorem rather than operational/hidden-variable QM interpretations). (1) Verify and cite D'Ariano–Perinotti (2014, DOI `10.1103/PhysRevA.90.062106`) and Raynal (2017, DOI `10.1103/PhysRevA.95.062344`) on discrete BCC/FCC Weyl/Dirac QCA `O(k^3)` UV dispersion, contrasting their free continuous mass parameter `m in [0,1]` against QOU's zero-fit `q_0`-pinned knot mass spectrum. (2) Connect `fredkin1982` conservative bit-count conservation + ancilla-sink routing to QOU's Hardware Soundness Groebner remainder shedding.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math: gist formalisation. Verdict: open; math, goes on theme card G. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-20 narrowed (render/citation lane, session https://claude.ai/code/session_01Qmmkt4tjYwXRkDpmxdQaM7)
Library half done already: `references.bib` holds `raynal2017` (PhysRevA.95.062344) and the D'Ariano–Perinotti 2014 entry (PhysRevA.90.062106), and `folio/schema/references.ts` registers them. No content block cites them yet. What remains (citing them in a block, and the Fredkin homomorphism) is a content/math change and needs an owner card.
