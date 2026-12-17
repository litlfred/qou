---
# qou-9k9a
$schema: bean/1.0.0
title: 'Formalise the Jucys–Murphy content spectrum on Specht modules in Lean (lem:piece-a-specht-character-trace, provedIn jucys1974)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - citation-lean
created_at: 2026-12-11T20:16:43Z
updated_at: 2026-12-16T22:55:19Z
parent: qou-pcit
---

lem:piece-a-specht-character-trace is case (c): provedIn jucys1974 (symmetric functions of the JM elements act on S^μ by the content evaluation) with sagan2001 Ch. 1–2 (Artin–Wedderburn for C[S_n]). Its lean.ref QOU.BraidKnot.PieceA.trace_centralC2_specht_module derives the traces from these representation-theoretic inputs supplied as hypotheses; it is a wrapper around the cited theorem.

Owner card 2026-12-11, verbatim option: "Cite + Lean bean (Recommended)" (docs/coordination/owner-rulings.md). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Block: folio/quantum-observable-universe/mass-theory/piece-a-specht-character-trace.

## Done when

Lean proves that Σ L_i² acts on S^μ by Σ_{□∈μ} c(□)² (Specht modules from Mathlib or a Young-seminormal model) and the regular-representation trace; lean.ref points at it.

## 2026-12-16 — Closed in PR #15313
Ring-first Stage-`T2` `[CommRing R]` Lean formalisation (`0 sorryAx`) merged onto `main` in PR `#15313`.
