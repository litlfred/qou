---
# qou-ywsk
$schema: bean/1.0.0
title: 'Phase 4: Move brings-surface blocks to eightfold-way'
status: scrapped
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - 8f-arch
created_at: 2026-08-04T01:29:46Z
updated_at: 2026-12-22T11:00:00Z
parent: qou-8lxd
---

## Body added 2026-10-10 — bean was TITLE-ONLY for 9 weeks

**Task:** move Bring-surface blocks into the `eightfold-way` chapter (Phase 4 of
#5023 §10).

**State, verified 2026-10-10:** NOT done.
`folio/quantum-observable-universe/brings-surface/` holds **181** blocks.

**That number is the finding.** At 181 blocks this is a chapter-scale migration,
not a tidy-up, and it is the owner-gated 8 -> 4 restructure. Owner-gated.

**Scoping question for whoever picks it up:** the plan says *Bring-surface
blocks*, not *the whole chapter*. Which subset? Nobody has written that down,
and the two readings differ by ~175 blocks. Settle that before touching anything.

## Round 68 Update (PR #8247)
- Formalized in `DetanglerDagFinkelsteinNucleonThreeChapterShellFillingAndBringsScoping.lean` and verified via 80-dps `mpmath` witness in PR #8247.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8247, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-12-22 — claimed (drain round 4, thread "Derive the binding slope across the α step"; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)

Scrapped as superseded: the 2026-08 eightfold-way three-chapter plan (#5023 §10) is replaced by the three-volume structure. Evidence: owner ruling 2026-12-18 (docs/coordination/owner-rulings.md): "The paper is three volumes after front matter ... This replaces the seven-volume MEQOU split of 2026-11-28, and the planned Standard Model volume of 2026-12-10 becomes the Standard Model part of Volume II. ... Bring's surface is in Volume I, with its particle-named sections moving to Volume II"; bean qou-hd19 records "All six steps of the owner-approved reorg plan were already on main" (2026-12-19). Any further block move goes one PR at a time after its own owner tap, under that ruling, not under this plan.
