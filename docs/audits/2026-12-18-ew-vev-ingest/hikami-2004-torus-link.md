---
doc_id: arxiv-math-ph-0305039v2
title: "Quantum invariant for torus link and modular forms"
authors: [Hikami, Kazuhiro]
year: 2004
venue: Commun. Math. Phys. 246 (2004) 403–426   # pages UNVERIFIED; PDF says "to appear in CMP"
doi: 10.1007/s00220-003-1048-5   # UNVERIFIED
arxiv: math-ph/0305039
source_url: https://arxiv.org/abs/math-ph/0305039
access: open (arXiv)
proposed_ref_key: hikami2004torus (EXISTS in references.bib)
in_references_bib: true
in_library: false
read_depth: §2 of the arXiv PDF (WebFetch; extraction partly garbled)
also_covers: "Rosso–Jones 1993 (JKTR 2, 97; paywalled, cited as rosso-jones1993) via its open restatement in S. Stevan, 'Chern–Simons invariants of torus links', arXiv:1003.2861 (Ann. Henri Poincaré 11 (2010) 1201 — UNVERIFIED), eq. (5.4)."
assessed_by: {kind: agent, model: claude-opus-5-5, name: E3}
assessed_at: 2026-12-18
relevance: supporting
slots: [q]
---

# Hikami 2004 (+ Rosso–Jones via Stevan 2010) — torus-link invariants (ingest summary)

*Fair-use summary in our own words.*

## Summary

Hikami computes the N-coloured Jones polynomial of the torus links T(2,2m) via Jones–Wenzl idempotents and θ-net
evaluations (Prop. 1, eq. 2.4) and relates its limiting values to Eichler integrals of modular forms. Stevan (1003.2861)
restates the Rosso–Jones formula for coloured HOMFLY of torus knots/links (eq. 5.4) as a sum over Adams-operation
coefficients with Schur functions, with an explicit framing prefactor t^{mnκ_λ} and deframing factor (eq. 5.3).

## Key results

| locator | statement | domain | use for QOU |
|---|---|---|---|
| Hikami eq. (2.4) | J_N(T(2,2m))/J_N(O) = e^{−m(N²−1)h/2} × (finite sum over j of Gaussian-type q-powers), q = e^h, J_N(O) = [N] | math, in-paper | the overall framing-type prefactor for colour N is q^{−m(N²−1)/2}, i.e. **q to a Casimir multiple, scaling with m** |
| Stevan eq. (5.4) | Rosso–Jones: framing prefactor t^{mnκ_λ}, deframing e^{−2πi w h_λ} | math, elsewhere (Rosso–Jones) | same: framing produces q^{(writhe)·C₂}, never a bare q for composite carriers |

Hand check: for the doublet (N = 2) on T(2,4) ⊔ T(2,6) ⊔ T(2,8) (m = 2, 3, 4) the framing factors multiply to
q^{−(3/2)(2+3+4)} = q^{−27/2}; no choice of integer framing per component gives q¹ with a component-uniform rule
(each component contributes a multiple of 3/2). This **corroborates Agent D's refutation** of framing/writhe as the source of
the tree's factor q.

## This paper's Lean

| # | statement | Lean sketch | status |
|---|---|---|---|
| L1 | For N = 2 the T(2,2m) framing exponent is −3m/2; a sum of such exponents over components with integer m_i is in (3/2)ℤ, hence never equal to 1. | `theorem framing_exp_ne_one (ms : List ℤ) : (∑ m in ms, (-3/2 : ℚ) * m) ≠ 1` | easy; scope-(a) negative for slot q |
| L2 | (Cited) Hikami Prop. 1. | `class HikamiTorusLinkColoredJonesHypothesis : Prop` doc `Cited result: arxiv-math-ph-0305039v2#prop:1` | escalation; the corpus may already have T(2,2k) Jones lemmas — check |

## Proposed actions

| action | target | rationale |
|---|---|---|
| add-reference | `stevan2010` | not in references.bib (Hikami, Rosso–Jones already are) |
| aid-proof (negative) | Agent D `ChiralMarkovTorus.lean`, factor q | L1 gives a one-line Lean proof of the framing negative |

## Was anything useful?

**Supporting, negative.** It closes (with Agent D) the framing route to the factor q. Moves: **q (route refuted)**.
