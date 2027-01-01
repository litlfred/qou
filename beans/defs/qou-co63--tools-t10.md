---
# qou-co63
$schema: bean/1.0.0
title: '[TOOLS T10] Upstream generic Lean audits to folio-assistant-sci (folio/pipeline Lean audits; scripts/lean-*…'
status: in-progress
type: feature
priority: normal
tags:
    - migration
    - tools
    - upstream-fa
created_at: 2026-10-04T16:35:44Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-n4r9
---

From the TOOLS migration analysis (2026-10-04), story T10. Full report: docs/audits/2026-10-04-workplan-and-migration/TOOLS_report.md.

| T10 | Upstream generic Lean audits to `folio-assistant-sci` (`folio/pipeline` Lean audits; `scripts/lean-*` vacuity/axiom/orphan; lean-axiom-guard; lean-content-siblings) | each one exists in sci, takes the root as a parameter, and reproduces qou's current output on qou (same finding set); the qou copy is retired only after that | L | — |

Owner hard rule: no math or physics content is changed. Done-when must include the content-parity check.


## 2026-11-21 — status check (bean drain wave 1, cat-harness-migr)

Session: https://claude.ai/code/session_01Qmmkt7b8yRZEmMY5Qwa33W. Checked against `origin/main` `2ae54ab4010`. Status unchanged.

- Not started. This story is owner-gated (AGENTS.md 'ask the owner before changing things') and needs work in a platform repo as well as qou, so it was not started in the wave-1 drain.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: migration (owner-gated, cross-repo). Verdict: open; owner-gated platform-migration story, not started in qou. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-23 claimed (thread "Clear the stabilization platform chores"; owner approved the platform items 07:07Z and merging green work until 03:59Z on 12-24)

2026-12-23: tranche 1 open, sci #362: tool lean-shape-audits replaces lean-constant-def-under-axiom-audit, lean-decoy-hypothesis-audit, lean-vacuous-theorem-scan, lean-self-assuming-tactic-mode-audit. Same findings on qou folio/ (0, 7, 1, 42). qou copies go to the Recycle Bin after the re-pin; scripts/lean-qa.py calls them at lines 115-131.

Tranche 2 (2026-12-23). In folio-assistant-sci: #363 lean-restatement-audits (self-assuming, sibling-hypothesis, vacuous-existential), #364 lean-local-definition-audits (definition-collapsed, zero-placeholder, borrowed-name), #365 lean-assertion-audits (wide-axiom, empty-carrier, one-sided-binder), all merged; #366 adds self-proved-field, structure-word, uninhabited-class and the shared reader lean_text.py. Same findings on qou as the scripts they replace, over 20,006 files; the two known differences are listed in #364. Already in the platform, no port: lean-duplicate-fqn-audit (check-duplicate-decls.ts) and the sorry/axiom listing of lean-cited-not-proved-audit (lean-audit.ts). Not ported: lean-structure-field-law-audit (one structure at a time). Retire the qou copies after the re-pin; the re-pin waits on qou #18403, which the merge queue holds under the owner's 16:00Z accuracy limit.

2026-12-23, tranche 3. folio-assistant-sci #368 (issue there): the platform checks check-duplicate-decls, check-mirror-drift and check-self-discharging-instances read no file and said 0 found; they now read the folio's packages. Found on qou main: 66 names declared in two library modules (32 module pairs that cannot be imported together; among them all of QOU.Mass.LinkingWeightWedderburn, declared in HeckeTemperleyLieb/ and QOU/MassTheory/), 26 of 133 block copies that differ from the library, 196 instances that prove their own claim (16 trivially). These counts are candidates; nothing in qou was changed. Next to open: Tool lean-name-audits (block names against the library: 533 of 535 pairs of lean-sibling-library-divergence-audit.py found again, the other two were a cut-off name and a name inside a comment; 14 more in other papers or with Greek letters). Replaces lean-sibling-library-divergence-audit.py and lean-name-surface-audit.py; check-duplicate-decls replaces lean-duplicate-fqn-audit.py.

2026-12-23 17:58Z: 14 gates of scripts/lean-qa.py run the science-layer audits on a local branch (bundle round5 lane-R5-N4-pending/guidance-and-retire.bundle). When qou #18478 merges: rebase it, copy the 18 scripts of retire-list.txt to the Recycle Bin from a main checkout, remove them, open one PR. Kept: lean-self-assuming-audit (three probes read its output), lean-prop-field-carrier-audit (lean-prop-field-consumer-split reads it), lean-cited-not-proved-audit (no general equivalent), lean-duplicate-fqn-audit (strict ratchet). lean-ref-check.py is mostly qou's own agreement (issue #11069) and stays.

2026-12-23: the 13 replaced Lean audits are copied to the Recycle Bin (retired-scripts/2026-12-23, bin commit ac4b1d20967); removal and the lean-qa.py switch follow in one pull request (issue #18554) after qou #18551 merges.

2026-12-24: PR https://github.com/litlfred/qou/pull/18601 (issue 18554) carries the retirement and guidance changes; draft until the ratchets finish, then to the merge steward.

2026-12-24 07:35Z: PR 18601 merged 07:25Z: scripts/lean-qa.py runs the science-layer audits and the replaced copies are in the Recycle Bin. Left: the audits still kept in qou that have no general version, named above.

2026-12-27 (thread "Drain stability epic, third sibling"), measured on qou main 29edf2a17e: do the science-layer audits cover the kept `lean-cited-not-proved-audit.py`? Yes, once they are given the same scope.
- Unowned classes: qou's script 669, sci `lean-assertion-audits --audit uninhabited-class` 669 with `--root folio`, same set. With `--root .` sci finds 659, because instances in `docs/audits/*.lean` probe files count as providers.
- Self-proving fields: 15 carriers on both sides; qou's 8 "consumed" are sci's 8 strong.
- Real sorries: 8, all cited, all in fothleitner2003. sci `lean-audit.ts --paper fothleitner2003-quaternionic-flags` gives 8 sorries, 0 uncited. It could not run on qou at all before folio-assistant-sci #381 (issue #380): no `--paper` flag, and qou has six papers.
- Left: the script's prop-field shape table ("self-nominating" vs "parameterised") has no sci counterpart beyond the self-proved-field grades. Retiring the script is an owner call, not done here.
