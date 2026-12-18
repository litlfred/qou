---
# qou-mtlb
$schema: bean/1.0.0
title: 'Ingest network/polylog literature cited in the 2026-11-30 SU(2)/A3 paste (triage row S11)'
status: todo
type: task
priority: normal
parent: qou-mfx2
created_at: 2026-11-30T17:20:00Z
updated_at: 2026-12-15T12:20:00Z
---

Per the 2026-11-28 cited-result ruling, ingest before use: Goncharov–Kenyon arXiv:1107.5588; Fock–Goncharov math/0311245; Keller 1102.4148; Kashaev–Korepanov–Sergeev solv-int/9801015; Bazhanov–Mangazeev–Sergeev 0801.0149; Lam–Pylyavskyy 1103.3475; Kenyon–Pemantle 1404.1354; Guttmann 1004.1435; Bloch–Kerr–Vanhove 1406.2664; Woronowicz 1987 (SU_q(2) Haar state); Koelink–Swarttouw 1994 (q-Bessel). Source: docs/external/2026-11-30-su2-lattice-network-paste-triage.md.

## Progress 2026-11-30 (F12, session_01EucfRqbTahMRmJVKhaFcEe; draft PR #10514)

- Ingested from the owner upload (qou-private@2ec34800a11a): Goncharov–Kenyon, Fock–Goncharov, Keller, Kashaev–Korepanov–Sergeev, Bazhanov–Mangazeev–Sergeev (arXiv **0801.0129**, not 0801.0149), Lam–Pylyavskyy, Kenyon–Pemantle, Guttmann, Bloch–Kerr–Vanhove (sunset paper is **1601.08181**; 1406.2664 is a different paper), plus 13 more (see PR table).
- Claim nodes, with exact numbers, were sent to F10/F8/F11. Guttmann v1 p. 4 erratum is recorded in `guttmann2010.errata[]`.
- Still not held: Woronowicz 1987 Haar state (reference exists, no new upload); Koelink–Swarttouw 1994 (unchanged); Joyce fcc LGF; Cox–Little–Schenck §9.4 Ehrhart (the upload is the Jan 2010 draft, chapters 1–7).
- Open owner question (via the lead): whether `sections/` of the 6 non-arXiv uploads go public. Default: withheld.

## Progress 2026-12-01 (F12)

- Merged: #10514 (22-paper ingest plus Lean citations, cub_bonds, tet_bonds), #10542 (the six publisher-copyright books as `referenced` entries with no text, owner-rulings row 384), #10539 (F12c: colour measure not forced; MeV multiplier is a separate choice), #10554 (F12e: Stokes, S2, non-abelian Stokes, tower sign), #10579 (F12f: the mirror does not fix the sign), #10582 (F12g) and #10587 (F12h): slot premise C = the canonical trace tau_0 (z = 0).
- The sections/ question for the six books is settled by row 384's default: withheld.


## 2026-12-03 — tracker drain (thread "Drain the bean tracker", session https://claude.ai/code/session_0151ZZJypLeTKo9DvKHHZBmx)

Status in-progress -> todo. No update since 2026-11-30 or earlier and no live owner in the 2026-12-03 swarm status (/mnt/project-files/swarm-status/status.md, section 4). Not closed: the bean's own open items still stand. Nothing in the body was changed. Re-claim with `beans update <id> --status in-progress` when working it.

## 2026-12-15 — reconciled and narrowed (milestone drain round 2, theme T3 option A, manager call; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Settled on main: 22 papers ingested (PR #10514), six publisher books as referenced entries (PR #10542); sections withheld by default (owner-rulings row 384).
Still open: Four sources not held: Woronowicz 1987 Haar state, Koelink–Swarttouw 1994, Joyce's fcc lattice Green function, Cox–Little–Schenck §9.4. Owner-gated: they need uploads.
