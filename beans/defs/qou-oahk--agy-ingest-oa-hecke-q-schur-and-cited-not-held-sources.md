---
# qou-oahk
$schema: bean/1.0.0
title: 'Agy: fetch and ingest open-access Hecke / q-Schur and other cited-but-not-held sources (Blitvic 2012 x2, Hitchin 2000, Green 1996)'
status: completed
type: task
priority: normal
owner: Antigravity
tags:
    - for-agy
    - for-antigravity
    - library-ingest
    - open-access
blocking:
    - qou-cb98
    - qou-2u6r
created_at: 2026-11-28T20:45:00Z
updated_at: 2026-11-28T21:44:00Z
parent: qou-s028
---

**For agy.** Owner request 2026-11-28 (the open-access literature thread).

Sources: the library wanted lists in `docs/audits/2026-11-15-gl34-dipper-james-scoping.md` §5 and `docs/audits/2026-11-15-gl34-qschur-shortcut-scoping.md`, and open work items that say the PDF is not held.

## Papers
- [x] **N. Blitvic**, *Two-parameter non-commutative central limit theorem*, Ann. IHP Probab. Stat. (2014). Key `blitvic2012-clt` (no library block). OA: https://arxiv.org/abs/1205.4003 . Needed by `qou-cb98` (check Thm 2 eq. (12) at `hecke-satisfies-blitvic-hypothesis-proof.md:82`).
- [x] **N. Blitvic**, *The (q,t)-Gaussian process*, J. Funct. Anal. 263 (2012). Key `blitvic2012` (no library block; its note points at a `library/blitvic2012.pdf` that does not exist). OA: https://arxiv.org/abs/1111.6565 (take v4).
- [x] **N. Hitchin**, *The geometry of three-forms in six and seven dimensions*, J. Differential Geom. 55 (2000) 547-576. No key yet. OA: https://arxiv.org/abs/math/0010054 . Needed by `qou-2u6r` (G2 as the generic 3-form).
- [ ] **R. M. Green**, *q-Schur algebras as quotients of quantized enveloping algebras*, J. Algebra 185 (1996) 660-687. No key yet. **OA not confirmed**: J. Algebra back issues are normally in Elsevier's free open archive, and Warwick's repository has a record (https://wrap.warwick.ac.uk/71975). Ingest only if one of these serves the PDF without a login; otherwise tick it as "no OA" and leave it. *(checked 2026-11-28: no OA confirmed)*

## No open-access copy found (not filed; owner upload needed)
Dipper-James, *The q-Schur algebra*, Proc. LMS 59 (1989); Dipper-James, *Representations of Hecke algebras of general linear groups*, Proc. LMS 52 (1986) (`dipper-james1986`, also the [13] that `qou-f3mc` wants); Dipper-James 1987 (`dipper-james1987`); Jimbo, LMP 11 (1986) (`jimbo1986`); J. Du, Algebra Colloq. 2 (1995); Beilinson-Lusztig-MacPherson, Duke 61 (1990); Du-Parshall-Scott, *Quantum Weyl reciprocity and tilting modules*, CMP 195 (1998) ("Du-Parshall-Wang" in the audit is probably this one; not on arXiv); Bryant 1987 (Annals); Freedman-He 1991 and Laurence-Stredulinsky 2000 (`qou-hrz3`).

## Already held (skip, but link)
- Wenzl 1988, Invent. Math. 92: held as `library/wenzl1988` (and the whole GDZ volume is in the project's uploads), but `folio/references/wenzl1988.json` has no library block. Add the block while here.
- Rosso 1988 (`rosso-1988-cmp-117-581`, linked); Mathas 1999 (`hecke-alg`, linked).

## How to ingest (each paper)
1. Download the PDF from the OA link above (never a paywalled copy, never a shadow-library mirror). Prefer the newest arXiv version; record the version.
2. Put it in `library/<doc-id>/` (arXiv: `library/arxiv-<id>v<N>/`, matching the existing `arxiv-2012.00062v3` layout), then run the library intake pipeline (skill `document-intake`, which delegates arXiv papers to `paper-importer`): folio-assistant `pdf-structure.py` + `extract-candidates.py`, then `python3 scripts/summarize-library.py --apply` so `library/INDEX.md` gets its row.
3. Add a `library` block (`docId`, `dir`, `pdf`, `arxiv` where it has one) to the paper's `folio/references/<key>.json`, creating the reference entry if the key below says "no key yet".
4. Tick the paper here, and leave a one-line note on the consuming work item or PR named in its row.
5. One PR (or one commit on the state branch for this work item) per batch is fine. Do not change any content block or Lean file: ingest only. The consuming thread does the citation work.

Why Antigravity: the cloud sessions' egress proxy refuses arxiv.org and several publisher hosts (see `qou-agth`, `qou-cb98`), so the fetch cannot be done there. Owner ruling 2026-11-21 (`docs/coordination/owner-rulings.md`): resource-limited work goes to a work item for Antigravity.

## Active Lease (`qou-s028` Write-Ahead, 2026-11-28T21:35:00Z)
- **Holder:** Sibling 11 (`e98f8bcc`)
- **Worktree:** `/Users/litlfred/space_cats/qou-wt/ws7-braid-readout`
- **Branch:** `claude/library-ingest-oahk-hecke-qschur-20261128`

## Merge Resolution (2026-11-28)
- Closed on `origin/main` via PR #10169 (`161bf94316640b4a434f495bb6ef0e4dcd0ab767`): ingested `arxiv-1205.4003v1` (`blitvic2012-clt`), `arxiv-1111.6565v4` (`blitvic2012`), `arxiv-math-0010054v1` (`hitchin2000`), linked `wenzl1988`, and documented Green 1996 (`no OA confirmed`).
