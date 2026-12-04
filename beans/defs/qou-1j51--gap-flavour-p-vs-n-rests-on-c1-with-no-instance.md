---
# qou-1j51
title: 'GAP: flavour p vs n rests on C1 with no instance'
status: todo
type: task
priority: high
created_at: 2026-12-04T07:53:57Z
updated_at: 2026-12-04T08:06:21Z
---

Every construction step proved flavour-blind (photonPair_trace_n_eq_p, neutrality, max-symmetry rule). Q_beta exists only via DecayFunctionalIsWeightTrace (C1). Related qou-99qc. Report D.
Source: docs/audits/2026-12-04-gg-derivation-chain-red-team.md (red team 2026-12-04, PR 11213).


2026-12-04 (commit 26bf9820a, PR #11213): C1 narrowed to one condition, proved as iff: isWeightTrace_iff_eq_epsIso (QOU/Nuclear/FlavourDecayIsospinCommutator.lean) — C1 <=> weak vertex enters the convention-D K^{⊗3} trace on W_p⊕W_n as [E,F]. Derived: eps_flavour(V^3) = -h tr V^3/[2]^3. Negative (b): no K-twist -> 0; symmetric coefficients -> 0; u<->d swap negates eps. STILL OPEN: why the vertex is [E,F]. Audit docs/audits/2026-12-04-gg-gap-flavour-c1.md.
