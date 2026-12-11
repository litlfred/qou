---
# qou-mr0u
$schema: bean/1.0.0
title: 'Derive the electroweak threshold M_R / M_U (sin^2 theta_W running scale) instead of listing candidates'
status: todo
type: task
priority: normal
tags:
    - accuracy-frontier
    - electroweak
    - zero-fit
parent: qou-d69e
created_at: 2026-12-11T00:30:00Z
updated_at: 2026-12-11T00:30:00Z
---

Opened 2026-12-11 by the producers/B4/C5 sibling on the owner card 2026-12-10 (verbatim): "Keep open; list 4 candidates, none selected (Recommended)". Linked: qou-d69e (sin^2 theta_W row), qou-ac0w, qou-w5e5.

**Gap.** Table 3.7c sin^2 theta_W row runs from sin^2 theta_W(M_U) = 3/8 to M_Z, but the log-period ln(M_U/M_Z) (and, for the two-stage form, M_R(q0)) is not derived. The corpus has four candidate periods (computations/probes/weinberg-rg-running-and-kaon-pion-channel.witness.json, one-loop GQW): Sweedler 4-hop (q0^2-1)^-4 -> 0.3422; Bring genus g = 4 -> 0.2338; fibre-dressed genus [2]^2 -> 0.2322; quantum genus [4] -> 0.2299 (PDG 0.23122(4)). conj:two-stage-weinberg-chiral-threshold also leaves several (M_R, M_U) pairs open. Choosing one is selection against the target. Literature: Georgi-Quinn-Weinberg 1974; Amaldi-de Boer-Fuerstenau 1991 (minimal non-SUSY running does not meet at one scale).

**Done when.** One threshold (or a proof that none of the candidates is forced) is derived in Lean / narrative from the model, with no reference to the measured sin^2 theta_W; then the row is wired (preregistered, selected = none until derived) or the negative result is recorded. Row regenerated via scripts/generate-accuracy-scorecard.py (PR #13404 lists the four candidates).
