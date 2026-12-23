---
# qou-spg1
$schema: bean/1.0.0
title: 'Springer''s theorem for GL_n (arXiv 1909.06744, Thm 2.1): Lean proof'
status: completed
type: task
priority: normal
created_at: 2026-12-23T01:15:00Z
updated_at: 2026-12-23T01:15:00Z
parent: qou-5vkl
---

`SpringerThm21` was a cited statement about free data.

2026-12-23 01:15Z: proved for all data that satisfy two point-count properties (`springerThm21_of_pointCounts`); such data exist (`exists_pointCounts`); d_x = n(mu) follows (`dim_eq_nStat`). With no assumption: the number of complete flags fixed by a nilpotent of type lambda is f^lambda q^n(lambda) + lower order (`card_fullFlag`). Axioms propext, Classical.choice, Quot.sound. Files: /mnt/project-files/springer-lean-2026-12-23/. Text for review: https://claude.ai/artifact/BfjF23i2jWrMGZA6DMMoNo. Owner, 2026-12-23 01:50:01Z, card: "Add it, merge when checks pass".

2026-12-23 02:20Z: the paper text is written; reading it against Lean removed four unused assumptions (`springer_of_topCounts` needs only non-zero representations with the two counts). Waits for PR 17875, then its own PR.

Open: the two properties for the actual etale cohomology (Lefschetz trace formula with purity; Borho-MacPherson sign part) stay cited, since Mathlib has no etale cohomology.

## Done when

The owner has answered the card, and the pull request it approves, if any, is merged.

2026-12-23 04:20Z: approved by litlfred (DR-2069), https://github.com/litlfred/qou/pull/17979 (issue 17942).

2026-12-23 06:10Z: PR 17979 is merged.
