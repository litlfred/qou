---
# qou-l99f
$schema: bean/1.0.0
title: 'OPEN: the derived nucleon closures are hyperbolic (Vol 4.75–16.19 per sign branch) — does an ABSOLUTE per-branch volume enter the mass law, now that the difference is identically zero?'
status: todo
pr: 8302
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-09-07T18:39:58Z
updated_at: 2026-12-22T11:25:26Z
parent: qou-v2om
---

Surfaced by qou-m6gp / PR #7130 (2026-09-07). Leg C of binding_volume_difference_probe is now measured: on the live alternating-core atom word every per-nucleon 3-strand sign-branch closure is a hyperbolic 2-component link (p: L9n10 9.9665, L11a252 16.1911, L7a6 4.7495, L9a21 11.9429; n: L11a252, L9a21, L11n202 8.1957; SnapPy 3.3.2 unverified quad-double), every inter-nucleon interface is a single letter so the atom closure is a connected sum, and Vol(atom) − Vol(free) ≡ 0 on all 800 branches (scope (b), JSJ additivity). NOT excluded: an absolute-volume reading (weight-averaged branch volumes 22.78 / 34.85 / 33.49 / 45.56 for 2H/3H/3He/4He), a non-additive functional of the pieces, a multi-letter interface. The 2026-08-25 audit's §4 KVC 'discharge to 0' no longer goes through on the live word. Options are not yet legible enough to put to the owner; this bean is the parking place. Constraints: mass law is m(K) = m_e·Vol(K)·ρ(K)/ℏ_q² with the muon anchor Vol(4₁) = 2.0299 — a nucleon piece at Vol ≈ 5–16 is 2.3–8× the muon volume, so any absolute reading must first say what the sign-branch weighting is (it is the Hecke cosh/sinh weight, not a free choice) and whether the ρ factor absorbs it. NO FITTING: no branch may be selected because its volume lands.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8302, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

_2026-12-22T11:13:12Z_ — Claimed by claude/project-thread-y44opg (drain round 4, lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg).

## 2026-12-22 — drain round 4 re-check (lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
**Open, released.** No work on main since its last recorded section; what remains is a derivation, a re-scope of content, or a new probe, which needs the owner's pick under the ask-before-changing rule. The owner's lane card (2026-12-22, "Fix the three defects, keep rest") keeps research beans open with a note.
Checked against qou `main` at `7411057e3e`.
