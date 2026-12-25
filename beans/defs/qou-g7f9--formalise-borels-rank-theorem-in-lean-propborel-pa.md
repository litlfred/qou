---
# qou-g7f9
$schema: bean/1.0.0
title: Formalise Borel's rank theorem in Lean (prop:borel-partial-resolution, provedIn borel1974)
status: completed
type: task
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-22T15:18:38Z
updated_at: 2026-12-25T14:34:02Z
parent: qou-pcit
---

prop:borel-partial-resolution (folio/quantum-observable-universe/appendix-surreals/borel-partial-resolution.ts) cites Borel's rank formula for K_{2n-1}(O_F) (borel1974 §12.2). Its lean.ref borel_partial_resolution_table takes the formula as the definition borelRankPredicted, so borel_partial is rfl on it: that part is vacuous. The signatures, the irreducibility and the degree of the quintic field are proved. Found 2026-12-22, round-5 lane cited-blocks-not-checked (log qou-sfms): no formalisation bean existed. Size: Mathlib has no algebraic K-theory of rings beyond K_0/K_1 and no Borel regulator; this needs a large new layer, or an owner ruling that the citation suffices.

## Done when

A Lean theorem states Borel's rank formula in the block's form with no sorryAx and no new axioms and lean.ref points at it, or the owner rules the citation sufficient and the block says so.

## 2026-12-22T17:33:31Z — owner ruling: formalise (long-running)
Owner card 2026-12-22 17:28Z, option "That, plus Borel and Weil". Queued after PR #17426 in thread Reconcile the compute and accuracy backlog.

## 2026-12-22T17:39:03Z — scoping (session_01Qmmkt5ZMWZazqDu6gwQaua)
Checked against the pinned Mathlib: no higher algebraic K-theory (no Quillen plus or Q-construction), no cohomology of arithmetic groups, no homological stability. Borel's proof needs all three plus the van Est / Lie algebra cohomology comparison, so the full theorem is a multi-month to multi-year formalisation on the scale of a Mathlib project.
Milestones in order of reach:
- M1 (now): restate borelRankPredicted from Mathlib's place counts (NumberField.InfinitePlace.nrRealPlaces / nrComplexPlaces) instead of an ad hoc definition, so the signature half of the table is a theorem about the fields, not rfl.
- M2 (now): the K_1 analogue the formula extends, rank O_F^× = r1 + r2 - 1, is in Mathlib (NumberField.Units.rank, Dirichlet). Wire it as the n = 1 sanity row, labelled as Dirichlet, not Borel.
- M3 (long): K-groups of rings in Lean (plus construction), the rational Hurewicz step, stable real cohomology of SL(O_F). Until then the block keeps the citation, as now.

## 2026-12-22T17:59:51Z — claimed
Session https://claude.ai/code/session_01Qmmkt9PdEQ9PEGgumienYD, project thread "Prove Borel's rank theorem in Lean". Doing M1 and M2 now; M3 is scoped here before any work on it. Owner is asked on a card before a PR opens and before it merges.

## 2026-12-22T18:15:55Z — M1 and M2 done on branch claude/project-thread-9aspad no PR yet
- No new file and no generic number-field layer: a first version had one, and the base-ring and per-theorem ratchets both flagged it.
- `borel_partial_resolution_table` now evaluates Borel's formula at Mathlib's place counts of the four fields themselves and includes their unit ranks 0, 1, 0, 3 (Dirichlet, from Mathlib; unit_ranks_table). Axioms: propext, Classical.choice, Quot.sound.
- Borel's theorem is still cited. Owner's card decides the PR.

## 2026-12-22T18:15:55Z — M3 scope (not started)
From memory of the literature, to be checked against borel1974 before use. Checked in the pinned Mathlib: group homology and continuous cohomology definitions, singular homology, homotopy groups, transvections and exterior derivatives on normed spaces exist; a text search finds no de Rham cohomology of manifolds, no reduction theory or arithmetic groups, no Hurewicz theorem, no plus construction.
Shorter route: DEFINE the rational K-group as the primitive part of H_*(GL(R); Q), GL(R) the union of the GL_N(R). This drops the plus construction from the Lean side; that it equals Quillen's K_n(R) tensor Q (Milnor-Moore, Hurewicz) stays cited, and the block has to say so.
- M3a (reachable): GL(R) and E(R) as unions over N, Whitehead's lemma E = [GL, GL], K_1(R) = GL(R)/E(R), K_1 of a field is F^x. Independent of the rest, and Mathlib-shaped.
- M3b (reachable): H_*(GL(R); Q) for the union, its coproduct, and the graded primitive part. Block sum gives the product.
- M3c (reachable once b exists): the counting step. Input as a hypothesis: Borel's stable answer, one exterior generator in degrees 5, 9, 13, ... per real place and in degrees 3, 5, 7, ... per complex place. Output: the primitive part in degree 2n-1 has dimension borelRankPredicted n r1 r2, at the place counts of F, for n >= 2. This is a conditional theorem, and must be labelled one.
- M3d (years, a separate library): the hypothesis of c, i.e. Borel's theorem proper. Needs reduction theory for SL_N(O_F), growth estimates or the Borel-Serre compactification, de Rham cohomology of the symmetric space quotient, van Est, and cohomology of the compact duals.
- M3e: from O_F to F (Quillen localisation, finite fields torsion), or restate the block for O_F.
The "Done when" of this bean needs M3a to M3d. Until then provedIn borel1974 stays.

## 2026-12-22T18:39:01Z — M3a proved on branch claude/whitehead-lemma-k1-2026-12-22, no PR yet
- MathlibExt/AlgebraicKOne.lean: GL(R) and E(R) as units of End(N ->0 R) (no Matrix, per the matrix-use rule), Whitehead's lemma `commutator_stableGL`, `KOne`, `kOneEquivAbelianization`.
- MathlibExt/AlgebraicKOneEuclidean.lean: R^x embeds in K_1(R) for every commutative ring; `kOneEquivUnits` is an isomorphism for a Euclidean domain (fields, Z).
- No sorry; axioms propext, Classical.choice, Quot.sound. The PR waits for an owner card.
- Not covered: K_1(O_F) = O_F^x for a general number field (Bass-Milnor-Serre) is a much deeper theorem. M3b (homology of GL(R)) is next.

## 2026-12-22T20:16:54Z — PRs open
Issue #17599. M1 and M2: PR #17600. M3a: PR #17601. Owner tapped "Open it, merge when green" for both at 20:14Z on 2026-12-22 (cards cmsg_01H9cBvdoT3vcjHkS7QAyTqg7gavHQtuHyANnBF77mhVH7 and cmsg_01H9cBvdoT3vcjHkS7QAyTqgRPQ2956fqnCH7nnms4jH4j). Both handed to the merge steward. This bean stays open for M3b on.

**2026-12-22, M3b written on a branch, no PR yet** (`claude/rational-k-groups-2026-12-22`, stacked on the #17601 head).

- `MathlibExt/RationalKGroup.lean`: `primitiveHomology k G n` is the set of classes in H_n(G;k) with Δ_* x = (i₁)_* x + (i₂)_* x (no Künneth formula needed); `RationalK R n` is that part of H_n(GL(R);ℚ). Proved: homomorphisms preserve primitive classes, every degree-1 class is primitive, `RationalK R 1 ≃ KOne R ⊗ ℚ`, and `RationalK E 1 ≃ Eˣ ⊗ ℚ` for a Euclidean domain.
- `QOU/Transcendental/MathlibExt/BorelRankStatement.lean`: `BorelRankTheorem F`, the statement only. Nothing proves it; `provedIn borel1974` stays.
- Cited, not proved: the primitive part of H_n(GL(R);ℚ) is Quillen's K_n(R) ⊗ ℚ (Milnor-Moore).
- Next: M3c, derive `BorelRankTheorem F` from Borel's list of stable generators (5, 9, 13, ... per real place; 3, 5, 7, ... per complex place), taken as a hypothesis.

**2026-12-22, M3c written on the same branch** (`claude/rational-k-groups-2026-12-22`, no PR until the owner answers a card).

- `MathlibExt/BorelStableGenerators.lean`: `hasBorelRanks_iff_hasStableGenerators`. For any commutative ring O and any r1, r2, the primitive part of H_m(GL(O);ℚ) has a basis indexed by Borel's generators of degree m for all m ≥ 2 if and only if the ranks are Borel's. Either side is a hypothesis for 𝓞 F.
- Build, axioms, lint, KG check and all 14 ratchets clean.
- Left: M3d, Borel's computation of the stable cohomology itself (reduction theory, Borel-Serre, van Est). None of it is in Mathlib, and it is a multi-year formalisation.

**2026-12-22, evening.** M3b and M3c are PR #17682 (owner card 21:58Z, "Open it, merge when green"), with the merge steward.

First piece of M3d written on `claude/homology-directed-union-2026-12-22`, stacked on #17682, no PR until the owner answers a card:

- `MathlibExt/GroupHomologyDirectedUnion.lean`: for a directed union G of subgroups S_i and any representation A over any commutative ring, H_n(G;A) is the colimit of the H_n(S_i;A) (every class comes from some S_i; classes that agree in G agree in some S_j).
- `MathlibExt/PrimitiveHomologyUnion.lean`: the same for primitive classes, and for GL(R) = union of GL_N(R), with any coefficients.
- `RationalKGroup.lean`: the degree-1 theorem now holds for any coefficient ring.

**What M3d still needs, and how big it is.** The sizes are my estimates, not measurements. Searches of the pinned Mathlib for Borel-Serre, van Est, relative Lie algebra cohomology and reduction theory found nothing.

1. Transfer for a finite-index subgroup, so that H_*(G;Q) is a quotient of H_*(G';Q). Can start now; days. Mathlib has Shapiro's lemma.
2. Stable range: homological stability for GL_N(O_F) (van der Kallen), or Borel's own range, which comes with step 6. Weeks to months. Item 1 of the branch reduces the stable groups to finite N, but gives no range.
3. Relative Lie algebra cohomology H^*(g,K) and its value for GL_N(R) and GL_N(C): the exterior algebra on the listed generators. Months.
4. Symmetric spaces, invariant differential forms, and the comparison of group cohomology with forms on the quotient (de Rham for a discrete group acting on a contractible manifold). Mathlib has no de Rham theorem. A year or more.
5. Reduction theory for arithmetic groups (Siegel sets, finite volume, finiteness properties). A year or more.
6. Borel's theorem that invariant forms compute the cohomology in a stable range: Borel-Serre corners or growth conditions on forms, and square-integrable harmonic forms. Years.
7. Milnor-Moore and Quillen's plus construction, if the groups are to be Quillen's and not their homological form. Months to a year.
8. Comparison of K_n(O_F) and K_n(F) (M3e): localization sequence and Quillen's finite-field computation. A year or more.

The next piece that can start is item 1.

**2026-12-22, later. Item 1 of the list above (transfer) is written** on `claude/homology-transfer-2026-12-22`, stacked on `claude/homology-directed-union-2026-12-22`; no PR until the owner answers a card.

- `MathlibExt/GroupHomologyTransfer.lean`: for S of finite index in G and any representation A over any commutative ring k, the transfer H_n(G;A) -> H_n(S;A), with cor(tr x) = [G:S] x. Corollaries: corestriction is onto when the index is invertible in k; the order of a finite group kills its homology in positive degrees, and the homology vanishes when the order is invertible.
- Not done: the double coset formula, tr after cor for a normal subgroup (the identification of H_n(G;Q) with the coinvariants of H_n(S;Q)), and naturality of the transfer.

**2026-12-22, 22:55Z. Direction and split.** litlfred, 22:52Z: "There have been several PRS that were approved with temporary results. They really need to be fully lien proved and not cited. No stories" (read as "Lean proved"). So this bean stays open until Borel's theorem is proved in Lean. Until then the paper cites it.

PRs: #17682 merged. #17747 (directed unions) and, stacked on it, #17749 (transfer) are with the merge steward; owner cards 22:50Z and 22:52Z, both "Open it, merge when green".

Written on `claude/homology-normal-subgroup-2026-12-22`, stacked on #17749, no PR until the owner answers a card: `MathlibExt/GroupHomologyNormal.lean`. For S normal of finite index in G and any representation A over any commutative ring: the conjugation action of G on H_n(S;A), tr(cor y) = the sum of the conjugates of y, and, when the index is invertible, H_n(G;A) = the coinvariants of H_n(S;A). This closes the transfer part (item 1), apart from the double coset formula and naturality.

Four parts now have their own project threads. This bean's thread leads and has sent each the statements it needs:
- item 2, homological stability: "Prove homological stability for GL_N"
- item 3, relative Lie algebra cohomology: "Prove relative Lie algebra cohomology of gl_N"
- item 5, reduction theory: "Prove reduction theory for integral GL_N"
- item 7, Milnor-Moore and the plus construction: "Prove Milnor–Moore and the plus construction"

Not started: item 4 (de Rham for discrete groups on symmetric spaces), item 6 (Borel's stable range), item 8 (K_n(O_F) against K_n(F), after item 7).

**2026-12-22, 23:15Z.** The normal-subgroup slice is PR #17764 (owner card 23:09Z, "Open it, merge when green"), after #17747 and #17749. A fifth thread, "Prove de Rham comparison for arithmetic groups", holds items 4 and 6 (bean qou-drmc). Reduction theory is on bean qou-rdgl.

Correction to the plan for item 6. For the full group GL_N at the archimedean places, invariant forms -> H^*(Γ;ℝ) is not an isomorphism even stably: d log det Y is invariant but exact on Γ\X for Γ = GL_N(Z), and for O_F the invariant 1-forms have dimension r1+r2 while H^1 has dimension r1+r2-1. The stable theorem must be stated for G^1, cut out by prod |det g_v|^{e_v} = 1. Generators in degree at least 2 do not change.

On `claude/k-one-any-ring-2026-12-22`, stacked on #17764, no PR until the owner answers a card: levelGL, stableGL, Whitehead's lemma, KOne, RationalK and their theorems for any ring R (they needed R commutative); and `groupHomology.map_conj`, conjugation acts trivially on H_n(G;A).

**2026-12-23, 00:05Z.** Merged: PRs #17747, #17749, #17764, #17775. Open: #17813 (K1 along a surjective local homomorphism: h-adic, power series, local rings; owner card 23:48Z "Open it, merge when green"). Side task from the owner, not part of Borel: quasi-zeros, issue #17811, PR #17812.

Reports from the other threads, not re-checked here: homological stability proved for Dedekind domains, range 4*(q+1) <= n, on `claude/project-thread-7txkb2`; relative Lie algebra cohomology at real and complex places, degrees n <= N, on `claude/project-thread-uq78o9`; reduction theory and finite covolume for SL_n(Z) on `claude/siegel-covolume-2026-12-23`; H_n of free groups and the acyclic cover functor on `claude/project-thread-zdegiz`.

Interfaces fixed today: the ranks come from dimensions alone (Milnor-Moore), so no cup product or named generators are needed; the reduction theory has to be done for GL_N(O_F) inside G^1 with a finite set of cusps, since the Z case only gives F = Q.

**2026-12-23, 02:35Z. Where each part stands.** Items marked (reported) are from the thread that did them and were not re-checked here.

- Merged: K1 along local homomorphisms (#17813), homological stability (#17826, qou-hstb, reported range 2q+3 <= n for Dedekind domains), Milnor-Moore structure theorem (#17867, reported).
- Relative Lie algebra cohomology and the rank count: proved (reported), PR #17904.
- Vanishing in low degree (Matsushima, Kuga): proved in Lean (reported), 4q < N+2 at real and 4q < 2N at complex places. The paper argument, `slice-7f-vanishing.md`, was checked by hand here.
- Injectivity: paper proof `slices-7a-7d-proof.md` checked by hand here; Lean needs the growth of the cutoff function on Siegel sets.
- Reduction theory over a number field: Siegel cover proved (reported, `claude/project-thread-snidov`); finitely many overlaps and finite Haar measure are next.
- Weak L2 decomposition: smoothing, the dictionary between forms and equivariant functions, and the analytic statements (a)-(c) are being proved.
- K_n(R): the topological definition stays. The rational Hurewicz step is not started; missing lemmas in `/mnt/project-files/milnor-moore/rational-hurewicz-plan.md`. Until it is proved, K_n(R) (x) Q = RationalK is a hypothesis and Borel's theorem is not finished.
- O_F to F: bean qou-kofk. It needs the stable theorem for every group commensurable with GL_N(O_F), compatible with inclusions and with conjugation by GL_N(F).

Side task: PR #17812 (quasi-zeros) is held. An independent review found that UGB Theorem 2 links to `theorem2_free`, whose hypotheses differ from the statement; the owner has a card.

**2026-12-23, 06:10Z. Borel's theorem for the ring of integers is proved in Lean, with no hypothesis left; not yet on main.** This replaces the 02:35Z list.

- `KTheory.borelRankTheorem F : BorelRankTheorem F` for every number field F, and `KTheory.subsingleton_kGroup_even`, `KTheory.finrank_kGroup_odd` for Quillen's K_i(O_F) (x) Q, i >= 2. Compiled here from all threads' files in one tree (616 repository files): no `sorry`, axioms propext, Classical.choice, Quot.sound.
- Commit: `/mnt/project-files/borel-rank-lean/assembly/borel-assembled.bundle`, branch `borel-assembled`, on main 9d6d81c4fc (431 new files, 6 changed). `README.md` in that folder lists the inputs and the order of pull requests.
- Not done: ratchets, knowledge graph check and lint on the combined tree; pull requests (the owner's yes is needed); the narrative blocks still cite the theorem.
- Open in mathematics: K_i(O_F) (x) Q = K_i(F) (x) Q for i >= 2 (qou-kofk). The general lemma is pushed on `claude/project-thread-7txkb2` (reported); the number-field case is being written.

**2026-12-23, 07:00Z. The field F is done too; still not on main.** This replaces the "Open in mathematics" line of 06:10Z.

- `KTheory.borelRankTheorem_field F : HasBorelRanks F r1 r2`, `KTheory.subsingleton_kGroup_field_even`, `KTheory.finrank_kGroup_field_odd`, for every number field F. Compiled with all threads' files in one tree (641 repository files); axioms propext, Classical.choice, Quot.sound.
- `borel-assembled.bundle` (same folder) now has head 324dfd4214: 456 new files, 6 changed. Two clashes between branches were fixed there: `DedekindGL.lean` uses `mapStableGL`, and `homologyMap_prodMap_bijective` is stated once.
- Not done: the K-groups and de Rham threads are splitting files to pass the strangler ratchet; then a last joint compile, ratchet, KG check and preflight; pull requests need the owner's yes (card open in the thread); the narrative blocks still cite the theorem.

**2026-12-23, 07:35Z. The theorem is restated and proved over a commutative ring; pull requests are approved and opening.**

- Owner, 07:17Z: "If a proof is over a field, reprove COMMRING r". `KTheory.borelRankTheorem R` now holds for every commutative domain R of characteristic zero that is finite over Z (`IsNumberOrder R`, integrally closed or not), `borelRankTheorem_fraction R K` for any ring of fractions K of R, and `quillenRankTheorem`, `quillenRankTheorem_fraction` for K_i = pi_i(BGL+). r1 and r2 count the homomorphisms R -> C. These replace the names in the 06:10Z and 07:00Z notes. No field binder, and no merge exception in these files.
- Owner, 07:23Z: "Open all, merge when green" for all parts of the proof. Each thread opens its own part; the joining files (`/mnt/project-files/borel-rank-lean/assembly/`, bundle branch `borel-assembled`) go last.
- Follow-up: the files that still bind a number field (reduction theory, de Rham) are restated in later pull requests, which remove their base-ring entries.

**2026-12-23, 15:28Z.** All parts are on main (18085, 18088, 18099, 18131, 18164, 18173, 18237, 18239, 18246, 18295). The final theorem is in PR 18398 (QOU/MathlibExt/BorelRankTheorem.lean): 1,319 files compile, standard axioms only, ratchets, KG check and preflight clean; handed to the merge steward. Open: a decision card on adding the theorem with an explanatory proof to the paper (prop:borel-partial-resolution still cites borel1974). Session: https://claude.ai/code/session_01Qmmkt9PdEQ9PEGgumienYD

2026-12-24, reread against main 6dec31ca1a8 (thread "Clear the stabilization platform chores"): the work recorded above is on main, so nothing here waits for a pull request. BorelRankTheorem.lean is on main (PR 18398). Next: the paper text is PR 18444, open; close when it merges.

## 2026-12-25 — completed (thread "Drain work items on epics")
Lean: KTheory.borel_rank_theorem is on main (PR 18398). The paper text, PR #18444, merged Dec 24. On main 0efa0ec19c, appendix-surreals/borel-rank-theorem.ts has lean.ref qou:KTheory.borel_rank_theorem. Both parts of Done when are met.
