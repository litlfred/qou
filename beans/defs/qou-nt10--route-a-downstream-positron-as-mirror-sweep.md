---
# qou-nt10
$schema: bean/1.0.0
title: 'Route A follow-up: re-derive the sites that use the positron as the mirror word'
status: completed
type: task
priority: high
tags:
    - named-choices
created_at: 2026-12-05T08:55:00Z
updated_at: 2026-12-14T23:46:29Z
parent: qou-nt04
---

Owner card 2026-12-05 08:41Z, "Route A: weights flip": antiparticle = dual weights (T3 ↦ −T3, word unchanged); crossing reversal = time reversal. Core blocks changed in PR #11720. Sites still writing e⁺ = σ0⁻¹σ1⁻¹σ0⁻¹ or antiparticle = crossing reversal (list in docs/audits/2026-12-05-borromean-vs-positive-quark-crossings.md §Decision): particle-nf-table, breit-wheeler-vertex, chirality-trefoil-electron-positron, beta-decay-skein-properties, knot-operator-selection-proof (positron demand profile), fundamental-particles-intro, lepton-number-categorical-properties, parity-violation-skein-interpretation, two-photon-pair-production, cp-violation-*. Each needs a derivation check: does the result use the mirror word (then it is a time-reversal statement) or the antiparticle (then the word is unchanged and only weights flip)?

## 2026-12-14 — reconciled (milestone drain batch E, thread "Work the strangler and mass-formula beans", session https://claude.ai/code/session_01Qmmkt5DCoqzswwWafzPcYV)
Swept. PR #11774 (merged 2026-12-05) rewrote the Route A sites listed in docs/audits/2026-12-05-route-a-positron-mirror-sweep.md; #11787 and #11788 aligned the whole-weight ruling and the Lean. The CP-image re-check (owner card 2026-12-07 16:31Z) landed in #13041, #13087 and #14280, all merged.
