---
thread: BR-2 base-ring drain (Nuclear + Confinement)
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMEexjDHmeSRMQNwan7V6oex
state: done
updated: 2026-12-11T14:15Z
---
# BR-2 base-ring drain (Nuclear + Confinement)

## Goal and state
§7c base-ring drain for Nuclear + Confinement: restate field-bound Lean over a CommRing with unit hypotheses, keeping the field statements as corollaries. Done. All BR-2 PRs are merged: #11396, #11409, #11421, #11426, #11428, #11466, #11521, #11528 (ToddDilog divided-power ratchet fix), #11547 (nucleon weight-space matrices), #11551 (FlavourWeightSplit + DecayConjectures). Genuine exceptions are in docs/audits/base-ring-exceptions.json.

## Open PRs and branches
- None. All local branches are on origin and merged.

## Next derivation step
None for BR-2. BetaDecayConjectureAudit still has 3 field binders, which follow ElectroweakBringSchwingerBridge's field section and gAZero/vUdSq in WeakDecayKMSPassivityAndCouplings (BR-3). ProductionBindingHypotheses was taken by the S-BR8 shard: it is filed as an exception in #11896 as a "mechanical probe, not hand-reviewed". By hand, the LinearSpectralMeasure part can be restated over CommRing on top of #11488. The ThreeStrandPortCap part is genuinely field-bound through cap3Strand = min(1, 3/d).

## Waiting on Carl (cards and taps)
- None.

## Beans
- None owned by this thread.

## Notes for the next session
Before any PR, run scripts/strangler-ratchet-diff.py; the merge queue blocks new crossings. Field forms go through Ring.inverse_eq_inv'. Progress notes: memory base-ring-br2-progress.md.
