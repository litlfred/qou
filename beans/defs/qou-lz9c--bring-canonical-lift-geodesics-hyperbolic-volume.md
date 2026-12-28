---
# qou-lz9c
$schema: bean/1.0.0
title: 'GAP: hyperbolic volume from canonical lifts of {5,4}-map geodesics on Bring (systoles, Petrie walks)'
status: todo
type: task
priority: normal
tags:
    - bring
    - canonical-lift
    - volume-conjecture
created_at: 2026-12-28T00:00:00Z
updated_at: 2026-12-28T00:00:00Z
parent: qou-s028
---

Owner question (2026-12-27): can tilings of Bring's surface give hyperbolic volume and connect to Jones polynomials, the Markov trace and the volume conjecture? Torus-knot complements, and every Seifert-fibred manifold built from Bring, have volume 0 (docs/audits/2026-12-05-non-hyperbolic-knots-su2-bring.md).

The route that can give positive volume is a filling closed geodesic on Bring, such as a systole or a Petrie walk of the {5,4} map. Its canonical lift to T¹Bring has a hyperbolic complement, with volume bounded by the tile combinatorics. The ambient manifold is not S³, so the Jones polynomial must be replaced by WRT/quantum invariants of T¹Bring; any volume-conjecture analogue there is speculative and must be labelled so.

Model case first: Lorenz knots (qou-lz8b). Audit: docs/audits/2026-12-27-bring-tilings-lorenz-modular-knots-volume.md, issue #21080. Needs a tool that triangulates T¹Bring minus a lift (SnapPy plus a Seifert-fibred construction, or Regina).
