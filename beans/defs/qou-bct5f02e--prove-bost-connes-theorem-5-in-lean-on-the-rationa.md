---
# qou-bct5f02e
title: Prove Bost-Connes Theorem 5 in Lean on the rational Hecke algebra (named hypothesis bost-connes1995#theorem:5)
status: in-progress
type: task
priority: high
created_at: 2026-12-23T01:10:28Z
updated_at: 2026-12-23T01:10:28Z
---

`bost-connes1995#theorem:5` was a named hypothesis (`BostConnes.BostConnesThm5`) with the set of extreme states and the Galois action as parameters. No block of the paper cites it.

## Done when

Lean proves the theorem for the rational Hecke algebra `HeckeQ` itself, with no assumed structure and no new axiom, and the library entry names the proof.

## 2026-12-23

Proved on local branch lane2-wave9: `BostConnes.bostConnesThm5` (QOU/Transcendental/MathlibExt/BostConnes/Theorem5.lean). For 0 < β ≤ 1 exactly one KMS_β state; for β > 1 a bijection of the embeddings of the cyclotomic field with the extreme KMS_β states, the values with ζ(β), and the Galois action. Axioms: propext, Classical.choice, Quot.sound. States are on the *-algebra; the C*-completion and the type of the factors are not treated. Waits for a reading, the owner's card and a pull request.
