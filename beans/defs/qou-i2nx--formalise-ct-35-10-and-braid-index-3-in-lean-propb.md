---
# qou-i2nx
$schema: bean/1.0.0
title: 'Formalise c(T_{3,5}) = 10 and braid index 3 in Lean (prop:box-braid-irreducibility, provedIn murasugi1996)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - citation-lean
created_at: 2026-12-11T20:16:45Z
updated_at: 2026-12-17T01:33:04Z
parent: qou-pcit
---

prop:box-braid-irreducibility is case (c): provedIn murasugi1996 Thm 7.5.2 (torus-knot crossing number) and the Morton–Franks–Williams inequality (franks1987 Cor 2.4, morton1986) for the braid index. Its lean.ref QOU.Archimedean.photon_neutrino_requires_T35 checks the recorded numbers (10, 10, 3) of a T35 record; it is a wrapper and proves no lower bound.

Owner card 2026-12-11, verbatim option: "Cite + Lean bean (Recommended)" (docs/coordination/owner-rulings.md). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Block: folio/quantum-observable-universe/nuclear-interactions/box-braid-irreducibility.

## Done when

Lean proves the lower bounds (crossing number ≥ 10 from a span/degree argument, braid index ≥ 3 from MFW) for T_{3,5} on a knot-invariant model; lean.ref points at it.

## 2026-12-17 — Closed in PR #15324
Ring-first Stage-`T2` `[CommRing R]` Lean formalisation (`0 sorryAx`) merged onto `main` in PR `#15324`.
