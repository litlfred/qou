---
# qou-fou3
$schema: bean/1.0.0
title: 'Formalise the minimal-genus Z_5-hyperelliptic classification (y² = x⁵ − 1) in Lean (thm:hyperelliptic-z5-classification, provedIn bolza1887)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - citation-lean
created_at: 2026-12-11T20:16:48Z
updated_at: 2026-12-17T01:33:04Z
parent: qou-pcit
---

thm:hyperelliptic-z5-classification is case (c): provedIn bolza1887 §6. Its lean.ref (minimal_z5_classification) takes g = 2 as a hypothesis and proves 2g + 2 = 6; it is a wrapper. The orbit-count step (an invariant set of size 6 under an order-5 Möbius map is one 5-orbit plus a fixed point) is elementary and could be formalised first. Note: origin/main repoints the ref to QOU.X5Classification.minimal_z5_classification_core.

Owner card 2026-12-11, verbatim option: "Cite + Lean bean (Recommended)" (docs/coordination/owner-rulings.md). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Block: folio/quantum-observable-universe/brings-surface/hyperelliptic-z5-classification.

## Done when

Lean proves the orbit/branch-count argument (minimal genus 2) and the normal form of the branch divisor; lean.ref points at it.

## 2026-12-17 — Closed in PR #15324
Ring-first Stage-`T2` `[CommRing R]` Lean formalisation (`0 sorryAx`) merged onto `main` in PR `#15324`.
