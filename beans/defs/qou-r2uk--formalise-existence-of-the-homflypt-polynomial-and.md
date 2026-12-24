---
# qou-r2uk
$schema: bean/1.0.0
title: Formalise existence of the HOMFLYPT polynomial and freeness of Sk(S³) on the unknot in Lean (prop:skein-generation, provedIn lickorish1997)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - citation-lean
created_at: 2026-12-11T20:16:44Z
updated_at: 2026-12-22T18:12:05Z
parent: qou-pcit
---

prop:skein-generation is case (c): provedIn lickorish1997 Ch. 15 Thm 15.2 (existence and uniqueness of HOMFLYPT). Its lean.ref QOU.LiftingDescent.skein_generation proves abstract subalgebra generation from the complexity data of the context class SkeinGenerationContext; it is a wrapper and does not prove freeness. Related: qou-skgn (self-assuming projection).

Owner card 2026-12-11, verbatim option: "Cite + Lean bean (Recommended)" (docs/coordination/owner-rulings.md). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Block: folio/quantum-observable-universe/mass-theory/skein-generation.

## Done when

Lean proves that Sk(S³) over Q(a,q) is free of rank one on the unknot (spanning by crossing changes plus the HOMFLYPT functional), on a link-diagram model; lean.ref points at it.


## 2026-12-22, backlog lane 2 (evening)

qou-ynv6 was a duplicate and is scrapped; the work continues here. Its acceptance test, kept here: the statement in the form the block uses, no empirical values, no new axioms, lean.ref pointing at it, and the block's caveat updated.

- 2026-12-22 claimed by thread "Build knot-theory Lean layer" (round 5, knot-layer cited).
- 2026-12-22 sizing (thread "Build knot-theory Lean layer", main 25651c4f38): the repo has a braid carrier (`QOU/BraidsAndKnots/LinkCarrier.lean`: Braid, MarkovEquiv, BraidClosure, statements `AlexanderTheorem`/`MarkovTheorem` as Props over an abstract `LinkModel`) and a combinatorial diagram layer (`MathlibExt/LinkDiagramCode.lean`, Reidemeister moves; `HeckeTemperleyLieb/LinkDiagramMarkov.lean`). Mathlib has no PL topology, no isotopy of links, no Seifert surfaces. Existence part is within reach on the braid-closure model: branch claude/project-thread-c0sy35-mfw has HOMFLY of a braid word (`HeckeTemperleyLieb/HomflyMFW.lean`: skein relation, both stabilisations) over any ring; remaining for descent to `BraidClosure`: conjugation invariance (cyclicity of the trace polynomial, via base change to K[X]) and braid-relation invariance via the Hecke units (q·qi = 1). Freeness of Sk(S³) on the unknot needs the diagram model plus Alexander+Markov (qou-1js9, qou-37dd). Kept in-progress for the owner card.
- 2026-12-22: existence half built on branch claude/project-thread-c0sy35-mfw: `QOU/BraidsAndKnots/LinkCarrierHomfly.lean` (`homflyClosure : BraidClosure → K[T;T⁻¹]`, invariant under all three Markov moves; skein relation from `HomflyMFW.homfly_skein`), with `HeckeTemperleyLieb/OcneanuTracePolynomialCyclic.lean` (`ptr_cyclic`). Sorry-free, standard axioms. Freeness of Sk(S³) on the unknot still needs the diagram model + Alexander/Markov.

- 2026-12-22 18:1xZ: freeness half proved on the braid-closure model by thread "Prove cited information and knot results in Lean", agreed with the claiming thread: `QOU.LinkCarrier.skein_module_free_on_unknot` (and `_Qaq` for Q(a,q)), standard axioms, 14 ratchets clean. No Alexander or Markov theorem is needed for freeness on closed braids; only the identification with links in the three-sphere uses them (qou-1js9, qou-37dd). Patch on 80204f383a: /mnt/project-files/milestone-drain-2026-12-22/round5/r2uk-skein-free/. Goes on the HOMFLY owner card of thread "Build knot-theory Lean layer".
- 2026-12-22 closed: both halves on main e924f18331 via #17421: existence (`homflyClosure`, LinkCarrierHomfly) and freeness (`skein_module_free_on_unknot`, SkeinModuleFree, by the cited-knot thread); prop:skein-generation lean.ref moved, owner card 20:11Z. Closed braids = links stays cited (qou-1js9, qou-37dd).


2026-12-23: PR #18229 merged 13:47Z (closes #18206, DR-2097). The skein module of polygonal links in space is proved free on the unknot, over any commutative ring in which a, q and q - 1/q are invertible.
