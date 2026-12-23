---
# qou-elie
$schema: bean/1.0.0
title: 'Lam-Pylyavskyy, Electrical networks and Lie theory: prove the electrical Lie algebra results'
status: in-progress
type: task
priority: normal
tags:
    - lean-formalisation
    - cited-result
created_at: 2026-12-23T06:36:06Z
updated_at: 2026-12-23T08:23:54Z
parent: qou-fpjy
---

arXiv:1103.3475 is cited for the star-triangle move. Theorem 3.1, Lemma 3.2 and the Section 5 examples had no Lean proof.

## Done when
Theorem 3.1, Lemma 3.2 and the Section 5 results are proved in Lean in the generality in which they hold, and the
library rows say so.

2026-12-23: branch `claude/electrical-lie-algebra-2026-12-23` (thread "Clear stalled milestone items, part 1",
https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE).
- Theorem 3.1 and Lemma 3.2 proved over every commutative ring in which 2 is invertible; rank m(m+1)/2 for every m.
- For n at least 2 the isomorphism with sp_2n fails when 2 is not invertible (proved).
- Open: Lemmas 5.4, 5.5, 5.6, Proposition 5.7, Section 4.3.

2026-12-23: branch claude/electrical-lie-algebra-2026-12-23 at 215d94d5d0. Proved: Theorem 3.1, Lemma 3.2, Proposition 4.9, Theorem 4.10 (false as printed for n >= 2: [e_2,e_3] is missing from the generators; corrected), Lemmas 5.4, 5.5, 5.6, Proposition 5.7 with Remark 5.1. Formula (6) has a misprint. Checks: 14 ratchets 0, KG-UPDATE PASS, standard axioms only. Open in the paper: Proposition 4.2, Theorems 4.3 and 4.5, Corollaries 4.6 and 4.7, Lemma 4.8, Lemma 5.1 for all types. Waits for the owner's card to open and merge.

2026-12-23: PR #18054 merged (7a543e359138), issue #18046 closed. Branch `claude/electrical-groups-2026-12-23` adds Proposition 4.2 (with the homeomorphism), Theorem 4.3, Theorem 4.5, Corollary 4.6, Lemma 4.8, and Lemma 5.1 for the simply laced types, over ordered commutative rings in which positive elements are units (Lemma 5.1: any commutative ring in which 2 is invertible). Open: Corollary 4.7; Lemma 5.1 for types B, C, F, G.

2026-12-23: Lemma 5.1 is proved for every finite type A to G over commutative rings in which the positive integers are invertible (`finrank_electricalLieCartan_le_of_finite`), with the bound of Serre's theorem (`SerreLie.eq_bot_or_isPosRoot`); types A, D, E need only 2 invertible. Owner card out for branch `claude/electrical-groups-2026-12-23`. Open: Corollary 4.7 (density).

2026-12-23, Corollary 4.7, branch `claude/circular-planar-minors-2026-12-23` (contains the electrical branch). Plan, without citing de Verdiere, Gitler and Vertigan: (1) DONE: two paths in a half plane with interlaced ends meet (`SquareLog.exists_eq_of_interlaced`). (2) For a network drawn in the half plane every term of `AllMinors.det_rows` for nested pairs (p_i, q_i) is nonnegative, since the paths p_i -> q_s(i) are disjoint and so s = 1; hence the circular minors of the response are nonnegative, and positive as soon as one family of disjoint paths exists. (3) If the pivot minors of L are units, elimination of the last boundary vertex writes L as a product of the operations v_i(t) applied to 0, with t quotients of circular minors; so positive circular minors put L in the orbit. (4) For planar L and g in the top cell with parameters eps, g L is planar and has positive circular minors, and g L -> L.
