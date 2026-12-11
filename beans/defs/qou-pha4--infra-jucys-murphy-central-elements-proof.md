---
# qou-pha4
$schema: bean/1.0.0
title: 'Infra: Jucys-Murphy central elements proof'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-04T01:39:43Z
updated_at: 2026-12-07T16:24:13Z
parent: qou-1oif
---

Blocks: jucys_murphy_central_elements_qou.lean (2 sorries — jm_commutes_with_generators, jm_esymm_central). Needs induction on n + IwahoriHecke quadratic relation. Ref: [jucys1974], [murphy1992].

## Progress 2026-11-17 (Round 65 — PR #8331)

- Formalized in `folio/quantum-observable-universe/lean/QOU/Foundations/CumulativeSwapCentralityTabloidTransitionCellProductFactorialCurlTrace.lean` (Lean 4.24.0, `0` `sorry`, `0` `axiom`, `0` warnings, `0` directory-mode static vacuity & borrowed-name advisories).
- 80-dps `mpmath` numerical witness stamped in `computations/probes/cumulative-swap-centrality-tabloid-transition-cell-product-factorial-curl-trace.witness.json` (`scriptHash = 9e4c62bb8c28`, `scriptCommitSha = 4331c3d6858037c7a16d08f2202e77af0fee8a52`, `HEAD = 69f8f329d2048eae2ceddcc8d14985dd544d587f`).
- PR: https://github.com/litlfred/qou/pull/8331 (`ready: 69f8f329d2048eae2ceddcc8d14985dd544d587f`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-07 — triage (thread "Build the Lean and Mathlib foundations", milestone qou-rtxm)
Claimed. Measured on main e38f29984: JM commutation and e_d centrality are already proved in HeckeTemperleyLieb/GeneralNJucysMurphyAndBernsteinCenter.lean (`heckeJM_comm`, `heckeJM_elemSymm_central`, any CommRing, q·qi = 1). What was open: the content block prop:jucys-murphy-central-elements-qou still pointed its lean.ref at the self-assuming `jm_esymm_central` (centrality as a structure field). Rewiring it to derived theorems `jm_elements_commute_hecke` / `jm_esymm_central_hecke` on branch claude/project-thread-n7g1c5. The Murphy spectrum field stays.
- PR https://github.com/litlfred/qou/pull/12879 (issue #12878), head 429a98f379d4. Merge needs the owner. Status stays in-progress until it lands.

## 2026-12-07 — triage (thread "Build the Lean and Mathlib foundations", milestone qou-rtxm)
Done: PR #12879 merged 2026-12-07.
