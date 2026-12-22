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
updated_at: 2026-12-22T20:58:22Z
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
Done when: (1) after #13378 (unified volume map, Part banners, separate Appendices part) and SM-1 (#13382/#13416) land, the site rail and the front page group chapters by volume, each volume has a landing page with its one-paragraph scope and its key results, and Vol 0 points physicists to results and key formulas (2026-11-28 ruling); (2) README's contents table is generated from `meqou-volumes.ts`, not hand-kept, with a check that fails when they differ.

Structure only: no block text changes. Platform parts (rail grouping) go to folio-assistant-core / cat-harness-tools PRs, then a qou re-pin.

## 2026-12-20 claimed and measured (session https://claude.ai/code/session_01Qmmkt4tjYwXRkDpmxdQaM7, thread "Catch unresolved value tokens in rendering")
- The manifest carries `partTitle` banners (Mechanics, Elements, Empirics; ruling 2026-12-18) and the core site builder renders them as Part banners. The live site still shows the OLD seven-volume titles because main has not published since 2026-12-18 14:30Z: every Site publish from 2026-12-19 08:17Z failed on 69 "stale" proof KG nodes. Root cause in core (`documentGraph` omits the Lean index): folio-assistant-core issue 999, PR 1000. Then qou re-pins core and dispatches site-publish.yml.
- Publish health stayed green through two days without a publish: a blind spot worth its own bean.
- Still to do: README contents table grouped by volume from `meqou-volumes.ts` (the platform readme-toc ignores `partTitle`), and volume landing pages.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 status
folio-assistant-core PR 1000 merged 2026-12-20 and qou's core pin contains it; qou's README on main groups its contents by volume. Still to do before closing: check the published landing page of each volume.
