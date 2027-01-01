---
# qou-q64u
$schema: bean/1.0.0
title: Lean-formalize the Milnor = leading-Vassiliev bridge (Habegger–Masbaum 2000; Bar-Natan 1995; Meilhan–Yasuhara)
status: in-progress
type: task
priority: normal
tags:
    - formalization
    - knot-theory
    - reorg-2026-10-04
created_at: 2026-08-01T19:01:04Z
updated_at: 2026-12-31T23:11:47Z
parent: b9cj
---

The general proof of the exact-order Milnor law (order(D_A) = 2(A−1), i.e. leading coeff = μ̄(12…A) ≠ 0) rests on: the first non-vanishing Vassiliev invariant of an A-component Brunnian link at degree 2(A−1) is ±μ̄(12…A) = ±1. Currently CITATION-ONLY (Bar-Natan, 'On the Vassiliev knot invariants', 1995; Habegger–Masbaum, 'The Kontsevich integral and Milnor's invariants', 2000; Meilhan–Yasuhara). The Vassiliev/finite-type infra scaffold (branch claude/vassiliev-finite-type-infra-2026-08-01) states this as an instance-less conjecture class — NOT axiomatized. This task: eventually Lean-prove the bridge on top of that scaffold (chord diagrams → 4T → weight systems → finite-type invariants → Kontsevich universality → the Milnor bridge). Large multi-session effort; caveat: verify the cited theorems' exact hypotheses match our Brunnian iterated-commutator generator (papers are not infallible / may need adaptation).


## Round 81 Execution Note (2026-11-17T08:44:47Z)

- **Status**: `in-progress` (PR awaiting merge; no unilateral closure).
- **PR**: [`litlfred/qou#8288`](https://github.com/litlfred/qou/pull/8288) (`feat/qou-b9cj-6poy-q64u-regz-w3eg-xq3f`, HEAD `3f9d9bb7e2af7c3353cc2779b429d84aae572cda`).
- **Lean Module**: `folio/quantum-observable-universe/lean/QOU/QBeta/NeumannZagierDeterminantAndVassilievMilnorBrick.lean` (wired into `QOU.lean`, compiled with Lean 4.24.0, 0 findings across all 7 static Lean audits).
- **80-dps Probe & Witness**: `computations/probes/neumann_zagier_determinant_and_vassiliev_milnor_brick_probe.py` & `computations/probes/neumann-zagier-determinant-and-vassiliev-milnor-brick.witness.json` (`scriptCommitSha = b4b438fbfa2d06efdb0e7b096ec45a7a03973e2b`, `scriptHash = cf7e93178098`, `outputHash = c7210b5eb72906d3c61c7e19a0c46a0a3457be0f703d99c7dd7475108da381b1`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8288, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: hyperbolic volume and 3-manifold invariants: route to the hyperbolic 3-space library thread (card G3).

## 2026-12-15 — hyperbolic library map, G3 hand-off (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
Out of library scope (the library is the Poincare polyhedron theorem for ideal tetrahedral gluings, P1-P5). Unchanged; stays open.

## 2026-12-26 — claimed (thread "Prove Milnor invariants are leading Vassiliev invariants")
Literature check: the theorem behind 2(A−1) is Habiro, "Finite type invariants and Milnor invariants for Brunnian links" (arXiv math/0510534), Theorems 1.1 and 1.2. It is not Bar-Natan 1995 or Habegger–Masbaum 2000.
- An A-component Brunnian link is C_{A−1}-equivalent to the unlink, so no invariant of degree < 2(A−1) separates them.
- In degree 2(A−1), any invariant minus its unlink value is a quadratic form in the length-A Milnor invariants.

The class `BrunnianVassilievBridge` on main is misstated:
- `vassiliev_trivial_below` says `val L = 0` where it should say `val L = val unlink`; a constant refutes it.
- `muBar_realized` holds for a constant, so it says nothing.

The route is put to the owner on a card. The recommended route is to fix the class, then prove the exact order of the Hecke trace deficit at the ring level.



## 2026-12-26 21:23Z claimed
Claimed by 'Update the shape-of-a-drum work for the vacuum ring'.

## 2026-12-27 progress (branch claude/milnor-exact-order, commit 88cca9396cb)
- Proved, Lean only, over commutative rings, no sorry, standard axioms: the Jones quantum-trace deficit tr(K W) − tr(K) of the (A−1)-fold nested commutator of pure-braid generators g² on A distinct strands is (q − q⁻¹)^(2(A−1)) · L over ℤ[q, q⁻¹], with L not divisible by q − q⁻¹ and 2L(q=1) = (−1)^A · N, N ≥ 1 (`MathlibExt.FlipCommutator.exact_order_jones`; the general-ring form `exact_order_qtr`). This is the exact order and the parity sign at ring level.
- BrunnianVassilievBridge fixed to compare with the unlink (Habiro 2006, Thms 1.1–1.2); it stays a cited, instance-less class (the knot-theory proof needs claspers, not in the scaffold).
- Not done: discharging `MilnorExactOrderConjecture` / `MilnorParitySignLaw` classes, which are stated over ℝ-valued D; restating them at ring level changes content, so it needs the owner.

## 2026-12-27 merged, claim released
PR #20621 merged (exact order and parity sign at ring level; bridge class fixed). Still open: a Lean proof of Habiro's theorem itself (needs claspers), and restating MilnorExactOrderConjecture / MilnorParitySignLaw at ring level (content change: ask the owner).

## 2026-12-27 PR #20724 merged
MilnorExactOrderConjecture replaced by the proved milnor_exact_order (A >= 3); milnor_parity_leading_sign proved; MilnorParitySignConjecture (every h) still open. Remaining: Habiro theorem in Lean (claspers).

## 2026-12-31 claimed (filtration worker, https://claude.ai/code/session_01EucfRq5DQ2E9WYR3PV4nNj)
Owner card tap 2026-12-31 ~17:15Z (coordinator session_01EucfRmMzrEARLFNgZfhwsQ, relayed verbatim): Q "Q7. Milnor bean qou-q64u: what next?" -> "B Formalise Habiro's theorem". Staged plan follows in the next note, before any large PR. Literature fetch of the exact statements (Habiro math/0510460; Habiro-Meilhan math/0510534; Habiro math/0001185) is running.

## 2026-12-31 staged plan (session_01EucfRq5DQ2E9WYR3PV4nNj) — written before any large PR

### What is being formalised
- H1 (Habiro, "Brunnian links, claspers and Goussarov–Vassiliev finite type invariants", arXiv math/0510460; abstract): for n >= 1, an (n+1)-component Brunnian link is C_n-equivalent to an unlink; for n >= 2 it is not distinguished from the unlink by any finite type invariant of degree < 2n.
- H2 (Habiro–Meilhan, "Finite type invariants and Milnor invariants for Brunnian links", arXiv math/0510534; abstract): the restriction of a degree-2n invariant to (n+1)-component Brunnian links is determined by Milnor link-homotopy invariants of length n+1; L − U lies in J_{2n}(n+1).
- These are abstract-level statements (web search 2026-12-31). The papers themselves could NOT be read from this session: arxiv.org is outside the allowed network hosts. Stage 0 transcribes the exact theorems, hypotheses and numbering before any statement is written in Lean. `MilnorVassilievBridge.lean` on main attributes both theorems to one paper with the arXiv number of the other; Stage 0 fixes that citation.

### Model (decided here, because Mathlib has no links, isotopies or surgery)
Closed braids, not embedded links. Already on main: `ClosedBraidEquiv` (Reidemeister 2, 3, far commutation, Markov moves; `BorromeanBrunnianMarkovClosure`), strand deletion (`StrandDeletion.del`, `forgetStrand`), the singular-braid Vassiliev setup (`BraidSingularSetup`, `FiniteTypeInvariant`), the lower-central-series filtration of h-unipotent units (`HeckeLowerCentralFiltration.lcs_map_le`), the PL closure of a braid word (`Topology/PL/BraidClosure`). A tree clasper of degree k on a braid is modelled by its surgery braid: an iterated commutator of pure-braid generators A_ij along a rooted binary tree with k+1 leaves on distinct strands. The identification of this model with claspers in S^3 (Alexander, Markov; Habiro 2000, arXiv math/0001185, and Stanford's lower-central-series description) stays a cited statement, written once in the audit, never a Lean axiom.

### Stages (each one PR; zero sorry unless a line carries `-- Ref:`)
- S0 Literature and corrections (docs + one Lean docstring). Audit `docs/audits/2026-12-31-habiro-clasper-plan.md` with the verbatim theorems, the definition of C_k-move, the exact meaning of Brunnian and of J_k; fix the citation in `MilnorVassilievBridge.lean`. Needs the three papers: arxiv.org allowed for this environment, or the PDFs placed under uploads/.
- S1 Definitions. `TreeClasper n k` (rooted binary tree, leaves on distinct strands), `surgeryBraid`, `CkMove`, `CkEquiv k` on closed braids (generated by `ClosedBraidEquiv` and insertion of a degree-k surgery braid); `IsBrunnian` for pure braid words (every strand deletion is `ClosedBraidEquiv` to the unlink); the length-(n+1) Milnor invariant of a Brunnian pure braid via the Magnus expansion of longitudes (`ThreeStrandPureBraidMilnor.mag2` is the three-strand case). Lemmas that are definitional: `CkEquiv (k+1) ≤ CkEquiv k`; a crossing change is a C_1-move.
- S2 Statements. H1 and H2 as theorems over this model, in MathlibContrib namespace, replacing the instance-less class `BrunnianVassilievBridge` only after they are proved (the class stays until then).
- S3 Proof, part a: C_k-equivalent closed braids agree on every finite type invariant of degree < k (surgery braid − 1 lies in I^k by the commutator lemma; I^k is spanned by resolutions of k double points because A_ij − 1 is a conjugate of σ² − 1). Algebraic; expected to close.
- S4 Proof, part b: H1 on three strands (Brunnian ⇒ zero linking ⇒ in Γ_2 P_3 ⇒ product of conjugates of commutators of generators). Needs Artin's presentation of P_3 or P_3 ≅ F_2 × Z; medium.
- S5 Proof, part c: H1 for every n (a Brunnian pure braid on n+1 strands lies in Γ_n P_{n+1}; Stanford / Habiro). Free-group commutator calculus (Hall–Witt); hard, several sessions.
- S6 Proof, part d: the doubling, degree < 2n, for closures. Habiro's argument uses that every tree has a leaf on each component; hard. Its ring-level shadow is already proved (#20621, exact order 2(A−1) of the quantum-trace deficit).
- S7 Proof, part e: H2, the quadratic form in Milnor invariants at degree 2n.

### Honest risk
S3 and S4 are expected to close. S5–S7 are research-grade formalisations with no Mathlib support; any part that does not close stays cited with its exact reference and a named premise, and the bean says so. Nothing here changes a paper block.

### Next action
S0 is blocked on access to the papers. Meanwhile S1 (definitions) can start, since it depends only on the model above.

## 2026-12-31 S0 up: draft PR #22241 (session_01EucfRq5DQ2E9WYR3PV4nNj)
Papers obtained through export.arxiv.org (arxiv.org itself is not an allowed host; *.arxiv.org is) and read. Branch claude/habiro-clasper-stage0-literature-2026-12-31, head d02455fa9e275439ef0353384436eb4ab0e2c1f6: docs/audits/2026-12-31-habiro-clasper-plan.md (verbatim statements, model, stages) and a docstring-only citation fix in MilnorVassilievBridge.lean. Corrections to the plan note above: in Habiro (math/0510460) the results are Theorems 2 and 3; "Theorems 1.1, 1.2" is the numbering of Habiro–Meilhan (math/0510534), whose 1.1 restates them and whose 1.2 is the quadratic form (for links in S^3). The class field muBar_realized (separation by exactly ±1) is not a statement of either paper: owner question if the class is to change. S0 is no longer blocked. Next: S1 definitions.

## 2026-12-31 S0 merged; S1 (group level) up as draft PR #22249 (session_01EucfRq5DQ2E9WYR3PV4nNj)
- S0: PR #22241 merged 2026-12-31 (audit docs/audits/2026-12-31-habiro-clasper-plan.md, citation fix).
- S1a: branch claude/habiro-clasper-stage1-commutator-trees-2026-12-31, head 93c0ee397169cb403e9461ef8209fdd604e56303. QOU/BraidsAndKnots/Clasper/CommutatorTree.lean (Mathlib only, sorry-free on v4.35): CTree, eval, ckSubgroup, CkRel (equivalence, monotone, congruence), three subgroups lemma with a normal target, lcs_commutator_le ([Γ_i, Γ_j] ≤ Γ_{i+j+1}), ckSubgroup_le_lcs. Lean-only. Gates running.
- Still to do in S1: closed-braid level (CkEquiv on ClosedBraidEquiv classes, IsBrunnian, Milnor invariant) — blocked for lean-direct by the missing v4.35 qou olean cache (qou-cr35); and the paper intake into library/ (document-intake skill; PDFs are copyrighted arXiv preprints, so manifest and fair-use excerpts only).
- Next provable step that needs no cache: the converse Γ_{k-1} ≤ ckSubgroup g k when g generates G, then S3 (C_k-equivalent ⇒ equal on invariants of degree < k) at the group-ring level.

- 2026-12-31: S0 PR #22241 merged into main as 9fa48f5e693ca45650963d74ff4302a08536ccee (relayed by the acting merge manager). Paper intake into library/ is to ship with S1 (not yet done).

## 2026-12-31 22:05Z S1 (group level) merged; paper intake up (session_01EucfRq5DQ2E9WYR3PV4nNj)
- PR #22249 merged into main as 01d7c8745ada3dec408b17623fc4ec4379db3162 after an owner card tap (relayed by the acting merge manager): QOU/BraidsAndKnots/Clasper/CommutatorTree.lean.
- Paper intake: draft PR #22254, branch claude/habiro-papers-intake-2026-12-31, head 3df83083e7569202b0319f616f7bd232caad35cd: library/arxiv-math-0001185v1, arxiv-math-0510460v1, arxiv-math-0510534v4 as reference-only records (arXiv assumed licence; no text, no PDF). check-l1-complete passes on each. Not done there: bibliography entries in folio/schema/references.ts; library/INDEX.md (generated; regenerator is stale on main).
- WAITING: the closed-braid part of S1 (CkEquiv on ClosedBraidEquiv classes, IsBrunnian via strand deletion, the Milnor invariant) waits for the qou v4.35 olean cache, bean qou-cr35. Those definitions import paper modules that cannot be checked lean-direct until that cache exists.
- Can proceed without the cache: the converse Γ_{k-1} ≤ ckSubgroup g k when g generates G; S3 at the group-ring level.

- 2026-12-31: paper intake PR #22254 merged into main as 681ab2810eec8928910b51e586d738a42bd8c1fa. Next: converse inclusion Γ_{k-1} ≤ ckSubgroup g k for generating families (no cache needed).

- 2026-12-31: PR #22274 merged into main as 9ce5c0c74d9e1e38950f15359f439b71cc336869 (ckSubgroup_eq_lcs: for a generating family the C_k subgroup is the lower-central-series term). Next: S3 in abstract form, units of a filtered ring (session_01EucfRq5DQ2E9WYR3PV4nNj).

- 2026-12-31: S3 (abstract form) ready as PR #22286, head 91d7d00dd94228451fcb6292c7352762d25c12d7: QOU/BraidsAndKnots/Clasper/FilteredUnits.lean (RingFiltration; lcs_sub_one_mem; CkRel.sub_mem; CkRel.functional_eq). Lean-only; lean-direct exit 0, KG PASS, strangler clean. Left for S3: the augmentation-ideal instance for Z[G]; the closed-braid statement (waits on qou-cr35).

- 2026-12-31: PR #22286 merged into main as ba4d1f91921e7af0f2cbf4a3e53d53ca9cef6b5e (S3 abstract form). On main now: S0, paper intake, S1 group level (CommutatorTree), S3 abstract (FilteredUnits). Next without the cache: the augmentation-ideal instance of RingFiltration for Z[G]; then S4 (three strands) at group level. Closed-braid statements wait on qou-cr35.

- 2027-01-01 13:55Z: S3 (group level) draft PR #22469, head b82d9ccd77: QOU/BraidsAndKnots/Clasper/AugmentationFiltration.lean (idealPowFiltration, kerFiltration, lcs_le_kerFiltration, CkRel.sub_mem_kerFiltration), sorry-free via lean-direct with scratch oleans. Not done: MonoidAlgebra Z G specialisation as its own statement; span of I^k by resolutions; S4 three strands; closed-braid part of S1 (qou-cr35); bibliography entries for the three papers.
