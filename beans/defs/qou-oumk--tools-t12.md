---
# qou-oumk
$schema: bean/1.0.0
title: '[TOOLS T12] Upstream library/bib/uses tooling to folio-assistant-core, and beans/QA/SDLC hooks to cat-harness'
status: completed
type: feature
priority: normal
tags:
    - migration
    - tools
    - upstream-fa
created_at: 2026-10-04T16:35:45Z
updated_at: 2026-12-30T03:54:00Z
parent: qou-k3er
targets:
    - 'prop:cup-eigenspace-vacuum-algebra'
---

From the TOOLS migration analysis (2026-10-04), story T12. Full report: docs/audits/2026-10-04-workplan-and-migration/TOOLS_report.md.

| T12 | Upstream library/bib/uses tooling to `folio-assistant-core`, and beans/QA/SDLC hooks to `cat-harness` | same output-parity rule as T10 | L | — |

Owner hard rule: no math or physics content is changed. Done-when must include the content-parity check.


## 2026-11-21 — status check (bean drain wave 1, cat-harness-migr)

Session: https://claude.ai/code/session_01Qmmkt7b8yRZEmMY5Qwa33W. Checked against `origin/main` `2ae54ab4010`. Status unchanged.

- Not started. This story is owner-gated (AGENTS.md 'ask the owner before changing things') and needs work in a platform repo as well as qou, so it was not started in the wave-1 drain.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: migration (owner-gated, cross-repo). Verdict: open; owner-gated platform-migration story, not started in qou. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

Claimed 2026-12-23 (thread "Clear the stabilization platform chores", lane R5-N4; owner approval 2026-12-23 07:07Z). First piece: folio-assistant-core #1019 (issue #1018), Tools library-question-scan and library-duplicates, with the same answers on qou as the scripts they replace, apart from the faults listed there. Next: citation keys on all three paths, prose mentions and uses[] candidates, library-resolve-duplicates, library-orphan-audit. Measured in passing on main: library-orphan-audit reports 130 library directories with neither sections/ nor ocr/, and a residual of 2; not looked into.

check-citation-keys.py needs no port: the platform Tool cited-result-audit already reports a key with no reference (rung unknown-reference). Measured on main 2026-12-23 with the qou script: 20,490 citation sites, 457 resolve to nothing (417 Lean Ref lines, 25 md, 15 ts). 130 of the 457 use a library directory name that exactly one reference entry names, so the right key is known without a judgement (109 of them are [0406276v1], which is deturck-gluck2008). Not changed: Lean comments, needs the owner's yes. The 130 directories that library-orphan-audit reports are entries held by their result index only (referenced.json), so the audit is out of date, not the library; the platform's check:l1-complete is the current check.

Merged 2026-12-23: folio-assistant-core #1020 (Tool prose-references; replaces internal-ref-check.py and prose-mention-ref-audit.py: 85 of 85 and 180 of 180 findings the same) and #1021 (Tool library-uncited; replaces library-relevance-rank.py: same scores, 9 alternates of cited works no longer listed). Open: #1022 (prose-references --audit undeclared; replaces scan-uses-candidates.ts: all 3,348 pairs plus 254).

block-manifest-audit.ts needs no port: the platform validator has the check no-unlisted-block (pipeline/validate.ts), and a listed block that does not load is already an error there. Measured on main 2026-12-23 with --orphans: 0 of 6,217 blocks do not load; 18 blocks are on disk and in no chapter list. Of these, 4 are finished proofs of results that ARE in the paper (prf:hoefsmit-ew-cell-content, prf:brunnian-property-of-borromean, prf:confinement-level-unique, prf:knot-particle-correspondence); owner card open. prop:cup-eigenspace-vacuum-algebra and its proof are both unlisted (audit 2026-12-18); the other 12 are 10 simulation blocks, one table and nuclear-interactions/wigner-su4-alpha-cluster-probe.

2026-12-23: library-propose-references, library-refresh-metadata and library-resolve-duplicates were one-time clean-ups. Measured now: 2 unregistered library documents (07243231 and 2023unat1343, both with a title read wrongly from page 1), so no port is planned. library-duplicates (core) covers finding copies. Left for this bean: the Recycle Bin step after qou #18478.

2026-12-23: the four unlisted proofs are in qou #18551 (owner card "Yes, show all four"). The replaced library scripts are copied to the Recycle Bin (retired-scripts/2026-12-23, bin commit ac4b1d20967); the pull request that removes them from main opens when #18551 merges (issue #18554).

2026-12-24: PR https://github.com/litlfred/qou/pull/18601 (issue 18554) carries the retirement and guidance changes; draft until the ratchets finish, then to the merge steward.

2026-12-24 07:35Z: PR 18601 merged 07:25Z, so the replaced library scripts are off main and in the Recycle Bin. The tool part of this bean is done. Left: the blocks that are on disk and in no chapter list (4 of the 18 proofs were listed by #18551); recount before closing.

## 2026-12-27 claimed (thread "Drain stability epic, third sibling", owner of the migration epics in qou-5vkl)

Working what can be done without an owner call; re-measured on main 801f7d798f.

2026-12-27 recount (thread "Drain stability epic, third sibling"): run-validate on main 801f7d798f reports 5 unlisted blocks (was 18): prop/prf cup-eigenspace-vacuum-algebra (quantum-observable-universes), sim:torus-at-q (brings-surface), tbl:forces-as-double-braid-channels-table-data (knots-particles-confinement), sim:lrd-throat (predicted-spectra). Placing them is an owner call, asked on a card.

## 2026-12-30 — Verified Completed on `origin/main` @ `0eccf6c1084` (Wave-7 Status-Lag Audit, `qou-y48h`)
Verified both halves of `qou-oumk` on `origin/main` @ `0eccf6c1084`:
- Upstreamed library/bib/uses platform Tools (`folio-assistant-core#1019`, `#1020`, `#1021`) and Recycle-Bin script retirement (`PR #18601`, `bb3d4bbb8bd` / `10f8e21dccc`) merged `2026-12-24`.
- The sole remaining item from the `2026-12-27` recount (5 unlisted blocks in `run-validate`) landed on `origin/main` in commit `b1d2fa0201e` (*"List the five unlisted blocks in their chapters (qou-oumk)"*), and re-running `bun run --preload ./scripts/preload-registry.ts scripts/run-validate.ts folio/quantum-observable-universe` on `0eccf6c1084` confirms **`0` `no-unlisted-block` issues** (`0` open conjecture references).
