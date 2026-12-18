---
# qou-25nb
$schema: bean/1.0.0
title: 'Remark interpreting 0103325v4.pdf at rem:dictionary-flavor-layer'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:36:43Z
updated_at: 2026-11-24T13:03:51Z
parent: qou-aqfj
---

The corpus assigns T(2, 2k+1) to leptons; this literature assigns the same family to vector quarkonia, and bring-trefoil-cinquefoil-channel assigns T(2,3)/T(2,5) to the colour tube and the zeta_5 carrier. Three inequivalent readings of one knot family deserve an explicit remark rather than silence.

**From the source**
- Sec. 2, 'Labelling flavors by knots invariants' — The q-polynomials [n]_q - [n-1]_q coincide with the Alexander polynomials Delta_q of the (2, 2n-1) torus knots ([2]_q - 1 = Delta{3_1}, [3]_q - [2]_q = Delta{5_1}, [4]_q - [3]_q = Delta{7_1}), and the torus knots 5_1, 7_1, 9_1, 11_1 are placed in correspondence with the vector quarkonia s-sbar, c-cbar, b-bbar, t-tbar.
  Use here: A parameter-free algebraic identity between the corpus's own q-integers and Alexander polynomials of the T(2, odd) tower, plus a competing assignment of that tower to quarkonia rather than leptons -- both belong in the T(2,n) lepton-tower probe and in the consistency ledger.

Source: `library/arxiv-hep-ph-0103325v4/0103325v4.pdf` — no `references.ts` entry yet
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-hep-ph-0103325v4/  ->  [arxiv-hep-ph-0103325v4]
  Quantum algebras in phenomenological description of particle properties

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [arxiv-hep-ph-0103325v4] as the citation key when you do it.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8439, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-11-21T13:00:00Z expo-remarks drain

Not worked. Superseded premise found: the bean asks to interpret the source at rem:dictionary via the 'trefoil electron / T(2,2k+1) leptons' reading. The owner ruling makes the electron sigma0 sigma1 sigma0 with Hopf closure (trefoil is backup only), so the remark as specified would restate a superseded identification. Needs re-scoping before anyone writes it.


## 2026-11-22 — remark drafted, PR #9127

Remark block written on branch claude/library-remarks-2026-11-22, draft PR https://github.com/litlfred/qou/pull/9127 (issue #9121). Locators read from the held PDF. Stays open until the PR merges.

Session: https://claude.ai/code/session_01Qmmkt5c8TSSh1GGk4PoPDu



## 2026-11-24 — Tranche 3 origin/main reconciliation

Verified on origin/main (acb646cc6fe): Gavrilik 2001 torus-knot Alexander identity and flavour-label comparison remark landed in merged PR #9184 (185d2ca7a26, 06f2d5bcab5 / dc8919ec7a3).
