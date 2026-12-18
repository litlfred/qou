---
# qou-1j51
$schema: bean/1.0.0
title: 'GAP: flavour p vs n rests on C1 with no instance'
status: completed
type: task
priority: high
created_at: 2026-12-04T07:53:57Z
updated_at: 2026-12-15T12:30:00Z
parent: qou-4iop
---

Every construction step proved flavour-blind (photonPair_trace_n_eq_p, neutrality, max-symmetry rule). Q_beta exists only via DecayFunctionalIsWeightTrace (C1). Related qou-99qc. Report D.
Source: docs/audits/2026-12-04-gg-derivation-chain-red-team.md (red team 2026-12-04, PR 11213).


2026-12-04 (commit 26bf9820a, PR #11213): C1 narrowed to one condition, proved as iff: isWeightTrace_iff_eq_epsIso (QOU/Nuclear/FlavourDecayIsospinCommutator.lean) — C1 <=> weak vertex enters the convention-D K^{⊗3} trace on W_p⊕W_n as [E,F]. Derived: eps_flavour(V^3) = -h tr V^3/[2]^3. Negative (b): no K-twist -> 0; symmetric coefficients -> 0; u<->d swap negates eps. STILL OPEN: why the vertex is [E,F]. Audit docs/audits/2026-12-04-gg-gap-flavour-c1.md.


## 2026-12-05 — status check (thread "Derive n–p flavour ranks and EM term")
C1 is now a theorem under named choice N33 (owner card 2026-12-04 23:43Z; DecayConjectures.sectorDecay_isWeightTrace). The [E,F] shape is forced by "the insertion is Cartan" (flavour-C1 labelled-trace note §5). Sign: #11717/#11677 label bit. Nothing mathematical remains beyond N33, which is a definition, not a conjecture. Left at todo for the owner/coordinator to close.


## 2026-12-15 reconcile (milestone drain round 2, SM-closure batch)
Done on main. C1 is a theorem: `DecayConjectures.sectorDecay_isWeightTrace` (QOU/Nuclear/DecayConjectures.lean:127), and N33 is retired in intro-named-choices.md (traciality forces the functional). Nothing named remains. Completed.
