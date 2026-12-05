---
thread: Find a positive basis for nucleon bond words
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQM8A1Ab268ctTeegXKrXP2dG
state: review_ready
updated: 2026-12-05T09:10Z
---
# Find a positive basis for nucleon bond words

## Goal and state
Goal: a basis in which bond words xK expand with one sign, to bound r = τ(xK)/τ(x) term by term and show the A=4 eight-merge passers (6.80–7.04 bits) beat every word with ≤ 6 merges. Result: no letter-wise positive basis exists (Lean, sorry-free: tr_(2,1) V = −(1+h²) < 0 rules out TL diagram and KL C'_w bases); nucleon factor V³ positive iff (1+h²)² < 3; prefix x Gelfand–Tsetlin-positive at A=3,4. The comparison is FALSE without a length bound: the 6-merge passer V4V5V4V8V4V5V9V4V7V7V5V9V0V1V2V0V6V9V1V2V7V5V3V2V8V9V5 (L=27) reads 6.924 bits (40 digits + Schur–Weyl), above 5 of 8 eight-merge passers. Done; reported to L2 and M1 threads.

## Open PRs and branches
- litlfred/qou#11703 no letter-wise positive basis; 6-merge passers reach 6.92 bits — open, stacked on #11678, for the merge thread (no CI on a non-main base)
  reset; cd ~/space_cats/qou && git fetch && git switch claude/positive-basis-bond-words-2026-12-05 && git pull

## Next derivation step
None required here. If wanted: bound the long-word excess (bits − merges stayed < 1 in every search) or prove the prefix GT-positivity window lemma in Lean; the fixed-length q-near-1 comparison lives in "L2 1 PPQ derivation and gaps".

## Waiting on Carl (cards and taps)
- None.

## Beans
- qou-brng (many-body binding term) — this thread contributes PR 11703; no new bean.

## Notes for the next session
Code: computations/probes/bond_word_positive_basis (README; tl_engine exact Z[q,1/q]; gt_fast float64 search engine; recheck_hits uses the corpus 40-digit path). Memory note: bond-word-positive-basis. The ratio was maximised only to test the comparison claim, never to select physics (ruling B). Nothing fitted; AME not read.
