---
# qou-t0no
$schema: bean/1.0.0
title: 'Formalise in Lean the Seifert genus of torus knots and twist knots (cited seifert1935 in thm:embeddability-closure)'
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - citation-lean
    - brings-surface
created_at: 2026-12-11T18:40:00Z
updated_at: 2026-12-11T18:40:00Z
---

Result-completeness drain vol3, 2026-12-11. thm:embeddability-closure now states only the genus bound g(K) <= 4, provedIn seifert1935 for g(T_{p,q}) = (p-1)(q-1)/2, with the twist-knot genus (4_1, 5_2 have genus 1) and the invariance of components under Hopf linking / colour-tube threading argued in prf:embeddability-closure. The Lean sibling embeddability-closure.lean stores the genus as a structure field. Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean".

## Done when

A Lean definition of Seifert genus (or a certified lower bound via the Alexander polynomial degree together with an explicit Seifert surface) for torus knots and the two twist knots, with g(T_{p,q}) = (p-1)(q-1)/2 proved, cited from thm:embeddability-closure.
