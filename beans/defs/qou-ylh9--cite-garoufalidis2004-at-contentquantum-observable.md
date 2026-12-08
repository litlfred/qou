---
# qou-ylh9
$schema: bean/1.0.0
title: Cite [garoufalidis2004] at folio/quantum-observable-universe/stochastic-mechanics/phi-q-aj-mach…
status: completed
pr: 8440
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:35:45Z
updated_at: 2026-11-21T12:54:01Z
parent: qou-1qhv
---

The reference is cited only from Lean; the narrative block backing the AJ/characteristic-variety machinery has no visible source. Add the citation on the .md side of the phi-q-aj-machinery-identification block.

**From the source**
- §2.2 — A noncommutative version of the A-polynomial (the A_q polynomial) is defined from the recursion satisfied by the colored Jones function.
  Use here: Backs the 'AJ machinery' identification made in phi-q-aj-machinery-identification.lean, whose -- Ref: already points here.

Source: `library/characteristic/characteristic.pdf` (`garoufalidis2004`)
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8440, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-11-21 — cite-intake drain (wave 1)

Verdict: **done** (commit `c4ba91c49`, branch `claude/cite-intake-drain-2026-11-21`, PR #8818, issue #8814). §2.2 sec-007 held

Superseded-premise check: the edited text was read against `docs/coordination/owner-rulings.md` (photon 1+φ₀σ₀+φ₁σ₁+φ₀₁σ₀σ₁⁻¹; electron σ₀σ₁σ₀ with Hopf closure; up quark an unknot strand; two-term Lagrangian trace; T(2,n_s) withdrawn; no virtual photons). None of these forms is asserted or relied on in the cited sentences.

Status stays in-progress until PR #8818 merges.

## 2026-11-21 — PR #8818 merged

The cite-intake work above landed on main. Status set to completed.
