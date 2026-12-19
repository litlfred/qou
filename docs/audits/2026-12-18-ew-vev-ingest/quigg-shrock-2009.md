---
doc_id: arxiv-0901.3958v2
title: "Gedanken worlds without Higgs: QCD-induced electroweak symmetry breaking"
authors: [Quigg, Chris; Shrock, Robert]
year: 2009
venue: Phys. Rev. D 79 (2009) 096002   # DOI verified from arXiv listing
doi: 10.1103/PhysRevD.79.096002
arxiv: "0901.3958"
source_url: https://arxiv.org/abs/0901.3958
access: open (arXiv)
proposed_ref_key: quigg-shrock-2009
in_references_bib: false
read_depth: abstract + §§I–IV and VII of the arXiv PDF (WebFetch, first ~100k chars)
assessed_by: {kind: agent, model: claude-opus-5-5, name: E3}
assessed_at: 2026-12-18
relevance: core (prior art) / supporting (for κ)
slots: [κ, N12]
---

# Quigg–Shrock 2009 — electroweak breaking by QCD alone (ingest summary)

*Fair-use summary in our own words.*

## Summary

Toy worlds with the SM gauge group and no Higgs. With massless quarks, QCD chiral symmetry breaking alone breaks
SU(2)_L × U(1)_Y: the quark condensate plays the Higgs role, the would-be pions are eaten, and W, Z masses are set by the
pion decay constant. Variants with small bare masses, left–right and Pati–Salam groups are also analysed. Weak interactions
become about as strong as residual strong interactions.

## Key results

| locator | statement | domain / evidence | use for QOU | target |
|---|---|---|---|---|
| §II.A.1, eqs. (2.5)–(2.6) | M_W² = g² f̄_π²/4, M_Z² = (g²+g′²) f̄_π²/4; custodial SU(2) of the condensate gives ρ = 1 | analytic, in-paper | **the "vev" is the decay constant of the condensate that breaks EW symmetry**: v ↔ f̄_π. This is the standard answer to "what is v the scale of" | κ (Agent C's P_res) |
| eqs. (2.29)–(2.33) | with n_g generations: M_W² = n_g g² f̄_π²/4, Ḡ_F = 1/(√2 n_g f̄_π²) | analytic | v² is **additive over condensing doublets** (v² = n_g f̄_π²) — the same structure as López Castro–Pestieau's Σm² = v² and opposite to QOU's multiplicative tree [4][6][8] | N12, κ |
| §IV | at fixed g²N_c, M_W is N_c-independent; Ḡ_F ∝ 1/N_c | analytic | large-N bookkeeping for any "v from a hadronic scale" claim | κ |
| §II.A.1 | f̄_π ≈ 87 MeV, i.e. v/f̄_π ≈ 2800 in our world | empirical comparison (compute-check only) | context: the real v/m_p ≈ 262 is not explained by QCD-induced breaking | comparison column only |

## This paper's Lean

| # | statement | Lean sketch | status |
|---|---|---|---|
| L1 | If each of n condensing doublets contributes f² to the W mass matrix, then M_W² = n g² f²/4 and G_F = 1/(√2 n f²): G_F·M_W²·√2 = g²/4 independent of n and f. | `theorem gf_mw_invariant (n g f : ℝ) (hn : 0 < n) (hf : 0 < f) : …` | easy algebra; names the "v is a condensate decay constant" premise |
| L2 | (Cited) eq. (2.5) mass matrix. | `class QuiggShrockCondensateMassHypothesis : Prop` doc `Cited result: arxiv-0901.3958v2#eq:2.5` | escalation |

## Proposed actions

| action | target | rationale |
|---|---|---|
| add-reference | `quigg-shrock-2009` | must-cite prior art for "v tied to a hadronic scale" |
| new-remark | `ident:electroweak-vev-fixed-point` | state the contrast: in QCD-induced breaking v = √n f̄_π (additive, no fixed point, ratio ~1/2800 the wrong way); QOU's v = N_v·m_p is a different claim |

## Was anything useful?

**Prior art: yes (must cite). For deriving a slot: only κ framing.** It gives the cleanest physical reading of Agent C's open
question "what is α_v the coupling of": a ratio of a hadronic mass to a condensate decay constant. It does not produce a cubic
or the number. Moves: **κ (framing only)**.
