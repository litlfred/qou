---
# qou-3aii
$schema: bean/1.0.0
title: 'EPIC: Size of theta_QCD: exactly zero or bounded'
status: in-progress
type: epic
priority: high
tags:
    - sm-8fold-open
    - stability
created_at: 2026-12-04T15:55:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-sm8w
targets:
    - 'def:sector-labelled-mass'
---

Open item from the SM / eightfold-way hub thread "Run the stability epic on SM and 8-fold gaps" (Carl, 2026-12-04: "make sure each is epic under milestone and siblings attacking").

**Owner thread:** S3 Derive colour SU(3) and strong CP.

PR #11305: θ = 0, never π, conditional on Λ³W ≅ 𝟙. Show θ = 0 exactly or bound it, with no empirical input.

**Related beans:** qou-tcpx, tqcp.

Rules: no empirical values in formal proofs; no fitting; literature first; axiom / core-definition / master-parameter changes need Carl's own tap. Cross-front map: project file stability-sm-8fold-2026-12-04/gap-map.md.

## 2026-12-19 takeover note (thread "Finish colour SU(3) and strong CP")

- PR 15655 restated ring-first: `ConjugateSectorMass.lean` (three strands, S_w = q^{2w} S_{-w},
  det M_u · det M_d ≥ 0 on the conjugate-sector reading) and `QuarkWeightStateReading.lean` now
  use kernels `Fin 8 → Fin 8 → R`, no Matrix; strangler-ratchet-diff clean; handed to the merge
  steward at head 92d939f81.
- The every-strand-count file `ConjugateSectorMassAllN.lean` was split out to branch
  `claude/conjugate-sector-alln-2026-12-19` (head 1ac3ff0b0, Lean exit 0, standard axioms).
  It still carries 2 strangler crossings (base-ring field-class, pre-transcription) because it
  is built on the Field-based spin chain (spinRepQ, TLCableBraiding, Module.End). Open: either a
  ring-first kernel restatement of the spin chain half twist, or keep it parked. Owner call pending.
- What θ̄ = 0 still rests on: the conjugate-sector reading of `def:sector-labelled-mass` (a
  flavour's mass is its sector mass). On the single-strand weight-state reading the sign fails
  at q = 2 (`strand_one_sign_flip`). This epic stays open.

## 2026-12-19 ring-first rewrite
Owner card 11:40Z chose "Rewrite the spin chain ring-first". PR https://github.com/litlfred/qou/pull/15891 (head da70c8334): CommRing, q*qi=1, no Field/field_simp/Matrix; trace on Module.End with direct cyclicity; standard axioms only. With merge steward.


- 2026-12-22 (bean qou-ftqw, thread "Consolidate the milestone hierarchy"): owner tapped "Merge to 7 and re-home epics" on the card "Merge the qou milestones down to seven?".  Moved under qou-0uga.
