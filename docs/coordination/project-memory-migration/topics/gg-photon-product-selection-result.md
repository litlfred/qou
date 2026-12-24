---
name: gg-photon-product-selection-result
description: Stage 7 (2026-11-18) γγ reselection from γ(φ)γ(ψ): crossing-count minimum is trivial σ₀²/σ₁² under every letter set; nucleon needs a closure filter
metadata:
  type: project
  modified: 2026-11-18T09:05:32.476Z
---
The γγ letters are re-derived from γ(φ)γ(ψ) as braid words. They contain no inverses, so every word is a positive braid and β_Bor can never be reached (positive links have nonzero signature; Borromean has 0).

The selection was FrobeniusSelected (reading 3), with cost = crossing count.
- Pair-term letters (rule A): picks σ₀²/σ₁², a split pair.
- All terms (rule B): picks σ₁.
- Keeping V (option C): still picks σ₀²/σ₁², because V·L₋ = σ₀². β_Bor is feasible there (6 crossings) but not minimal.

So the selection rule decides the nucleon, not the letter set. Two cards are posted to the owner (2026-11-18):
- which letters: A, B or C; A recommended;
- the closure filter; "non-split, 3 components" recommended. That gives a 4-crossing tie: σ₀²σ₁², σ₁²σ₀², L₊L₋, L₋L₊, all 3-ring chains.

Any filter must be pre-registered in qou-99qc before use.

Branch: claude/gg-photon-product-selection-2026-11-18 (commit 68ef4b266). No PR yet; ask first.

**Why:** the n–p break test and Q_β are both waiting on a nucleon word.

**How to apply:** don't treat stage 7 as giving a nucleon. Wait for the owner's filter card. See [[gg-rederive-from-photon-ruling]] and [[gg-alphabet-lpm-ruling]].
