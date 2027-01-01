---
# qou-5p7n
$schema: bean/1.0.0
title: 'EPIC: §3b disclosure backlog — 125 of 147 self-assuming projections lack the disclosure sentence'
status: scrapped
type: epic
priority: normal
tags:
    - epic
    - vacuity
    - issue-2472
created_at: 2026-08-10T01:47:52Z
updated_at: 2027-01-01T05:18:00Z
parent: b9cj
---

The scanner's §3b placeholder exemption is justified by a stated premise: that these docstrings *"honestly state the content is carried by the context-class axioms with derivation pending"*. PR #4882 codified the honest-placeholder criterion and measured that premise against the 52 §3b-exempt declarations — it failed for 28 of them (54%).

Re-measuring across **all 147** `proof-no-self-assuming-projection` hits (exempt + non-exempt, not just the §3b subset):

| class | count |
|---|---:|
| discloses — premise holds | 22 |
| **asserts `**Theorem/Proposition**`, no disclosure** | **3** |
| **literature-cited, no disclosure** | **24** |
| **bare, no disclosure** | **98** |

So **125 of 147 (85%)** carry no disclosure. Split into four child beans by class and by whether the scanner currently exempts them.

The criterion, the worked examples, and the reason bulk axiom-conversion is unsound: `docs/audits/2026-08-09-honest-placeholder-criterion.md`.

Scope note: this is *disclosure* work — making the prose match what the Lean does. It does not by itself repair any vacuity. A declaration that discloses honestly and remains an unproved projection is fine per §3b; one that does not disclose is a dishonest dodge regardless of the mathematics.



## Reorganisation 2026-10-04

Now the epic for P2.HYG under UMBRELLA: open conjectures (formal mathematics only).

### Round 51 Update (PR #8206)
- [x] Devacuified `qou-zzhw`, `qou-1vu3`, `qou-w61k`, `qou-sz98`, `qou-00c5` in PR #8206 (`aecfe3f528c442bfb5e105f53d801fa139604119`).

## Round 88 Formalization (`litlfred/qou#8471`)
- Formalized in `QOU.Foundations.BraidPlaceholderResweepArchimedeanMarkerPartitionConditionalEdgeCollisionBaseOrderPivotExtensionInstanceProjectionAudit` (`folio/quantum-observable-universe/lean/QOU/Foundations/BraidPlaceholderResweepArchimedeanMarkerPartitionConditionalEdgeCollisionBaseOrderPivotExtensionInstanceProjectionAudit.lean`).
- 80-dps `mpmath` probe & 2-commit witness (`e47fb91c9186e83c35ba5f8afe823fc02682f7fa` -> `eb5a105f27408ec654ee82cac266aca18e9361f3`, `scriptHash = scriptSha256 = 76b0a54b7612529d0460197f1a503d128d9ca3acb85f7c16e201490dd4b263d6`).
- PR: https://github.com/litlfred/qou/pull/8471

## Round 89 Formalization (`litlfred/qou#8474`)
- Formalized in `QOU.Foundations.AxiomDischargedScopeUnencodedCarrierFilterDownstreamInstanceBindingDeLaunderedEnrichmentSiblingPreservationRebuild` (`folio/quantum-observable-universe/lean/QOU/Foundations/AxiomDischargedScopeUnencodedCarrierFilterDownstreamInstanceBindingDeLaunderedEnrichmentSiblingPreservationRebuild.lean`).
- 80-dps `mpmath` probe & 2-commit witness (`849ef0b15f72606c848eb897a5fda003d289f504` -> `2fff5cb2db76633d952c403baec2a6519c2cf61d`, `scriptHash = scriptSha256 = 2a824ebc8929957fb1b4acfb6fc295d57631c4e806a1217ab45cd79c79b1902b`).
- PR: https://github.com/litlfred/qou/pull/8474


## 2026-12-03 — tracker drain (thread "Drain the bean tracker", session https://claude.ai/code/session_0151ZZJypLeTKo9DvKHHZBmx)

Epic status in-progress -> todo. Epic itself not updated since before 2026-11-25, and after this drain it has no in-progress child (qou-n4r9's only one, qou-kb8t, was closed in the same drain). Its open children are unchanged and still open. Set back to in-progress when someone picks the epic up.

## 2026-12-07 claim (thread "Close open formal conjectures", session https://claude.ai/code/session_01Qmmkt5578rmTPRfWrgoQPV)

Claimed by the b9cj milestone sibling. Re-measured on main e38f29984 with `folio/pipeline/lean-vacuity-axiom-audit.ts`: 70 `proof-no-self-assuming-projection` hits (was 147); about 32 have no disclosure in the docstring. Adding the disclosure sentence (docstring only; no statement, kind or proof changes).

2026-12-07: PR https://github.com/litlfred/qou/pull/12876 (issue #12875) adds the disclosure sentence to 24 of the 25 undisclosed exempt hits (docstring only). Remaining: the 10 counted hits, which are a defect question, not a disclosure one; audit `docs/audits/2026-12-07-5p7n-disclosure-remeasure.md`.

## Pass-2 Consolidation (2027-01-01, Owner Option B)

Status set to `scrapped` (preserved/merged into `qou-ncxf`). Aug-2026 §3b disclosure campaign superseded; summary and 4 open Lean items (`cnd4`, `qou-1n7g`, `qou-9w89`, `qou-yl86`) merged into `qou-ncxf`, and resolved placeholder item `95jh` completed.
