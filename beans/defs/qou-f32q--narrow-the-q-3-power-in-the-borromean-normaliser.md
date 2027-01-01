---
# qou-f32q
$schema: bean/1.0.0
title: 'F32: narrow the power q^-3 in the normaliser of the Borromean observable'
status: completed
type: task
priority: normal
tags:
    - named-choices
    - proton
created_at: 2026-12-29T17:39:14Z
updated_at: 2026-12-29T23:26:04Z
parent: qou-x2v3
---

**Done, in PR #21573 (`prop:singlet-sum-over-orderings`, Lean `QOU.PreTranscription.SingletSumOverOrderings.sum_over_orderings`).** Owner tap "Add it, with proof and Lean", 2026-12-29 17:50:05Z. With S the colour singlet, S^2 = c S and c = [3]_q!/q^3, F32 is the choice of a unit u in u S.
- If the singlet is a sum over braids lifting the six orderings, with the identity braid counted once, then q -> -q, s_i -> -s_i fixes S. So u is even in q and the power is odd. This excludes q^0 without any mass relation.
- If the weight is also a product over crossings and respects stacking, all crossings have one sign, and only q^-3 (positive) and q^3 (negative) remain.
- With x = -1/q the factor of one positive crossing on an antisymmetric pair, hbar_q = 1 + x and c = sum_w x^(2 l(w)). So if both use the same crossing, the choice between q^-3 and q^3 is the naming in N32.

**Negative (by hand).** The volume form does not choose. Set to 1 on the same word as the coform it gives q^-3 or q^3; on reversed words it gives -[3]_q!; normalised by its own duality it gives [3]. The strand's ring and its exterior dual fix only the line spanned by S.

**Still chosen.** (1) The colour weight is a sum over the six orderings, not their average (the projector of the labelled mass trace). (2) hbar_q is read from the same crossing as that sum.

**Next step.** #21573 was merged into the branch of #21562 on 2026-12-29, so it reaches `main` when #21562 does. Close this bean then.

## 2026-12-29 status-lag close (qou-y48h)
Closed on verified merge of [PR #21573](https://github.com/litlfred/qou/pull/21573) (`17bb967cf0f9e66233a0b0b89716966e19cf13da`) and [PR #21562](https://github.com/litlfred/qou/pull/21562) (merged `2026-12-29T21:54:42Z`, merge commit `5b4e317eaee9ca17b56be1068a6d8f43765c891c`), meeting `#21573 was merged into the branch of #21562 ... it reaches main when #21562 does. Close this bean then`. Verified live on `origin/main` @ `34ebbd0a6ca1`: `prop:singlet-sum-over-orderings` and `QOU.PreTranscription.SingletSumOverOrderings.sum_over_orderings` are present and wired in `knots-particles-confinement.ts` and `intro-named-choices.ts`.
