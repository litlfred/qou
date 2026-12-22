---
# qou-tknh
$schema: bean/1.0.0
title: 'Lean: rename bare_mass_invariance theorem in antiparticle_crossing_reversal.lean'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-04T19:09:26Z
updated_at: 2026-12-22T12:10:00Z
parent: qou-wp3h
---

## Progress Update (2026-11-16 — PR #8160)
- **PR:** [`litlfred/qou#8160`](https://github.com/litlfred/qou/pull/8160) (`c0fb591249c67f13f6a77b40075589852babb011`)
- **Resolution:**
  - Verified that the Lake module `folio/quantum-observable-universe/lean/QOU/Torsion/antiparticle_crossing_reversal.lean` was already updated to `m_topological` / `impl_topological_mass_invariance`, whereas the content-block sibling `folio/quantum-observable-universe/predicted-spectra/antiparticle-crossing-reversal.lean` still defined `theorem bare_mass_invariance`.
  - Renamed `bare_mass_invariance` in `folio/quantum-observable-universe/predicted-spectra/antiparticle-crossing-reversal.lean` to `topological_mass_invariance` (matching Claim 4 in `antiparticle-crossing-reversal.md`), updated `antiparticle_crossing_reversal` to invoke `topological_mass_invariance`, updated docstrings from "bare mass" to "topological (relational) mass", and kept `@[deprecated topological_mass_invariance (since := "2026-11-16")] abbrev bare_mass_invariance` for backwards compatibility (`0` `sorry`, `0` self-assuming audit hits).
  - Status kept at `in-progress` pending PR #8160 merge and owner verification.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.



## 2026-12-15 — checked against main's Lean (milestone drain qou-sfms, batch A, theme card 'lean' option A)
Not done on main 6fcf4f721e: predicted-spectra/antiparticle-crossing-reversal.lean:82 still declares theorem bare_mass_invariance (the PR #8160 rename never merged). The rename touches a content-block sibling, so it needs the owner's go. Status unchanged.
Thread: session https://claude.ai/code/session_01Qmmkt5ZMWZazqDu6gwQaua

## 2026-12-22T10:20Z claimed, card posted (thread "Work the backlog, lane 1 of 3 (evening)")

## 2026-12-22T10:15Z (thread "Work the backlog, lane 1 of 3 (evening)")
Owner tapped "Correct both" 09:52Z. PR #17133 (issue #17111), head a12b3092c7. Close when it merges.

## 2026-12-22: closed
PR #17133 merged 11:21Z (ae726d323e), with the owner's OK on a card; content checked on main.
