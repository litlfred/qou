---
# 6chz
$schema: bean/1.0.0
title: 'T3 [BLOCKED]: geometric-Langlands infra (q-opers, eigensheaves, LocSys, Bun_G) → q-GL family'
status: draft
type: task
priority: normal
tags:
    - documented-wall
    - keystone-infra
    - tier3
    - reorg-2026-10-04
created_at: 2026-06-25T17:06:54Z
updated_at: 2027-01-01T05:22:00Z
parent: qou-spm2
---

q_oper_hecke + q_gl_fiber_functor + q_gl_kummer_filtration + q_gl_classical_limit need geometric-Langlands objects absent from Mathlib AND QOU. Research-grade; keystones stay structurally abstracted (honest §3b). Document the gap; do not fake.

## Round 91 Lean 4 + 80-dps Witness Formalization (PR #8487)
- Module: `QOU.Foundations.SeminormalInversionDescentBranchingBridgeHypothesisLinkStabilisationConjugationFourComponentOperFiltrationJointPeriodBraidSplit`
- Commit 1 (code + probe): `ac300d2c8e5f49854ec28ab33d09e033225201c1`
- Commit 2 (`.witness.json`): `e92637de21c829df89a2f80bfc1da64dc805a438`
- PR: https://github.com/litlfred/qou/pull/8487

## 2026-11-22 — wave-2 applicability review (thread "Build ribbon categories and QFT math cores")

**Verdict: NEEDS-OWNER.** Geometric-Langlands objects (q-opers, Bun_G) are absent from Mathlib and QOU, and nothing on the current derivation chain (γγ, confinement SDP, two-term trace) reads the q-GL family. Recommend leaving it as a documented wall or scrapping; owner call.

Round-91 note cites open batch PR #8487, not evidence.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-07 — triage (thread "Build the Lean and Mathlib foundations", milestone qou-rtxm)
Applied the recorded recommendation (coordinator relay, 2026-12-07 16:33Z; reversible bookkeeping, no content change). Marked a documented wall: geometric-Langlands objects (q-opers, Bun_G, LocSys) are absent from Mathlib and QOU, and nothing on the current derivation chain reads the q-GL family. Status draft + tag documented-wall; reopen to todo if the q-GL family becomes load-bearing.

## Moved to Speculative Milestone `qou-spec` (2027-01-01)

Re-parented to `qou-spm2` under dedicated 8th milestone `qou-spec` (*Speculative & Off-Core Open Problems*) per owner directive.
