---
# qou-xeb1
$schema: bean/1.0.0
title: 'Exact symbolic error bounds across the paper'
status: in-progress
type: epic
priority: normal
created_at: 2026-12-23T13:38:26Z
updated_at: 2026-12-23T13:38:26Z
---

Owner request 2026-12-23, verbatim: "Go through and review all results in which there are error bounds and estimates. Make these as exact as possible in symbolic form ..". Branch `claude/project-thread-6brteg`; audit `docs/audits/2026-12-23-exact-error-bounds.md`; session https://claude.ai/code/session_01Qmmkt7aMbtG5aLD7EbsJCr.

## Done on the branch

Thirteen O(.) terms in closed form, three explicit two-sided bounds, the isospin reading of prop:wigner-coefficient-from-channel-split corrected. Pull request 18365, merged 2026-12-23 15:12Z. Second batch started the same day.

## Remaining (audit section E)

- [ ] fcc-site-sum-ball-limit: explicit K (see qou-ver3, qou-5m3c)
- [ ] virtual-subword-remark: two-sided bound after -(3/4) log^4 t
- [ ] strange-fusion-pair-selection-and-dashen-shift: write out three O(h^4) remainders
- [ ] kashaev-surreal: order of r_N
- [ ] volume-conjecture-figure-eight-borromean: constant in O(log N)
- [ ] archimedean-remainder-exponential-decay: C(K), c(K)
- [ ] hoefsmit-scattering-pipeline: C_0 is never fixed and the induction is a sketch
- [ ] jet-convergence-classical-limit: O(1/sqrt k) is stronger than the proved q = 1 rate it cites
- [ ] fcc-missing-bond-quadrupole-stiffness: constants in the cited expansion
- [ ] diophantine-birthday: O(log n), constants ineffective in general
- [ ] conj:casimir-epsilon-vacuum text, once PRs 13530 and 13512 settle (Lean is in CasimirGapBounds)
