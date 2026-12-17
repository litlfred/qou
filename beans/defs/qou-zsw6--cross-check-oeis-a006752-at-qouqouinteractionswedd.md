---
# qou-zsw6
$schema: bean/1.0.0
title: 'Cross-check [oeis-A006752] at qou:QOU.Interactions.WedderburnMassFormula.catalan_G'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:35:38Z
updated_at: 2026-11-28T14:42:06Z
parent: qou-mub3
---

The 50-digit catalan_G literal in WedderburnMassFormula.lean feeds alpha_bind and vol_B3 = 8 G. Its only source is a missing .txt. Re-verify the digits against a computed Catalan constant at >= 60 dps in a producer with a witness, so the literal stops depending on a file that is no longer in the tree.

Source: `library/oeis-A006752.txt` (`oeis-A006752`)
Relevance: **undetermined** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

- **2026-11-28 (merge-steward)**: Landed PR `#10034` (`claude/drain-8ed2-seminormal-jm-and-zsw6-20261128` @ `c89a5ca71897`) onto `origin/main` at `1a57e4453d616e131628dc4e4b83956b9973a2de` (`MISSING: 0`, `WedderburnCatalanBridge.lean` + 105-dps probe). Marked `completed`.
