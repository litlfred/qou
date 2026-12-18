---
doc_id: arxiv-1110.2150
title: "An algorithm for the computation of eigenvalues, spectral zeta functions and zeta-determinants on hyperbolic surfaces"
authors: [Strohmaier, Alexander; Uski, Ville]
year: 2013
venue: Commun. Math. Phys. 317 (2013) 827–869   # verified from arXiv listing
doi: 10.1007/s00220-012-1557-1
arxiv: "1110.2150"
source_url: https://arxiv.org/abs/1110.2150
access: open (arXiv)
proposed_ref_key: strohmaier-uski2013 (EXISTS in references.bib)
in_references_bib: true
read_depth: abstract + listing (WebFetch); also abstract of the follow-up lecture notes arXiv:1604.02722 (Strohmaier 2016)
assessed_by: {kind: agent, model: claude-opus-5-5, name: E3}
assessed_at: 2026-12-18
relevance: tangential (at the depth read)
slots: [z]
---

# Strohmaier–Uski 2013 — eigenvalues and zeta-determinants of hyperbolic surfaces (ingest summary)

*Fair-use summary in our own words; abstract-level.*

## Summary

A rigorous, error-bounded method-of-particular-solutions algorithm for Laplace eigenvalues on compact hyperbolic surfaces,
combined with the Selberg trace formula to get spectral zeta values, zeta-regularised determinants and Casimir energies;
worked examples include the Bolza surface (genus 2) and genus-3 surfaces (ancillary eigenvalue files). The abstract does
**not** mention Bring's curve; the value λ₁(Bring) ≈ 2.4787 quoted in literature.md was not confirmed from this source.
The 2016 lecture notes (1604.02722) are pedagogical and give no Bring numbers on the abstract page.

## Key results

| locator | statement | domain | use for QOU |
|---|---|---|---|
| abstract | zeta-determinants and Casimir energies are computable to certified precision | computational | a *derived* constant term for the zero-mode slot would have to come from such a computation; any such constant is transcendental and would be a compute-check, not a closed form |

## This paper's Lean

| # | statement | Lean sketch | status |
|---|---|---|---|
| L1 | Gauss–Bonnet for a compact hyperbolic surface of genus g: Area = 4π(g−1); Bring (g = 4): 12π; mean Bergman density g/Area = 1/(3π). | probably exists (`genusAffine_unique` context) | check corpus |
| L2 | McKean–Singer heat-trace constant term χ/6 = −1 for g = 4. | `theorem bring_heat_constant : ((2:ℚ) - 2*4)/6 = -1` (the cited heat expansion as hypothesis) | trivial + escalation of McKean–Singer |

## Proposed actions

| action | target | rationale |
|---|---|---|
| no-action (bib) | — | already in references.bib |
| compute-check (optional) | zero-mode slot z | if a spectral derivation of 1/π is attempted, Bring's spectral zeta/determinant must be computed with this method; not done here |

## Was anything useful?

**Tangential at the depth read.** No closed-form 1/π. Note on z: the mean Bergman density g/Area = 4/(12π) = 1/(3π) is the
exact rule-based quantity behind the corpus's n·g/Area (n = 3 gives 1/π) — that comes from Gauss–Bonnet, not from this paper.
Moves: **nothing**.
