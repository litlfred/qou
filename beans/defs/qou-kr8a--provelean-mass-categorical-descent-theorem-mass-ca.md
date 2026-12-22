---
# qou-kr8a
$schema: bean/1.0.0
title: 'PROVE(lean): mass_categorical_descent — theorem mass_categorical_descent [ctx : MassCategoricalDescentContext] : ctx.B = ctx.B_des [cited manuscript]'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-sorry
    - paper-qou
    - repo-infra
    - reorg-2026-10-04
created_at: 2026-08-01T23:31:07Z
updated_at: 2026-12-22T15:55:40Z
parent: qou-aabg
---

**File:** `QOU/ParticleInteractions/mass_categorical_descent.lean` (QOU)  ·  1 cited sorry(s)
**GitHub:** https://github.com/litlfred/qou/blob/claude/cited-sorry-formalization-catalog-2026-08-01/folio/quantum-observable-universe/lean/QOU/ParticleInteractions/mass_categorical_descent.lean

### `mass_categorical_descent`  —  line 76  ·  tier **P** (repo-infra-dependent)
- **Proposition:** `theorem mass_categorical_descent [ctx : MassCategoricalDescentContext] : ctx.B = ctx.B_desc + ctx.B_trans `
- **Cited:** `[manuscript]`, `[manuscript]`
  - [manuscript] quantum-observable-universe/mass-theory/mass-categorical-descent.ts
- **Tractability:** B = B_desc + B_trans mass additive-descent identity over context class; repo compute identity.
- **Next step:** Blocked on in-repo scaffolding (not Mathlib). Complete/route the named repo infra, then discharge; do NOT weaken the statement.

## Round 69 Update (lane-e667)
- Formalized in `folio/quantum-observable-universe/lean/QOU/Foundations/DescendedTraceNormCentralChannelSplitPairSkeinChiralityLinkingVolumePerturbation.lean`
- 80-dps mpmath probe: `computations/probes/descended_trace_norm_central_channel_split_pair_skein_chirality_linking_volume_perturbation_probe.py`
- Witness: `computations/probes/descended-trace-norm-central-channel-split-pair-skein-chirality-linking-volume-perturbation.witness.json` (`scriptHash = 95d51dea43d2`, `scriptCommitSha = 64331862e639c45c7af4076683d01a06c6112e41`)
- PR: https://github.com/litlfred/qou/pull/8377 (`395a22d2b9a8d9ca11ced0eeab9414dd76df1c20`)



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## Closed 2026-12-22 with evidence (origin/main 8e2a805994a)
Landed. QOU/Confinement/mass_categorical_descent.lean: the flat context form is proved refutable (mass_categorical_descent_unconstrained_false: '¬ ∀ ctx : MassCategoricalDescentContext, ctx.B = ctx.B_desc + ctx.B_trans'), and the statement is restated over MassDescentChannels with 'theorem descent_decomposition : B_total = B_desc + B_trans' proved by Finset.sum_filter_add_sum_filter_not. Docstring: 'Open (the physics, named): instantiating Channel/contrib/isCentral with the corpus objects ... it lives in the instance, which this file honestly does not provide.' 'The file is sorry-free.' The class fields are data (Channel, contrib, isCentral), none is the conclusion.
