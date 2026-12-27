---
# qou-8are
$schema: bean/1.0.0
title: 'EPIC: Lepton number and the neutrino'
status: in-progress
type: epic
priority: high
tags:
    - sm-8fold-open
    - stability
created_at: 2026-12-04T15:55:00Z
updated_at: 2026-12-25T14:10:00Z
parent: qou-0uga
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
