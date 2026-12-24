---
# qou-tr5s
$schema: bean/1.0.0
title: 'Transseries formalism: Hahn series with exponential monomials, for formal error tracking and the polylog/dilog asymptotics'
status: todo
type: task
priority: normal
tags:
    - needs-worker
    - constructive
created_at: 2026-11-28T20:05:00Z
updated_at: 2026-12-24T00:50:54Z
parent: qou-dk7p
---

Owner request 2026-11-28T19:51Z, thread "Assess alien calculus for open gaps", verbatim: "Add transseroes formalism.  I bet we need for.polylogarithm work". Related: option 7 of the stratification discussion (qou-134z, h-adic 7.1 / Q((eps)) 7.2); this is a fourth option there, and Q((eps)) is its Gamma = Z special case.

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

## 2026-11-28T20:50Z — stage 1 done (claude/stokes-q-series-4-1-2026-11-28, e7677ac6b9d, PR #10142)

`QOU/Observations/TransseriesDepthOne.lean`: `Trans V R := HahnSeries (V ×ₗ ℤ) R`,
monomial `mono a n c` = c·e^{-a/h}hⁿ. Sorry-free (propext, Classical.choice,
Quot.sound): `mono_mul`, `exp_lt_powers`, `abs_instanton_lt`,
`pos_iff_leadingCoeff`, `pos_add_iff_of_orderTop_lt`, `leadingCoeff_mul`.
TRAP: the restored olean cache lacks Mathlib.RingTheory.HahnSeries.Lex,
Algebra.Order.Archimedean.Class and Algebra.Order.Monoid.Prod; compile them with
`lean -o` from the mathlib package dir (scripts/lean-build-mathlib-gap-cone.py
looks in the wrong .lake for this file's path).

## Stage 3 added (owner 2026-11-28: "Do a_i oscillating? Can we characterize in qou?")

Oscillation and its character-variety source, as finite checks only:
- Lean, finite: for k ≤ 9 the GZ Kashaev coefficients c_k = A_k/(B_k k!)
  (A301732/A301733, already in GaroufalidisZagierTorsionDenominators.lean) are
  positive rationals, so the k-th term of Φ(h) is a positive rational times
  (72√−3)^{−k}: the phase rotates by −π/2 per order, i.e. the sign pattern of
  the real series in h is period 4. Decidable, no float.
- Cited behind QOU/Transcendental/ (not proved): the large-order law
  c_k ~ (3/2πi)·Γ(k)·(2v/72√3)^{−k}, the Borel singularity at the conjugate
  volume being the complex-conjugate point of the 4₁ character variety.
- Transseries side: the two instanton sectors e^{∓v/h} as monomials of
  Trans with actions ±v in V; the oscillation is the statement that the
  leading singularity sits off the real Borel axis.

## Literature Handoff (2026-11-28)
- **OA Literature Handoff (`qou-oatr`, 2026-11-28, PR #10174 `f98cd3e35806`):** Ingested 10 OA transseries/resurgence works (Écalle Tomes I–III, Berarducci–Mantova 2018/2019, van der Hoeven 2006, Edgar 2010, Sauzin 2006/2014, Aniceto–Başar–Schiappa 2019 + `dimofte-gaiotto-gukov2014` link) on `origin/main`.

## 2026-12-03 — stage 3 completed with the actual coefficients (PR #10938, issue #10936)
#10810 (`HabiroAdicCutAndHahnTransseriesError`, `QSqrtNeg3.borelBase41_period_four_signs`) already proved the rotation of `(72√−3)^k` for an ASSUMED `c > 0`. New `QOU/Observations/FigureEightKashaevOscillation.lean` (branch `claude/dk7p-habiro-stokes-2026-12-03` @ d2e7c685e, sorry-free, propext/Classical.choice/Quot.sound) supplies the actual input: `kashaevCoeff_pos` (a_n = A301732(n)/(A301733(n) n!) > 0, n ≤ 9, from the corpus lowest-terms bridge), `term_normal_form` (division-free, any CommRing, from 15552x² = −h²), `signedCoeff_pos_iff` (signs + + − − + + − − + +), `x_sq_of_sqrt_neg_three` (non-vacuity). Answer to the owner's question, through order 9: yes, period 4. All-n stays the cited large-order law.
Remaining: stage 2 (formal d/dh on `Trans`, non-vacuity of the `AlienBridgeEquation` hypothesis on a natural alien family), stage 4 (map into `OmegaOrder`/surreal classes, Berarducci–Mantova cited). Stage 5 library done (#10174).

## 2026-12-15 — reconciled (resurgence lane, swarm qou-sfms)

Checked against origin/main 129211883: not completed, not superseded; stays todo.
Convention-D re-check (qou-3qla, docs/audits/2026-12-15-resurgence-arc-convention-d-recheck.md, PR #14606): this bean's object is not the Q_beta c_k ladder, so its scope is unchanged.
Grouped under theme R3 (infrastructure, re-homing, closing); cards in /mnt/project-files/milestone-drain-2026-12-15/conjectures-cards/resurgence-lane/.

## 2026-12-22 — claimed (owner card R3 plus owner's words 'Build transseries', relayed by the coordinator)
Start the Lean transseries library: Hahn series with exponential monomials, ring-first.

## 2026-12-22 — stage 2 built (branch claude/transseries-stage2-2026-12-22 @ 4467088c72)
QOU/Observations/TransseriesDerivation.lean: grading derivations gradDeriv (χ : Γ →+ R) on HahnSeries, gradDeriv_comm; euler (h d/dh) and ddh (d/dh) on Trans with euler_mono, ddh_mono; transBridge : AlienBridge.BridgeSystem R (Trans V R) V (bridge equation holds with weight act ω), transBridge_alien_ne_zero. Generic CommRing, no sorry, standard axioms, T2 (no LinearMap). Strangler clean, KG PASS. Owner card posted before the PR; option to add log monomials (needed for the c2 term ½x² log x).

## 2026-12-22 12:40Z stage 2 merged

PR #17185 merged (TransseriesDerivation.lean: Écalle dotted/undotted alien derivations per Sauzin (139), bridge equation with σ in the coefficients).

2026-12-24, reread against main 6dec31ca1a8 (thread "Clear the stabilization platform chores"): the work recorded above is on main, so nothing here waits for a pull request. Next, optional: add logarithm monomials, needed for the second-order term. If nobody needs them, close this item.
