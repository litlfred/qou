---
# qou-5xht
$schema: bean/1.0.0
title: Sync references.ts with hand-added references.bib entries before any --write run
status: completed
type: task
priority: high
tags:
    - references
    - tooling
created_at: 2026-12-18T20:10:00Z
updated_at: 2026-12-19T12:25:00Z
parent: qou-5vkl
---

`references.bib` is generated from `folio/schema/references.ts` (ORDER + `folio/references/<id>.json`) by `scripts/check-references-bib.ts --write`. Entries added to the .bib by hand are not in the source, so a `--write` run drops them silently. On 2026-12-18 the ten electroweak-vev prior-art entries hand-added in fc175bcc0f1 (acharya-narayanaswamy-1997, quigg-shrock-2009, lopezcastro-pestieau-2007, lopezcastro-pestieau-2013, martin-ruizruiz-2001, witten1992-2d-revisited, aganagic-ooguri-saulina-vafa-2005, hill-simmons-2003, nink-reuter-2013, stevan2010) were lost this way in 3c572585b22. Separately, `folio/references/zhang1998.json` and `stephenson-zhang1997.json` landed without ORDER lines, so the script could not run at all (exit 2).

Fix: (1) `--write` refuses with exit 3 and lists the keys whenever the committed .bib holds a key absent from references.ts (no override flag); (2) add every hand-added entry to references.ts as a reference JSON plus ORDER line; (3) add the two orphan zhang files to ORDER. Branch `claude/references-bib-guard-2026-12-18`.

## Done when

The guard and the synced entries are on main, and `bun run scripts/check-references-bib.ts` exits 0 on main.

## 2026-12-19 — done

PR #15593 merged 2026-12-19T11:50:25Z. `bun run scripts/check-references-bib.ts` on a tree containing main at that merge prints "references.bib matches folio/schema/references.ts". The preflight run on PR 15798 at base 7ee443f056 had failed on the 10 unlisted files; the re-run after this merge passes. Closed by thread "Drain process and tooling beans".
