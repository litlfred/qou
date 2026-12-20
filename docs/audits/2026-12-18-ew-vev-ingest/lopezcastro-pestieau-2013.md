---
doc_id: arxiv-1305.4208v1
title: "Relation between masses of particles and the Fermi constant in the electroweak Standard Model"
authors: [López Castro, Gabriel; Pestieau, Jean]
year: 2013
venue: arXiv preprint (journal publication UNVERIFIED; possibly Int. J. Mod. Phys. A 31 (2016) — from memory, do not use without checking)
doi: null
arxiv: "1305.4208"
source_url: https://arxiv.org/abs/1305.4208
access: open (arXiv)
proposed_ref_key: lopezcastro-pestieau-2013
in_references_bib: false
read_depth: abstract + eq. (1)–(2) of the PDF (WebFetch 2026-12-18)
assessed_by: {kind: agent, model: claude-opus-5-5, name: E3}
assessed_at: 2026-12-18
relevance: core (prior art only)
slots: [N12, κ]
---

# López Castro–Pestieau 2013 — Σ m² = v² (ingest summary)

*Fair-use summary in our own words.*

## Summary

Empirical observation (eq. 1): the squares of the physical masses of H, W, Z and all quarks and leptons add up to v², with
v² = 1/(√2 G_F); bosonic and fermionic parts are about equal. Rewritten in dimensionless couplings (eq. 2) the couplings sum
to 1. The authors offer no mechanism; they suggest v may be fixed by how the particles couple to the vacuum.

## Key results

| locator | statement | domain / evidence | use for QOU |
|---|---|---|---|
| eq. (1) | Σ_i m_i² = v² over SM massive particles (with the usual weight convention for W, Z — check before quoting) | empirical, compute-check | **a "v fixed by its carriers" claim of sum type**; QOU's is a product of carrier q-integers. Must be contrasted |
| eq. (2) | Σ (dimensionless couplings) = 1 | algebraic restatement | a "self-consistency" reading of v (v as the normaliser of the couplings), closest in spirit to κ |

## This paper's Lean

None worth formalising beyond the identity m_i = κ_i v ⇒ (Σ m_i² = v² ⇔ Σ κ_i² = 1); empirical claim, `compute-check` only.

## Proposed actions

| action | target | rationale |
|---|---|---|
| add-reference | `lopezcastro-pestieau-2013` | must-cite prior art |
| cite-in-block | `ident:electroweak-vev-fixed-point` novelty paragraph | sum-rule vs product-rule contrast |

## Was anything useful?

**Prior art only (must cite); no slot moved.** Flag to N12 thread.
