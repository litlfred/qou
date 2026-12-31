---
# qou-mbra
$schema: bean/1.0.0
title: 'Prove the modular branching rule for the simple Hecke modules'
status: completed
type: task
priority: normal
created_at: 2026-12-24T00:14:32Z
updated_at: 2026-12-31T16:28:37Z
parent: qou-pcit
---
Issue #18576, branch claude/modular-branching-1798071244. PROVED in Lean, over every field and every q != 0: BraidKnotOctonion/MurphyBranching.lean (branching, branching_iff, branching_zero, branching_simpleHead). General parts: MathlibExt/ModularBranching/* (top part of a simple module, label criterion), MathlibExt/MisraMiwa/{SignatureSum,ContentWords}.lean (signature rule). Remaining: the text (drop the last crystal citation in conj:crystal-graph-realization) needs the owner's card.

2026-12-24T00:21:56Z: the text is on branch claude/modular-branching-text-1798071676; owner card posted.

## 2026-12-31 — Verified Closed

Verified closed on `origin/main` (`f5c90ea0fc0a`): all 13 Lean modules (`BraidKnotOctonion/MurphyBranching.lean`, `MathlibExt/ModularBranching/*.lean`, `MathlibExt/MisraMiwa/{SignatureSum,ContentWords}.lean`) are present with `0` `sorry`, and the text block `folio/meqou-foundations/braids-and-knots/modular-branching-rule.ts` (`QOU.BraidKnot.MurphyContents.modular_branching_rule`, `validation: "leanok"`) is merged on `origin/main`.
