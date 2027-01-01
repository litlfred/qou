---
# qou-w23g
$schema: bean/1.0.0
title: Prove or refute conj:cs-evaluation-faithfulness
status: completed
type: task
priority: normal
tags:
    - conjecture
    - predicted-spectra
created_at: 2026-12-07T23:46:36Z
updated_at: 2026-12-27T15:04:32Z
parent: qou-ga2i
---

Tracking bean for conj:cs-evaluation-faithfulness (folio/quantum-observable-universe/predicted-spectra/cs-evaluation-faithfulness.ts), added for result-completeness case (b). Done when the conjecture is proved here (narrative + Lean + agreement pass), cited as proved elsewhere (provedIn), refuted, or retired to fsh-guts with the owner's consent.

## 2026-12-27 — see qou-s4xp: both natural definitions of Phi_n are settled in Lean drafts (collapse at n >= 1; failure at n = 9 for the winding split). Owner card pending. https://claude.ai/code/session_01Qmmkt9PdEQ9PEGgumienYD



## 2026-12-27 12:19Z
Two natural definitions of Φ_n were tested in Lean. (a) Over the brane tower, evaluating the lift by zero sections gives Φ_n = 0 for n ≥ 1, and that tower has no obstruction classes. (b) Splitting Vol(4₁) by powers of its shape parameter gives zero at every multiple of 3, where Bring's Kummer class is nonzero from n = 9 on. litlfred chose 'Replace with the theorem' for both conjectures, so qou-s4xp, qou-w23g and qou-12ge close together once that change merges; an owner card for the PR is pending.

## 2026-12-27T15:04Z closed
Merged in litlfred/qou#20716 (9b56265c17): both conjectures are replaced by prop:tangent-tower-evaluation and rem:tangent-tower-evaluation and retired to fsh-guts. Neither was proved as stated, because the level terms were never defined.
