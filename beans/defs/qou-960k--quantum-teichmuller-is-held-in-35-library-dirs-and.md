---
# qou-960k
$schema: bean/1.0.0
title: Quantum Teichmuller is held in 35 library dirs and used in ZERO content blocks
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-09-04T10:28:54Z
updated_at: 2026-12-01T14:59:36Z
parent: qou-mub3
---

MEASURED 2026-09-04. Held-but-unused, the largest such body found this session:

  term                          content/  docs/  library/ dirs
  quantum Teichmuller              0        3        35
  Fock-Goncharov                   0        3         4
  skein algebra of the torus       0        0         2
  peripheral torus                 0        0         7
  recursion ideal                  0        0         3
  noncommutative A-polynomial      0        1         4

35 held directories on quantum Teichmuller and ZERO content blocks using it.

WHY IT MATTERS RATHER THAN BEING TRIVIA: bean qou-52fu (completed 2026-08-04, epic qou-8lxd) answered 'does hyperbolic geometry on the complement give SU(3)?' with NO - holonomy is rho: pi_1 -> PSL(2,C), rank 1 - and named the rank-2 route as 'the PGL(3,C) analogue: Garoufalidis-Thurston-Zickert gluing equations for PGL(n), Fock-Goncharov coordinates, higher Teichmuller'. That is exactly this machinery. So the corpus identified the rank-2 lead, and has 35 sources for it on disk, and has never written a block against them.

NOT A CLAIM THAT THE ROUTE WORKS. qou-52fu proposes it; nothing here evaluates it. This bean records only that the sources are held and unused, so the next agent does not conclude from a content/ grep that the material is absent - which is the mistake made four times in this session.

SCOPE OF THE MEASUREMENT: library/*/sections/ only. NOT searched: library/*/ocr/ (25 dirs carry one and a sections-grep is blind to them) or the PDFs themselves. corpus_search (path 0) unavailable for a fourth session.


## CORRECTION 2026-09-04 (bean qou-g1m8) -- the count stands, the INFERENCE does not

This bean reads its own measurement as "35 held sources for the rank-2 route".
Re-measured, that is wrong: the 35 "quantum Teichmuller" dirs are the RANK-1
PGL(2,C) quantisation the corpus ALREADY uses (Baseilhac-Benedetti, state
integrals, Faddeev dilogarithm) -- not rank-2 material.

Fock-Goncharov, measured at library/*/sections/ (case-insensitive, hyphen or
space): 4 dirs -- arxiv-1204.4824v2, arxiv-1207.6711v1, arxiv-2304.12545v1,
hyperbolicandneumann. Of those, ONE is on-point: arxiv-1207.6711v1 =
Garoufalidis-Thurston-Zickert, "Gluing equations for PGL(n,C)-representations of
3-manifolds", with 109 occurrences of PGL(n, C). The other three mention it once
each.

So: ONE substantive held source for the rank-2 route, not 35.

The bean's own caution -- "so the next agent does not conclude from a content/
grep that the material is absent" -- was right and is untouched. What needed
correcting is the opposite over-read, which the bean's framing invites.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8434, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## Active Lease (`qou-s028` Write-Ahead, 2026-11-28T23:31:27Z)
- **Holder:** ws17-oa-exp-tangent (`5dae88fc`)
- **Worktree:** `/Users/litlfred/space_cats/qou-wt/ws17-oa-exp-tangent`
- **Branch:** `claude/drain-960k-quantum-teichmuller-higher-rank-gluing-20261128`



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

Closed post-merge: landed on origin/main in PR #10249 (6b35439896e).
