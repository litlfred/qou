---
# qou-3gz9
$schema: bean/1.0.0
title: Extract the result of zhao2008-mpl-roots-of-unity that the paper cites, then state it in Lean
status: in-progress
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-23T17:43:31Z
updated_at: 2026-12-27T15:10:00Z
parent: qou-5vkl
targets:
    - 'rem:transcendental-accounting'
---

**12 block(s) of the paper cite this result or build on a block that does**, counted on main 2026-12-23: the blocks that cite it, or whose Lean uses a module citing it, and every block downstream of those through `uses[]`.

Blocks that cite it: `rem:transcendental-accounting`.

The count is an upper bound on reach. It does not say that each proof uses the result.

Claim: `arxiv-0810.1064v1#remark:1` in `library/arxiv-0810.1064v1/candidates.json`.

The paper cites Proposition 1 of this source. The library entry has no Proposition 1, and the audit matched the number to Remark 1.

Places that cite it:
- `folio/quantum-observable-universe/appendix-surreals/transcendental-accounting.md:41`

## Done when

- The result the paper cites is in the library entry, with its own number and statement.
- A Lean statement as a named hypothesis (no `sorry`, no `axiom`) carries the line `Cited result: <claim id>`, marked `(part; missing: ...)` if it covers less than the source.
- **Before any proof starts, an agent other than the one who wrote the Lean statement reads it against the source and signs off here, by name and date.**
- `python3 scripts/library-claim-citation-audit.py` shows the result as stated, partial or proved.
- A Lean pull request has litlfred's yes on a card first.

## Log

- 2026-12-23: claimed by the thread "Complete the surreals appendix results" (session_01Qmmkt6phGnFTJXWX45QCxS).

Second reader: lane 3 (Claude, session_01Qmmkt8HDzHDC9BvCbvJ2tW), 2026-12-23. Compared /mnt/project-files/cited-statements/qou-3gz9/ with arXiv 0810.1064v1, equation (1) and Proposition 1 (library/arxiv-0810.1064v1, sec-000). Matches: the three generating functions and nu(N) = number of distinct prime factors; words with s_j >= 1, zeta_j^N = 1 and (s_1, zeta_1) != (1, 1); polylogSum (a :: l) K sums k_1 = k+1 <= K over the inner sum with k_2 <= k, so k_1 > k_2 > ... > k_n > 0 with the first letter outermost; Q-span in C; finrank compared with D(w, N). Weight 0 is not in the source but is consistent (empty word, value 1, D(0, N) = 1). One condition to add: the source has N a positive integer, and DeligneGoncharovBound w 0 is not the source's claim (zeta^0 = 1 admits every complex zeta), so the theorem must assume 1 <= N. The author's two planned lemmas (every admitted word converges; the span is finite-dimensional for N >= 1) are the right ones. Signed off with the 1 <= N hypothesis.

- 2026-12-24: 1 <= N is in the statement. Proved: weight 1 for every level, weight 0, weights 2 and 3 at level 1, convergence of every admitted word, finite-dimensional span (QOU/Transcendental/MathlibExt/PolylogAtRoots). PR #18586, head 89c0bc89b1, issue #18585. Left: the other weights and levels need mixed Tate motives (not in Mathlib); the library row for proposition:1 (thread "Clear the stabilization platform chores").
- 2026-12-24: PR #18586 merged (1053ddeab7).

2026-12-24 07:35Z: the library row for proposition:1 is on main (PR 18601). Only the mathematical remainder named above is left.

## 2026-12-27 14:15Z claimed
Claimed by thread "Drain stability beans, slice 1 of 5" (session https://claude.ai/code/session_0151ZZJyVQNUCLte9TYHMrta). Earlier claims had no bean update for more than 48 h; taken over per the stalled-claim rule.

## 2026-12-27 15:10Z (thread "Drain stability beans, slice 1 of 5")
Re-read: library row and Lean for the cases Mathlib reaches are on main (PRs 18586, 18601). The rest needs mixed Tate motives, which Mathlib does not have. Nothing further doable now; stays open (open conjecture rule 13a).
