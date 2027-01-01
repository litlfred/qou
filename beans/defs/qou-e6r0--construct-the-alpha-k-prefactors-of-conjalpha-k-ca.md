---
# qou-e6r0
$schema: bean/1.0.0
title: Construct the alpha_k prefactors of conj:alpha-k-categorical-closure and decide which closure they satisfy
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - mass-theory
created_at: 2026-12-11T20:47:31Z
updated_at: 2026-12-27T11:44:09Z
parent: b9cj
---

Owner card 2026-12-11 ("Apply all"). conj:alpha-k-categorical-closure is restated ring-first as AlphaKCategoricalClosure qInt alpha (GeometricClosure or SymmetricLi2qClosure, mutually exclusive when 2[2]_q+1 != 0; Lean mass-theory/alpha-k-categorical-closure.lean). The prefactors alpha_k themselves are not constructed. Done when: alpha_k is defined from the categorical data (Hecke/Markov trace) and one closure is proved or both refuted; the measured comparison stays in rem:alpha-k-categorical-closure-measured.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: structural carriers and constructions (card G2).

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.



## 2026-12-27 11:21Z claimed
Claimed by 'Drain the exposition backlog lane' (from the 10:55Z free list).

2026-12-27, result (branch claude/alpha-k-closure, waiting for the owner's card). `prop:markov-prefactor-resummation`, Lean `markov_prefactor_resummation` over commutative rings, no sorry: the Markov trace of k distinct generators is z^k on every number of strands and in every order, so on the cycle-type words alpha_k = z^k and the series is 1/(1 - z x), z = q^3/(q^2+1). The geometric closure 1/(1-x) holds only if q^3 = q^2 + 1; the symmetric dilogarithm closure never holds. With the other representative on H_3 (r_1 = sigma_1 - sigma_2, alpha_1 = 0) both fail too. So both closures are refuted. That the mass tower uses these representatives stays open in conj:alpha-k-derivation-procedure. Proposed: retire conj:alpha-k-categorical-closure to the bin.



## 2026-12-27 11:44Z
The owner approved it; it is litlfred/qou#20616.

## 2026-12-27 completed
PR litlfred/qou#20616 merged: prop:markov-prefactor-resummation replaces conj:alpha-k-categorical-closure. That the mass tower uses these representatives stays open in conj:alpha-k-derivation-procedure.
