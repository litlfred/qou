---
# qou-mvsp
$schema: bean/1.0.0
title: 'Split MEQOU into five papers: Vol 0-3 and Annexes'
status: completed
type: epic
priority: high
tags:
    - reorg-2026-12-29
created_at: 2026-12-29T20:55:00Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-5vkl
related: [qou-v5c1, qou-estr, qou-es2v]
---

Owner, 2026-12-29 20:38-20:41Z, verbatim: *"I want to split QOU paper into 3 papers on for each volume. also I want Vol 0, 1 2 numbering. need to detangle (I think largley ok). may impact lean refactor"*; *"and then a fouth "paper" which is MEQOU: Annexes"*; *"so we have MEQOU: 0, 1, 2, Annexes"*; *"do Vol split properly and put it as epic on stability mileston"*.

Thread: https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuCLUXQXrfzmVenvGHZmjakE

## Decided

- 2026-12-29 20:44:56Z, owner card tap (cmsg_011bkBLBMGfXd4kzKFRJBWKu9ynzPGSQUevDDExHtw1GEy), verbatim option *"Open Vol 0 with it"*: volumes renumber I to 0, II to 1, III to 2; introduction and author's note open Vol 0; Vol 1 and Vol 2 each get a one-page intro. To be added as a dated row in docs/coordination/owner-rulings.md in the first PR.
- 2026-12-29 20:45:03Z, owner card tap (cmsg_011bkBLBMGfXd4kzKFRJBWKuEsppQ2apbYikb8fJ32sk3S), verbatim option *"Four real paper folders"*: each of Vol 0, Vol 1, Vol 2 and Annexes becomes its own paper directory under folio/, with cross-paper references in `paper-dir:label` form; the Lean library stays one package.
- 2026-12-29 20:48:29Z, owner card tap (cmsg_011bkBLBMGfXd4kzKFRJBWKuLpvAbbfbVuKN4jbJmUpX89), verbatim option *"Split and renumber 0-3"*: **five papers**: 0 Foundations (front matter, quantum-universes, dynamics-of-the-vacuum, quantum-observable-universes, models-of-qous, lifting-and-descent, braids-and-knots, quantum-networks-and-entanglement; ~565k words), 1 Geometry and Mass (q-geometry, brings-surface, mass-endomorphism, climax-volume-mass, mechanics-of-the-aether; ~372k), 2 The Standard Model and Matter (~934k), 3 Empirics (~191k), Annexes. 53 extra forward edges Foundations -> Geometry and Mass (braids-and-knots 22, quantum-observable-universes 21, lifting-and-descent 6, other 4) join the detangle.

## Measured on main a4f39431c4 (2026-12-29)

- `bun scripts/check-meqou-volumes.ts`: 46 chapters, all mapped; **143 forward edges** across volumes (40 from definition or provable blocks); **23 edges into the comparison volume** from outside it. Worst pairs: q-geometry -> mass-archimedean-realisation 14, brings-surface -> particles-defined 14, braids-and-knots -> mass-habiro-plancherel 8, mass-endomorphism -> mass-archimedean-realisation 8.
- 7,052 labelled blocks, 12,387 `uses` edges inside the paper; about **2,800 cross the planned paper boundaries** (II->I 1,329; III->II 539; annex->I 241; annex->II 193; III->I 135). These become `paper-dir:label` references; the sibling paper speculative-open-problems already uses that form (221 refs, `uses` and `[text](#paper:label)` links), so the pipeline supports it today.
- Lean: the library `folio/quantum-observable-universe/lean` (package `qou`, namespace `QOU.*`) can stay one package; `lean.ref` is `qou:QOU.X` whatever paper holds the block. Only content-block sibling `.lean` files move with their chapters. No namespace rename needed, so the mathlib4 split thread is not touched.

## Constraint from the mathlib4 Lean split (2026-12-29 20:46Z)

The Lean split thread moves library files into litlfred/mathlib4 and leaves one-line import shims at the old paths; its batch script and pins assume `folio/quantum-observable-universe/lean/`. **Do not move or rename that directory.** Keep it where it is whatever the Vol 0 paper directory is called (the Vol 0 paper can keep the `quantum-observable-universe` directory, or the lean/ tree stays there as a shared package). Ask that thread (cmsg_011bkBLBMGfXd4kzKFRJBWKuAwmKLv9xqSwTv24WgxeghS) before any change.

## Steps (one PR each, owner sees each before merge)

- [x] Owner decisions: numbering mapping and front matter; real paper directories
- [ ] Wait for the in-flight chapter moves (qou-v5c1, qou-es2v) and the notation PR (qou-estr)
- [ ] Detangle: clear the 143 forward edges and the 23 edges into the comparison volume (`check-meqou-volumes.ts --strict` green)
- [x] Renumber meqou-volumes.ts to 0, 1, 2, 3 + Annexes
- [x] Create the five paper manifests and directories; move chapters; codemod cross-paper refs to `paper-dir:label` (PR 21664)
- [ ] folio.ts, identity, site and PDF build for five papers; landing page
- [ ] Lean: move content-block siblings, re-run lean-content-sweep on moved files
- [x] KG regenerate (`scripts/kg-update-check.sh --check`); preflight passes on all five (validator: only pre-repin items left)

2026-12-29 22:55Z: detangle PR 21627 done through group 5. 108 uncited links cut, 51 blocks moved, 5 uses entries cut; forward links 198 -> 47 (5 from provable blocks), links into Empirics 3; 7 declared cross-paper dependencies (plan doc). Next: create the five paper folders (do not move lean/), codemod paper-dir:label links, Vol 1/2 intros.

2026-12-30 01:45Z: PR 21664 (issue 21655, stacked on 21640) is ready: five folders folio/meqou-{foundations,geometry-and-mass,standard-model,empirics,annexes}, lean/ untouched at folio/quantum-observable-universe/lean. origin/main merged in; main's new chapter appendix-closed-access-index is Annex K. All five preflights pass, KG check passes, strangler clean. About 620 review sidecars had their md hash carried where the text differs only in link targets. Waiting on: cat-harness-tools PR 2777 + repin (qualified refterms, 2 simulator refs). Stacked on 21664: 21674 (gravity/stochastic to Vol 1), 21682 (measurement to Vol 0). Scripts: /mnt/project-files/meqou-split/. Still open: site/PDF per paper, Vol 1/2 intros, "Volume I/II/III" prose, README links.

2026-12-30 04:01Z: PR 21664 merged (merge commit 1416b836a5). Five meqou-* papers are on main. Four ratchets (matrix-use, local-classical, strangler-dodge, half-power) now scan the meqou-* folders too (scripts/lib/paper_roots.py). Still open: the two simulator refs and the qualified refterms, which need folio-assistant#3249 re-pinned to cat-harness-tools >= 4eebc33 (PR 2777); site and PDF per paper; Vol 1/2 intros; "Volume I/II/III" prose; README links. Sibling stack 21674/21682/21687 rebasing onto main.

## Pass-2 Consolidation (2027-01-01, Owner Option B)

Status set to `completed` (preserved/merged into `qou-mv01`). Five `meqou-*` paper folders landed on `origin/main` (PR #21664, `1416b836a5`); remaining per-paper site/PDF/link checklist preserved in `qou-mv01` under `qou-ufju`.
