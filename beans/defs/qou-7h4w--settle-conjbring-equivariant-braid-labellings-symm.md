---
# qou-7h4w
$schema: bean/1.0.0
title: 'Settle conj:bring-equivariant-braid-labellings: Symmetric braid labellings of Bring''s surface'
status: todo
type: task
tags:
    - conjecture
    - filed-2026-12-22
created_at: 2026-12-22T11:24:29Z
updated_at: 2027-01-02T15:00:21Z
parent: b9cj
targets:
    - 'conj:bring-equivariant-braid-labellings'
---

Tracking bean for the conjecture block conj:bring-equivariant-braid-labellings in the brings-surface chapter of the QOU paper (block status on main 2026-12-22: -). The owner's three-way rule (2026-12-07) asks every conjecture to carry a tracking bean; this one was filed 2026-12-22 when the owner chose "File all of them". Settle it: prove it (narrative proof plus non-vacuous Lean), refute it, or reduce it to named premises. Ask the owner on a card before any math PR.

2027-01-02: Thirty strands is the least, by a proof by hand from cited braid facts, reviewed twice; Lean for its separate cases is in PR #22848. Stays a conjecture: canonical reduction systems, periodic braids and the induction are not in Lean. PR #22816, merged 2027-01-02T11:48:28Z (audit docs/audits/2027-01-02-foundations-and-bring-conjectures.md).

2027-01-02: The fact about periodic braids now needs only that braid groups have no torsion. Still cited: centralisers of pseudo-Anosov braids and canonical reduction systems. Stays a conjecture. PR #22889, merged 2027-01-02T14:55:05Z (audit docs/audits/2027-01-02-foundations-open-parts.md).
