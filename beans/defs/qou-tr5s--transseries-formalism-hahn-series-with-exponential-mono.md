---
# qou-tr5s
title: 'Transseries formalism: Hahn series with exponential monomials, for formal error tracking and the polylog/dilog asymptotics'
status: todo
type: task
priority: normal
tags:
    - constructive
created_at: 2026-11-28T20:05:00Z
updated_at: 2026-11-28T20:05:00Z
parent: qou-dk7p
---

Owner request 2026-11-28T19:51Z, thread "Assess alien calculus for open gaps", verbatim: "Add transseroes formalism.  I bet we need for.polylogarithm work". Related: option 7 of the strangulation discussion (qou-134z, h-adic 7.1 / Q((eps)) 7.2); this is a fourth option there, and Q((eps)) is its Gamma = Z special case.

## Why

Écalle transseries are formal, well-ordered sums of monomials such as h^n e^{-kA/h}. They are algebra, not analysis: nothing is summed. Positivity is decided by the leading coefficient, so comparisons are finite checks, and the error of a truncation is a valuation (the next monomial). That is the owner's rule for error tracking (surreal resolutions, not epsilon-delta; ruling 2026-11-27), and Berarducci-Mantova embed transseries in the surreals as an ordered differential field. The polylog/dilog work needs exactly this shape: Kashaev / colored-Jones asymptotics N^{3/2} e^{N Vol/2pi} (1 + sum a_k N^{-k}), the Ohtsuki series, and the Stokes layers of Phi_b are all transseries; today they enter as real-analytic statements.

## What exists (do not rebuild)

- `QOU/Observations/HahnOmegaOrder.lean`: Mathlib `HahnSeries Γ R` as a model of the omega-order valuation (`orderTop`, multiplicativity as an equality over a domain), sorry-free.
- `QOU/Observations/Asymptotics.lean`, `SurrealLimitTransfer.lean`: the `OmegaOrder` class and the analytic-to-surreal transfer, carried as classes.
- `MathlibExt/AlienDerivation.lean`, `AlienBridgeEquation.lean`, `QAlienBridgeEquation.lean`: alien derivations as derivations; bridge equation as a hypothesis field.
- `QCalculus/FigureEightStokesQSeries.lean` (qou-s5qs): Stokes data of 4_1 as integer q-series.

## Plan (stages; owner says go before Lean)

1. Depth-one transseries ring: `HahnSeries Γ R` with Γ = (instanton weight in an ordered group holding the action as a symbol, e.g. A or Vol(4_1) as `v` like `QOU.Core.MassInRing`) ×ₗ (power of h). Leading monomial, leading coefficient, and the sign rule over an ordered field R; truncation error as `orderTop` of the remainder (reuse HahnOmegaOrder).
2. Formal derivation d/dh (and the Euler operator) on it; check the classical bridge-equation hypothesis of `AlienBridgeEquation` is satisfied by the natural alien family on this ring (non-vacuity, a model rather than an axiom).
3. Polylog/dilog targets: state the 4_1 Kashaev asymptotic shape as a transseries in 1/N with the exponential monomial e^{N v/2pi}; express the comparison 3_1 vs 4_1 as a leading-monomial statement; the identification with the actual analytic function stays one cited theorem inside QOU/Transcendental/.
4. Link to the surreal side: map into the existing `OmegaOrder` / surreal classes; record Berarducci-Mantova as the citation for the embedding (cite, do not formalize).
5. Library: ingest Berarducci-Mantova (surreal derivation / transseries embedding) and an Écalle or van der Hoeven transseries reference if not held; Costin math/0608414 is held.

## Scope

Formal algebra only outside the boundary. No empirical value in any proof. Closes no derivation gap by itself; it is infrastructure for the constructive turn.
