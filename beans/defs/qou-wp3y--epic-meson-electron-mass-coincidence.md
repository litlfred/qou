---
# qou-wp3y
$schema: bean/1.0.0
title: 'EPIC: Meson/electron mass coincidence'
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

**Owner thread:** Narrow the mass tower's unknowns.

PR #11313 (MesonElectronMassCoincidence.lean): mass reads only the link class, so m(σ₁²) = m(σ₁σ₂σ₁) = [4]/q³; mirror meson q⁶ m(e). Card in the electroweak thread recommends keep open (options: mass reads strand level; change meson word). Core-definition change needs Carl's tap.

**Related beans:** qou-js8z, qou-lsp9.

Rules: no empirical values in formal proofs; no fitting; literature first; axiom / core-definition / master-parameter changes need Carl's own tap. Cross-front map: project file stability-sm-8fold-2026-12-04/gap-map.md.

**2026-12-04 16:45Z (Narrow the mass tower's unknowns):** Carl's card "Wire as a named conditional" (16:31Z) is applied in PR #11362. It adds def:labelled-mass-trace beside def:mass-identity, named choice N30 (the colour-singlet channel), and Lean class ColourSingletChannelRule. Status is now conditional on N30. Meson/e separate via colour factor q^(−16/3). W/μ and Z/τ separate via the V⊗V* boson label (2-cable). Writhe, winding and strand count (options a–c) also separate them, but those change def:mass-identity. Ledger: docs/audits/2026-12-04-mass-tower-unknowns-ledger.md.


- 2026-12-22 (bean qou-ftqw, thread "Consolidate the milestone hierarchy"): owner tapped "Merge to 7 and re-home epics" on the card "Merge the qou milestones down to seven?".  Moved under qou-0uga.
- 2026-12-26 (hub, closing): settled as a named conditional on Carl's tap (card cmsg_01CLiYvjTLE97k3bqmy2GDQMFUQ4MnkcrctYE8qYCXJewS). #11362 (N30, ColourSingletChannelRule) and #15663 (V⊗V* label) are on main: meson/e, W/μ and Z/τ are all separated. No open work is left in this epic. Closed as completed.
