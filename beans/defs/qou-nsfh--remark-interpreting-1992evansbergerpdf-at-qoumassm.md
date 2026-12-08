---
# qou-nsfh
$schema: bean/1.0.0
title: Remark interpreting 1992EvansBerger.pdf at QOU.Mass.MilnorIndeterminacyGate
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:37:05Z
updated_at: 2026-11-24T13:03:55Z
parent: qou-aqfj
---

Record, against the indeterminacy gate, that the gate's conclusion is about the LINK residue and does not apply to a braid-level third-order winding number. Deliberately NOT proposed as aid-proof: I have not checked that the corpus's closure convention and basepoint choices make Psi_ijk well defined on its braid words, nor that it is the right scale/units for a binding channel. Those two checks are what would have to happen first.

**From the source**
- eq. (21)-(22), p. 6 — The one-form psi_ijk = lambda_ij d lambda_jk + lambda_jk d lambda_ki + lambda_ki d lambda_ij is closed by the Arnol'd relation, so Psi_ijk = Re integral over gamma of psi_ijk is a homotopy-invariant third-order winding number of a 3-string braid, well defined whether or not the net second-order winding numbers vanish.
  Use here: A braid-level third-order invariant that is NOT killed by a Hopf-linked spectator, unlike the mu-bar residue that MilnorIndeterminacyGate.lean collapses to ZMod 1. It is the natural candidate for the mixed-multibond shared channel that the mu-bar-idempotent probe refuted, and it lives on braid words, which is what the corpus actually manipulates.

Source: `library/1992evansberger/1992EvansBerger.pdf` — no `references.ts` entry yet
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/1992evansberger/  ->  [evans-berger1992]
  A Hierarchy of Linking Integrals

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [evans-berger1992] as the citation key when you do it.


## 2026-11-22 — remark drafted, PR #9127

Remark block written on branch claude/library-remarks-2026-11-22, draft PR https://github.com/litlfred/qou/pull/9127 (issue #9121). Locators read from the held PDF. Stays open until the PR merges.

Session: https://claude.ai/code/session_01Qmmkt5c8TSSh1GGk4PoPDu



## 2026-11-24 — Tranche 3 origin/main reconciliation

Verified on origin/main (acb646cc6fe): Evans-Berger braid-level third-order winding number scope remark landed in merged PR #9184 (d03be3181ff / dc8919ec7a3).
