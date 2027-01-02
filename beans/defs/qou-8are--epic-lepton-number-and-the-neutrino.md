---
# qou-8are
$schema: bean/1.0.0
title: 'EPIC: Lepton number and the neutrino'
status: in-progress
type: task
priority: high
tags:
    - sm-8fold-open
    - stability
created_at: 2026-12-04T15:55:00Z
updated_at: 2027-01-02T00:15:00Z
parent: qou-sm8w
targets:
    - 'def:neutrino-knot'
    - 'def:antiparticle'
    - 'prop:even-strand-generation'
    - 'rem:lepton-number-categorical-properties'
---

Open item from the SM / eightfold-way hub thread "Run the stability epic on SM and 8-fold gaps" (Carl, 2026-12-04: "make sure each is epic under milestone and siblings attacking").

**Owner thread:** S4 Derive electroweak hypercharge and Higgs.

PR #11308: electron σ₀σ₁σ₀ ~ σ₀²σ₁, so no closure invariant is lepton number; under def:neutrino-knot + def:antiparticle the neutrino is self-conjugate. Carl (Dec 4): keep open, research more. Research strand-slot reading, Dirac vs Majorana. No definition change without Carl's tap.

**Related beans:** qou-kl39, qou-qydm.

Rules: no empirical values in formal proofs; no fitting; literature first; axiom / core-definition / master-parameter changes need Carl's own tap. Cross-front map: project file stability-sm-8fold-2026-12-04/gap-map.md.


- 2026-12-22 (bean qou-ftqw, thread "Consolidate the milestone hierarchy"): owner tapped "Merge to 7 and re-home epics" on the card "Merge the qou milestones down to seven?".  Moved under qou-0uga.
- 2026-12-25 (S4 thread): PR #15493 (merged) adds `NeutrinoCPSelfConjugacy.lean`. Fork found: def:antiparticle dualising (T₃,B,Y) fixes ν^c (Majorana allowed); dualising the Λ•K⁵ label S↦Sᶜ (prop:even-strand-generation) makes L a CP-odd weight (Dirac unless B−L breaks). Owner card (weights vs label) open; Carl's 2026-12-18 'Hecke H2, keep Majorana' presupposes weights. Block inconsistencies in rem:lepton-number-categorical-properties (e⁺ row, ν = K_{0_1} vs ruled σ₁, '−1' prose) still on main 2026-12-25. Notes: /mnt/project-files/n12-electroweak-attack-2026-12-18/followon-lepton-number-qou-8are.md.
- 2026-12-29 (thread "Prove the neutrino is its own antiparticle", owner tap 16:54Z; no PR, no page or axiom change). Branch `claude/neutrino-from-strands-2026-12-29` (4a38121063, stacked on `claude/standard-model-axioms-2026-12-29`): Lean `QOU/StandardModel/NeutrinoFromStrands.lean` (compiles, no sorry; not yet imported in `QOU.lean`) and `docs/audits/2026-12-29-neutrino-from-strands.md`.
  - [x] By S1 the right-handed neutrino is ∅, so it is its own antiparticle and a Majorana term is allowed. The doublet is not self-dual. S0 excludes the hidden label. The coefficient may be any scalar, 0 (Dirac) included.
  - [x] Given S0 and S1 the clause added to N34 (PR 20374) is a theorem. Not edited.
  - [x] Volume I axioms alone do not exclude the label: the universal frame sees it, and A ⊗ R[M] passes N0 to W3 (by hand).
  - [x] M_R is not fixed by the axioms.
  - [x] Owner tap 2026-12-29 17:17Z "Yes, prepare the page and a PR" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMSxo3gFK1tsHqQ7gKW9e978). Pages written in 18f504a95: `def:sm-neutrino`, `prop:sm-neutrino-self-dual`, `prop:sm-no-hidden-label`, `rem:sm-neutrino-scope`; `def:neutrino-knot` keeps the word and is retitled. Lean imported in `QOU.lean`. KG check and paper preflight pass; strangler diff shows only the two missing agreement reviews.
  - [x] 2027-01-02: draft PR #22708 opened from the same branch: pages moved to `folio/meqou-standard-model/sm-one-generation/`, the theorem now takes the Lean structure `Axioms` as its hypothesis, `def:neutrino-knot` gains one sentence and is not retitled. Both propositions passed an independent agreement review.
  - [x] Owner tap 2027-01-02 01:21Z "Yes, mark it ready"; PR #22708 merged 01:26Z.
  - [x] Lean model with V, W and L together: `axioms_hold` in `StandardModelOfDatum.lean`, on main.
