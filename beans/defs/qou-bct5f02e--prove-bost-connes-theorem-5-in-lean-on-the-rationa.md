---
# qou-bct5f02e
title: Prove Bost-Connes Theorem 5 in Lean on the rational Hecke algebra (named hypothesis bost-connes1995#theorem:5)
status: in-progress
type: task
priority: high
created_at: 2026-12-23T01:10:28Z
updated_at: 2026-12-23T02:04:02Z
---

`bost-connes1995#theorem:5` was a named hypothesis (`BostConnes.BostConnesThm5`) with the set of extreme states and the Galois action as parameters. No block of the paper cites it.

## Done when

Lean proves the theorem for the rational Hecke algebra `HeckeQ` itself, with no assumed structure and no new axiom, and the library entry names the proof.

## 2026-12-23

Proved on local branch lane2-wave9: `BostConnes.bostConnesThm5` (QOU/Transcendental/MathlibExt/BostConnes/Theorem5.lean). For 0 < β ≤ 1 exactly one KMS_β state; for β > 1 a bijection of the embeddings of the cyclotomic field with the extreme KMS_β states, the values with ζ(β), and the Galois action. Axioms: propext, Classical.choice, Quot.sound. States are on the *-algebra; the C*-completion and the type of the factors are not treated. Waits for a reading, the owner's card and a pull request.


## 2026-12-23, backlog lane 2 (evening)

Proved now for the C*-dynamical system: `bostConnesThm5_cstar` (local branch, `Theorem5Final.lean`), with the time evolution, its uniqueness and strong continuity. Zero-temperature limits: `tendsto_embState`, `arith_symmetry` (`ZeroTemperature.lean`). Axioms propext, Classical.choice, Quot.sound. STILL OPEN, so this bean stays open: the types of the factors (III_1 for beta <= 1, I_infinity for beta > 1). Waits on an independent reading and on the owner's card for a pull request.
