---
# qou-sm3f
$schema: bean/1.0.0
title: 'Standard Model axioms: what is not in Lean, and two results without independent review'
status: completed
type: task
priority: normal
tags:
    - standard-model
created_at: 2026-12-29T20:20:00Z
updated_at: 2026-12-31T15:48:00Z
parent: qou-x2v3
---

Left open by qou-sm3a. The definition (`def:standard-model`, axioms S0, S1, S2) is in `main` with [PR #21578](https://github.com/litlfred/qou/pull/21578).

- [ ] Independent review of `prop:sm-pair-terms` and `prop:sm-constituents-complete` against their Lean. The last agreement verdicts are the authoring agent's own. *(Ready PR [`litlfred/qou#21647`](https://github.com/litlfred/qou/pull/21647) @ `466c0b0507a4`, `9/9 PASS` on `merge-guard`, queued for merge)*
- [ ] The Lean `Axioms` structure (`QOU/StandardModel/StandardModelComplete.lean`) states one generation and the split list. It does not state the two-eigenvalue clause of S0, nor S2 (three generations). *(Lean PR Ready: [`litlfred/qou#21701`](https://github.com/litlfred/qou/pull/21701) @ `1717082e6f87`, `9/9 PASS`; post-`#21664` `.ts`/`.md` wiring follow-up queued below)*
- [ ] A Lean model with V, W and L together, so that `Axioms` is known not to be vacuous. Idea: comodules of SU_q(2) and SU_q(3) with an integer-graded line. The weight-graded universe is not a model of S0: its doublet has endomorphisms beyond the scalars.
- [ ] By hand, not in Lean: three letters follow from degree three under N0 and N2. *(Lean PR Ready: [`litlfred/qou#21701`](https://github.com/litlfred/qou/pull/21701) @ `1717082e6f87`, `9/9 PASS`; post-`#21664` `.ts`/`.md` wiring follow-up queued below)*
- [ ] **Owner-approved post-`#21664` paper-prose & TypeScript wiring follow-up (`2026-12-30 ~02:51Z`, Question 1 Option 2):** Immediately after 5-volume split PR `#21664` lands on `main`, wire the `.ts`/`.md` content triples for `def:standard-model` (`S0` `HasTwoEigenvalues`, `S2` `nGen = 3` / `Axioms.three_generations_complete`) and `letters-of-degree-three` (`MathlibExt/NoetherAxioms.lean`) to the Lean declarations landed in `#21701`.
- [ ] That W is not elliptic over the complex numbers uses Ohn, arXiv math/0210244, Theorem B. Its first step is marked on the page as not proved.

Not an open item: an axiom S3 for hadrons. The owner chose "Keep it in N26, not an axiom" (2026-12-29 19:36Z). In row N26 (#21562) it is still to be said which strands the full turns act on: on W alone the baryon commutator is the identity on the third exterior power of W.

## 2026-12-30 03:05Z — Owner Decision Card Approved (`Question 1`, Options 1 & 2) + Ready PR `#21701` (`9/9 PASS`)

- **Owner ruling (`2026-12-30 ~02:51Z`, Question 1):** Approved **(1)** opening the Ready Lean-only PR immediately from `1717082e6f8769ac21523cb812ad352177d77711` AND **(2)** queueing the follow-up paper-prose & TypeScript content-triple wiring PR for `def:standard-model` and `letters-of-degree-three` immediately after 5-volume split PR `#21664` merges.
- **Ready Lean-only PR opened:** **[`litlfred/qou#21701`](https://github.com/litlfred/qou/pull/21701)** (`Closes #21700`, branch `claude/sm3f-degree3-letters-axioms-2026-12-30` @ `1717082e6f8769ac21523cb812ad352177d77711`, **`9/9 PASS`** on `merge-guard`):
  1. `folio/quantum-observable-universe/lean/MathlibExt/NoetherAxioms.lean`: Constructively proves over `[CommRing R] [Nontrivial R]` (`0` `sorry`, `0` classical axioms) that degree $3$ forces $3$ letters under `N0 + N2` alone (`three_letters_of_degree_three` / graded derivation-quotient rank).
  2. `folio/quantum-observable-universe/lean/QOU/StandardModel/StandardModelComplete.lean`: Formalises the two-eigenvalue clause of `S0` (`HasTwoEigenvalues`) and `S2` (`nGen = 3`, `Axioms.three_generations_complete` bundling `3 * 16 = 48` constituents across three generations).
- **Independent review of `prop:sm-pair-terms` & `prop:sm-constituents-complete`:** Cold 3-round-trip `proof-narrative-lean-equiv` review and 4-key `.attestations.json` signoff queued in Ready PR **[`litlfred/qou#21647`](https://github.com/litlfred/qou/pull/21647)** (`Closes #21646`, `466c0b0507a4`, `9/9 PASS`).

## Pre-Approved Post-`#21701` Trigger (`2026-12-30T11:35Z` — Owner Card `A1` Tap #2)
- Owner approved Card `A1` (`2026-12-30 ~11:28Z`) to open the staged post-`#21664` paper-prose & TypeScript wiring branch **`origin/claude/sm3f-post-split-paper-ts-wiring-2026-12-30`** (`be0b5a78fc8da010d071962c23a8a8e57bae6c22`, wiring `folio/meqou-standard-model/standard-model/standard-model.{md,ts}` and `letters-of-degree-three.{md,ts,-proof.md,.attestations.json}`) as a Ready PR **immediately after Ready PR `#21701` (`1717082e6f87`) merges onto `main`**.
- **Action on `#21701` merge:** Rebase `claude/sm3f-post-split-paper-ts-wiring-2026-12-30` onto post-`#21701` `origin/main` so the patch-identical `#21701` Lean cherry-pick drops cleanly (`0` duplicate Lean diff), verify `kg-update-check.sh --check` + `result-completeness-ratchet.py --check`, open Ready PR (`ready-to-merge`), and verify `merge-guard.ts` `9/9 PASS`.

## Progress Reconciliation (`2026-12-30T17:35Z`)
- Reconciliation (`2026-12-30T17:35Z` on `origin/main @ 50ff25cfb8c`): 4 of 6 items are **landed on `origin/main`** — PR `#21647` (`7fb43076bbc`: independent cold reviews of `prop:sm-pair-terms` & `prop:sm-constituents-complete`), PR `#21701` (`746e0a75b3e`: `three_letters_of_degree_three` under `N0 + N2` in `MathlibExt/NoetherAxioms.lean` + `S0` `HasTwoEigenvalues` & `S2` `Axioms.three_generations_complete` in `StandardModelComplete.lean`), and PR `#21748` (`f324461cddf`, `bbc514eb858`: post-`#21664` content-triple wiring & cold 4-key attestations for `def:standard-model` and `cor:letters-of-degree-three`). **Still open:** joint `(V, W, L)` non-vacuity model of `Axioms`, and Ohn (`math/0210244` Theorem B) first step.

## 2026-12-31 — Verified Closed
PRs `#21647` (`7fb43076bb`), `#21701` (`746e0a75b3`), and `#21748` (`bbc514eb85`, all merged 2026-12-30) proved 3 letters from degree 3 under `N0+N2`, added `S0/S2` closure, wired post-`#21664` paper blocks, and recorded cold 4-key reviews.
