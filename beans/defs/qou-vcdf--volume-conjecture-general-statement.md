---
# qou-vcdf
title: 'The general volume conjecture in Lean: a statement with content, and its proved cases'
status: in-progress
type: task
created_at: 2026-12-28T21:43:42Z
updated_at: 2026-12-28T21:43:42Z
parent: qou-rtxm
---

Item 2 of qou-k7rb. The class QOU.Kashaev.VolumeConjecture (Transcendental/BraidKnotOctonion/Kashaev.lean) carries the invariant and the volume as free data except on 4_1 and the Borromean rings, and it quantifies over all braids, although the conjecture is about hyperbolic knots only (a sum of two figure-eight knots has the limit 2 Vol(4_1), not 0).

The corpus now has both sides: colouredJonesR3 on links in R^3, and volume_eq_of_homeomorph (the volume of a hyperbolic 3-manifold is a topological invariant).

Plan: (1) HasHyperbolicVolume X v, unique by volume_eq_of_homeomorph; (2) VolumeConjecture : Prop, for all polygonal knots with hyperbolic complement; (3) proved case: the Borromean rings (links version), from borromean_quotient; (4) 4_1 and 5_2, if the drawn diagrams can be identified with the closed braids; (5) it implies TwoBridgeVolumeConjecture. The paper text and the replacement of the old class need the owner card.

Claimed 2026-12-28 by thread Clear stalled milestone items, part 1. https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE
