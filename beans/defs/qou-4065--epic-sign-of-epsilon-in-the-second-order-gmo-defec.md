---
# qou-4065
$schema: bean/1.0.0
title: 'EPIC: Sign of epsilon in the second-order GMO defect'
status: completed
type: epic
priority: high
tags:
    - sm-8fold-open
    - stability
created_at: 2026-12-04T15:55:00Z
updated_at: 2026-12-26T22:20:00Z
parent: qou-0uga
---

Open item from the SM / eightfold-way hub thread "Run the stability epic on SM and 8-fold gaps" (Carl, 2026-12-04: "make sure each is epic under milestone and siblings attacking").

**Owner thread:** S1 Derive eightfold flavour SU(3) and GMO.

PR #11307 proves the second-order GMO defect −2ε(t − t_s)². Fix the sign of ε. Carl's hint (Dec 4): deg-lex order or time orientation. Prove which fixes it, or show neither does.

**Related beans:** qou-8pl2, qou-s9zb.

Rules: no empirical values in formal proofs; no fitting; literature first; axiom / core-definition / master-parameter changes need Carl's own tap. Cross-front map: project file stability-sm-8fold-2026-12-04/gap-map.md.


- 2026-12-22 (bean qou-ftqw, thread "Consolidate the milestone hierarchy"): owner tapped "Merge to 7 and re-home epics" on the card "Merge the qou milestones down to seven?".  Moved under qou-0uga.

- 2026-12-25 (S1): the sign is no longer a free bit. Ledger docs/audits/2026-12-04-one-ordering-sign-bits.md §"One bit, not two" (owner 2026-12-18) makes the GMO ε / Λ–Σ⁰ rows rows of the deck bit, and §"Where the bit is chosen" (owner tap 2026-12-19 01:46Z) says N26 (positive words) + "root q > 1" choose it. Core `AetherParameterAlgebra`: the positive braiding T has eigenvalue q on the symmetric summand, the same Jimbo convention as `MurphyOctetQDeformedGmo` forward (χ = true). So the register's reading is the FORWARD operator: Λ above Σ⁰ in every flavour order (`lambda_order_of_orientation`), opposite to the measured order (comparison only). The ratio (Σ⁰−Λ)/(Ξ−N) is invariant under the overall mass sign (N24) and the weight sign, so this does not depend on N24. S1 checking the dictionary and reporting to the owner; no sign adopted or changed.

- 2026-12-25 (S1, coordinator ask "derived or free?"): ANSWER — sign derived, size FREE on main. Branch claude/s1-gmo-epsilon-rung-law-2026-12-25, `QOU/EightfoldWay/GmoEpsilonFromRungLaw.lean` (sorry-free, standard axioms):
  (1) ε(t − t_s)² is exactly the second difference f(2) − 2f(1) + f(0) of the strange-content meson mass law (π ↦ f0, K ↦ f1, η₈ ↦ (f0 + 2f2)/3); cleared meson GMO = −6·Δ²f.
  (2) For every q-integer strange-rung law f(n) = κ[a·n + r]_q on main (CrossingEnergySecondOrderDiscriminator, qou-8pl2), Δ²f = κ(qᵃ + q⁻ᵃ − 2)[a + r]_q; for 1 < q, a ≥ 1, κ ≠ 0, Δ²f·Δ¹f > 0, so ε has the sign of the kaon–pion splitting for every step and base.
  (3) The ladder is q ↔ q⁻¹ symmetric, so this sign does not use the deck bit (sign bit left as registered).
  (4) The size depends on the step: ratio Δ²/Δ¹ at r = 0 is d − 2 (unit step) vs h² (two-step), unequal for every q > 1. Main proves both laws and no content block adopts either, so the size of ε is a free input until the step is fixed. No measured value used. Literature: in chiral perturbation theory the GMO violation beyond leading order also needs low-energy constants (Gasser–Leutwyler, Nucl. Phys. B250 (1985) 465).
  Note: the BARYON Murphy-operator defect (MurphyOctetQDeformedGmo) is first order in δ with a (q² − 1)² factor, not of ε-form; its sign is the deck bit (see PR #19403).
- 2026-12-26 (hub, closing): the sign is on main (#11307, #19403; rung-law sign derived per S1). The size is now its own conditional row: #19845 (nonet reduction: x² = 2q⁻²/(q²+1) from the pivotal cup–cap; GMO values have sum 2δ−3A(2+x²) and product −4δ(2δ−3A(1−x²))) and #20037 (owner tap card cmsg_01CLiYvjTLE97k3bqmy2GDQMQE5rKaKCzYVkS6LAaj1PuL: χ_YM as named premise WittenVenezianoSingletPremise). Remaining size work is moved to bean qou-esz1. Closed as completed.
