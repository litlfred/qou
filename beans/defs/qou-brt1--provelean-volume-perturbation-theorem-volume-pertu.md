---
# qou-brt1
$schema: bean/1.0.0
title: 'PROVE(lean): volume_perturbation — theorem volume_perturbation [ctx : VolumePerturbationContext] : ∀ k : ℕ, 4 ≤ k → ctx.δΦ k  [cited manuscript]'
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
updated_at: 2026-12-27T01:02:01Z
parent: qou-t5uj
---

**File:** `QOU/BraidKnot/volume_perturbation.lean` (QOU)  ·  1 cited sorry(s)
**GitHub:** https://github.com/litlfred/qou/blob/claude/cited-sorry-formalization-catalog-2026-08-01/folio/quantum-observable-universe/lean/QOU/BraidKnot/volume_perturbation.lean

### `volume_perturbation`  —  line 81  ·  tier **P** (repo-infra-dependent)
- **Proposition:** `theorem volume_perturbation [ctx : VolumePerturbationContext] : ∀ k : ℕ, 4 ≤ k → ctx.δΦ k = ctx.z ^ 2 * ctx.Vol_41 * qIntSym ctx.q ((k : ℤ) - 3) `
- **Cited:** `[manuscript]`, `[manuscript]`
  - [manuscript] quantum-observable-universe/mass-theory/volume-perturbation-formula.md
- **Tractability:** δΦ_k = z²·Vol(4₁)·qIntSym identity over a context class; repo compute identity.
- **Next step:** Blocked on in-repo scaffolding (not Mathlib). Complete/route the named repo infra, then discharge; do NOT weaken the statement.

## Round 69 Update (lane-e667)
- Formalized in `folio/quantum-observable-universe/lean/QOU/Foundations/DescendedTraceNormCentralChannelSplitPairSkeinChiralityLinkingVolumePerturbation.lean`
- 80-dps mpmath probe: `computations/probes/descended_trace_norm_central_channel_split_pair_skein_chirality_linking_volume_perturbation_probe.py`
- Witness: `computations/probes/descended-trace-norm-central-channel-split-pair-skein-chirality-linking-volume-perturbation.witness.json` (`scriptHash = 95d51dea43d2`, `scriptCommitSha = 64331862e639c45c7af4076683d01a06c6112e41`)
- PR: https://github.com/litlfred/qou/pull/8377 (`395a22d2b9a8d9ca11ced0eeab9414dd76df1c20`)



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-15 — hyperbolic library map (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
Out of library scope: a compute identity over a context class (Vol_41 is a parameter there). P5 makes Vol(4_1) itself unconditional but does not touch this identity. Stays open.


2026-12-22 16:51Z: PR #17391 merged (lean.ref corrected to QOU.BraidKnot.volume_perturbation; markov_peel_factor and strand_amplitude_eq labelled assumed). The open content, deriving either field, stays on this bean.



## 2026-12-26 22:00Z claimed
Claimed by 'Prove volume additivity over blocks'.



## 2026-12-26 22:06Z
Proved in Lean on a local branch of 'Prove volume additivity over blocks' that neither assumed field (markov_peel_factor, strand_amplitude_eq) can be derived: each can hold while the formula fails. A q-independent perturbation forces Vol(4₁) = 0. A rational trace value at rational q makes Vol(4₁) rational, which is open. The corpus never defines δΦ_k. Keep this bean open until the PR merges; owner card pending.



## 2026-12-27 01:02Z closed
litlfred/qou#20213 is merged.
