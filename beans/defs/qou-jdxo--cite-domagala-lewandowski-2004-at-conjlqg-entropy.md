---
# qou-jdxo
$schema: bean/1.0.0
title: 'Cite [domagala-lewandowski-2004] at conj:lqg-entropy-qdim-partition-pole'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:34:42Z
updated_at: 2026-11-21T12:54:01Z
parent: qou-1qhv
---

Add an inline \cite at the block's claim 3 ('Immirzi from criticality') and at its scope note's 'established analytic result', so the bare cites[] entry at lqg-entropy-qdim-partition-pole.ts:15 becomes visibly load-bearing rather than an unanchored list entry.

**From the source**
- abstract + state-counting section — The corrected horizon state count in quantum geometry; contributions from spins above 1/2 are not negligible, revising the Barbero-Immirzi parameter.
  Use here: The established analytic result the q-dimension partition-function pole is claimed to recast, and the source of the parameter value claim 3 matches to.

Source: `library/arxiv-gr-qc-0407051v2/0407051v2.pdf` (`domagala-lewandowski-2004`)
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

## 2026-11-21 — cite-intake drain (wave 1)

Verdict: **done** (commit `43bf6cb9e`, branch `claude/cite-intake-drain-2026-11-21`, PR #8818, issue #8814). DL2004 §1 inline at claim 3 and scope note.

Superseded-premise check: the edited text was read against `docs/coordination/owner-rulings.md` (photon 1+φ₀σ₀+φ₁σ₁+φ₀₁σ₀σ₁⁻¹; electron σ₀σ₁σ₀ with Hopf closure; up quark an unknot strand; two-term Lagrangian trace; T(2,n_s) withdrawn; no virtual photons). None of these forms is asserted or relied on in the cited sentences.

Status stays in-progress until PR #8818 merges.

## 2026-11-21 — PR #8818 merged

The cite-intake work above landed on main. Status set to completed.
