---
# qou-q4ol
$schema: bean/1.0.0
title: 'E_i ≅ P¹ cannot embed in the 2-disc D_i (lem:topological-mass-transient-localisation): integration domain of MI∫_{E_i} undefined'
status: todo
type: bug
priority: normal
created_at: 2026-12-31T15:56:50Z
updated_at: 2026-12-31T15:56:50Z
parent: qou-8p6w
---

Found while scoping qou-8p6w G2 (draft PR #22228, audit docs/audits/2026-12-31-qou-8p6w-g2-g3.md). The transient-localisation proof puts the exceptional divisor E_i ≅ ℙ¹(ℂ) inside the 2-disc D_i ⊂ Σ. A 2-sphere cannot embed in a 2-disc (invariance of domain: its image would be open and closed in the disc, so the whole disc, which is not compact). So the domain of MI∫_{E_i} in conj:topological-mass-dilogarithm and lem:topological-mass-transient-localisation is not defined as written. Needs: the intended space (blow-up of a 4-manifold? a map rather than an embedding?) stated, then the lemma corrected. Content change, so ask the owner before editing.
