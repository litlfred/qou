---
doc_id: arxiv-hep-ph-0609131v1
title: "The unit of electric charge and the mass hierarchy of heavy particles"
authors: [López Castro, Gabriel; Pestieau, Jean]
year: 2007
venue: Mod. Phys. Lett. A 22 (2007) 2271   # UNVERIFIED (journal inferred from DOI prefix 10.1142/S0217732307… = MPLA; volume/pages from memory)
doi: 10.1142/S0217732307025868
arxiv: hep-ph/0609131
source_url: https://arxiv.org/abs/hep-ph/0609131
access: open (arXiv)
proposed_ref_key: lopezcastro-pestieau-2007
in_references_bib: false
read_depth: abstract (WebFetch 2026-12-18)
assessed_by: {kind: agent, model: claude-opus-5-5, name: E3}
assessed_at: 2026-12-18
relevance: core (prior art only)
slots: [N12, e]
---

# López Castro–Pestieau 2006/07 — charge unit and heavy masses (ingest summary)

*Fair-use summary in our own words; abstract-level.*

## Summary

Empirical closed forms tying the heaviest SM masses to the positron charge e (in natural units, e = √(4πα)) and the vev v:
m_W = (1+e)v/4 and m_Z = √((1+e²)/2)·v/2; demanding no one-loop quadratic divergence (Veltman condition) they further posit
m_t = v/√2 and m_H = v/√(2e), hence (m_t/m_H)² = e. No mechanism for v itself.

## Key results

| locator | statement | domain / evidence | use for QOU |
|---|---|---|---|
| abstract | m_W = (1+e)v/4, m_Z = √((1+e²)/2)·v/2 | empirical formula (compute-check) | competing closed-form EW numerology in e and v; must be cited where QOU states W/Z mass formulae (**N12 thread**) |
| abstract | Veltman condition + m_t = v/√2 ⇒ m_H = v/√(2e) | analytic + posited | precedent for using a quadratic-divergence (supertrace) condition to fix masses — the sign/statistics bookkeeping Agent B tested |

## This paper's Lean

| # | statement | Lean sketch | status |
|---|---|---|---|
| L1 | If m_t = v/√2 and m_H = v/√(2e) (e > 0), then (m_t/m_H)² = e. | `theorem lcp_ratio (v e : ℝ) (hv : 0 < v) (he : 0 < e) : ((v/√2)/(v/√(2*e)))^2 = e` | trivial; only worth stating if QOU compares formula families |

No other Lean target: these are empirical formulas, `compute-check` only, never wired into proofs.

## Proposed actions

| action | target | rationale |
|---|---|---|
| add-reference | `lopezcastro-pestieau-2007` | must-cite prior art |
| cite-in-block | `ident:electroweak-vev-fixed-point` (novelty paragraph); W/Z/H blocks owned by the N12 thread | closest closed-form EW-mass numerology |

## Was anything useful?

**Prior art only (must cite); no slot moved.** It does not predict v. Flag for the N12 (W/Z/H) thread.
