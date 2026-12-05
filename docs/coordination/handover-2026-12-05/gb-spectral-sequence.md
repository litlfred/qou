---
thread: Prove GB spectral sequence degeneration
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMGfFoXASgbuLrc7embRyvtZ
state: done
updated: 2026-12-05T09:06Z
---
# Prove GB spectral sequence degeneration (physics-gap front F, red-team gap 6)

## Goal and state
This thread works out the pages of the length-filtered Hochschild spectral sequence of H_n(q).

Merged Lean (#11631, #11690, #11714):
- n = 3, degree-one row: L dies by d₂, δ dies by d₄.
- n = 3, degree-two row: HH²(NC₃) = 2, spanned by the targets of d₂L and d₄δ.
- n = 4, degree-one row: exact pages, d₂ (rank 3) and d₆ (rank 1).
- Every n: d₂ kills L (`lengthClass_dies_any_n`).

Open PR #11716 (docs and probes only) adds:
- a paper proof that 2L − hB ∈ Z₂ for any Coxeter system, from the Bruhat lifting property;
- the n = 3 higher rows: HH³(NC₃) = 3, dying by d₂ and d₄;
- the n = 6 degree-one row, computed: d₂, d₄, d₆, d₁₄. One class is hit from degree 0, because centre(NC₆) = p(6) + 1.

## Open PRs and branches
- litlfred/qou#11716 "GB spectral sequence: length class lives to E2 for every n (paper proof); higher rows at n = 3" (plus the n = 6 commit 30049c908). Merged 2026-12-05 09:11Z.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/gb-ss-general-n && git pull

## Next derivation step
Pick one:
- **n = 7, degree-one row.** This needs a sparse mod-p solver. Extend `computations/probes/gb_spectral_sequence_presentation_probe.py`, which works from the generators and relations, to sparse elimination. The test: is the longest differential d₂₂? The longest differential for n = 2..6 is 2 × (1, 2, 3, 5, 7).
- **Lean form of the general-n lift.** This needs Bruhat order, which Mathlib does not have.

## Waiting on Carl (cards and taps)
- None. The "2 = 2" item was retired by Carl's card on Dec 4, 07:54Z (PR 11213, owner-rulings row).

## Beans
- qou-533j (GB spectral sequence): open. All of this thread's work is tagged to it.

## Notes for the next session
- Memory note: gb-spectral-sequence-degeneration.md, which includes Lean lessons for 24³ tables.
- Gap audit: docs/audits/2026-12-04-gg-gap-gb-ss-and-bounds.md.
- Probes: computations/probes/gb_spectral_sequence_*.py. They use exact arithmetic or work mod 2^61−1, never floats.
- The special-q conjecture is recorded in the audit: the long class survives exactly at non-semisimple q.
- No empirical values appear anywhere in this work.
