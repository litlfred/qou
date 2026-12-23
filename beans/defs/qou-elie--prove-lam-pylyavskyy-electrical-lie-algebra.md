---
# qou-elie
$schema: bean/1.0.0
title: 'Lam-Pylyavskyy, Electrical networks and Lie theory: prove the electrical Lie algebra results'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
    - cited-result
created_at: 2026-12-23T06:36:06Z
updated_at: 2026-12-23T14:08:43Z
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

2026-12-23, Corollary 4.7, details for step (3). Vertices 1..N. For a < b let k = floor((b-a+1)/2) and M_ab = (-1)^k det(L_{p q}) for the nested pairs of P = [a, a+k-1], Q = [b-k+1, b]. L_ab enters M_ab linearly with coefficient M_{a+1,b-1} (up to sign), so L is determined by the N(N-1)/2 numbers M_ab when they are units. The functionals y_1..y_{2n+1} (current at a vertex for odd index, voltage difference of neighbours for even index) change under u_i(t) by adding t y_i to y_{i-1} and y_{i+1}; peeling u_{n+1}, ..., u_{2n} isolates the vertex N, with t_j = g_{n+j-1}/g_{n+j}, where g_m is the alternating sum of f_m, f_{m-2}, ... and f_m = det(y_1, ..., y_{n-1}, y_m). Open point: positivity of these quotients for the smaller network. Way around it: the path g (c L), 0 <= c <= 1, has positive M_ab throughout and starts in the orbit, so a factorisation with units and continuity of the parameters suffice.

2026-12-23, session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE. Corollary 4.7 (density), REVISED PLAN replacing steps 2-4 of the earlier note (reason: the parameters are not all ratios of circular minors, tripod-type sums are needed). Phase space M = R^{2N} (voltages, currents); functionals y_{2k-1} = current k, y_{2k} = v_{k+1}-v_k; u_i(t) = 1 + t a_i (x) y_i with y_i(a_i)=0; on the exterior algebra it acts as 1 + t D_i, D_i w = a_i ^ (y_i contracted with w). (1) Forest expansion: the N-vector of a network is, after contracting interior currents, sum over edge sets S of prod(weights) D_S w_0, and D_S w_0 depends only on the partition that S induces. (2) For a drawing in the half plane these partitions are noncrossing (PlanarPairing.lean, proved). (3) Every noncrossing partition vector is reached from w_0 by limit operators D_{k,k+1} and D_{spike k} (induction on the smallest gap between the first two elements of a block), so every linear functional that is >=0 on the orbit is >=0 on planar networks. (4) Peeling: z_i = y_i + y_{i-2} + ..., u spanning the common kernel of v_1,z_1..z_{n-1}, h_c = z_c(u), t_c = +-h_{c-1}/h_c; T^k_m = contraction with v_1, y_1..y_{k-1} and the sum over alternating-parity i_1<...<i_r <= m+r-1 (r=n-k+1) of y_{i_1}..y_{i_r}; T is linear, and T^k_m = T'^k_m * h_{m+n-k} for the peeled network. Checked numerically for n<=5 (exact rationals). (5) For X planar and g in the top cell T(gX) has the sign of T(g0), so gX is in the cell; g->1 gives density. Not proved in Lean yet except (2); row 4.7 stays open.

Corollary 4.7 of Lam-Pylyavskyy is proved in Lean on branch claude/circular-planar-minors-2026-12-23 (corollary_4_7, planarResponse_subset_closure); axioms: propext, Classical.choice, Quot.sound only. It holds over every ordered commutative ring in which positive elements are units, and does not use the theorem of de Verdiere, Gitler and Vertigan. PRs #18197 (first set) handed to the merge steward; the owner has not yet been asked about the 4.7 branch.

2026-12-23: PR #18197 merged. PR #18270 (Corollary 4.7, the last open result) is with the merge steward; this bean closes when it merges.

2026-12-23: PR #18270 (Corollary 4.7, density of the orbit) merged at 13:42:41Z (d2d0f8cd6a). With #18054 and #18197 all results of the paper named in the plan above are proved in Lean with standard axioms. Done.
