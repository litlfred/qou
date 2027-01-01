---
# qou-tl35
$schema: bean/1.0.0
title: "Toledano Laredo, A Kohno-Drinfeld theorem for quantum Weyl groups: library entry and the four cited results without a Lean tag"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T21:25:00Z
updated_at: 2026-12-27T21:25:00Z
---

Cited as `toledano-laredo2000` (arXiv math/0009181v3). Claimed by the thread "Prove cited quantum-group results in Lean" (R5-N1).

Main already proves Theorems 2.2, 6.5, 7.1 and Proposition 3.3 with claim tags, but the reference has no library entry, so the audit counts the whole paper as not held.

## Done when
- [x] Library entry and link from the reference; the four tagged results count as proved.
- [ ] Theorem 3.5, Corollary 3.6, Theorem 5.4, Lemma 6.1: tag the existing theorem where it states the result, prove what is missing.
- [x] Owner card, PR.

2026-12-27: Theorem 3.5 (isHorizontal_kz_iff_casimir) and the highest weight vectors of Lemma 6.1 (highest_iff) proved; library record arxiv-math-0009181v3 written; local branch claude/cited-results-toledano-laredo at f29033c6cd. Ratchets running. Open: Theorem 5.4, the decomposition in Lemma 6.1, the scalar of the centre in Corollary 3.6.

2026-12-27: owner card tap 21:39:28Z, "Open it, merge when checks pass" (DR-3404). PR 21025 opened, head 6b4173d688, handed to the merge steward. Close on merge. Theorem 5.4 is in progress: the monomial basis (Theorem 5.1), U_q(gl) with its coproduct, and the skew derivations are in Lean; drafts in project files under cited-results/toledano-laredo-5-4.

2026-12-27: Theorem 5.4 is proved in full in Lean (`QMat.dualPair`, over any commutative ring with q a unit), not yet on a branch upstream; files saved under cited-results/toledano-laredo-5-4. It will go in its own PR after an owner card.

2026-12-27: PR 21025 (head 6b4173d688) merged at 22:11:30Z, merge commit b3f12e25e6: Theorem 3.5, Corollary 3.6 and part of Lemma 6.1 are on main. This bean stays open for Theorems 5.1 and 5.4 (local commit afe51a32d7, checks running, own PR after an owner card).

2026-12-27: PR 21049 opened (head 0b349da6a1) with Theorems 5.4 and 5.1, owner card tap 22:43:39Z, DR-3405. 16 ratchets clean, paper-preflight pass, KG-UPDATE PASS.

2026-12-27: PR 21049 (head 0b349da6a1) merged at 23:17:31Z, merge commit 0485455b31: Theorems 5.1 and 5.4 are on main. Left: the direct sum decomposition in Lemma 6.1 (tag on main: part). This bean stays open for it.

2026-12-28: Lemma 6.1 with the decomposition is proved: `pair_decomposition` in `BraidKnotOctonion/QuantumPairDecomposition.lean`, over a commutative ring in which the quantum integers are units (K[[h]] with q = e^h: `pair_units_exp`); axioms propext, Classical.choice, Quot.sound; audit: lemma:6.1 proved. Local branch claude/cited-results-toledano-laredo-6-1, commit 5fd0f1f53b, patch in project files. Own PR after an owner card.

2026-12-28: Lemma 5.2 is proved too (`QMat.split_comodule`, `MathlibExt/QMat/Coaction.lean`). Both lemmas are on the local branch `claude/cited-results-toledano-laredo-6-1` at 57326f4020; 16 ratchets clean against 731c3648f5, paper-preflight pass, KG check pass. A decision card is open; the pull request waits for the answer.

2026-12-28: PR #21107, head ec7eadcb0f, handed to the merge steward (DR-3408).

2026-12-28: closed. PR #21107 merged at 01:51:28Z (merge commit debb456832). Evidence: `split_comodule` (Lemma 5.2) and `pair_decomposition` (Lemma 6.1) are on main, with the standard axioms only; the cited-result audit lists both as proved.
