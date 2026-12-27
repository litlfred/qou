---
# qou-xeb1
$schema: bean/1.0.0
title: 'Exact symbolic error bounds across the paper'
status: completed
type: epic
priority: normal
created_at: 2026-12-23T13:38:26Z
updated_at: 2026-12-27T03:10:00Z
---

Owner request 2026-12-23, verbatim: "Go through and review all results in which there are error bounds and estimates. Make these as exact as possible in symbolic form ..". Branch `claude/project-thread-6brteg`; audit `docs/audits/2026-12-23-exact-error-bounds.md`; session https://claude.ai/code/session_01Qmmkt7aMbtG5aLD7EbsJCr.

## Done on the branch

Thirteen O(.) terms in closed form, three explicit two-sided bounds, the isospin reading of prop:wigner-coefficient-from-channel-split corrected. Pull request 18365, merged 2026-12-23 15:12Z. Second batch started the same day.

## Second batch (branch `claude/project-thread-6brteg`, pull request 18530, approved on the owner's card 2026-12-23 21:38Z)

- [x] q-cell-fcc-deficit-closed-form, fcc-site-sum-ball-limit, virtual-subword-remark (corrected), strange-fusion remainders, volume-conjecture bounds, kashaev-surreal 1/N term

## Remaining (audit section E2)

- [x] kashaev-surreal: prove the 1/N error is o(1/N) along a choice of cut points (Lean start: abs_kashaev_sub_oneOverN_cut, window kashaevWindow)
- [x] hoefsmit-scattering-pipeline: C_0 is never fixed and the induction is a sketch
- [x] jet-convergence-classical-limit: O(1/sqrt k) is stronger than the proved q = 1 rate it cites
- [x] fcc-missing-bond-quadrupole-stiffness: constants in the cited expansion
- [x] diophantine-birthday: O(log n), constants ineffective in general
- [x] conj:casimir-epsilon-vacuum text, once PRs 13530 and 13512 settle (Lean is in CasimirGapBounds)

## State 2026-12-26 (same thread, session https://claude.ai/code/session_01Qmmkt7aMbtG5aLD7EbsJCr)

All five have an exact form; Lean, audit E2 and new wording for four blocks are on branch `claude/project-thread-6brteg` (ccc772fc00), no pull request yet (two owner cards open: the pull request, and retiring conj:diophantine-birthday, which is false as stated). Tick the five items when the text lands.
Left out on purpose: rem:universal-braid-branching-comparison and rem:hecke-convergence-bound still state a gain per Hecke level (comparison with measured masses); the Hoefsmit block writes the trace weight as dim_q^2/[k]_q!, which is not a trace weight.
- 2026-12-26: the Hoefsmit trace weights are corrected in PR #20168 (owner card tap 21:39:34Z), separate from the branch with the five estimates.
- 2026-12-26: PR #20278 carries all five exact forms and retires conj:diophantine-birthday (owner taps 23:21:55Z and 23:21:47Z). Close this bean when it merges.
- 2026-12-27: PR #20278 merged 02:49Z; the five items are ticked. The last two texts (conj:casimir-epsilon-vacuum, rem notation-collisions) are free now that #13530, #13512 and #16074 are closed; wording ready on local branch `claude/casimir-gap-exact-error`, waiting for the owner's card.
- 2026-12-27: PR #20382 merged 04:09Z (plate mode sum and notation list; owner tap 03:01:54Z); issue #20381 closed. Nothing left in this epic.
