---
# qou-694w
$schema: bean/1.0.0
title: 'GAP: q0 proton pin carries factor 2, F_Bor normalisation and fitted -12'
status: todo
type: task
priority: high
tags:
    - fitted-input
created_at: 2026-12-04T07:53:55Z
updated_at: 2026-12-28T16:33:00Z
parent: qou-myts
targets:
    - 'prop:proton-identity-second-mass-functional'
    - 'rem:proton-twelve-weight-zero-search'
---

constants._solve_q_proton_f64 solves m_p/m_e = 2(Vol41/hbar^2)F_Bor - 12; 12 called fitted in partition-sum-proton-residual.md. Vol41/hbar^2 is postulated (CAL-2 def). AGENTS vs ACCURACY disagree on what CAL-2 is (owner card). Reports B, E.
Source: docs/audits/2026-12-04-gg-derivation-chain-red-team.md (red team 2026-12-04, PR 11213).

2026-12-04: no derivation of 2, [3]_q!/q^3 or -12 (readings/ruled fit). Derived: muon word σ0^4σ1^-1 closes to T(2,4), not 4_1 (MuonWordFigureEightMismatch.lean). Sensitivity: derived replacements move q0 by 2.3e5-2.8e7 ppb. Audit docs/audits/2026-12-04-gg-gap-q0-pin.md. Open: CAL-2 meaning (owner card).


2026-12-04 owner card: option 1 chosen (label pin as asserted identity). Done in 56ab9edf2 (ACCURACY generator + owner-rulings row). Derivation of a, k, c stays open.

2026-12-04 21:54Z owner card "Label as fitted; derive later" (msg cmsg_01CLiYvjTLE97k3bqmy2GDQMWvVKrsigjEyH3E1bZvipCn): the proton-pin offset 12 labelled as a fitted input in code, paper prose, KG (tag fitted-input) and owner-rulings; no number moved. PR litlfred/qou#11576. This bean now tracks the DERIVATION of 12 (and of the asserted 2 and q^-3), linked under epic qou-myts. q0 is a master parameter: any derived replacement that moves q0 needs Carl's own tap. Do not close on the label PR.

2026-12-05 (thread "Derive one radius law and q0 pin factor"): no new route; nothing run. The dressing directions on 6 and F_Bor are covered by PR #11735 (μ–p no-go); left to that thread. Stays open.

2026-12-07 (thread "Make the muon relation fully quantum", PR litlfred/qou#13044; owner card 23:10Z "Record as open, review the PR"): exact target recorded, stays open. With one carrier in both relations, m_mu/m_e = (m_p/m_e + 12)/(2 F_Bor(q0)) (Lean two_pin_elimination_div, QOU/MassTheory/MuonQuantumVolume.lean), so the muon gap is volume-free. At the muon root q_mu: 2 F_Bor is short of (m_p + 12 m_e)/m_mu by 2.4228e-7 relative; equivalently the offset should be 11.99955224, or an added term w = +4.4776e-4 m_e (two_pin_offset_target), or a common volume Vol(4_1)(1 - 1.6469e-6). Preregistered misses: quantum volumes Q_J, Q_S, energy readouts E_n, Dirac chart, energy-pin offset (-544), connected Borromean traces (0.16-0.56 of w, adjacent insertion), quantum dimensions for 2 and 6. Audit docs/audits/2026-12-07-muon-relation-quantum-volume.md.

2026-12-08 (same thread, owner 'Address gaps'): braided all-pairs charge insertion (Q13 carried by a crossing) tested, preregistered; bar-symmetric average gives 0.392 of w, single forms 1.36-2.54; no hit. Lean QOU/MassTheory/BraidedChargeInsertion.lean. PR #13044.

2026-12-08 (same thread, owner "Check vertex operators and associator"): KZ associator in the charge insertion, preregistered. Phi_KZ exact (matched Frobenius series, 45 digits). With the associator the adjacent insertion cancels exactly (tr(Phi^-1 Q23 Phi V^3) = -tr(Q12 V^3) in the KZ picture); no hit. Charge insertions are picture-dependent (Jimbo vs KZ). Lean QOU/MassTheory/AssociatorChargeReflection.lean (reversal identity). PR #13044 commit 35c1134db.

2026-12-08 00:50Z (owner "Go"): K1 = 0 proved in Lean (trace_adjacent_associator_insertion_eq_zero): in the KZ picture V^3 + V^-3 = 2E + (tau^3 - 3 tau)(1 - E), so traceless charges orthogonal to the spin-3/2 line cancel. Jimbo picture breaks VE = E. Commit ab01317e0.

## Claim 2026-12-19 14:45Z (thread "Finish flavour mass PRs")
Claimed on sibling relay. Time-boxed angle: test, preregistered and in exact arithmetic, whether the [3]_q!/q^3 normaliser (= Schur element c_sign of the sign block, which has Markov weight y_(1^3)=0 under convention D) arises from comparing tr_M with the symmetrising trace tau = sum chi/c_chi on beta_Bor, with no k chosen. Any result that moves q0 goes to the owner on a card; no q0 change without the owner's tap.

## Result 2026-12-19 15:05Z — symmetrising-trace angle, scope (a) negative
Preregistered (b5206e757e) and run (fe57012457) on branch claude/q0-pin-symmetrising-trace-2026-12-19; audit docs/audits/2026-12-19-q0-pin-normaliser-symmetrising-trace.md. Exact sympy over Q(q). F_Bor = |tr_M(beta_Bor)|[3]_q!/q^3 is NOT +-q^m times tau(beta), tau_TL(beta) (TL quotient), or any block share chi_lambda(beta)/c_lambda: 0 of 5. Reason: F_Bor carries the irreducible P(q)=q^12-3q^10+2q^8-4q^6+2q^4-3q^2+1 (q-form of 4+h^2-3h^4-h^6), dividing none of the candidates. Normaliser stays asserted; pin unchanged. PR waits on owner card (math PR rule). Bean stays open: a, k, c remain underived. Claim released after this angle.

## Claim 2026-12-20 11:05Z (thread "Plan the attack on the proton mass law")
Owner relay 2026-12-20 10:49Z "drain work item backlog ... no idle". Narrowing this bean against what landed 2026-12-15..20:
- factor 2: restated as the Bloch class 4[ζ] = 2·2[ζ] of the letter's mapping torus m203 (PR #14717, merged; QOU/MassTheory/ProtonBlochRelation.lean). Algebraic half proved; Vol(m203) = 2Vol(4₁) cited; "the pin's volume is Vol(m203)" stays a named reading.
- [3]_q!/q³: named reading as the colour-singlet (monic sl₃ antisymmetriser) closure, Lean ProtonNormaliserColourClosure.lean (PR #14723, merged); the 2026-12-19 symmetrising-trace angle is negative (above).
- −12: six preregistered weight-0 routes negative (1-loop PR #14723; charts, cone, 4₁ Habiro, S₂, S₃ PR #14842, ready); second functional with 12 Selected landed 2026-12-18 (prop:proton-identity-second-mass-functional); weight-argument remark PR #16084 (draft).
Remaining open: a derivation of the integer 12 (and of the residual w = +4.4776e-4 m_e). Proposed after #14842/#16084 merge: close the 2 and q⁻³ parts as named readings, keep this bean for the 12 only.

## 2026-12-20 11:34Z update
PR #14842 (six negative probes) and PR #16084 (rem:proton-twelve-weight-zero-search) merged. The 2 and q⁻³ parts are named readings with Lean on main; this work item stays open for a derivation of the integer 12 only. Claim released.

- 2026-12-27T17:13Z: the power q^-3 is narrowed, not derived (PR #20864, merged 17:13Z; issue #20852; owner tap "Add proof and wording"). The powers q^-3, q^0, q^3 are one colour singlet in three scalings (prop:three-scalings-of-the-singlet, Lean T2SingletScale.singlet_scales). N34 fixes the singlet only up to a unit (read from the row, not in Lean), so colour alone cannot select the power. What stays chosen: coefficient 1 on the identity braid. The labelled mass trace uses the projector (factor 1) for the same singlet; the two are not reconciled. The factor 2 and the 12 are untouched.

- 2026-12-27T19:33Z: the two uses of the colour singlet are compared (PR #20929, merged 19:32Z; issue #20914; owner tap "Add proof and wording"). The labelled mass trace uses the projector and the proton relation uses the singlet with coefficient 1 on the identity braid; they differ by one factor [3]_q!/q^3 per baryon, independent of the word (prop:colour-factor-per-baryon, Lean T2BaryonFactor.baryon_factor). The factor cancels in baryon-to-baryon ratios and stays in baryon-to-lepton ratios. Which scaling is right is still chosen. The factor 2 and the 12 are untouched.

- 2026-12-28T07:55Z: the mass relations exclude one of the three normalisers (PR #21213, merged 07:54Z; issue #21211; owner tap "Add proof and wording"). prop:normaliser-power-from-mass-relations, Lean T2NormaliserPower.normaliser_power: with m_mu >= 16 Vol(4_1) m_e and m_p + 12 m_e < 12 m_mu, the lepton and proton relations have no solution with [3]_q!; with q^-3 they give q > 1, with q^3 they give q < 1. Both relations are conjectures. Open: q^-3 or q^3, that is, why the singlet is scaled as S.

- 2026-12-28T16:33Z: the choice between q^-3 and q^3 is the choice of root in N32 (PR #21268, merged 16:32Z; issue #21265; owner tap "Add proof and wording"). prop:normaliser-at-the-two-roots, Lean T2NormaliserRoot.normaliser_root: the two are one normaliser at q and 1/q, with the same trace; the projector (colour factor 1) has no solution of the two mass relations when m_mu >= 16 Vol(4_1) m_e and m_p + 12 m_e > 2 m_mu. That the normaliser and hbar_q share a root is the reading of N32, not proved. Open: why the singlet has coefficient 1 on the identity braid (the scaling S).
