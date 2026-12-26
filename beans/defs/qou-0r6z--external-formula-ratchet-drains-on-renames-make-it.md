---
# qou-0r6z
$schema: bean/1.0.0
title: 'External-formula ratchet drains on renames: make it value-based'
status: in-progress
type: bug
priority: high
tags:
    - fit-audit-2026-12-25
    - needs-owner
created_at: 2026-12-25T14:40:00Z
updated_at: 2026-12-25T14:40:00Z
parent: qou-myts
---

Finding of the 2026-12-25 retirement fit audit (docs/audits/2026-12-25-ntable-ftable-retirement-fit-audit.md (PR pending, branch claude/retirement-fit-audit-2026-12-25)). Audit only: no row was changed; what to do with the row is the owner's call.

scripts/external-formula-ratchet.py (#19120) matches variable names only, case-sensitively, in *_probe.py, with no --admit; retiring commits narrowed rules (18a59ed495e, 61200d8b387, 14b9cdd4212). Original rules on main: 59 files; today's: 11. Draft value-based patch in project files (flags 261 files; needs tuning or one admitted baseline).

_2026-12-26_ — Note (thread "Derive the Dirac operator follow-ups"): main bf35843275a (2026-12-25) already makes the ratchet value-fingerprinted (a rename is not a drain) with --admit for growth. The fuller value/data-flow detector (scripts/measured-input-ratchet.py) is drafted in /mnt/project-files/ntable-fit-audit-2026-12-25/ratchet-tuning/. Not claimed.

_2026-12-26T12:20Z_ — Claimed by thread "Derive the Dirac operator follow-ups" (https://claude.ai/code/session_01VQDpPfbmCjxD4Y5mVNx9Cm). PR #19787 lands scripts/measured-input-ratchet.py (value + data-flow, warn-only, baseline 232 files / 1564 class-A findings written with --admit), not wired into strangler-ratchet-diff (owner's call). 25 files were new vs the Dec 25 draft baseline (listed in the PR). Close when #19787 merges; gating is a separate owner decision.
