---
# qou-zko1
$schema: bean/1.0.0
title: 'PROVE(lean): skein_mass_from_linking — theorem skein_mass_from_linking [ctx : SkeinMassFromLinkingContext] : ctx.mass = ctx.Q * c [cited manuscript]'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-sorry
    - paper-qou
    - repo-infra
    - reorg-2026-10-04
created_at: 2026-08-01T23:31:04Z
updated_at: 2026-11-28T15:38:39Z
parent: qou-aabg
---

**File:** `QOU/BraidsKnots/skein_mass_from_linking.lean` (QOU)  ·  1 cited sorry(s)
**GitHub:** https://github.com/litlfred/qou/blob/claude/cited-sorry-formalization-catalog-2026-08-01/folio/quantum-observable-universe/lean/QOU/BraidsKnots/skein_mass_from_linking.lean

### `skein_mass_from_linking`  —  line 95  ·  tier **P** (repo-infra-dependent)
- **Proposition:** `theorem skein_mass_from_linking [ctx : SkeinMassFromLinkingContext] : ctx.mass = ctx.Q * ctx.mass_Hopf + (Finset.range ctx.n).sum (fun i => ctx.Vol_K i / ctx.hbar_q ^ 2) `
- **Cited:** `[manuscript]`, `[manuscript]`
  - [manuscript] quantum-observable-universe/mass-theory/skein-mass-from-linking.md
- **Tractability:** Skein mass = Q·mass_Hopf + Σ Vol/ℏ² identity over a context class; repo compute identity.
- **Next step:** Blocked on in-repo scaffolding (not Mathlib). Complete/route the named repo infra, then discharge; do NOT weaken the statement.

## Round 69 Update (lane-e667)
- Formalized in `folio/quantum-observable-universe/lean/QOU/Foundations/DescendedTraceNormCentralChannelSplitPairSkeinChiralityLinkingVolumePerturbation.lean`
- 80-dps mpmath probe: `computations/probes/descended_trace_norm_central_channel_split_pair_skein_chirality_linking_volume_perturbation_probe.py`
- Witness: `computations/probes/descended-trace-norm-central-channel-split-pair-skein-chirality-linking-volume-perturbation.witness.json` (`scriptHash = 95d51dea43d2`, `scriptCommitSha = 64331862e639c45c7af4076683d01a06c6112e41`)
- PR: https://github.com/litlfred/qou/pull/8377 (`395a22d2b9a8d9ca11ced0eeab9414dd76df1c20`)

- **2026-11-28 (merge-steward)**: Landed PR `#10044` (`claude/drain-8gzz-9tyj-zko1-galois-frobenius-20261128` @ `ef0cfcc0c87e`) onto `origin/main` at `69803b0724c3d0c22ac15fbe7ed00f55d4192a32` (`MISSING: 0`). Marked `completed`.
