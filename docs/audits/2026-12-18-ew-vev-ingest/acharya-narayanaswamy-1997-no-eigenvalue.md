---
doc_id: arxiv-hep-th-9910008
title: "No eigenvalue in finite quantum electrodynamics"
authors: [Acharya, R.; Narayana Swamy, P.]
year: 1997   # preprint SIUE/3-96 (rev. Nov 1996); posted to arXiv 1999
venue: UNVERIFIED (arXiv page and PDF give no journal reference; possibly Int. J. Mod. Phys. A 12 (1997) — from memory, check)
doi: null
arxiv: hep-th/9910008
source_url: https://arxiv.org/abs/hep-th/9910008
access: open (arXiv)
proposed_ref_key: acharya-narayanaswamy-1997
in_references_bib: false
read_depth: full PDF via WebFetch (2026-12-18)
correction: "literature.md row 1.21 lists hep-th/9910008 as 'Baker–Johnson, No eigenvalue'. The paper's own front matter gives authors R. Acharya and P. Narayana Swamy. Fix the attribution before citing."
also_covers: "Adler 1972 (PRD 5, 3021), Johnson–Baker–Willey 1964 (PR 136, B1111), Gell-Mann–Low 1954 — all paywalled; Adler's own open commentary (Adventures in Theoretical Physics, arXiv:hep-ph/0505177, ch. 4 'Finite QED via Callan–Symanzik') was fetched but the relevant chapter lies beyond the part the fetcher returned."
assessed_by: {kind: agent, model: claude-opus-5-5, name: E3}
assessed_at: 2026-12-18
relevance: supporting (prior art + caution)
slots: [κ, M3]
---

# Acharya–Narayana Swamy — no eigenvalue in finite QED (ingest summary)

*Fair-use summary in our own words.*

## Summary

Revisits the Johnson–Baker–Willey "finite QED" programme, in which the bare coupling would be fixed as a zero of the
Gell-Mann–Low function ψ (an eigenvalue condition for α) and Z₂, Z₃, m₀ would stay finite as the cutoff is removed. Working
with the Schwinger–Dyson equation in Landau gauge with a transverse vertex part, the authors derive a relation (eq. 28) that
forces the anomalous dimension γ to vanish and then a non-trivial coupling to require a constant transverse vertex function,
which they reject as artificial; they conclude that only the trivial solution α = 0 survives.

## Key results

| locator | statement | domain / evidence | use for QOU |
|---|---|---|---|
| §1, eq. (1) | JBW: bare α₀ = a zero x₀ of ψ(x); m₀ ∝ (Λ²/m²)^{−ε} | analytic, elsewhere (JBW, Adler) | **the historical form of "a coupling is the root of a self-consistency equation"** — the same claim type as QOU's EM and vev fixed points |
| eqs. (27)–(30) | finiteness ⇒ γ = 0; then e² ≠ 0 ⇒ Γ_T constant (rejected) ⇒ no non-trivial eigenvalue | analytic, in-paper (argument, not a theorem) | caution: the finite-QED eigenvalue programme is generally regarded as having failed; QOU must say how its fixed point differs (finite polynomial on a compact surface, no cutoff) |

## This paper's Lean

| # | statement | Lean sketch | status |
|---|---|---|---|
| L1 | Framing lemma: α* solves the QOU cubic iff it is a fixed point of F(α) = 1/(T − sαH(1−cα)) on (0, 2/T) — the QOU analogue of "zero of ψ". | likely already in the corpus (`ewClearedVevCubic` + contraction lemma); check before adding | check corpus |

No result of this paper itself is a Lean target (physics argument, not a theorem).

## Proposed actions

| action | target | rationale |
|---|---|---|
| add-reference | `acharya-narayanaswamy-1997`, `adler1972`, `johnson-baker-willey1964`, `gellmann-low1954` | must-cite prior art for both fixed points |
| new-remark | `prop:em-coupling-fixed-point` and `ident:electroweak-vev-fixed-point` | name the finite-QED eigenvalue programme and its negative outcome; state the difference |

## Was anything useful?

**Supporting (prior art + honesty).** No slot is derived. Also found an attribution error in literature.md (row 1.21).
Moves: **κ/M3 framing only**.
