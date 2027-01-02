---
# qou-v52b
$schema: bean/1.0.0
title: 'Coloured Jones polynomials of the braid closure of 5_2, so that 5_2 is a summand in the connected-sum theorem'
status: completed
type: task
created_at: 2026-12-28T20:57:56Z
updated_at: 2027-01-02T16:37:05Z
parent: qou-rtxm
---

The volume conjecture for 5_2 (qou-vlow) is proved for the twist knot diagram `twistKnot 2`. The theorem on connected sums needs closed braids. Wanted: `cj (braidClosure fiveTwo) = cj (twistKnot 2)` for the word (s1^3 s2 s1^-1 s2) of `QOU/BringsSurface/EmbeddabilityClosure.lean` (or its mirror).

What exists: `colouredJones_of_cj` (state sum of a word to `colouredJones`), the loop lemma `natE_kk_hookE` for every operator Y, `trace_mul_rotL`, `claspXbar_eq_rCheck_mul_claspX`, `value_twistCode`.

Plan (not checked in Lean). The state sum of the word is tr((K x K) hookE(R^-1) R^3). By the loop lemma and the flype of the clasp it is enough to know the slide identity `R * rotL (R * Z) = c * rotL (R^-1 * rotL Z)` for the operators Z = R^k; the case Z = R is the known flype. It follows from the Yang-Baxter equation, the crossing symmetry `rotL R = R^-1` and the framing of a curl. A second route: a path of Reidemeister moves between the two codes, and `cj_eq`.

Then add a constructor `fiveTwo` to `VolumeSum`. Session: https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE

2026-12-28: done in Lean on branch claude/five-two-closed-braid (666d3c2cd6, on top of PR 21415). rCheck_mul_rotL_pow (slide relation), normValue_word52, colouredJones_fiveTwo (every commutative ring, every unit), volume_conjecture_fiveTwoBraid, constructor fiveTwo of VolumeSum. New block thm:coloured-jones-five-two-braid. Waits for checks and the owner's card. https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE

2026-12-28 21:40Z: owner chose to add it to PR 21415; pushed there (head 666d3c2cd6). Complete this bean when 21415 merges.

2027-01-02: merged to main with PR 21415 (merge commit c235b33f29): thm:coloured-jones-five-two-braid, colouredJones_fiveTwo, constructor fiveTwo of VolumeSum.
