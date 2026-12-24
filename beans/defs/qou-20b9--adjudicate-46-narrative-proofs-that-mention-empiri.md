---
# qou-20b9
$schema: bean/1.0.0
title: Adjudicate 46 narrative proofs that mention empirical data
status: completed
type: task
priority: high
tags:
    - narrative-proof
created_at: 2026-11-29T14:51:23Z
updated_at: 2026-12-22T17:47:01Z
parent: qou-uisz
---

Voice review 2026-11-29 done (8 reviewer agents, 504 proofs): pass 339, warn 27, fail 138. Report: /mnt/project-files/narrative-proofs-2026-11-29/voice-review.md; per-proof verdicts: voice-review/merged.json. Failing proofs per criterion: not yet a proof 66; empirical value inside proof 57; internal/agent talk 38; off-register 39; audit narration 31. Ten reported mathematical errors listed in the report (unverified). Next: owner picks the fix route; no qou PR without owner OK.


## 2026-12-03 — tracker drain (thread "Drain the bean tracker", session https://claude.ai/code/session_0151ZZJypLeTKo9DvKHHZBmx)

Status in-progress -> todo. No update since 2026-11-30 or earlier and no live owner in the 2026-12-03 swarm status (/mnt/project-files/swarm-status/status.md, section 4). Not closed: the bean's own open items still stand. Nothing in the body was changed. Re-claim with `beans update <id> --status in-progress` when working it.

_2026-12-07T13:31:35Z_ — Claimed by claude/proof-exposition-lpep-2026-12-07 — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 adjudicated, closed (thread "Clear stalled milestone items, part 1", session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE)
Re-measured on main checkout 893b683db6. Of the 46 proofs listed in /mnt/project-files/narrative-proofs-2026-11-29/empirical-in-proofs.json, 17 files are gone or moved, and only 4 of the rest still match any of CODATA/AME/PDG/MeV/ppm/ppb/measured/empirical/observed; each of the 4 uses the word in its plain sense or says that no measured value is used. A scan of all 965 narrative proofs finds no proposition, theorem, lemma or corollary whose argument uses a measured value. What does carry measured numbers is attached to conjectures or a remark and says so (six-term-per-derivation-weights, three-calibration-inputs, binding-scale-catalan, hook-weight-derivation, q-beta-radius-of-convergence-gate, nuclear-word-classification, atom-word-mass-derivation) with one label to tidy: mass-theory/q-beta-direction-sanity-gate-proof.md belongs to a remark but is headed **Proof** and ends with a tombstone, and hook-weight-derivation-proof.md is an argument sketch that ends with a proof square. Relabelling is a content edit, so it goes with the next owner card.
