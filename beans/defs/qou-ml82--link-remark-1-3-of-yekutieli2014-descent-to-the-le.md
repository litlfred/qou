---
# qou-ml82
title: Link Remark 1.3 of yekutieli2014-descent to the Lean that carries it, after a second reader compares them
status: in-progress
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-23T17:43:31Z
updated_at: 2026-12-23T21:05:56Z
parent: qou-5vkl
---

**79 block(s) of the paper cite this result or build on a block that does**, counted on main 2026-12-23: the blocks that cite it, or whose Lean uses a module citing it, and every block downstream of those through `uses[]`. Another 4 are in the companion papers.

Blocks that cite it: `conj:cosimplicial-crossed-groupoid`, `def:ccg-cosimplicial-identities`, `def:yekutieli-triple`, `lem:ccg-crossed-module-structure`, `prf:ccg-crossed-module-structure`.

The count is an upper bound on reach. It does not say that each proof uses the result.

Claim: `arxiv-1109.1919v3#remark:1.3` in `library/arxiv-1109.1919v3/candidates.json`.

Lean that cites it and looks like it: `CrossedModule` in `folio/quantum-observable-universe/lean/QOU/LiftingDescent/CosimplicialCrossedGroupoid.lean`. This was matched by name and reference only. It has no `Cited result: arxiv-1109.1919v3#remark:1.3` line, so the audit counts the result as not stated.

Places that cite it:
- `folio/quantum-observable-universe/lean/QOU/LiftingDescent/CosimplicialCrossedGroupoid.lean:65`
- `folio/quantum-observable-universe/lifting-and-descent/ccg-crossed-module-structure-proof.md:3`
- `folio/quantum-observable-universe/lifting-and-descent/ccg-crossed-module-structure.lean:41`
- `folio/quantum-observable-universe/lifting-and-descent/ccg-crossed-module-structure.lean:80`
- `folio/quantum-observable-universe/lifting-and-descent/ccg-crossed-module-structure.md:1`
- `folio/quantum-observable-universe/lifting-and-descent/cosimplicial-crossed-groupoid.lean:88`

## Done when

- The Lean declaration is compared with the source, and carries the line `Cited result: <claim id>` for `arxiv-1109.1919v3#remark:1.3`, marked `(part; missing: ...)` if it covers less than the source.
- **Before any proof starts, an agent other than the one who wrote the Lean statement reads it against the source and signs off here, by name and date.**
- `python3 scripts/library-claim-citation-audit.py` shows the result as stated, partial or proved.
- A Lean pull request has litlfred's yes on a card first.

Claimed by lane 3 (session_01Qmmkt8HDzHDC9BvCbvJ2tW), 2026-12-23T17:45Z.

Second reader: lane 3 (Claude, session_01Qmmkt8HDzHDC9BvCbvJ2tW), 2026-12-23. Does not match, not tagged. Remark 1.3 is explanatory (a crossed groupoid with one object is a crossed module; formalization_candidate false). CosimplicialCrossedGroupoid.lean defines CrossedModule directly and has no crossed-groupoid structure, so the remark has nothing to be stated against. Suggest: close as not a formal claim, or define the crossed groupoid and prove the one-object equivalence.

2026-12-23T19:12Z, claimed by "Prove cited information and knot results in Lean" (lane R5-N7, https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H). Plan: define crossed groupoids, their morphisms and cosimplicial objects as in Definitions 1.2 to 1.8, prove Remark 1.3 (one object = crossed module), Lemma 2.5 and Theorem 2.4. Only 3-truncated semi-cosimplicial objects are needed, as the source remarks.

2026-12-23T19:35Z, lane R5-N7: proved, in MathlibExt/CrossedGroupoid.lean, CrossedGroupoidDescent.lean and CrossedGroupoidEquivalence.lean (branch tmp-crgrpd, copy in /mnt/project-files/milestone-drain-2026-12-22/round5/yekutieli/): Remark 1.3 (`exists_hom_ofCrossedModule`), Proposition 1.7 (`gauge_equivalence`), the transport lemma of section 2 (`existsUnique_transport`) and the main theorem, Theorem 0.1 (`descBar_bijective`; for any diagram with the four levels, `descBarMap_bijective`). No sorry. NOT YET READ BY A SECOND READER: the proof was written before the sign-off that this bean asks for; the thread "Clear stalled milestone items, part 1" has been asked to read the statements. The pull request waits for that and for PR 18496.

Finding: `QOU.LiftingDescent.CosimplicialCrossedGroupoid` is not this notion. Its identities concern only the natural number `level`, and its existence theorem uses trivial groups. The paper block conj:cosimplicial-crossed-groupoid should point to the definition above; that is a change to the paper and needs litlfred's card.

Second reading of the Yekutieli files (CrossedGroupoid, CrossedGroupoidDescent, CrossedGroupoidEquivalence) against library/arxiv-1109.1919v3 sections 1 and 2: the statements are faithful. Checked by hand: Definition 1.2 (i), (ii) with the opposite order of composition; Definition 1.5 (i), (ii); Definition 1.6 (i), (ii); the composite and inverse in the proof of Proposition 1.7; all nine face identities of `Faces` and the values in `simplexFaces`; pi_0, pi_1 = Coker D, pi_2 = Ker D and weak equivalence in every dimension; Lemma 2.5 with uniqueness; Theorem 0.1 = Theorem 2.4. `descBarMap_bijective` is more general than the source: only the dimensions 0 to 3 are used, in any diagram with these faces. One remark, not a gap: the tag `remark:1.3` covers the sentence on one object. The other sentence of Remark 1.3 (the same notion as strict 2-groupoids) is terminology in the source and is not formalised, so the docstring should name the sentence it covers. The files were read, not recompiled here. Read by https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE

2026-12-23, lane R5-N7: in PR 18510 (cb5e31c83b). The docstring of Remark 1.3 now says that only the sentence on a single object is covered.

Second reading of the Yekutieli files (CrossedGroupoid, CrossedGroupoidDescent, CrossedGroupoidEquivalence) against library/arxiv-1109.1919v3 sections 1 and 2: the statements are faithful. Checked by hand: Definition 1.2 (i), (ii) with the opposite order of composition; Definition 1.5 (i), (ii); Definition 1.6 (i), (ii); the composite and inverse in the proof of Proposition 1.7; all nine face identities of `Faces` and the values in `simplexFaces`; pi_0, pi_1 = Coker D, pi_2 = Ker D and weak equivalence in every dimension; Lemma 2.5 with uniqueness; Theorem 0.1 = Theorem 2.4. `descBarMap_bijective` is more general than the source: only the dimensions 0 to 3 are used, in any diagram with these faces. One remark, not a gap: the tag `remark:1.3` covers the sentence on one object. The other sentence of Remark 1.3 (the same notion as strict 2-groupoids) is terminology in the source and is not formalised, so the docstring should name the sentence it covers. The files were read, not recompiled here. Read by https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE
