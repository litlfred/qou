---
# qou-uivm
$schema: bean/1.0.0
title: 'Site navigation follows the MEQOU volumes: volume landing pages, Part banners, README contents table'
status: todo
type: feature
priority: high
tags:
    - site
    - structure
created_at: 2026-12-11T14:45:00Z
updated_at: 2026-12-11T14:45:00Z
parent: qou-ufju
---

Owner, 2026-12-11 14:25Z (card tap in project thread "Plan the UI milestone"): "The qou site (all of it)" on "Which UI should the UI milestone cover?". Survey of gh-pages and Actions at 14:30-14:45Z the same day.

The paper is now organised as MEQOU volumes (owner ruling 2026-11-28; new Volume IV for the gauge category, ruling 2026-12-10). The site and README still show the old flat chapter list:

- README.md "Contents" table lists 16 chapters numbered 0-16 (Introduction ... Predicted Particle Spectra), with no volumes, and omits appendices and newer chapters (fluid-dynamics, information-theory, measurement-observation, molecular-construction, organic-chemistry, stochastic-mechanics, observations).
- gh-pages `en/quantum-observable-universe/` holds only `introduction/` and `quantum-universes/` as chapter folders.

Done when: (1) after #13378 (unified volume map, Part banners, separate Appendices part) and SM-1 (#13382/#13416) land, the site rail and the front page group chapters by volume, each volume has a landing page with its one-paragraph scope and its key results, and Vol 0 points physicists to results and key formulas (2026-11-28 ruling); (2) README's contents table is generated from `meqou-volumes.ts`, not hand-kept, with a check that fails when they differ.

Structure only: no block text changes. Platform parts (rail grouping) go to folio-assistant-core / cat-harness-tools PRs, then a qou re-pin.

## 2026-12-20 — triage (thread "Build a hyperbolic 3-space library in Lean", backlog drain)
Site and README navigation, a platform/UI task outside the hyperbolic lane. Left open for the UI thread.
