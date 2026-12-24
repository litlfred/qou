---
# qou-bct5f02e
$schema: bean/1.0.0
title: Prove Bost-Connes Theorem 5 in Lean on the rational Hecke algebra (named hypothesis bost-connes1995#theorem:5)
status: completed
type: task
priority: high
created_at: 2026-12-23T01:10:28Z
updated_at: 2026-12-23T18:55:03Z
---

`bost-connes1995#theorem:5` was a named hypothesis (`BostConnes.BostConnesThm5`) with the set of extreme states and the Galois action as parameters. No block of the paper cites it.

## Done when

Lean proves the theorem for the rational Hecke algebra `HeckeQ` itself, with no assumed structure and no new axiom, and the library entry names the proof.

## 2026-12-23

Proved on local branch lane2-wave9: `BostConnes.bostConnesThm5` (QOU/Transcendental/MathlibExt/BostConnes/Theorem5.lean). For 0 < β ≤ 1 exactly one KMS_β state; for β > 1 a bijection of the embeddings of the cyclotomic field with the extreme KMS_β states, the values with ζ(β), and the Galois action. Axioms: propext, Classical.choice, Quot.sound. States are on the *-algebra; the C*-completion and the type of the factors are not treated. Waits for a reading, the owner's card and a pull request.


## 2026-12-23, backlog lane 2 (evening)

Proved now for the C*-dynamical system: `bostConnesThm5_cstar` (local branch, `Theorem5Final.lean`), with the time evolution, its uniqueness and strong continuity. Zero-temperature limits: `tendsto_embState`, `arith_symmetry` (`ZeroTemperature.lean`). Axioms propext, Classical.choice, Quot.sound. STILL OPEN, so this bean stays open: the types of the factors (III_1 for beta <= 1, I_infinity for beta > 1). Waits on an independent reading and on the owner's card for a pull request.


## 2026-12-23, backlog lane 2 (evening)

The factors for beta > 1 are proved to be of type I_infinity: `bostConnesThm5_typeOne` (GNS representation on l2(N*; l2(N*)), bicommutant = B(l2(N*)) on every summand). An independent reader checked the C*-version and found no gap; their three wording points are applied. STILL OPEN: type III_1 of the factor for beta <= 1 (modular theory is not in Mathlib); agreement of the universal C*-algebra used here with the reduced one of the paper (Laca-Raeburn).


## 2026-12-23, backlog lane 2 (evening)

2026-12-23 lane 2: the paper's algebra is now treated. BostConnes.bostConnes_reduced (BostConnes/Reduced.lean): CHecke is isometrically isomorphic to the closure of the span of the convolution operators on l2 of the cosets P_Q+/P_Z+. Proof: the state with value 1 at the unit and 0 at the other reduced monomials is faithful (Faithful.lean, eq_zero_of_state). Axioms propext, Classical.choice, Quot.sound. On local branch lane2-wave9, for the PR after 17877. Open: the factor for beta <= 1 is of type III_1.


## 2026-12-23, backlog lane 2 (evening)

2026-12-23 lane 2: for beta <= 1 the KMS state generates a factor: BostConnes.bostConnesThm5_factor (Theorem5Final.lean, from Factor.lean: density theorem for one and two vectors, cyclic representation of a state, centre_of_unique). Open: that this factor is of type III_1 (needs the modular spectrum; the centralizer of the state has to be a factor).


## 2026-12-23, backlog lane 2 (evening)

2026-12-23 lane 2: what type III_1 needs, so that nobody starts blind. (1) A definition: S(M) or the Connes spectrum, so Tomita-Takesaki theory, which Mathlib lacks. (2) The centralizer of the state is a factor (Boca-Zaharescu, Neshveyev: ergodicity of the multiplicative action on the finite adeles). (3) For each ratio r > 0 infinitely many disjoint pairs of primes with quotient near r and divergent sum of p^(-beta); at beta = 1 this is of the strength of the prime number theorem in intervals [x, (1+eps) x].


## 2026-12-23, backlog lane 2 (evening)

Proposition 8 (a) for the Toeplitz C*-algebra is proved as well (`bostConnesProp8_toeplitz`: unique evolution, one KMS state, factor of type I_infinity, eigenvalues (1 - p^-b) p^-jb). With Theorem 5 (all but type III_1) it waits for the owner's card, issue 17946. Open: type III_1 for beta <= 1.


## 2026-12-23, backlog lane 2 (evening)

2026-12-23 05:10Z: the last part is proved in Lean on branch lane2-wave9 (commit 129a115a45, not pushed yet, waits for the owner's card cmsg_01H9cBvdoT3vcjHkS7QAyTqgE8XsjGtbF4SCQXpFNK3nbF): TypeThree.bostConnesThm5_typeThree, for 0 < beta <= 1 the von Neumann algebra of the KMS state is a factor whose modular flows all have Connes spectrum R (type III_1). Axioms: propext, Classical.choice, Quot.sound. Open: independent reading, merge. Counter drain: qou-bcdrlsnx.


## 2026-12-23, backlog lane 2 (evening)

2026-12-23: independent reading done: correct and faithful; one correction (exclude the zero space) made in e7efddb1a6. KG check and paper preflight pass on the branch merged with main. Waits for the owner's card.


## 2026-12-23, backlog lane 2 (evening)

2026-12-23: independent reading done: correct and faithful; one correction (exclude the zero space) made in e7efddb1a6. KG check and paper preflight pass on the branch merged with main. Waits for the owner's card.


## 2026-12-23, backlog lane 2 (evening)

2026-12-23 19:00Z: completed. All parts of Theorem 5 are on main, the type III_1 factor for 0 < beta <= 1 included: `TypeThree.bostConnesThm5_typeThree` (QOU/Transcendental/MathlibExt/TypeThree/Theorem5.lean, commit e7efddb1a6), with `bostConnesThm5_cstar`, `bostConnesThm5_factor`, `bostConnes_reduced`. Independent reading: correct and faithful. The counters stay on qou-bcdrlsnx.
